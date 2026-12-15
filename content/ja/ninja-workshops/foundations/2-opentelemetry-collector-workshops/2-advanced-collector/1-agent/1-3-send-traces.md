---
title: 1.3 Collectorへのトレースの送信
linkTitle: 1.3 トレースの送信
weight: 3
time: 2 minutes
---

{{% exercise title="テストトレースを送信する" %}}

1. **Collector terminal** で、Collectorがまだ実行中であることを確認します。
2. **Command terminal** で、5つのスパンを送信します。

{{% tabs %}}
{{% tab title="Load Generatorの起動" %}}

```bash
../loadgen -count 5
```

{{% /tab %}}
{{% tab title="Collectorのデバッグ出力" %}}

```text
Traces  {"otelcol.component.id": "debug", "otelcol.component.kind": "exporter", "otelcol.signal": "traces", "resource spans": 1, "spans": 1}
ResourceSpans #0
Resource attributes:
     -> service.name: Str(cinema-service)
     -> deployment.environment: Str(production)
     -> host.name: Str(workshop-instance)
     -> os.type: Str(linux)
     -> otelcol.service.mode: Str(agent)
ScopeSpans #0
InstrumentationScope cinema.library 1.0.0
InstrumentationScope attributes:
     -> fintest.scope.attribute: Str(Starwars, LOTR)
Span #0
    Trace ID       : 97fb4e5b13400b5689e3306da7cff077
    Parent ID      :
    ID             : 413358465e5b4f15
    Name           : /movie-validator
    Kind           : Server
    Status code    : Ok
    Status message : Success
Attributes:
     -> user.name: Str(George Lucas)
     -> user.phone_number: Str(+1555-867-5309)
     -> user.email: Str(george@deathstar.email)
     -> user.password: Str(LOTR>StarWars1-2-3)
     -> user.visa: Str(4111 1111 1111 1111)
     -> user.amex: Str(3782 822463 10005)
     -> user.mastercard: Str(5555 5555 5555 4444)
     -> payment.amount: Double(87.01)
```

{{% /tab %}}
{{% /tabs %}}

**Collector terminal** に、5つの `/movie-validator` スパンが表示されることを確認します。リソース検出（resource detection）によってホスト情報が追加され、`resource/add_mode` によって `otelcol.service.mode=agent` が追加されます。

サンプルの機密値は、以降の演習で変更するワークショップ用のテストデータです。スパンはコンソールと `agent-traces.out` に書き込まれます。クラウドへのエクスポートが有効な場合は、`otlp_http` によってSplunk APMにも送信されます。

{{% /exercise %}}
