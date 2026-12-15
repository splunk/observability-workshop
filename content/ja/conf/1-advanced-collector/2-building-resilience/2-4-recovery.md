---
title: 2.4 リカバリー
linkTitle: 2.4 リカバリー
weight: 4
---

この演習では、**Gateway** Collectorを再起動して、**OpenTelemetry Collector** がネットワーク障害からどのように回復するかをテストします。**Gateway** が再び利用可能になると、**Agent** は最後にチェックポイントした状態からデータの送信を再開するため、データは失われません。

{{% exercise %}}

**Gateway の再起動**: **Gateway terminal** ウィンドウで以下を実行します。

```bash {title="Start the Gateway"}
../otelcol --config=gateway.yaml
```

**Agent の再起動**: **Agent terminal** ウィンドウで以下を実行します。

```bash { title="Start the Agent" }
../otelcol --config=agent.yaml
```

> **Agent** が起動すると、**File_Storage** エクステンションがチェックポイントフォルダー内のバッファされたデータを検出します。最後のチェックポイントフォルダーから保存済みのスパンをデキューし始めるため、データは失われません。

**Agent のデバッグ出力の確認:** **Agent** のデバッグ出力は変化**しない**ことに注意してください。新しいデータがエクスポートされていないことを示す以下の行が表示されたままです。
  
  ```text
  2025-07-11T08:31:58.176Z        info    service@v0.126.0/service.go:289 Everything is ready. Begin running and processing data.   {"resource": {}}
  ```

**Gateway のデバッグ出力の確認**  
**Gateway** のデバッグ画面を見ると、追加の操作をしなくても、届いていなかったトレースの受信が始まっていることがわかります。たとえば次のように表示されます。

  ```txt
Attributes:
     -> user.name: Str(Luke Skywalker)
     -> user.phone_number: Str(+1555-867-5309)
     -> user.email: Str(george@deathstar.email)
     -> user.password: Str(LOTR>StarWars1-2-3)
     -> user.visa: Str(4111 1111 1111 1111)
     -> user.amex: Str(3782 822463 10005)
     -> user.mastercard: Str(5555 5555 5555 4444)
     -> payment.amount: Double(75.75)
        {"resource": {}, "otelcol.component.id": "debug", "otelcol.component.kind": "exporter", "otelcol.signal": "traces"}
  ```

**`gateway-traces.out` ファイルの確認:** `jq` を使用して、再作成された `gateway-traces.out` 内のトレースの数を数えます。**Gateway** が停止していたときに送信した数と一致するはずです。

{{% tabs %}}
{{% tab title="Gatewayのトレース出力ファイルの確認" %}}

```bash
jq '.resourceSpans | length | "\(.) resourceSpans found"' gateway-traces.out
```

{{% /tab %}}

{{% tab title="出力例" %}}

```text
"5 resourceSpans found"
```

{{% /tab %}}
{{% /tabs %}}

{{% /exercise %}}

> [!IMPORTANT]
> それぞれのターミナルで `Ctrl-C` を押して、**Agent** と **Gateway** のプロセスを停止してください。

### まとめ

この演習では、`file_storage` エクステンションを設定し、`otlp` エクスポーターのリトライの仕組みを有効にし、一時的なデータ保存にファイルベースのキューを使うことで、OpenTelemetry Collectorの耐障害性を高める方法を示しました。

ファイルベースのチェックポイントとキューの永続化を実装することで、テレメトリパイプラインは一時的な中断から適切に回復できるようになり、本番環境に向けてより堅牢で信頼性の高いものになります。
