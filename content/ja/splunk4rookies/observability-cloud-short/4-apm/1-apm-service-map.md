---
title: 1. APMサービスマップ
weight: 1
---

APMサービスマップは、APMで計装されたサービスと推測されたサービスの間の依存関係と接続を表示します。このマップは、時間範囲、環境、ビジネストランザクション、サービス、タグフィルターでの選択に基づいて動的に生成されます。

RUMウォーターフォールでAPMリンクをクリックしたときに、その **Transaction**（`frontend:/cart/checkout`）に関係するサービスを表示するためのフィルターが、サービスマップビューに自動的に追加されました。

ワークフローに関係するサービスは **Service Map** で確認できます。サイドペインには、選択したトランザクションのチャートが表示されます。**Service Map** でサービスを選択すると、サイドペインのチャートが更新され、選択したサービスのメトリクスが表示されます。

{{% exercise title="マップ上でpaymentserviceを確認する" %}}

* Service Mapで **paymentservice** をクリックして選択します。

![APM Explore](../images/apm-business-workflow.webp)

{{< quiz question="paymentserviceを選択した状態で、サイドペインのService Requests and Errorsチャートからどのような結論を導き出せますか？" >}}
{{< quiz-option correct=true >}}エラーの割合が非常に高い。{{< /quiz-option >}}
{{< quiz-option >}}エラーの割合はほぼゼロ。{{< /quiz-option >}}
{{< quiz-option >}}チャートにはレイテンシーのみが表示され、エラーはない。{{< /quiz-option >}}
{{< quiz-feedback >}}
**エラーの割合が非常に高い。**
{{< /quiz-feedback >}}
{{< /quiz >}}

* Splunk APMには、リアルタイムで発生している問題を確認し、問題がサービス、特定のエンドポイント、基盤となるインフラストラクチャのどれに関連しているかを迅速に判断するのに役立つ、組み込みの **Service Centric Views** もあります。詳しく見てみましょう。
* 右側のペインで、青色の **paymentservice** **(2)** をクリックします。

{{% /exercise %}}
