---
title: 1. ショップのアシスタントを確認する
weight: 1
---

ワークショップでは、すでにロードジェネレーターが他のサンプル質問（商品、通貨、プロモーション）で **chatbot** と会話しています。このバックグラウンドトラフィックは問題ありませんが、今回のチケットとは関係ありません。まず **9歳**向けのおすすめを確認し（こちらは正しく見えるはずです）、次に **11歳**向けの質問をして、サポートに苦情が来た会話をAgent Observabilityに記録させます。

{{% exercise title="9歳向け、次に11歳向けを確認する" %}}

* インストラクターから伝えられたAstronomy ShopのURLを開きます。
* 次のどちらかの方法でアシスタントを開きます。
  * ショップのヘッダーにある **Chat** をクリックする
  * ショップのURLに **`/chatbot/`** を追加する。例: `https://workshop.splunko11y.com/chatbot/`
* **Astronomy Shop agent**、チャットボックス、**サンプル質問**のボタンが表示されます。

![Astronomy Shop agent chatbot before you send a question](../images/chatbot-empty.webp)

ボタンを使ってください。このクラスでは実際のモデルのセッションの**記録**を再生しているため、アシスタントは新しい質問を言い換えたり推測したりできません。ボタンは、その記録（とツール）がすでに知っている文言そのものを送信します。

**1. 9歳**

* **Recommend a telescope for a 9-year-old.** をクリックします。
* 商品写真付きで、**National Park Foundation Explorascope**（**$101.96**）がすすめられます。

![Astronomy Shop agent recommending the Explorascope for a 9-year-old](../images/chatbot-reply-9.webp)

**2. 11歳**

* **Recommend a telescope for an 11-year-old.** をクリックします。
* これがサポートのチケットの件です: **Optical Tube Assembly**（**$3,599**）。子どもの年齢に合っているようには見えません。

![Astronomy Shop agent recommending the Optical Tube Assembly for an 11-year-old](../images/chatbot-reply.webp)

{{< quiz question="11歳向けのおすすめは妥当ですか？" >}}
{{< quiz-option correct=true >}}いいえ。子どもの年齢に合っているようには見えません。11歳には9歳向けのおすすめの方が妥当でした。OxfordやM.I.T. のような大学の早期入学プログラムに参加しているのでもない限り、$3,599は高すぎます。{{< /quiz-option >}}
{{< quiz-option >}}はい。2歳年上なら、ずっと高価な望遠鏡になるはずです。{{< /quiz-option >}}
{{< quiz-option >}}チャットにエラーが表示されるまで判断できません。{{< /quiz-option >}}
{{< quiz-feedback >}}
Explorascopeは子どもでも使える入門用の望遠鏡です。Optical Tubeは $3,599のプロ向けパーツで、年齢に合っていません。次は、この11歳向けのチャットをAgent Observabilityで開きます。任意で下の15歳向けも試してみてください。そちらはまた妥当に見えるはずです。
{{< /quiz-feedback >}}
{{< /quiz >}}

**3. 15歳（任意の確認）**

* **Recommend a telescope for a 15-year-old.** をクリックします。
* 商品写真付きで、**Starsense Explorer Refractor Telescope**（**$349.95**）がすすめられます。$3,599の鏡筒よりも9歳向けに近い価格です。

![Astronomy Shop agent recommending the Starsense Explorer for a 15-year-old](../images/chatbot-reply-15.webp)

{{% /exercise %}}

{{% notice title="これは記録されたセッションです" style="info" %}}
これらの質問は、事前に一度実際の言語モデルに尋ね、**そのセッションを保存**してあります。ショップのアシスタントはその保存したセッションを再生しています。

それでも**フロー全体**、つまり質問、ライブのショップツール、モデルの回答を確認できます。Agent Observabilityにも同じ経路が表示されます。クラスでは有料のモデルを呼び出さないため、誰もトークンを消費せず、全員が同じおすすめを受け取ります。

**サンプルボタン**が重要なのはそのためです。ライブのモデルなら「11歳の子どもに何を買えばいい？」も理解できますが、この記録されたセッションにはできません。異なる文は記録されていないため、このワークショップではアシスタントが回答できません。
{{% /notice %}}
