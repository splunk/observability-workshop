---
title: 2. Tag Spotlight
weight: 2
---

{{% exercise title="Custom Eventのレイテンシーチャートを開く" %}}

- **Custom Workflows**タブを選択して、そのタブにいることを確認します。
- **Custom Workflow Duration**チャートを見てください。ここに表示されているメトリクスはアプリケーションのレイテンシーを示しています。横の比較メトリクスは、1時間前（上部のフィルターバーで選択されています）と比較したレイテンシーを示しています。

- チャートタイトルの下にある**see all**リンクをクリックします。

{{% /exercise %}}

![RUM Tag Spotlight](../images/rum-tag-spotlight.webp)

このダッシュボードビューでは、RUMデータに関連付けられたすべてのタグが表示されます。タグはデータを識別するために使用されるキーと値のペアです。この場合、タグはOpenTelemetry計装によって自動的に生成されます。タグはデータをフィルタリングし、チャートやテーブルを作成するために使用されます。Tag Spotlightビューでは、ユーザーセッションを詳しく調べることができます。

{{% exercise title="遅いPlaceOrderトランザクションに絞り込む" %}}

- 時間枠を**Last 1 hour**に変更します。
- **Custom Event Name**チャートを見つけ、リスト内の**PlaceOrder**を見つけてクリックし、**Add to filter**を選択します。
- 上部のグラフに大きなスパイクがあることに注目してください。
- **User Sessions**タブをクリックします。
- **Duration**の見出しを2回クリックして、セッションを期間で並べ替えます（最も長いものが上部に表示されます）。
- テーブルの上にある{{% icon icon="cog" %}}をクリックし、追加の列のリストから**Sf Geo City**を選択し、{{% button style="blue" %}}Save{{% /button %}}をクリックします。

{{% /exercise %}}

これで、最も長い期間の降順でソートされたユーザーセッションテーブルができました。このテーブルには、サイトでショッピングしたすべてのユーザーの都市も含まれています。OSバージョン、ブラウザバージョンなど、さらにフィルターを適用してデータを絞り込むこともできます。

![RUM Tag Spotlight](../images/rum-user-sessions.webp)
