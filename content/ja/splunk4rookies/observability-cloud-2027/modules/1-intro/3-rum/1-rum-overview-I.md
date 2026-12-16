---
title: RUM Overviewを開く
linkTitle: 1. RUM Overviewを開く
weight: 1
---

この演習では、RUM Overviewダッシュボードを開きます。ここには、皆さん自身のAstronomy Shopセッションと、ほかの全員のセッションのデータが含まれています。先ほどAstronomy Shopで全員が行った閲覧や買い物が、ページビュー、エラー、読み込みパフォーマンスなどの実ユーザーメトリクスとして表示されます。自分のセッションをReal User Monitoringの視点から確認してみましょう。

{{% exercise title="RUM Overviewを開く" %}}

* Splunk Observability Cloudのメインメニューで **Digital Experience** にカーソルを合わせ、下図のように **Real User Monitoring** セクションの **Overview** **(1)** をクリックします。

![RUM](../images/rum-dea.webp)

* Real User Monitoring（RUM）Overviewが開きます。Application Summary Dashboardでは、監視対象のすべてのWebアプリケーションの概要をすばやく確認できます。

* このダッシュボードは、実際のユーザーがAstronomy Shopをどのように体験しているかを示します。ページビュー、フロントエンドのパフォーマンス、JavaScriptエラー、失敗したネットワークリクエストなどのブラウザアクティビティを記録しています。また、Core Web Vitals（Largest Contentful Paint（LCP）、Interaction to Next Paint（INP）、Cumulative Layout Shift（CLS））を、エラーの傾向や最近のアラートとあわせて表示します。

* 先ほどカタログを閲覧して購入を完了した際に生成したアクティビティは、このダッシュボードにまとめられたRUMデータの一部になっています。異なるブラウザ、携帯電話、タブレットからショップにアクセスした場合は、それらの操作もRUMデータとして記録されており、ワークショップの後半で詳しく確認できます。

{{% /exercise %}}
