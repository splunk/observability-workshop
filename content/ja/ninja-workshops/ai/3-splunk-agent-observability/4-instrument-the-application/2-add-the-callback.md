---
title: Splunk Agent Observability Callbackの接続
linkTitle: 2. Splunk Agent Observability Callbackの接続
weight: 2
time: 3 minutes
---

エージェントはLangGraphワークフローを非同期で実行するため、Splunk Agent Observabilityの **async** callbackハンドラーを接続します。callbackはグラフレベルで渡されるため、すべてのノードに自動的に伝播し、ツールごとの計装は不要です。

{{< exercise title="エージェントにcallbackを追加する" >}}

{{< step title="importの追加" >}}

トレースの収集に必要な以下のimportは、`~/workshop/healthcare-assistant/2-app-with-instrumentation/agent.py` ファイルにすでに追加してあります。

```python
import os
from splunk_ao import splunk_ao_context
from splunk_ao.handlers.langchain import SplunkAOAsyncCallback
```

{{< /step >}}

{{< step title="グラフの呼び出しをSplunk AOコンテキストでラップする" >}}

`~/workshop/healthcare-assistant/2-app-with-instrumentation/agent.py` ファイルの `_process_query_async` 関数は更新済みです。`splunk_ao_context` を開き、エージェントの `session_id` をキーとしてセッションを開始し、新しい `SplunkAOAsyncCallback` をrun configに接続します。

```python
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

        with splunk_ao_context(
            project=os.getenv("SPLUNK_AO_PROJECT"),
            agent_stream=os.getenv("SPLUNK_AO_AGENT_STREAM"),
        ):
            splunk_ao_context.start_session(external_id=self.session_id)

            # One callback per request keeps each user turn in its own trace.
            callback = SplunkAOAsyncCallback()
            run_config = {**self.langgraph_config, "callbacks": [callback]}

            result = await self.graph.ainvoke(
                {"messages": langchain_messages},
                run_config,
            )
        if result["messages"]:
            return result["messages"][-1].content
        return "No response generated"
```

{{< /step >}}

{{< /exercise >}}

{{% notice title="なぜリクエストごとに1つのcallbackなのか？" style="info" %}}

`_process_query_async` の呼び出しごとに1つの `SplunkAOAsyncCallback` を作成することで、各ユーザーターンが独自のトレースに保持されます。LangGraphのrun configに接続されているため、すべてのノードのLLMおよびツール呼び出しが同じトレース配下のネストされたスパンになり、切断されたスパンの山ではなく、ターンのエンドツーエンドビューが得られます。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

このアプリが `SplunkAOCallback` ではなく `SplunkAOAsyncCallback` を使用するのはなぜですか？

{{< details summary="ここをクリックして回答を表示" >}}
エージェントがグラフを **非同期で** ストリーム/呼び出し（`self.graph.ainvoke(...)`）するためです。非同期callbackは非同期実行に対応します。`invoke(...)` を呼び出す同期アプリケーションの場合は、代わりに `SplunkAOCallback` を使用します。
{{< /details >}}
