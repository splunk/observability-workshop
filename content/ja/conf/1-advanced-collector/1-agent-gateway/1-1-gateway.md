---
title: 1.1 Gatewayの設定の確認
linkTitle: 1.1 Gatewayの設定
weight: 1
---

**OpenTelemetry Gateway** は、テレメトリデータを受信、処理、エクスポートする中央ハブとして機能します。テレメトリの送信元（アプリケーションやサービスなど）と、Splunk Observability Cloudのようなオブザーバビリティバックエンドの間に位置します。

テレメトリのトラフィックを集約することで、Gatewayはデータのフィルタリング、エンリッチメント、変換、1つ以上の宛先へのルーティングといった高度な機能を実現します。テレメトリの処理を個々のサービスから肩代わりして負担を減らし、分散システム全体で一貫した標準化されたデータを保証します。

これにより、オブザーバビリティパイプラインの管理、スケーリング、分析が容易になります。特に、複数のサービスからなる複雑な環境で効果を発揮します。

{{% exercise %}}

2つ目のターミナルウィンドウを開くか作成し、**Gateway** という名前を付けます。最初の演習用のディレクトリ `[WORKSHOP]/1-agent-gateway` に移動し、`gateway.yaml` ファイルの内容を確認します。

このファイルは、**Gateway** モードでデプロイされるOpenTelemetry Collectorの基本的な構造を示しています。

<!--
```bash
 cat ./gateway.yaml
```

```yaml { title="gateway.yaml" }
###########################         This section holds all the
## Configuration section ##         configurations that can be 
###########################         used in this OpenTelemetry Collector
extensions:                       # List of extensions
  health_check:                   # Health check extension
    endpoint: 0.0.0.0:14133       # Custom port to avoid conflicts

receivers:
  otlp:                           # OTLP receiver
    protocols:
      http:                       # HTTP protocol
        endpoint: "0.0.0.0:5318"  # Custom port to avoid conflicts
        include_metadata: true    # Required for token pass-through

exporters:                        # List of exporters
  debug:                          # Debug exporter
    verbosity: detailed           # Enable detailed debug output
  file/traces:                    # Exporter Type/Name
    path: "./gateway-traces.out"  # Path for OTLP JSON output
    append: false                 # Overwrite the file each time
  file/metrics:                   # Exporter Type/Name
    path: "./gateway-metrics.out" # Path for OTLP JSON output
    append: false                 # Overwrite the file each time
  file/logs:                      # Exporter Type/Name
    path: "./gateway-logs.out"    # Path for OTLP JSON output
    append: false                 # Overwrite the file each time

processors:                       # List of processors
  memory_limiter:                 # Limits memory usage
    check_interval: 2s            # Memory check interval
    limit_mib: 512                # Memory limit in MiB
  batch:                          # Batches data before exporting
    metadata_keys:                # Groups data by token
    - X-SF-Token
  resource/add_mode:              # Adds metadata
    attributes:
    - action: upsert              # Inserts or updates a key
      key: otelcol.service.mode   # Key name
      value: "gateway"            # Key value

# Connectors
#connectors:                      # leave this commented out; we will uncomment in an upcoming exercise

###########################
### Activation Section  ###
###########################
service:                          # Service configuration
  telemetry:
    metrics:
      level: none                 # Disable metrics
  extensions: [health_check]      # Enabled extensions
  pipelines:                      # Configured pipelines
    traces:                       # Traces pipeline
      receivers:
      - otlp                      # OTLP receiver
      processors:                 # Processors for traces
      - memory_limiter
      - resource/add_mode
      - batch
      exporters:
      - debug                     # Debug exporter
      - file/traces
    metrics:                      # Metrics pipeline
      receivers:
      - otlp                      # OTLP receiver
      processors:                 # Processors for metrics
      - memory_limiter
      - resource/add_mode
      - batch
      exporters:
      - debug                     # Debug exporter
      - file/metrics
    logs:                         # Logs pipeline
      receivers:
      - otlp                      # OTLP receiver
      processors:                 # Processors for logs
      - memory_limiter
      - resource/add_mode
      - batch
      exporters:
      - debug                     # Debug exporter
      - file/logs
```
-->
{{% /exercise %}}

### Gatewayの設定を理解する

このワークショップで、**Gateway** モードのOpenTelemetry Collectorをどのように設定しているかを定義する `gateway.yaml` ファイルを見ていきましょう。この **Gateway** は、**Agent** からテレメトリを受信して処理し、確認や転送のためにエクスポートする役割を担います。

* **OTLP Receiver（カスタムポート）**

  ```yaml
  receivers:
    otlp:
      protocols:
        http:
          endpoint: "0.0.0.0:5318"
  ```

  ポート `5318` は **Agent** の設定にある `otlphttp` エクスポーターと一致しており、**Agent** が送信するすべてのテレメトリデータを **Gateway** が確実に受け付けられるようになっています。

> [!NOTE]
> このようにポートを分けることで競合を避け、AgentとGatewayの役割分担を明確に保てます。

* **File Exporter**

  **Gateway** は3つのFile Exporterを使って、テレメトリデータをローカルファイルに出力します。これらのエクスポーターは次のように定義されています。

  ```yaml
  exporters:                        # List of exporters
    debug:                          # Debug exporter
      verbosity: detailed           # Enable detailed debug output
    file/traces:                    # Exporter Type/Name
      path: "./gateway-traces.out"  # Path for OTLP JSON output for traces
      append: false                 # Overwrite the file each time
    file/metrics:                   # Exporter Type/Name
      path: "./gateway-metrics.out" # Path for OTLP JSON output for metrics
      append: false                 # Overwrite the file each time
    file/logs:                      # Exporter Type/Name
      path: "./gateway-logs.out"    # Path for OTLP JSON output for logs
      append: false                 # Overwrite the file each time
  ```

  各エクスポーターは、特定のシグナルタイプを対応するファイルに書き込みます。

  これらのファイルはGatewayの起動時に作成され、Agentがデータを送信すると実際のテレメトリが書き込まれます。これらのファイルをリアルタイムで監視すると、パイプラインを流れるテレメトリを観察できます。
