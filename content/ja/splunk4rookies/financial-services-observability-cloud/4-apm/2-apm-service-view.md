---
title: 2. APM サービスビュー
weight: 2
---
{{% notice title="サービスビュー" style="info" %}}

サービスオーナーは、Splunk APMのサービスビューを使用して、サービスの健全性の全体像を1つの画面で把握できます。サービスビューには、選択したサービスの可用性に関するサービスレベルインジケーター（SLI）、依存関係、リクエスト・エラー・期間（RED）メトリクス、ランタイムメトリクス、インフラストラクチャメトリクス、Tag Spotlight、エンドポイント、ログが含まれます。また、サービスビューからサービスのコードプロファイリングやメモリプロファイリングにすばやく移動することもできます。

{{% /notice %}}

![Service Dashboard](../images/apm-service-dashboard.webp)

{{% exercise %}}

* **Time** ボックスで、時間枠を **-1h** に変更します。チャートが更新されることを確認してください。
* これらのチャートは、パフォーマンスの問題をすばやく特定するのにとても役立ちます。このダッシュボードを使って、サービスの健全性を常に把握できます。
* ページを下にスクロールして **Infrastructure Metrics** を展開します。ホストとPodのメトリクスが表示されます。
* Node.jsで書かれたサービスではプロファイリングデータを利用できないため、**Runtime Metrics** は表示されません。
* では、Exploreビューに戻りましょう。ブラウザの戻るボタンを押してください。

{{% /exercise %}}

![APM Explore](../images/apm-business-workflow.webp)

{{% exercise %}}

{{< quiz question="Service Mapでwire-transfer-serviceにカーソルを合わせてください。ポップアップのサービスチャートから何がわかりますか？" >}}
{{< quiz-option correct=true >}}エラーの割合が非常に高い。{{< /quiz-option >}}
{{< quiz-option >}}エラーの割合がほぼゼロ。{{< /quiz-option >}}
{{< quiz-option >}}サービスがマップに表示されていない。{{< /quiz-option >}}
{{< quiz-feedback >}}
**エラーの割合が非常に高い。**
{{< /quiz-feedback >}}
{{< /quiz >}}
{{% /exercise %}}

![APM Service Chart](../images/apm-service-popup-chart.webp)

このエラー率にパターンがあるかどうかを把握する必要があります。そのための便利なツールが **Tag Spotlight** です。
