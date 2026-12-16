---
title: 1. セッションデータの生成
weight: 1
---

DXAに取りかかる前に、分析対象となる実際のユーザーセッションが必要です。ここで行うブラウジングが、このモジュールの残りで探索するデータになります。

{{% exercise title="リテールセラピー" %}}

* Astronomy ShopのURLは、インストラクターがSplunk Showのワークショップイベントのインスタンス詳細で提供します。
* プライベートウィンドウまたはシークレットウィンドウでAstronomy Shopを開き、以下を行います。
  * 商品を閲覧し、いくつかの商品詳細ページを開きます
  * **Ask AI** 機能を操作し、テキスト入力欄の下にあるクイックプロンプトを試します
  * 商品ページで **Show All Reviews** をクリックします。何も起こらない場合は、さらに数回クリックします
  * カートに商品を追加し、チェックアウトを試みます
  * 終わったらブラウザウィンドウを閉じます
* **2〜3回繰り返して**、ユーザーセッションをさらに生成します。
* 可能であれば、モバイルデバイスやタブレットからもAstronomy Shopにアクセスします。

![Ask AI feature and product details on the Astronomy Shop product page](../images/ask-ai-astronomy.webp)

{{< quiz question="アプリケーションを操作したとき、すべて完璧に動作しましたか？それとも何か変わったことに気づきましたか？" >}}
{{< quiz-option correct=true >}}応答の遅さ、反応しないShow All Reviewsボタン、チェックアウトのエラーは意図的なものです。{{< /quiz-option >}}
{{< quiz-option >}}ショップは正常です。これらの症状はローカルのブラウザの不具合にすぎません。{{< /quiz-option >}}
{{< quiz-option >}}アプリケーションのデプロイに失敗しました。{{< /quiz-option >}}
{{< quiz-feedback >}}
Astronomy Shopの一部の要素とサービスには、意図的に問題が仕込まれています。応答の遅さ、反応しない **Show All Reviews** ボタン、チェックアウト中のエラーに気づいたかもしれません。これは意図的なもので、この後のページでDXAを使って調査します。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

皆さんのセッションはSplunk RUMに流れ込んでいます。DXAでこのデータをインサイトに変える準備が整いました。
