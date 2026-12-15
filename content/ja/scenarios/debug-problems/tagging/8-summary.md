---
title: まとめ
linkTitle: 8. まとめ
weight: 8
time: 2 minutes
---

このワークショップでは、以下のことを学びました

* タグとは何か、そしてなぜタグがアプリケーションをオブザーバブルにするうえで非常に重要なのか
* [**OpenTelemetry**](https://opentelemetry.io) を使用して、アプリケーションから必要なタグをキャプチャする方法
* **Splunk Observability Cloud** でタグをインデックス化する方法と、**Troubleshooting MetricSets** と **Monitoring MetricSets** の違い
* **Splunk Observability Cloud** の **Tag Spotlight** と **Dynamic Service Map** 機能でタグを活用して、「未知の未知（unknown unknowns）」を発見する方法
* ダッシュボード、アラート、サービスレベル目標でタグを活用する方法

このワークショップで紹介したベストプラクティスに沿ってタグを収集することで、**Splunk Observability Cloud** に送信しているデータからさらに多くの価値を得ることができます。このワークショップを完了したことで、独自のアプリケーションからタグの収集を始めるために必要な知識が身につきました！

今すぐタグのキャプチャを始めるには、[サポートされている各言語でタグを追加する方法](https://docs.splunk.com/observability/en/apm/span-tags/add-context-trace-span.html#instrument-your-application-code-to-add-tags-to-spans)を確認し、続いてTag Spotlightで分析できるように[タグを使用して Troubleshooting MetricSets を作成する方法](https://docs.splunk.com/observability/en/apm/span-tags/index-span-tags.html#apm-index-span-tags)を確認してください。さらにサポートが必要な場合は、お気軽に [Splunk のエキスパートにお問い合わせください](https://www.splunk.com/en_us/about-splunk/contact-us.html)。

{{% notice title="ワークショップのファシリテーター向けのヒント" style="primary"  icon="lightbulb" %}}
ワークショップが完了したら、先ほど `credit.score.category` タグ用に作成したAPM MetricSetを忘れずに削除してください。
{{% /notice %}}
