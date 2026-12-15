---
title: トレースを確認する
linkTitle: 1. トレースを確認する
weight: 1
time: 5 minutes
---

Splunk Agent Observabilityを開き、先ほど生成したトラフィックから実際のトレースを確認します。

{{< exercise title="エージェントの動作を調査する" >}}

{{< step title="プロジェクト名とインスタンスIDを確認する" >}}

EC2インスタンスに接続したターミナルで、次のコマンドを実行します。

```bash
echo $SPLUNK_AO_PROJECT
echo $INSTANCE
```

結果をメモしておきます。`splunk-sao-workshop` や `shw-51ea` のような値になります。これが以降で使うプロジェクト名とエージェントストリーム名です。

{{< /step >}}

{{< step title="プロジェクトとエージェントストリームを開く" >}}

**1.** ブラウザでSplunk Observability Cloud（`https://app.us1.signalfx.com/`）にアクセスします。**`Observability Workshop AMER`** 組織が選択されていることを確認します。

**2.** 左側のメニューで `Agent Observability` -> `All projects` に移動します。

**3.** 先ほど確認したプロジェクト名（例: `splunk-sao-workshop`）に一致するプロジェクトを選択します。

**4.** 先ほど確認したインスタンスID（例: `shw-9787`）に一致するエージェントストリームを選択します。

![Project and agent stream selection](../../images/sao-project.webp?width=750px)

{{< /step >}}

{{< step title="トレースリストを確認する" >}}

最近のトレースのリストを確認します。送信したメッセージごとに1つのトレースがあります。入力トークン数、出力トークン数、スパン数など、一目で確認できる主要なシグナルに注目してください。

![Trace list](../../images/galileo-traces.webp?width=750px)

{{< /step >}}

{{< step title="トレースを開いてスパンツリーを確認する" >}}

Lisinoprilの用量に関する質問のトレースを開きます。チャットボットノードの **LLMスパン** と、`search_medicine_qa`（検索）の **ツールスパン** がネストされた単一のトレースが表示されます。ツリーを展開して、エージェントがたどった経路を最初から最後まで追跡します。

![Trace detail with nested spans](../../images/galileo-trace-view.webp?width=750px)

{{< /step >}}

{{< step title="スパンを検査する" >}}

**Healthcare Assistant `gpt-6-luna`** スパンを選択し、**システムメッセージとユーザーメッセージ**、**Output**、**Token Counts**、**Latency**、**Agent Cost** がキャプチャされていることを確認します。エージェントが *なぜ* そのように回答したのかを説明できるのは、この詳細情報があるからです。

![Span detail](../../images/galileo-llm-span.webp?width=750px)

{{< /step >}}

{{< step title="Trace Graphを表示する" >}}

次に、**`Trace graph`** タブをクリックします。このタブでは、この特定のインタラクションがシステム全体でどのように実行されたかを、ステップごとに視覚的に確認できます。

![Trace Graph](../../images/galileo-trace-graph.webp?width=750px)

{{< /step >}}

{{< /exercise >}}
