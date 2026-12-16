---
title: 1. APM Explore
weight: 1
---

Splunk Observability CloudのAPMセクションをクリックすると、エラー率の高いサービスや、サービスとワークフローのR.E.D. メトリクスなど、APMデータの概要が表示されます。

APM Service Mapは、APMで計装されたサービスと推測されたサービス間の依存関係と接続を表示します。マップは、時間範囲、環境、ワークフロー、サービス、タグフィルターでの選択に基づいて動的に生成されます。

**Service Map** をクリックすると、APMユーザーワークフローに関連するサービスを確認できます。**Service Map** でサービスを選択すると、**Business Workflow** サイドペインのチャートが更新され、選択したサービスのメトリクスが表示されます。**Service Map** とすべてのインジケーターは、タイムピッカーおよび表示されるチャートデータと同期しています。

{{% exercise %}}

* Service Mapで **wire-transfer-service** をクリックします。

{{% /exercise %}}

![APM Explore](../images/apm-business-workflow.webp)

Splunk APMには、リアルタイムで発生している問題を確認し、問題がサービス、特定のエンドポイント、または基盤インフラストラクチャに関連しているかどうかを迅速に判断するための組み込みの **Service Centric Views** も提供されています。詳しく見てみましょう。

{{% exercise %}}

* 右側のペインで、青色の **wire-transfer-service** をクリックします。

{{% /exercise %}}

![APM Service](../images/apm-service.webp)
