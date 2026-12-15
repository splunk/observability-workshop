---
title: 2. ノイズの多いスパンのドロップ
linkTitle: 2. ノイズの多いスパンのドロップ
time: 5 minutes
weight: 5
---

この章では、[Filter Processor](https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/main/processor/filterprocessor/README.md) を使用して、OpenTelemetry Transformation Language（OTTL）の条件に一致するスパンをドロップします。

ヘルスチェックは必要ですが、そのスパンは頻繁に発生し、ノイズになりがちです。同じ負荷テストで生成される有用な `/movie-validator` スパンは残したまま、`/_healthz` という名前のスパンを、Collectorのローカルまたはクラウドのエクスポーターに届く前に除外します。

フィルタリング前のヘルスチェックスパンは、次のようになります。

```text
InstrumentationScope healthz 1.0.0
Span #0
    Name           : /_healthz
    Kind           : Server
    Status code    : Ok
    Status message : Success
```

こうしたスパンはトレースの検索を難しくし、データ量も増やします。既知のヘルスチェック操作だけをドロップし、アプリケーションのスパンは残します。

ステップ1.6でインポートした `agent_config.yaml` を使って、引き続きConfig Builderで作業します。

フィルターはCollectorのエクスポーターより前で実行されます。ローカルの `debug` エクスポーターと `file/traces` エクスポーターには、Splunk Observability Cloudに送信されるものと同じ、フィルタリング後のスパンが表示されます。
