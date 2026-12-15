---
title: 4. ログの変換
linkTitle: 4. ログの変換
time: 6 minutes
weight: 7
---

[Transform Processor](https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/main/processor/transformprocessor/README.md) は、OpenTelemetry Transformation Language（OTTL）を使用して、アプリケーションコードを変更せずにテレメトリのフィルタリング、エンリッチメント、変換を行います。

File Log Receiverは、各行をログ本文に読み込みます。行がJSONであっても、重大度やアプリケーションのフィールドがOpenTelemetryのログレコードに自動的に昇格されることはありません。

```text
SeverityText:
SeverityNumber: Unspecified(0)
Body: Str({"level":"WARN","message":"Do or do not, there is no try."})
```

未処理のログのリソースには、収集後には不要なメタデータも含まれています。次の例はLinuxのものです。Apple siliconでは、`os.type` は `darwin` になります。

```text
Resource attributes:
     -> com.splunk.source: Str(./quotes.log)
     -> com.splunk.sourcetype: Str(quotes)
     -> service.name: Str(quote-generator)
     -> host.name: Str(workshop-instance)
     -> os.type: Str(linux)
     -> otelcol.service.mode: Str(agent)
```

選択したリソース属性だけを残し、JSONのフィールドをログ属性にパースし、`level` をOpenTelemetryの標準の重大度の値にマッピングします。その後、完成した設定をダウンロードし、第5章でフィルタリング、機密データの保護、ログの変換をまとめて検証します。
