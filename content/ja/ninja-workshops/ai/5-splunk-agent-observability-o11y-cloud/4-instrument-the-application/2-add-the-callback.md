---
title: Splunk Agent Observabilityのコールバックのアタッチ
linkTitle: 2. Splunk Agent Observabilityのコールバックのアタッチ
weight: 2
time: 3 minutes
---

エージェントはLangGraphのワークフローを非同期で実行するため、Splunk Agent Observabilityの **async** コールバックハンドラーをアタッチします。コールバックはグラフレベルで渡されるため、すべてのノードに自動的に伝播し、ツールごとの計装は必要ありません。

{{< exercise title="エージェントにコールバックを追加する" >}}

{{< step title="importを追加する" >}}

トレースの収集に必要な以下のimportは、`~/workshop/healthcare-assistant/2-app-with-instrumentation/agent.py` ファイルにすでに追加してあります。

```python
import os
from splunk_ao import splunk_ao_context
from splunk_ao.handlers.langchain import SplunkAOAsyncCallback
```

{{< /step >}}

{{< step title="グラフの呼び出しをSplunk AOコンテキストでラップする" >}}

`~/workshop/healthcare-assistant/2-app-with-instrumentation/agent.py` ファイルの `_process_query_async` 関数は、`splunk_ao_context` を開き、エージェントの `session_id` をキーとするセッションを開始して、新しい `SplunkAOAsyncCallback` をrun configにアタッチするように更新してあります。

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

{{% notice title="なぜリクエストごとに1つのコールバックなのか？" style="info" %}}

`_process_query_async` の呼び出しごとに `SplunkAOAsyncCallback` を1つ作成することで、各ユーザーターンがそれぞれ独立したトレースになります。コールバックはLangGraphのrun configにアタッチされているため、すべてのノードのLLM呼び出しとツール呼び出しが同じトレース配下のネストされたスパンになります。その結果、ばらばらのスパンの山ではなく、ターン全体をエンドツーエンドで確認できます。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

このアプリが `SplunkAOCallback` ではなく `SplunkAOAsyncCallback` を使用するのはなぜですか？

{{< details summary="ここをクリックして回答を表示" >}}
エージェントがグラフを **非同期で** ストリーム/呼び出し（`self.graph.ainvoke(...)`）するためです。非同期のコールバックは非同期の実行に対応します。`invoke(...)` を呼び出す同期アプリであれば、代わりに `SplunkAOCallback` を使用します。
{{< /details >}}
