---
title: 1. Agentの設定の確認
linkTitle: 1. Agentの設定


time: 15 minutes
weight: 3
---
ようこそ！このセクションでは、**Agent** と **Gateway** の両方を含む、完全に動作するOpenTelemetry構成から始めます。

まず、それぞれの設定ファイルをざっと確認して全体の構造に慣れるとともに、テレメトリパイプラインを制御する重要なセクションを押さえます。

{{% notice title="ヒント" style="primary" icon="lightbulb" %}}
このワークショップでは、複数のターミナルウィンドウを使います。整理しやすいように、各ターミナルに固有の名前か色を付けてください。演習中にターミナルを見分けて切り替えやすくなります。

以降、これらのターミナルを **Agent**、**Gateway**、**Loadgen**、**Test** と呼びます。
{{% /notice %}}

{{% exercise %}}

1. 1つ目のターミナルウィンドウを作成し、**Agent** という名前を付けます。最初の演習用のディレクトリ `[WORKSHOP]/1-agent-gateway` に移動し、必要なファイルが生成されていることを確認します。

    ```bash
    cd 1-agent-gateway
    ls -l
    ```
  
2. ディレクトリに次のファイルがあるはずです。ない場合は、**前提条件** のセクションで説明したとおりに `setup-workshop.sh` スクリプトを再実行してください。

    ```text { title="Directory Structure" }
    .
    ├── agent.yaml
    └── gateway.yaml
    ```
<!--
3. **agent.yaml** ファイルの内容を確認します。このファイルは、**Agent** モードでデプロイされるOpenTelemetry Collectorの基本的な構造を示しています。

    ```bash
        cat ./agent.yaml
    ```

4. このワークショップ向けにあらかじめ用意された設定が表示されます。

    ```yaml { title="agent.yaml" }
    ###########################            This section holds all the
    ## Configuration section ##            configurations that can be 
    ###########################            used in this OpenTelemetry Collector
    extensions:                            # Array of Extensions
      health_check:                        # Configures the health check extension
        endpoint: 0.0.0.0:13133            # Endpoint to collect health check data

    receivers:                             # Array of Receivers
      hostmetrics:                         # Receiver Type
        collection_interval: 3600s         # Scrape metrics every hour
        scrapers:                          # Array of hostmetric scrapers
          cpu:                             # Scraper for cpu metrics
      otlp:                                # Receiver Type
        protocols:                         # list of Protocols used 
          http:                            # This wil enable the HTTP Protocol
            endpoint: "0.0.0.0:4318"       # Endpoint for incoming telemetry data 
      filelog/quotes:                      # Receiver Type/Name
        include: ./quotes.log              # The file to read log data from
        include_file_path: true            # Include file path in the log data
        include_file_name: false           # Exclude file name from the log data
        resource:                          # Add custom resource attributes
          com.splunk.source: ./quotes.log  # Source of the log data
          com.splunk.sourcetype: quotes    # Source type of the log data

    exporters:                             # Array of Exporters
      debug:                               # Exporter Type
        verbosity: detailed                # Enabled detailed debug output
      otlphttp:                            # Exporter Type
        endpoint: "http://localhost:5318"  # Gateway OTLP endpoint  
      file:                                # Exporter Type
        path: "./agent.out"                # Save path (OTLP JSON)
        append: false                      # Overwrite the file each time
    processors:                            # Array of Processors
      memory_limiter:                      # Limits memory usage by Collectors pipeline
        check_interval: 2s                 # Interval to check memory usage
        limit_mib: 512                     # Memory limit in MiB
      resourcedetection:                   # Processor Type
        detectors: [system]                # Detect system resource information
        override: true                     # Overwrites existing attributes
      resource/add_mode:                   # Processor Type/Name
        attributes:                        # Array of attributes and modifications
        - action: insert                   # Action is to insert a key
          key: otelcol.service.mode        # Key name
          value: "agent"                   # Key value

    ###########################            This section controls what
    ### Activation Section  ###            configurations will be used
    ###########################            by this OpenTelemetry Collector
    service:                               # Services configured for this Collector
      extensions:                          # Enabled extensions
      - health_check
      pipelines:                           # Array of configured pipelines
        traces:
          receivers:
          - otlp
          processors:
          - memory_limiter                 # Memory Limiter processor
          - resourcedetection              # Adds system attributes to the data
          - resource/add_mode              # Adds collector mode metadata
          exporters:
          - debug
          - file
          - otlphttp
        metrics:
          receivers:
          - hostmetrics                    # Hostmetric receiver (cpu only)
          - otlp
          processors:
          - memory_limiter                 # Memory Limiter processor
          - resourcedetection              # Adds system attributes to the data
          - resource/add_mode              # Adds collector mode metadata
          exporters:
          - debug
          - file
          - otlphttp
        logs:
          receivers:
          - otlp
          - filelog/quotes                 # Filelog Receiver
          processors:
          - memory_limiter                 # Memory Limiter processor
          - resourcedetection              # Adds system attributes to the data
          - resource/add_mode              # Adds collector mode metadata
          exporters:
          - debug
          - file
          - otlphttp
    ```
-->
{{% /exercise %}}

### Agentの設定を理解する

このワークショップで使う `agent.yaml` ファイルの主要なコンポーネントを確認しましょう。メトリクス、トレース、ログに対応するため、いくつか重要な設定を追加しています。

#### レシーバー

`receivers` セクションでは、**Agent** がテレメトリデータを取り込む方法を定義します。この構成では、3種類のレシーバーを設定しています。

* **Host Metrics Receiver**

  ```yaml
  hostmetrics:                         # Host Metrics Receiver
    collection_interval: 3600s         # Collection Interval (1hr)
    scrapers:
      cpu:                             # CPU Scraper
  ```

  ローカルシステムのCPU使用率を1時間ごとに収集します。これを使ってサンプルのメトリクスデータを生成します。

* **OTLP Receiver（HTTPプロトコル）**

  ```yaml
  otlp:                                # OTLP Receiver
    protocols:
      http:                            # Configure HTTP protocol
        endpoint: "0.0.0.0:4318"       # Endpoint to bind to
  ```

  Agentがポート `4318` でHTTP経由のメトリクス、トレース、ログを受信できるようにします。以降の演習では、これを使ってCollectorにデータを送信します。

* **FileLog Receiver**

  ```yaml
  filelog/quotes:                      # Receiver Type/Name
    include: ./quotes.log              # The file to read log data from
    include_file_path: true            # Include file path in the log data
    include_file_name: false           # Exclude file name from the log data
    resource:                          # Add custom resource attributes
      com.splunk.source: ./quotes.log  # Source of the log data
      com.splunk.sourcetype: quotes    # Source type of the log data
  ```

  Agentがローカルのログファイル（`quotes.log`）をtailし、`source` や `sourceType` などのメタデータを付加した構造化ログイベントに変換できるようにします。

#### エクスポーター

* **Debug Exporter**

  ```yaml
    debug:                               # Exporter Type
      verbosity: detailed                # Enabled detailed debug output
  ```

* **OTLPHTTP Exporter**

  ```yaml
    otlphttp:                            # Exporter Type
      endpoint: "http://localhost:5318"  # Gateway OTLP endpoint  
  ```

  `debug` エクスポーターはワークショップ中にデータを確認・デバッグできるようコンソールに出力し、`otlphttp` エクスポーターはすべてのテレメトリをローカルの **Gateway** インスタンスに転送します。

  **このように2か所へエクスポートすることで、生データをローカルで確認しながら、さらなる処理とエクスポートのために下流へも送信できます。**
