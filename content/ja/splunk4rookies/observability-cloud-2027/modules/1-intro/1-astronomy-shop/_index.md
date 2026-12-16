---
title: Astronomy Shop
linkTitle: 1. Astronomy Shop
weight: 1
time: 5 minutes
description: OpenTelemetryデモアプリケーションを操作し、ワークショップの各モジュールで使用するテレメトリデータを生成します。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/1-intro/1-astronomy-shop/
---

{{< persona role="好奇心旺盛な天文学愛好家" >}}
{{< persona-situation >}}Astronomy Shopで望遠鏡、星図、アクセサリーを探しています。{{< /persona-situation >}}
{{< persona-goal >}}後のモジュールで調査するテレメトリを生成するために、何度かチェックアウトを完了します。{{< /persona-goal >}}
{{< /persona >}}

> [!IMPORTANT]
> **Astronomy Shop** は、OpenTelemetry DemoのSplunk版です。OpenTelemetryで完全に計装されたマイクロサービス型のEコマースアプリケーションで、さまざまな言語で書かれた複数のサービスにわたってメトリクス、トレース、ログを生成します。ここで生成したテレメトリデータは、インストラクターが選択したモジュールで使用されます。

{{% exercise title="Astronomy Shopを探索する" %}}
Astronomy ShopのURLはインストラクターが提供します。
実際の顧客と同じようにショップを探索し、操作してください。

* カタログを閲覧し、いくつかの商品を開いて詳細と説明を確認します。
* さまざまな商品をカートに追加します。
* チェックアウトに進み、購入を完了します。
* 毎回異なる商品を購入しながら、この手順を **3〜5回** 繰り返します。これらの操作によって、ワークショップ全体で使用するテレメトリデータが生成されます。
* セッションにAgent Observabilityが含まれる場合（任意）は、同じショップURLで **`/chatbot/`** を開き、`Recommend a telescope for an 11-year-old.` と質問します。これはショップアシスタントで、商品ページの **Ask AI** チップとは別のものです。
* 可能であれば、携帯電話やタブレットからもショップにアクセスしてください。異なるデバイスを使うことで、より多様で興味深いテレメトリデータが生成されます。

![ui](images/1-shop.webp)

{{< quiz question="チェックアウトはすべて問題なく動作しましたか？それとも、何か異常に気づきましたか？" >}}
{{< quiz-option correct=true >}}チェックアウト中のレスポンスの遅さやエラーは意図的なものです。{{< /quiz-option >}}
{{< quiz-option >}}チェックアウトはエラーなしで即座に完了しました。{{< /quiz-option >}}
{{< quiz-option >}}ショップが読み込めなかったため、テレメトリは生成されませんでした。{{< /quiz-option >}}
{{< quiz-feedback >}}
Astronomy Shopの一部のサービスには、意図的に問題が注入されています。チェックアウト中にレスポンスが遅かったり、エラーが発生したりしたかもしれません。これは意図的なもので、ワークショップのモジュールで調査します。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
