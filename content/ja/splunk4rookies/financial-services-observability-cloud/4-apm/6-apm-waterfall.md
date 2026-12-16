---
title: 6. APM ウォーターフォール
weight: 6
---

**Trace Analyzer** から **Trace Waterfall** に移動しました。トレースは同じトレースIDを共有するスパンの集まりで、アプリケーションとそれを構成するサービスが処理する1つのトランザクションを表します。

Splunk APMの各スパンは、1つの操作を記録します。スパンが記録する操作がエラーになった場合、Splunk APMはそのスパンをエラースパンとみなします。

![Trace Waterfall](../images/apm-trace-waterfall.webp)

{{% exercise %}}

* ウォーターフォール内の任意の `wire-transfer-service` スパンの横にある {{% button style="red"  %}}!{{% /button %}} をクリックします。

{{< quiz question="Span Detailsに表示されているエラーメッセージとバージョンは何ですか？" >}}
{{< quiz-option correct=true >}}`Invalid request` と `v350.10`{{< /quiz-option >}}
{{< quiz-option >}}`Timeout` と `v350.9`{{< /quiz-option >}}
{{< quiz-option >}}`Connection refused` と `v350.8`{{< /quiz-option >}}
{{< quiz-feedback >}}
**`Invalid request` と `v350.10`** です。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
問題を引き起こしている **wire-transfer-service** のバージョンを特定できたので、エラーについてさらに詳しい情報を探してみましょう。ここで役立つのが **Related Logs** です。

Related Contentは、APM、Infrastructure Monitoring、Log ObserverがObservability Cloud全体でフィルターを受け渡せるようにする特定のメタデータに依存しています。Related Logsを機能させるには、ログに次のメタデータが含まれている必要があります。

* `service.name`
* `deployment.environment`
* `host.name`
* `trace_id`
* `span_id`

{{% exercise %}}

* **Trace Waterfall** の一番下にある **Logs (1)** をクリックします。これは、このトレースに **Related Logs** があることを示しています。
* ポップアップの **Logs for trace xxx** エントリをクリックすると、トレース全体のログが **Log Observer** で開きます。

{{% /exercise %}}

![Related Logs](../images/apm-related-logs.webp)

次に、ログでエラーの詳細を確認しましょう。
