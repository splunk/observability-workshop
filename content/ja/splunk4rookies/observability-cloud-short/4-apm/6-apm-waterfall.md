---
title: 6. APMウォーターフォール
weight: 6
---

**Trace Waterfall** ビューは、トレース内のすべてのスパンを階層的なタイムラインとして表示します。各スパンは横棒で表示され、棒の長さがスパンの所要時間を、棒の位置が他のスパンと比べていつ発生したかを示します。

トレースは同じトレースIDを共有するスパンの集まりで、アプリケーションとその構成サービスによって処理される一意のトランザクションを表します。

スパンはトレース内の単一の作業単位を表し、API呼び出し、データベースクエリ、サービスリクエストなどの特定の操作に関する情報をキャプチャします。各スパンには、操作名、開始時刻、所要時間、関連するタグや属性などのメタデータが含まれ、実行されている作業に関するコンテキストを提供します。

{{% exercise title="失敗しているスパンを開く" %}}

* ウォーターフォール内の任意の `paymentservice:grpc.hipstershop.PaymentService/Charge` スパンの横にある {{% button style="red"  %}}!{{% /button %}} をクリックします。

![Trace Waterfall](../images/apm-trace-waterfall.webp)

{{< quiz question="Span Detailsで報告されているエラーメッセージとバージョンは何ですか？" >}}
{{< quiz-option correct=true >}}`Invalid request` と `v350.10`{{< /quiz-option >}}
{{< quiz-option >}}`Timeout` と `v350.9`{{< /quiz-option >}}
{{< quiz-option >}}`Connection refused` と `v350.8`{{< /quiz-option >}}
{{< quiz-feedback >}}
**`Invalid request` と `v350.10`**。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
