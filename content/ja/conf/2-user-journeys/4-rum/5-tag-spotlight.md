---
title: Tag Spotlight
linkTitle: 4. Tag Spotlight
weight: 4
---

{{% exercise title="遅いPlaceOrderセッションに絞り込む" %}}

* このダッシュボードには、RUMデータに関連付けられたすべてのタグが表示されます。タグは、RUMの計装によって自動的に生成されるキーと値のペアです。タグはデータのフィルタリングや、チャートとテーブルの作成に使用されます。Tag Spotlightビューでは、個々のユーザーセッションまで掘り下げることができます。

![RUM Tag Spotlight](../images/rum-tag-spotlight.png)

* 時間枠を **Last 1 hour** **(1)** に変更します。
<!--* Click **Add Filters**, select **OS Version**, click **!=** and select **Synthetics** and **RUM.LoadGen** then click the {{% button style="blue" %}}Apply Filter{{% /button %}} button **(2)**.-->
* **Operation** チャートを見つけ、リストから **PlaceOrder** を探してクリックし、**Add to filter** **(2)** を選択します。
* **User Sessions** タブ **(3)** をクリックします。
* **Duration** の見出しを2回クリックして、セッションを継続時間順に並べ替えます（最も長いものが一番上）**(4)**。

* これで、継続時間の長い順（降順）に並べ替えられたUser Sessionテーブルができ、サイトでショッピングしているユーザーが表示されます。OSバージョンやブラウザバージョンなど、さらにフィルターを適用してデータを絞り込むこともできます。

![RUM Tag Spotlight with user sessions](../images/rum-user-sessions.png)

{{% /exercise %}}
