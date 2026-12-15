---
title: ショッピング
linkTitle: 1. ショッピング
weight: 1
type: chapter
time: 5 minutes
---

{{< presenter title="タイミング" >}}
参加者がこのセクションを終えるまで5分ほど確保してください。その間に自分でもユーザーセッションを生成し、反応しない要素を必ずレイジクリックしてください。
{{< /presenter >}}

{{% notice icon="user" style="orange" title="ペルソナ" %}}

あなたは **天文学愛好家** です。Astronomy Shopで望遠鏡、星図、アクセサリーを探しています。

{{% /notice %}}

{{% exercise title="ショッピング体験" %}}

* Astronomy ShopのURLは、インストラクターがSplunk Showのインスタンス詳細で提供します。
* プライベート/シークレットブラウザウィンドウでAstronomy ShopのURLを開き、以下を行います。
  * Astronomy Shopの商品を閲覧します
  * 「Ask AI」機能や「Show All Reviews」などの要素を操作します
  * いくつかの商品をカートに追加し、チェックアウトを完了します
  * ブラウザウィンドウを閉じます
* より多くのユーザーセッションを生成するために、 **2〜3回繰り返します** 。
* 可能であれば、モバイルデバイスやタブレットからもAstronomy Shopにアクセスしてください。

![Astronomy Shop retail site homepage](images/1-shop.png)

{{< quiz question="すべて問題なく動作しましたか？アプリケーションを操作する中で、何か異常に気づきましたか？" >}}
{{< quiz-option correct=true >}}レスポンスの遅さやチェックアウト時のエラーは意図的なものです。{{< /quiz-option >}}
{{< quiz-option >}}ショップは正常です。これらの症状はローカルのブラウザの不具合にすぎません。{{< /quiz-option >}}
{{< quiz-option >}}アプリケーションのデプロイに失敗しました。{{< /quiz-option >}}
{{< quiz-feedback >}}
Astronomy Shopの一部の要素やサービスには、意図的に問題が注入されています。チェックアウト中にレスポンスが遅かったり、エラーが発生したりしたかもしれません。これは意図的なもので、ワークショップのモジュールで調査します。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

次のページに進み、セッションが **Splunk Digital Experience Analytics (DXA)** でどのように表示されるかを確認しましょう。
