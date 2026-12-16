---
title: 2. 会話を見つける
weight: 2
---

Agent Observabilityは、チャットを**プロジェクト**と**エージェントストリーム**でグループ化します。このワークショップでは次のとおりです。

* **プロジェクト** = 自分のSplunk Show / ショップのインスタンス（`deployment.environment` と同じ値）
* **ストリーム** = どのデモでも **Astronomy-Shop**

左側のナビゲーションに項目が多い場合、プロジェクト名はインストラクターが案内します。

{{% exercise title="11歳向けの会話を開く" %}}

1. Splunk Observability Cloudで、左側のメニュー → **Agent Observability** → **All projects** を開きます。
2. **自分のワークショップインスタンス (1)** に一致するプロジェクトを選択します。
3. エージェントストリーム **Astronomy-Shop (2)** を選択します。

4. 最近の会話（自分のものとloadgenのもの）の一覧が表示されます。プロンプトが **Recommend a telescope for an 11-year-old. (3)** の**行をクリック**します。この**リクエスト**の**新しいページ**が開きます。自分や他の参加者が先に9歳向けや15歳向けを尋ねている場合もありますが、それらは別のチャットなので開かないでください。
![workshop  and agent streams selected](../images/workshop-agent-stream.webp)

{{% notice title="トレースがまだ表示されない場合" style="note" %}}
1分ほど待ってから更新してください。Loadgenは一定の周期でchatbotに質問しています。自分の `/chatbot/` での質問は、送信してまもなく表示されるはずです。一覧が空の場合はインストラクターに伝えてください。このインスタンスでは `agent` / `chatbot` / `mcp` のSAOエクスポートが有効になっていない可能性があります。
{{% /notice %}}

5. **Messages** ページが表示されます。1つのチャットが3つの列に分かれています。

   * **左** — ステップが順番に並んでいます: **session**、**astronomy_shop_agent_workflow** を含むペインがあり、その中は **POST**、いくつかのツール一覧の呼び出し、**ChatLLM.chat**（モデル）、**execute_tool get_telescope…** で構成されています
   * **中央** — 選択した **Chat.LLM.chat** のアクティビティのデータを示す **System**、**Input**、**Tools**、**Output Segment**
   * **右** — 追加の数値: **Context Adherence**、コスト、レイテンシー、トークン数。今は無視してかまいません。

![Messages](../images/screen-1.webp)

6. ツールのスパンを選択して結果を読みます。その商品名を出したのはツールです。LLMのスパンを選択し、**input**、**output**、**token counts**、**latency** を読めることを確認します。これが「なぜそう言ったのか？」を確認するビューです。
7. 会話に **Context Adherence**（または同様の品質スコア）が表示されている場合は、その根拠を開きます。このチャットで **false** / failになるのは想定どおりです。ジャッジはOptical Tubeを11歳向けとしては誤った商品と判断します。スコアが空欄でも、プロンプト、ツール、回答があればサポートには十分です。

{{< quiz question="この会話で、Optical Tube Assemblyを挙げたのは何ですか？" >}}
{{< quiz-option correct=true >}}年齢11に対するget_telescope_for_ageツール。{{< /quiz-option >}}
{{< quiz-option >}}アシスタントがツールを呼び出さずに商品を推測した。{{< /quiz-option >}}
{{< quiz-option >}}Agent Observabilityではそれを確認できない。{{< /quiz-option >}}
{{< quiz-feedback >}}
年齢11に対するツールの結果がOptical Tubeです。アシスタントはその商品をそのまま伝えました。それを読み取れるのがAgent Observabilityです。APMでは、呼び出しが成功したことしかわかりません。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

ツールのスパンがなくてもLLMのスパンがあれば、プロンプトと回答は確認できます。アシスタントが何を返したかをサポートに伝えるにはそれで十分です。MCPのトランスポートスパンはより踏み込んだ計装のトピックであり、この演習では必要ありません。
