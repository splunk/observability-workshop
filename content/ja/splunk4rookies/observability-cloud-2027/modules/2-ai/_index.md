---
title: "Agent Observability: $3,599 の子ども向け望遠鏡"
weight: 2
hidden: true
layout: chapter
time: 15 minutes
authors: ["Pieter Hagen"]
description: 11歳の子ども向けの望遠鏡について、顧客がおかしなおすすめを受けたとサポートから連絡がありました。同じ質問をしてから、Splunk Agent Observability でプロンプト、ツール呼び出し、回答を確認します。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/2-ai/
params:
  images:
    - images/ai.webp
---

{{< presenter >}}
このモジュールを始める前に、以下を行います。

* ショップの **`/Feature`** ページで、**支払いエラーをオフにします**。**paymentFailure** を **0%**（無効）に設定します。他の障害デモ（**paymentUnreachable**、**promoDiscountBug** など）も無効にします。**aiRunawayAgent** はオフのままにします。入門モジュールで設定した50% のチェックアウトフラグによるAPMマップの赤い表示が消えるまで、数分待ちます。**paymentFailure = 50%** に戻すのは、このモジュールを終えて入門・DEM・ログの各モジュールに移るときだけです。
* **Agent Observability → All projects** に、ワークショップインスタンス（`deployment.environment` / Splunk Showインスタンス）の名前が付いたプロジェクトが表示されることを確認します。ストリーム **Astronomy-Shop** を開きます。Loadgenはすでにチャットしているので、受講者が始める時点で `/prompt` のレートが緑である必要はありません。
* 組織のアクセストークンには **`agent_observability_user`** が必要です。**Context Adherence** のスコアを表示したい場合は、カスタムLLMインテグレーション **`lite-llm-integration`** をそのトークンと（Viewerとして）共有します。SLMのジャッジが11歳向けのOptical Tubeを誤った商品として判定することがありますが、これは意図したバグであり、プラットフォームの障害ではありません。
* 受講者は、ショップのヘッダーにある **Chat** リンクまたは `{shop}/chatbot/` からアシスタントを開きます。演習の順序は **9歳**（Explorascope）→ **11歳**（Optical Tube、チケットの件）→ クイズの後に任意で **15歳**（Starsense）です。サンプルボタンの文字列そのものだけを使います。再生専用のVCRのため、それ以外の言い回しにはカセットの行がなく、`/prompt` が500を返します。これを「台本どおりの偽AI」と呼ばないでください。これは**実際のモデルのセッションを記録したもの**であり、トークンを消費せずにプロンプト → ツール → 回答をクラス全員が見られるように再生しています。商品ページの **Ask AI** チップはDXAのものであり、このモジュールの対象ではありません。
* このモジュールのチャットボットのスクリーンショットは `https://workshop.splunko11y.com/chatbot/` のものです。**`images/apm-assistant-services.webp`** は、**chatbot**、**agent**、**mcp** が表示されるきれいなAPMマップ（paymentFailureオフ）に差し替えてください。Agent ObservabilityのUIのスクリーンショットは、**Observability Workshop** 組織（プロジェクト **workshop**、ストリーム **Astronomy-Shop**）にログインしたセッションでまだ撮る必要があります。ninjaのhealthcare-assistantの画像は再利用しないでください。
{{< /presenter >}}

{{< persona role="ショップのサポートエンジニア" >}}
{{< persona-situation >}}ある買い物客がAstronomy Shopのアシスタントに11歳の子ども向けの望遠鏡を尋ねたところ、おかしなおすすめが返ってきたとカスタマーサポートから連絡がありました。アシスタントが実際に何をしたのかを確認する必要があります。{{< /persona-situation >}}
{{< persona-goal >}}同じ11歳向けの質問をしてから、その会話をAgent Observabilityで開き、プロンプト、ツール、回答を確認します。{{< /persona-goal >}}
{{< /persona >}}

Astronomy Shopには**チャットアシスタント**があります。顧客が質問を入力すると、**chatbot** がそれを **agent** に送り、agentは**ショップのツール**を呼び出せます。このクラスでは、モデルの返答は一度だけキャプチャした**実際のセッションの記録**です。ライブで見るのと同じプロンプト、ツール呼び出し、回答を、トークンを消費せずに確認できます。

{{< webex chat="Pieter Hagen" date="Today • 02/01/2027" seenby="RC" >}}
{{< webex-msg from="PH" name="Pieter Hagen" time="10:12" color="#571bc0" >}}
ショップのアシスタントが11歳の子に間違った望遠鏡をすすめたってサポートから連絡があったんだけど、同じ質問をしてみて、Agent Observabilityで実際に何を呼び出したのか見てもらえる？
{{< /webex-msg >}}

{{< webex-msg me=true time="10:12" >}}
了解です。/chatbot/ で再現してから、ストリームを開きます。👍
{{< /webex-msg >}}
{{< /webex >}}

**APM** では、これらのサービスは引き続きマップ上の円として表示されます。**Splunk Agent Observability** では会話、つまりユーザーのプロンプト、モデル、ツール、トークン、回答が表示されます。

![service map with chatbot, agent, and mcp](images/apm-process-flow.webp)

## このモジュールで行うこと

約 **15分** で、次のことを行います。

* ショップのアシスタントを確認します。**9歳**向けは妥当に見えるはずです。次に **11歳**向けを尋ね、そちらが妥当かどうかを確認します。
* このワークショップの **Agent Observability** を開きます（プロジェクト = 自分のインスタンス、ストリーム = **Astronomy-Shop**）。
* その会話を読みます: プロンプト → LLM → `get_telescope_for_age` → 回答。
* そのビューをAPMと比較し、どちらをいつ使うべきかを理解します。
