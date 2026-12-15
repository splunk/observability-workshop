---
title: 1.2 設定の検証とテスト
linkTitle: 1.2 設定の検証とテスト
weight: 3
---

ここで **Gateway** と **Agent** を起動します。**Agent** は起動時に **Host Metrics** を自動的に送信するよう設定されています。これにより、データが **Agent** から **Gateway** へ正しくルーティングされることを確認します。

{{% exercise %}}

**Gateway**: **Gateway terminal** ウィンドウで次のコマンドを実行し、**Gateway** を起動します。

```bash {title="Start the Gateway"}
../otelcol --config=gateway.yaml
```

すべてが正しく設定されていれば、Collectorが起動し、次のように出力に `Everything is ready. Begin running and processing data.` と表示されます。

```text
2025-06-09T09:22:11.944+0100    info    service@v0.126.0/service.go:289 Everything is ready. Begin running and processing data. {"resource": {}}
```

**Gateway** が起動すると、ポート `5318` で受信データを待ち受け、受信したデータを次のファイルにエクスポートします。

* `gateway-traces.out`
* `gateway-metrics.out`
* `gateway-logs.out`

**Agentの起動**: **Agent terminal** ウィンドウで、Agentの設定を指定してAgentを起動します。

```bash { title="Start the Agent" }
../otelcol --config=agent.yaml
```

**CPUメトリクスの確認**:

1. **Agent** が起動すると、すぐに **CPU** メトリクスの送信を始めることを確認します。
2. **Agent** と **Gateway** の両方で、この動きがデバッグ出力に表示されます。出力は次のようになります。

```text
<snip>
NumberDataPoints #31
Data point attributes:
     -> cpu: Str(cpu3)
     -> state: Str(wait)
StartTimestamp: 2025-07-07 16:49:42 +0000 UTC
Timestamp: 2025-07-09 09:36:21.190226459 +0000 UTC
Value: 77.380000
        {"resource": {}, "otelcol.component.id": "debug", "otelcol.component.kind": "exporter", "otelcol.signal": "metrics"}
```

この段階で、**Agent** は1時間に1回、または再起動のたびに **CPU** メトリクスを収集してGatewayに送信し続けます。**Gateway** はこれらのメトリクスを処理し、`gateway-metrics.out` という名前のファイルにエクスポートします。このファイルには、パイプラインサービスの一部としてエクスポートされたメトリクスが保存されます。

**Gatewayにデータが届いたことの確認**: CPUメトリクス（特に `cpu0` のもの）がGatewayに届いたことを確認するために、`jq` コマンドで `gateway-metrics.out` ファイルを調べます。

次のコマンドは、`cpu0` に絞って `system.cpu.time` メトリクスを抽出します。メトリクスの状態（`user`、`system`、`idle`、`interrupt` など）と対応する値を表示します。

3つ目のターミナルウィンドウを開くか作成し、**Tests** という名前を付けます。**Tests terminal** で次のコマンドを実行し、`system.cpu.time` メトリクスを確認します。

{{% tabs %}}
{{% tab title="CPUメトリクスの確認" %}}

```bash
jq '.resourceMetrics[].scopeMetrics[].metrics[] | select(.name == "system.cpu.time") | .sum.dataPoints[] | select(.attributes[0].value.stringValue == "cpu0") | {cpu: .attributes[0].value.stringValue, state: .attributes[1].value.stringValue, value: .asDouble}' gateway-metrics.out
```

{{% /tab %}}
{{% tab title="出力例" %}}

```json
{
  "cpu": "cpu0",
  "state": "user",
  "value": 123407.02
}
{
  "cpu": "cpu0",
  "state": "system",
  "value": 64866.6
}
{
  "cpu": "cpu0",
  "state": "idle",
  "value": 216427.87
}
{
  "cpu": "cpu0",
  "state": "interrupt",
  "value": 0
}
```

{{% /tab %}}
{{% /tabs %}}

> [!IMPORTANT]
> それぞれのターミナルで `Ctrl-C` を押して、**Agent** と **Gateway** のプロセスを停止してください。

{{% /exercise %}}
