---
title: 6. APMウォーターフォール
weight: 6
---

**Trace Analyzer**から**トレースウォーターフォール**に到達しました。トレースは同じトレースIDを共有するスパンの集まりで、アプリケーションとその構成サービスによって処理される一意のトランザクションを表します。

Splunk APMの各スパンは、単一の操作をキャプチャします。Splunk APMは、スパンがキャプチャする操作がエラーになった場合、そのスパンをエラースパンとみなします。

![Trace Waterfall](../images/apm-trace-waterfall.webp)

{{% exercise title="失敗したスパンを開く" %}}

- ウォーターフォール内の任意の `paymentservice:grpc.hipstershop.PaymentService/Charge` スパンの横にある{{% button style="red"  %}}!{{% /button %}}をクリックします。

{{< quiz question="スパン詳細で報告されているエラーメッセージとバージョンは何ですか？" >}}
{{< quiz-option correct=true >}}`Invalid request` と `v350.10`{{< /quiz-option >}}
{{< quiz-option >}}`Timeout` と `v350.9`{{< /quiz-option >}}
{{< quiz-option >}}`Connection refused` と `v350.8`{{< /quiz-option >}}
{{< quiz-feedback >}}
**`Invalid request`（無効なリクエスト）と `v350.10` です**。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
問題を引き起こしている**paymentservice**のバージョンを特定したので、エラーについてさらに詳しい情報が見つかるか確認してみましょう。ここで**関連ログ**の出番です。

Related Content（関連コンテンツ）は、APM、Infrastructure Monitoring、Log ObserverがObservability Cloud全体でフィルターを受け渡すための特定のメタデータに依存しています。関連ログが機能するためには、ログに以下のメタデータが必要です

- `service.name`
- `deployment.environment`
- `host.name`
- `trace_id`
- `span_id`

{{% exercise title="APMから関連ログにジャンプする" %}}

- **トレースウォーターフォール**の一番下で**Logs (1)**をクリックします。これは、このトレースに**関連ログ**があることを示しています。
- ポップアップの**Logs for trace xxx**（トレースxxxのログ）エントリをクリックすると、**Log Observer**で完全なトレースのログが開きます。

{{% /exercise %}}

![Related Logs](../images/apm-related-logs.webp)

次に、ログのエラーについてさらに詳しく調べてみましょう。
