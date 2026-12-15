---
title: OpenTelemetry Collector Receivers
linkTitle: 2. Prometheus
weight: 2
---

## Prometheus Receiver

**prometheus** という別のレシーバーがあることにも気づくでしょう。[**Prometheus**](https://prometheus.io/docs/introduction/overview/) は、OpenTelemetry Collectorが使用するオープンソースのツールキットです。このレシーバーは、OpenTelemetry Collector自体からメトリクスをスクレイピングするために使用されます。これらのメトリクスは、Collectorの健全性を監視するために使用できます。

`prometheus` レシーバーを変更して、Collector自体からメトリクスを収集するためのものであることを明確にしましょう。レシーバーの名前を `prometheus` から `prometheus/internal` に変更することで、そのレシーバーが何をしているかがより明確になります。設定ファイルを以下のように更新してください

{{% tab title="Prometheus Receiver Configuration" %}}

```yaml {hl_lines="1"}
prometheus/internal:
  config:
    scrape_configs:
    - job_name: 'otel-collector'
      scrape_interval: 10s
      static_configs:
      - targets: ['0.0.0.0:8888']
```

{{% /tab %}}

## ダッシュボード例 - Prometheus メトリクス

以下のスクリーンショットは、Prometheus internalレシーバーがOpenTelemetry Collectorから収集するメトリクスの一部を表示するダッシュボード例です。ここでは、受け入れられたスパン、メトリクス、ログレコードと送信されたものを確認できます。

{{% notice style="note" %}}
以下のスクリーンショットは、Splunk Observability Cloudの標準（OOTB）ダッシュボードで、Splunk OpenTelemetry Collectorのインストール状況を簡単に監視できます。
{{% /notice %}}

![otel-charts](../../images/otel-charts.png)
