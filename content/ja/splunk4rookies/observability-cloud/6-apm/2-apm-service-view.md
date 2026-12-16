---
title: 2. APMサービスビュー
weight: 2
---

{{% notice title="サービスビュー" style="info" %}}

サービスオーナーとして、Splunk APMのサービスビューを使用して、単一のパネルでサービスの健全性の完全なビューを取得できます。サービスビューには、選択したサービスについて、可用性のサービスレベルインジケーター（SLI）、依存関係、リクエスト・エラー・期間（RED）メトリクス、ランタイムメトリクス、インフラストラクチャメトリクス、Tag Spotlight、エンドポイント、ログが含まれています。また、サービスビューからサービスのコードプロファイリングとメモリプロファイリングにすぐにアクセスすることもできます。

{{% /notice %}}

![Service Dashboard](../images/apm-service-dashboard.webp)

{{% exercise title="時間枠を広げてダッシュボードを確認する" %}}

- **Time**ボックスを確認すると、ダッシュボードは以前に選択したAPMトレースが完了するまでにかかった時間に関連するデータのみを表示していることがわかります（チャートは静的であることに注意してください）。
- **Time**ボックスで時間枠を **-1h** に変更します。
- これらのチャートはパフォーマンスの問題を素早く特定するのに非常に役立ちます。このダッシュボードを使用して、サービスの健全性を監視できます。
- ページを下にスクロールして**Infrastructure Metrics**を展開します。ここでホストとPodのメトリクスが表示されます。
- **Runtime Metrics**は、Node.jsで書かれたサービスにはプロファイリングデータが利用できないため、使用できません。
- では、メニュー（APM > Service map）からサービスマップビューに戻りましょう。

{{% /exercise %}}

![APM Explore](../images/apm-business-workflow.webp)

{{% exercise title="サービスマップのポップアップを読み取る" %}}

{{< quiz question="サービスマップでpaymentserviceをクリックします。サイドバーのService Requests & Errorsチャートからどのような結論を導き出せますか？" >}}
{{< quiz-option correct=true >}}エラーの割合が非常に高いです。{{< /quiz-option >}}
{{< quiz-option >}}エラーの割合はほぼゼロです。{{< /quiz-option >}}
{{< quiz-option >}}チャートにはレイテンシーのみが表示され、エラーは表示されていません。{{< /quiz-option >}}
{{< quiz-feedback >}}
**エラーの割合が非常に高い。**
{{< /quiz-feedback >}}
{{< /quiz >}}
{{% /exercise %}}

このエラー率にパターンがあるかどうかを理解する必要があります。そのための便利なツール、**Tag Spotlight**があります。
