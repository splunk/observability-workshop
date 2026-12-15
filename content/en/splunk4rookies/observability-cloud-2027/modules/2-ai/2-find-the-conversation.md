---
title: 2. Find the conversation
weight: 2
---

Agent Observability groups chats by **project** and **agent stream**. In this workshop:

* **Project** = your Splunk Show / shop instance (the same value as `deployment.environment`).
* **Stream** = **Astronomy-Shop** on every demo.

Your instructor will confirm the project name if the left nav is busy.

{{% exercise title="Open the 11-year-old conversation" %}}

1. In Splunk Observability Cloud, open the left-hand menu → **Agent Observability** → **All projects**.
2. Select the project that matches **your workshop instance (1)**.
3. Select the agent stream **Astronomy-Shop (2)**.

4. You should see a list of recent conversations (yours plus loadgen). **Click the line** whose prompt is **Recommend a telescope for an 11-year-old. (3)** That opens a **new page** for this **request**. You or other attendees may also have asked for 9- and 15-year-olds earlier; those are different chats — do not open those.
![workshop  and agent streams selected](../images/workshop-agent-stream.webp)

{{% notice title="No traces yet?" style="note" %}}
Wait a minute and refresh. Loadgen asks the chatbot on a cycle; your own `/chatbot/` question should appear shortly after you sent it. If the list is empty, tell the instructor — SAO export on `agent` / `chatbot` / `mcp` may not be enabled in this instance.
{{% /notice %}}

5. You land on the **Messages** page. It is one chat, split into three columns:

   * **Left** — the steps, in order: **session**, pane containing the **astronomy_shop_agent_workflow** that consist of a  **POST**, a few tool-list calls, then **ChatLLM.chat** (the model), then **execute_tool get_telescope…**
   * **Middle** —  The **System, Input, Tools** and **Output Segment** showing data from the slelcted **Chat.LLM.chat** activities
   * **Right** — extra numbers: **Context Adherence**, cost, latency, token counts. You can ignore those for now.

![Messages](../images/screen-1.webp)

6. Select the tool span and read the result. The tool is what named that product. Select the LLM span and confirm you can read **input**, **output**, **token counts**, and **latency**. That is the “why did it say that?” view.
7. If the conversation shows **Context Adherence** (or similar quality scores), open the rationale. A **false** / fail on this chat is expected: the judge treats the optical tube as the wrong product for an 11-year-old. If scores are blank, you still have the prompt, tool, and answer — enough for support.

{{< quiz question="In this conversation, what named the Optical Tube Assembly?" >}}
{{< quiz-option correct=true >}}The get_telescope_for_age tool, for age 11.{{< /quiz-option >}}
{{< quiz-option >}}The assistant guessed a product without calling a tool.{{< /quiz-option >}}
{{< quiz-option >}}You cannot see that in Agent Observability.{{< /quiz-option >}}
{{< quiz-feedback >}}
The tool result for age 11 is the Optical Tube. The assistant passed that product through. Agent Observability is where you read that; APM would only show that the call succeeded.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

If the tool span is missing but the LLM span is there, you still have the prompt and the answer — enough to tell support what the assistant returned. MCP transport spans are a deeper instrumentation topic; you do not need them for this exercise.
