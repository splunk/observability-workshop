---
title: 7. APMからログへ
weight: 7
---

{{% exercise title="APMから関連ログに移動する" %}}

問題を引き起こしている **paymentservice** のバージョンを特定したので、エラーについてさらに詳しい情報が見つかるか確認してみましょう。ここで **Related Logs** の出番です。

Related Contentは、APM、Infrastructure Monitoring、Log ObserverがObservability Cloud全体でフィルターを受け渡せるようにする特定のメタデータに依存しています。関連ログが機能するためには、ログに次のメタデータが必要です。

* `service.name`
* `deployment.environment`
* `host.name`
* `trace_id`
* `span_id`

* **Trace Waterfall** の一番下で **Logs** をクリックします。これは、このトレースに **Related Logs** があることを示しています。
* ポップアップの **Logs for trace xxx** エントリをクリックすると、トレース全体のログが **Logs** で開きます。

![Related Logs](../images/apm-related-logs.webp)

* 次に、ログでエラーについてさらに詳しく調べてみましょう。

{{% /exercise %}}
