---
title: 3. APM と Agent Observability の違い
weight: 3
---

アシスタントは **chatbot**、**agent**、**mcp** を使いました。1つのチャットがおかしなおすすめを返していても、マップ上ではこれらのサービスが健全に見えることがあります。同じプラットフォームでも、答える問いが異なります。

{{% exercise title="同じリクエストを2つのビューで見る" %}}

Agent Observabilityで11歳向けの会話を開いたままにします。別のタブで **APM** → **Explore** を開き、このワークショップの環境でフィルタリングします。

**chatbot**、**agent**、**mcp** という名前のサービスを探します。赤い円である必要はありません。健全なアシスタントも、トラフィックとして表示されます。Optical Tubeの回答は成功した `/prompt` であり、エラー率には現れません。

{{< quiz question="11歳向けの回答がおかしいことはすでにわかっています。その理由を確認するにはどこを見ますか？" >}}
{{< quiz-option correct=true >}}Agent Observability — そのチャットのプロンプト、ツール、回答。{{< /quiz-option >}}
{{< quiz-option >}}APMのサービスマップ — chatbot、agent、mcpがダウンしていないかを確認する。{{< /quiz-option >}}
{{< quiz-option >}}どちらでもよい。同じものが表示される。{{< /quiz-option >}}
{{< quiz-feedback >}}
APMは、サービスが遅いか失敗しているかを教えてくれます。Agent Observabilityは、チャットで何が起きたかを教えてくれます。11歳向けのチケットに必要なのは後者のビューです。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

| 問い | 使うもの |
| --- | --- |
| chatbot / agent / mcp がダウンしている、または遅いか？ | **APM**（サービスマップ、`/prompt` のエラー、レイテンシー） |
| ユーザーは何を尋ね、どのツールが実行され、モデルは何を返したか？ | **Agent Observability** |
| 買い物客は商品ページの Ask AI を使ったか？ | **DXA** / RUM（後のモジュール） |

## 学んだこと

* サポートに届いた11歳向けのチケットは、サービスのダウンではなく**おかしなおすすめ**です。
* アシスタントはchatbot → agent → `get_telescope_for_age` の順に動きます。年齢11はOptical Tube Assemblyに行き着きます。
* Agent Observabilityは会話のビューです: プロンプト、LLM、ツール、トークン、回答（有効になっている場合は品質スコアも）。
* APMは引き続きサービスのビューです。両方を使います。

ランタイムのガードレールやカスタム評価器は、より長い **Agent Observability** ワークショップで扱います。これで、実際のAstronomy Shopのチャットをどこで確認すればよいかがわかりました。

{{< pager prev="/en/splunk4rookies/observability-cloud-2027/modules/" prevLabel="レッスン一覧に戻る" >}}
