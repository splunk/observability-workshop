---
title: ストアのデータを確認する
linkTitle: 2. ストアを確認する
weight: 2
---

{{< notice tip >}}
以下のスクリーンショットで使用しているRUMアプリケーションの名前は **workshop** のため、アプリケーション名の例として **workshop-store** を使用しています。  
`[NAME OF WORKSHOP]` は、インストラクターから割り当てられたワークショップ名に置き換えてください。
{{< /notice >}}

{{% exercise title="自分のストアに絞り込む" %}}

* 自分のAstronomy Shopのデータを表示するには、(2) のフィルターを次のように設定します。
  * **Time frame** を **-15m** に設定します。
  * **Environment** を **[NAME OF WORKSHOP]-workshop** に設定します。
  * **App** を **[NAME OF WORKSHOP]-store** に設定します。
  * **Source** を **Browser** に設定します。

* 表示されたダッシュボードを確認してください。次のような情報が表示されます。
  * Page ViewsとJavaScript Errors（アプリケーションのアクティビティとブラウザ側のエラーの推移）
  * Network RequestsとErrors（アプリケーションが行ったリクエストとその失敗）
  * JavaScript Errors（各エラーの発生頻度と、最後に検出された日時を含む）
  * Web Vitals（アプリケーションの読み込みパフォーマンス、応答性、視覚的な安定性）
  * Most Recent Alerts（アプリケーションに関連するアクティブなアラート）  

* 次に、**Page Views / JavaScript Errors** チャートの上にある **[NAME OF WORKSHOP]-store** **(3)** をクリックして、データを詳しく確認します。

![main page](../images/rum-dashboard.webp)

{{% /exercise %}}
