---
title: 1.4 ログの送信
linkTitle: 1.4 ログの送信
weight: 4
time: 3 minutes
---

{{% exercise title="パイプラインを通してログを送信する" %}}

**Command terminal** で、ログ用のLoad Generatorを起動します。

```bash
../loadgen -logs
```

このコマンドは、名言（quotes）を `quotes.log` に途切れなく書き込みます。`file_log/quotes` レシーバーがこのファイルを読み取り、各行をOpenTelemetryのログレコードに変換して、`logs/workshop` を通じてCollectorのdebugエクスポーターとfileエクスポーターに送ります。

**Collector terminal** には、次のような出力が表示されます。

```text { title="Collector debug output" }
Timestamp: 1970-01-01 00:00:00 +0000 UTC
ObservedTimestamp: 2026-08-02 10:00:00 +0000 UTC
SeverityText:
SeverityNumber: Unspecified(0)
Body: Str(2026-08-02 10:00:00 [ERROR] - There is some good in this world, and it's worth fighting for. LOTR)
Attributes:
     -> log.file.path: Str(/path/to/advanced-otel-workshop/1-agent/quotes.log)
Trace ID:
Span ID:
Flags: 0
```

ログのリソースには、次のような属性も含まれます。

```text
service.name: quote-generator
com.splunk.sourcetype: quotes
host.name: workshop-instance
os.type: linux
otelcol.service.mode: agent
```

**Command terminal** で `Ctrl-C` を押して、`loadgen` を停止します。

この時点で、ワークショップのディレクトリには次のファイルがあります。

```text { title="Updated directory structure" }
.
├── agent-logs.out
├── agent-traces.out
├── agent-metrics.out
├── agent_config.yaml
└── quotes.log
```

ログは、コンソールと `agent-logs.out` で確認できます。

{{% /exercise %}}
