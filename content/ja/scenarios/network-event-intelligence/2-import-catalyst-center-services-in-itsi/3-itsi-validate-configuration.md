---
title: 設定の検証
linkTitle: 2.3 設定の検証
weight: 3
time: 2 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

次に進む前に、インポートしたサービスとKPIが正しく計算されていること、およびCatalyst Centerからのアラートパイプラインがアクティブであることを確認します。

{{% exercise title="設定を検証する" %}}

**1.** **Service Analyzer** > **Default Service Analyzer** に移動します。

インポートしたサービスと、Catalyst Center Siteサービステンプレートに含まれるKPIが表示されます。

サービスとKPIにヘルスステータスが表示されるまで、数分かかる場合があります。

{{% notice style="Info" %}}
Service Analyzerには、インポートしたCatalyst Centerサイトサービスとその現在のヘルスステータスが表示されます

![ITSI Service Analyzer](../../images/service-analyzer.png?width=40vw)
{{% / notice %}}

**2.** **Tree** をクリックして **Service Tree** ビューに切り替えます

**3.** サービスツリーでStoreサービスのいずれかをクリックし、Catalyst Center Siteに関連付けられたKPIを表示します

{{% notice style="Info" %}}
サービスをクリックすると、個々のKPIと、ネットワークレイヤーごとの現在のヘルススコアが表示されます

![Service KPIs](../../images/service-kpis.png?width=40vw)
{{% / notice %}}

{{% notice style="Primary" title="おめでとうございます！" %}}
Catalyst CenterのサービスがITSIで稼働を始めました！

次のセクションでは、**Inbound Notification Service** を設定します。これにより、ネットワークパフォーマンスの低下を示すCatalyst CenterのIssueが発生したときに、ITSIでNotable Eventが自動的に作成されるようになります。
{{% / notice %}}

{{% /exercise %}}
