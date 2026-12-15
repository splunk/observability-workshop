---
title: 背景
linkTitle: 1 背景
weight: 1
time: 3 minutes
---

## 背景

詳細に入る前に、**OpenTelemetry** に関するいくつかの背景概念を確認しましょう。

まず、ホストやKubernetesノード上に存在する **OpenTelemetry Collector** があります。これらのコレクターは、ローカル情報（CPU、ディスク、メモリなど）を収集できます。また、Prometheus（プッシュまたはプル）やデータベース、その他のミドルウェアなど、他のソースからメトリクスを収集することもできます。

![OTel Diagram](../images/otel-diagram.svg?width=60vw)
出典: [OTel ドキュメント](https://opentelemetry.io/docs/)

**OTel Collector** は、**パイプライン** を使用してデータを収集・送信します。パイプラインは以下で構成されます。

* **Receivers**: 1つ以上のソースからテレメトリを収集します。プルベースまたはプッシュベースです。
* **Processors**: レシーバーからデータを受け取り、変更または変換します。レシーバーやエクスポーターとは異なり、プロセッサーは特定の順序でデータを処理します。
* **Exporters**: 1つ以上のオブザーバビリティバックエンドまたはその他の宛先にデータを送信します。

![OTel Diagram](../images/otel-collector-details.svg?width=60vw)
出典: [OTel ドキュメント](https://opentelemetry.io/docs/collector/)

最後のピースは、計装されたアプリケーションです。これらはトレース（スパン）、メトリクス、およびログを送信します。

デフォルトでは、計装はローカルコレクター（ホストまたはKubernetesノード上）にデータを送信するように設計されています。これは、どのPodやどのノード/ホストでアプリケーションが実行されているかなどのメタデータを追加できるため、望ましい動作です。
