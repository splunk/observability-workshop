---
title: トレースの確認
linkTitle: 1. トレースの確認
weight: 1
time: 5 minutes
---

Splunk Agent Observabilityを開き、先ほど生成したトラフィックから実際のトレースを確認します。

{{< exercise title="エージェントの動作を調査する" >}}

{{< step title="プロジェクト名とインスタンスIDを確認する" >}}

EC2インスタンスに接続したターミナルで、以下のコマンドを実行します。

```bash
echo $SPLUNK_AO_PROJECT
echo $INSTANCE
```

結果をメモしておきます。`workshop-user-c15fd95e1238-project` や `shw-51ea` のような値になります。これが、以下で使用するプロジェクトとエージェントストリームの名前です。

{{< /step >}}

{{< step title="プロジェクトとエージェントストリームを開く" >}}

**1.** ブラウザで `https://console.multitenant.sao.splunkcloud.com` のSplunk Agent Observabilityコンソールにアクセスし、 **`workshop`** orgを選択します

**2.** 先ほど確認したプロジェクト名（例: `workshop-user-c15fd95e1238-project`）と一致するプロジェクトを選択します。

**3.** 先ほど確認したインスタンスID（例: `shw-51ea`）と一致するエージェントストリームを選択します。

![Project and agent stream selection](../../images/galileo-project.webp?width=750px)

{{< /step >}}

{{< step title="トレースリストを確認する" >}}

最近のトレースのリストを確認します。送信したメッセージごとに1つのトレースがあります。入力トークン数、出力トークン数、スパン数など、一目で確認できる主要なシグナルに注目してください。

![Trace list](../../images/galileo-traces.webp?width=750px)

{{< /step >}}

{{< step title="トレースを開いてスパンツリーを確認する" >}}

Lisinoprilの用量に関する質問のトレースを開きます。チャットボットノードのネストされた **LLMスパン** と、`search_medicine_qa`（検索）の **ツールスパン** を含む単一のトレースが表示されます。ツリーを展開して、エージェントのパスをエンドツーエンドで追跡します。

![Trace detail with nested spans](../../images/galileo-trace-view.webp?width=750px)

{{< /step >}}

{{< step title="スパンを検査する" >}}

**Healthcare Assistant `gpt-6-luna`** スパンを選択し、 **システムメッセージとユーザーメッセージ** 、 **Output** 、 **Token Counts** 、 **Latency** 、 **Agent Cost** がキャプチャされていることを確認します。これは、エージェントが *なぜ* そのように回答したかを説明するための詳細情報です。

![Span detail](../../images/galileo-llm-span.webp?width=750px)

{{< /step >}}

{{< step title="Trace Graphを表示する" >}}

次に、 **`Trace graph`** タブをクリックします。このタブは、この特定のインタラクションがシステム全体でどのようにステップごとに実行されたかを視覚的に表示します。

![Trace Graph](../../images/galileo-trace-graph.webp?width=750px)

{{< /step >}}

{{< /exercise >}}
