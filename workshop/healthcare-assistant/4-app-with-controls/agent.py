"""LangGraph agent for the healthcare assistant."""
import asyncio
import inspect
import json
import threading
import uuid
from typing import Annotated, Any, Dict, List, Optional, TypedDict

from langchain_core.messages import AIMessage, BaseMessage, HumanMessage, SystemMessage, ToolMessage
from langchain_core.runnables import RunnableConfig
from langchain_core.tools import StructuredTool
from langchain_openai import ChatOpenAI
from langgraph.graph import START, StateGraph
from langgraph.graph.state import CompiledStateGraph
from langgraph.graph.message import add_messages
from langgraph.prebuilt import ToolNode, tools_condition

from config import TOOLS_DIR, load_config, load_system_prompt
from helpers.agent_control_helpers import (
    build_agent_control_steps,
    ensure_trace_started,
    finalize_trace,
    format_blocked_message,
    init_agent_control,
    infer_control_step_name,
    make_controlled_tool,
    notify_control_block,
    uses_internal_sql_control,
)
from rag import create_rag_tool
from tools import logic as tools_logic

import os
from splunk_ao import splunk_ao_context
from splunk_ao.handlers.langchain import SplunkAOAsyncCallback
from splunk_ao.utils.log_config import enable_console_logging
import logging

enable_console_logging(level=logging.INFO)

from agent_control import ControlSteerError, ControlViolationError, control

LLM_STEP_NAME = "Healthcare Assistant"
# Step type the LLM call is reported as. Standalone Splunk Agent Observability
# SLM evaluators are "trace"; Splunk Observability Cloud regex controls are
# still scoped to "llm". Override with AGENT_CONTROL_LLM_STEP_TYPE.
LLM_STEP_TYPE = (os.environ.get("AGENT_CONTROL_LLM_STEP_TYPE") or "trace").strip().lower()
MAX_STEER_RETRIES = 3


class State(TypedDict):
    messages: Annotated[list, add_messages]


_bg_loop: Optional[asyncio.AbstractEventLoop] = None
_bg_loop_lock = threading.Lock()


def _get_background_loop() -> asyncio.AbstractEventLoop:
    """Return a process-wide event loop running on a dedicated daemon thread.

    Streamlit calls process_query() synchronously on every interaction. Using
    asyncio.run() per call creates and then *closes* a new loop each time, but
    modern langchain-openai/openai reuse a cached async HTTP client across calls,
    so its connection pool outlives the loop that created it. When a later request
    reaps a keep-alive connection bound to that closed loop, httpx raises
    "RuntimeError: Event loop is closed". Running every coroutine on one stable,
    long-lived loop keeps the shared client and its pool on a single loop.
    """
    global _bg_loop
    if _bg_loop is not None and not _bg_loop.is_closed():
        return _bg_loop
    with _bg_loop_lock:
        if _bg_loop is None or _bg_loop.is_closed():
            loop = asyncio.new_event_loop()
            threading.Thread(
                target=loop.run_forever,
                name="agent-async-loop",
                daemon=True,
            ).start()
            _bg_loop = loop
    return _bg_loop


def _run_async(coro):
    """Run an async coroutine from sync code (e.g. Streamlit) on the shared loop."""
    loop = _get_background_loop()
    return asyncio.run_coroutine_threadsafe(coro, loop).result()


def _message_content_text(message: BaseMessage) -> str:
    """Return plain text from an LLM message for steering retries."""
    content = getattr(message, "content", "")
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        text_parts = []
        for block in content:
            if isinstance(block, dict) and block.get("type") == "text":
                text_parts.append(block.get("text", ""))
            elif isinstance(block, str):
                text_parts.append(block)
        return "\n".join(part for part in text_parts if part)
    return str(content)


def _build_steering_retry_messages(
    messages: List[BaseMessage],
    original_output: AIMessage,
    steer_error: ControlSteerError,
) -> List[BaseMessage]:
    """Build a follow-up prompt with the original input, output, and steering guidance."""
    steering_instructions = (
        steer_error.steering_context
        or steer_error.message
        or str(steer_error)
    )
    original_text = _message_content_text(original_output)

    retry_messages = list(messages)
    # Present the previous response as plain text for revision. Do NOT carry over
    # tool_calls: this retry history has no matching tool responses, and
    # OpenAI/Azure reject an assistant message whose tool_calls aren't followed by
    # tool messages ("tool_call_ids did not have response messages"). The model
    # can still choose to call tools in its corrected response.
    retry_messages.append(AIMessage(content=original_text))
    retry_messages.append(
        HumanMessage(
            content=(
                "Your previous response was flagged by Agent Control and needs to be revised.\n\n"
                f"Your previous response:\n{original_text}\n\n"
                "Follow these instructions to generate a corrected response:\n"
                f"{steering_instructions}"
            )
        )
    )
    return retry_messages


class HealthcareAgent:
    """LangGraph healthcare assistant."""

    def __init__(
        self,
        session_id: str | None = None,
        model_override: Optional[str] = None,
    ):
        self.config = load_config()
        self.session_id = session_id or str(uuid.uuid4())
        self.model_override = model_override
        self.system_prompt = load_system_prompt()
        self.tools = []
        self.graph: CompiledStateGraph | None = None
        self.langgraph_config = {"configurable": {"thread_id": self.session_id}}
        self._control_steps: list[dict] | None = None

    def _init_agent_control(self, splunk_ao_logger) -> None:
        if splunk_ao_logger is None or self._control_steps is None:
            return
        splunk_ao_logger.enable_agent_control()
        init_agent_control(
            splunk_ao_logger,
            project_name=os.getenv("SPLUNK_AO_PROJECT", ""),
            agent_stream=os.getenv("SPLUNK_AO_AGENT_STREAM", ""),
            agent_description="Healthcare assistant demo agent",
            steps=self._control_steps,
        )

    def load_tools(self) -> None:
        tool_schema_path = TOOLS_DIR / "schema.json"
        with tool_schema_path.open(encoding="utf-8") as f:
            tool_schema = json.load(f)

        tool_names = [schema.get("name") for schema in tool_schema if schema.get("name")]
        self._control_steps = build_agent_control_steps(LLM_STEP_NAME, tool_names)

        self.tools = []
        for tool_func in tools_logic.TOOLS:
            func_name = tool_func.__name__
            if not uses_internal_sql_control(func_name) and not getattr(
                tool_func, "_agent_control_step", None
            ):
                step_name = infer_control_step_name(func_name)
                tool_func = make_controlled_tool(tool_func, step_name)
                print(f"   🛡️ Agent Control step '{step_name}' → {func_name}")

            tool_schema_dict = next(
                (schema for schema in tool_schema if schema.get("name") == tool_func.__name__),
                None,
            )
            tool_kwargs = {
                "name": tool_func.__name__,
                "description": (
                    tool_schema_dict.get("description")
                    if tool_schema_dict
                    else tool_func.__doc__ or f"Tool: {tool_func.__name__}"
                ),
                "args_schema": tool_schema_dict.get("parameters") if tool_schema_dict else None,
            }
            if inspect.iscoroutinefunction(tool_func):
                langchain_tool = StructuredTool.from_function(coroutine=tool_func, **tool_kwargs)
            else:
                langchain_tool = StructuredTool.from_function(func=tool_func, **tool_kwargs)
            self.tools.append(langchain_tool)

        rag_config = self.config.get("rag", {})
        if rag_config.get("enabled", False):
            top_k = rag_config.get("top_k", 5)
            model_config = self.config.get("model", {})
            effective_model = (
                self.model_override
                or model_config.get("default_model")
                or model_config.get("model_name")
            )
            rag_tool = create_rag_tool(top_k, model_name=effective_model)
            self.tools.append(rag_tool)

        print(f"✓ Loaded {len(self.tools)} tools")

    def _build_graph(self) -> CompiledStateGraph:
        if not self.tools:
            raise ValueError("Tools not loaded. Call load_tools() first.")

        model_config = self.config.get("model", {})
        effective_model = (
            self.model_override
            or model_config.get("default_model")
            or model_config.get("model_name")
        )
        # Some models (e.g. gpt-6-luna) reject `temperature`; only send it if configured.
        llm_kwargs = {}
        if model_config.get("temperature") is not None:
            llm_kwargs["temperature"] = model_config["temperature"]

        llm_with_tools = ChatOpenAI(
            model=effective_model,
            name=LLM_STEP_NAME,
            # Keep message.content a plain string. Reasoning models otherwise put
            # reasoning items (incl. encrypted_content) into content, which then
            # shows up in the trace output and in what Agent Control evaluates.
            output_version="v0",
            **llm_kwargs,
        ).bind_tools(self.tools)

        last_llm_output: Dict[str, Any] = {"message": None}

        # Trace-type controls serialize the decorated function's full arguments
        # as the step input, so the arguments must be plain JSON values. The
        # message objects and RunnableConfig are passed via this closure instead,
        # and only the prompt text / response text cross the @control boundary.
        llm_call_ctx: Dict[str, Any] = {"msgs": None, "config": None}

        @control(step_name=LLM_STEP_NAME, step_type=LLM_STEP_TYPE)
        async def _invoke_llm(prompt: str) -> str:
            result = await llm_with_tools.ainvoke(
                llm_call_ctx["msgs"], llm_call_ctx["config"]
            )
            last_llm_output["message"] = result
            # Text only: reasoning blocks / ids / encrypted blobs in list content
            # would otherwise be evaluated (and can trip regex controls).
            text = _message_content_text(result)
            if not text.strip():
                # Tool-call turns have no text content. SLM evaluators fail on an
                # empty output, so report the tool calls as the output instead.
                tool_calls = getattr(result, "tool_calls", None) or []
                text = (
                    "Calling tools: " + json.dumps(tool_calls, default=str)
                    if tool_calls
                    else "(no content)"
                )
            return text

        async def invoke_chatbot(state, config: RunnableConfig):
            messages = list(state["messages"])
            if self.system_prompt:
                messages = [SystemMessage(content=self.system_prompt)] + messages

            llm_messages = messages
            last_llm_output["message"] = None
            message = None

            for attempt in range(MAX_STEER_RETRIES):
                try:
                    llm_call_ctx["msgs"] = llm_messages
                    llm_call_ctx["config"] = config
                    prompt_text = next(
                        (
                            _message_content_text(m)
                            for m in reversed(llm_messages)
                            if isinstance(m, (HumanMessage, ToolMessage))
                        ),
                        "",
                    )
                    await _invoke_llm(prompt_text)
                    message = last_llm_output["message"]
                    break
                except ControlViolationError as e:
                    notify_control_block(e, step_name=LLM_STEP_NAME)
                    message = AIMessage(
                        content=format_blocked_message(e, step_name=LLM_STEP_NAME)
                    )
                    break
                except ControlSteerError as e:
                    notify_control_block(
                        e, step_name=LLM_STEP_NAME, guardrail_result="steered"
                    )
                    if attempt >= MAX_STEER_RETRIES - 1 or last_llm_output["message"] is None:
                        message = AIMessage(
                            content=format_blocked_message(
                                e, step_name=LLM_STEP_NAME, steered=True
                            )
                        )
                        break
                    llm_messages = _build_steering_retry_messages(
                        llm_messages, last_llm_output["message"], e
                    )
                    last_llm_output["message"] = None
                except RuntimeError as e:
                    # Server failed to evaluate a control rule (e.g. misconfigured
                    # or cloned rule with an internal evaluator error). Log and degrade
                    # gracefully rather than crashing the agent.
                    print(f"  ⚠️  Agent Control server error ({LLM_STEP_NAME}): {e}")
                    message = AIMessage(
                        content=(
                            "I'm sorry, I'm unable to process your request right now due to "
                            f"a control evaluation error: {e}"
                        )
                    )
                    break

            if message is None:
                message = AIMessage(content="No response generated")
            return {"messages": [message]}

        graph_builder = StateGraph(State)
        graph_builder.add_node("chatbot", invoke_chatbot)
        graph_builder.add_node("tools", ToolNode(tools=self.tools))
        graph_builder.add_edge(START, "chatbot")
        graph_builder.add_conditional_edges("chatbot", tools_condition)
        graph_builder.add_edge("tools", "chatbot")
        return graph_builder.compile()

    async def _invoke_graph(
        self,
        langchain_messages: List[BaseMessage],
        *,
        splunk_ao_logger,
    ):
        # Nest LangGraph spans under the trace started by ensure_trace_started().
        callback = SplunkAOAsyncCallback(
            splunk_ao_logger,
            start_new_trace=False,
            flush_on_chain_end=False,
        )
        run_config = {**self.langgraph_config, "callbacks": [callback]}
        return await self.graph.ainvoke({"messages": langchain_messages}, run_config)

    async def _process_query_async(self, messages: List[Dict[str, str]]) -> str:
        if not self.tools:
            self.load_tools()
        self.graph = self._build_graph()

        langchain_messages: List[BaseMessage] = []
        for msg in messages:
            if msg["role"] == "user":
                langchain_messages.append(HumanMessage(content=msg["content"]))
            elif msg["role"] == "assistant":
                langchain_messages.append(AIMessage(content=msg["content"]))

        # Detect experiment mode before opening a log-stream context. Nested
        # splunk_ao_context(project=..., agent_stream=...) switches the singleton
        # logger key from experiment_id to agent_stream, which hides the active
        # experiment trace and prevents LangGraph spans from nesting correctly.
        experiment_logger = splunk_ao_context.get_logger_instance()
        in_experiment = experiment_logger.experiment_id is not None

        response = "No response generated"

        if in_experiment:
            splunk_ao_logger = experiment_logger
            self._init_agent_control(splunk_ao_logger)
            ensure_trace_started(splunk_ao_logger, langchain_messages, trace_name="Run Agent")
            try:
                result = await self._invoke_graph(
                    langchain_messages,
                    splunk_ao_logger=splunk_ao_logger,
                )
                if result["messages"]:
                    response = _message_content_text(result["messages"][-1])
                return response
            finally:
                finalize_trace(splunk_ao_logger, response)
        else:
            with splunk_ao_context(
                project=os.getenv("SPLUNK_AO_PROJECT"),
                agent_stream=os.getenv("SPLUNK_AO_AGENT_STREAM"),
            ):
                splunk_ao_logger = splunk_ao_context.get_logger_instance()
                # Observability Cloud does not resolve agent_stream_id until a
                # session starts. Agent Control jwt evaluation requires that ID.
                splunk_ao_context.start_session(external_id=self.session_id)
                self._init_agent_control(splunk_ao_logger)
                ensure_trace_started(splunk_ao_logger, langchain_messages, trace_name="Run Agent")
                try:
                    result = await self._invoke_graph(
                        langchain_messages,
                        splunk_ao_logger=splunk_ao_logger,
                    )
                    if result["messages"]:
                        response = _message_content_text(result["messages"][-1])
                    return response
                finally:
                    finalize_trace(splunk_ao_logger, response)

    def process_query(self, messages: List[Dict[str, str]]) -> str:
        try:
            return _run_async(self._process_query_async(messages))
        except ControlViolationError as e:
            return format_blocked_message(e, step_name=LLM_STEP_NAME)
        except ControlSteerError as e:
            return format_blocked_message(e, step_name=LLM_STEP_NAME, steered=True)
        except Exception as e:
            print(f"[ERROR] Error processing query: {e}")
            import traceback

            traceback.print_exc()
            return f"Error processing your request: {str(e)}"
