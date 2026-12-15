---
title: OpenTelemetry Collector Processors
linkTitle: 4.1 Batch
weight: 1
---

## Batch Processor

デフォルトでは、**batch** プロセッサーのみが有効になっています。このプロセッサーは、データをエクスポートする前にバッチ処理するために使用されます。これは、エクスポーターへのネットワーク呼び出しの回数を減らすのに役立ちます。このワークショップでは、Collectorにハードコードされている以下のデフォルト値を継承します

- `send_batch_size`（デフォルト = 8192）：タイムアウトに関係なくバッチが送信されるスパン、メトリクスデータポイント、またはログレコードの数。send_batch_sizeはトリガーとして機能し、バッチのサイズには影響しません。パイプラインの次のコンポーネントに送信されるバッチサイズの制限を強制する必要がある場合は、send_batch_max_sizeを参照してください。
- `timeout`（デフォルト = 200ms）：サイズに関係なくバッチが送信されるまでの時間。ゼロに設定すると、send_batch_max_sizeのみに従ってデータが即座に送信されるため、send_batch_sizeは無視されます。
- `send_batch_max_size`（デフォルト = 0）：バッチサイズの上限。0はバッチサイズに上限がないことを意味します。このプロパティは、大きなバッチを小さな単位に分割することを保証します。send_batch_size以上である必要があります。

Batchプロセッサーの詳細については、[**Batch Processor のドキュメント**](https://github.com/open-telemetry/opentelemetry-collector/blob/main/processor/batchprocessor/README.md)を参照してください。
