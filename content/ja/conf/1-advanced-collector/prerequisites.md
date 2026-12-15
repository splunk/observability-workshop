---
title: 前提条件
weight: 2.1
time: 5 minutes
---

### 前提条件

- `vi`、`vim`、`nano`、またはお好みのテキストエディタでYAMLファイルを編集できること
- サポートされている環境
  - 提供されるSplunk Workshopインスタンス（推奨）。`ssh` でアクセスするために、ポート `2222` へのアウトバウンドアクセスが必要です。
  - Apple Mac（Apple Silicon）。`jq` のインストールが必要です - [**https://jqlang.org/download/**](https://jqlang.org/download/)

{{% exercise %}}

**ディレクトリの作成**: 環境内に新しいディレクトリを作成し、そのディレクトリに移動します。

``` bash
mkdir advanced-otel-workshop && \
cd advanced-otel-workshop
```

以降、このワークショップではこのディレクトリを `[WORKSHOP]` と呼びます。

{{% notice title="既存のOpenTelemetry Collectorを削除してください" style="warning" %}}
Splunk IMワークショップを完了している場合は、先に進む前に、Kubernetesで実行中のCollectorを必ず削除してください。削除するには、次のコマンドを実行します。

``` bash
helm delete splunk-otel-collector
```

その場合、EC2インスタンスでこのワークショップと干渉するサービスが動いていることもあるため、次のコマンドを実行して、存在する場合は確実に停止します。

``` bash
kubectl delete ~/workshop/apm/deployment.yaml
```

{{% /notice %}}

**ワークショップのバイナリのダウンロード**: `[WORKSHOP]` ディレクトリに移動し、OpenTelemetry CollectorとLoad Generatorのバイナリ、およびセットアップスクリプトをダウンロードします。

{{% tabs %}}
{{% tab title="Splunk Workshop Instance" %}}

```bash
curl -L https://github.com/signalfx/splunk-otel-collector/releases/download/v{{< legacy-otel-version >}}/otelcol_linux_amd64 -o otelcol && \
curl -L https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/loadgen/build/loadgen-linux-amd64 -o loadgen && \
curl -L https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/setup-workshop.sh -o setup-workshop.sh && \
chmod +x setup-workshop.sh
```

{{% /tab %}}
{{% tab title="Apple Silicon" %}}

```bash
curl -L https://github.com/signalfx/splunk-otel-collector/releases/download/v{{< legacy-otel-version >}}/otelcol_darwin_arm64 -o otelcol && \
curl -L https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/loadgen/build/loadgen-darwin-arm64 -o loadgen && \
curl -L https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/setup-workshop.sh -o setup-workshop.sh && \
chmod +x setup-workshop.sh
```

<!--
{{% notice style="warning" title="macOSユーザーの方へ" icon="desktop" %}}
macOSでバイナリを実行する前に、macOSがダウンロードしたファイルに付与する隔離属性（quarantine）を削除する必要があります。この手順により、制限なく実行できるようになります。

ターミナルで次のコマンドを実行します。

```bash { title="Remove Quarantine Attribute"}
xattr -dr com.apple.quarantine otelcol && \
xattr -dr com.apple.quarantine loadgen
```

{{% /notice %}}
-->
{{% /tab %}}
{{% /tabs %}}

<!--
**ファイル権限の更新**: ダウンロードしたら、ファイル権限を更新してすべてのファイルを実行可能にします。

```bash
chmod +x otelcol loadgen setup-workshop.sh && \
./otelcol -v && \
./loadgen --help && \
./setup-workshop.sh
```
-->

`setup-workshop.sh` スクリプトを実行します。このスクリプトは適切な権限を設定し、**Agent** と **Gateway** の初期設定も作成します。

{{% tabs %}}
{{% tab title="ワークショップのセットアップ" %}}

```bash
./setup-workshop.sh
```

{{% /tab %}}
{{% tab title="セットアップの確認" %}}

```text
███████╗██████╗ ██╗     ██╗   ██╗███╗   ██╗██╗  ██╗    ██╗
██╔════╝██╔══██╗██║     ██║   ██║████╗  ██║██║ ██╔╝    ╚██╗
███████╗██████╔╝██║     ██║   ██║██╔██╗ ██║█████╔╝      ╚██╗
╚════██║██╔═══╝ ██║     ██║   ██║██║╚██╗██║██╔═██╗      ██╔╝
███████║██║     ███████╗╚██████╔╝██║ ╚████║██║  ██╗    ██╔╝
╚══════╝╚═╝     ╚══════╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝  ╚═╝    ╚═╝

Welcome to the Splunk Advanced OpenTelemetry Workshop!
======================================================

macOS detected. Removing quarantine attributes...
otelcol version v0.126.0
Usage: loadgen [OPTIONS]
Options:
  -base       Send base traces (enabled by default)
  -health     Send health traces
  -security   Send security traces
  -logs       Enable logging of random quotes to quotes.log
  -json       Output logs in JSON format (only applicable with -logs)
  -count      Number of traces or logs to send (default: infinite)
  -h, --help  Display this help message

Example:
  loadgen -health -security -count 10   Send 10 health and security traces
  loadgen -logs -json -count 5          Write 5 random quotes in JSON format to quotes.log
Creating workshop directories...
✓ Created subdirectories:
  ├── 1-agent-gateway
  ├── 2-building-resilience
  ├── 3-dropping-spans
  ├── 4-sensitive-data
  ├── 5-transform-data
  └── 6-routing-data

Creating configuration files for 1-agent-gateway...
Creating OpenTelemetry Collector agent configuration file: 1-agent-gateway/agent.yaml
✓ Configuration file created successfully: 1-agent-gateway/agent.yaml
✓ File size:     4355 bytes

Creating OpenTelemetry Collector gateway configuration file: 1-agent-gateway/gateway.yaml
✓ Configuration file created successfully: 1-agent-gateway/gateway.yaml
✓ File size:     3376 bytes

✓ Completed configuration files for 1-agent-gateway

Creating configuration files for 2-building-resilience...
Creating OpenTelemetry Collector agent configuration file: 2-building-resilience/agent.yaml
✓ Configuration file created successfully: 2-building-resilience/agent.yaml
✓ File size:     4355 bytes

Creating OpenTelemetry Collector gateway configuration file: 2-building-resilience/gateway.yaml
✓ Configuration file created successfully: 2-building-resilience/gateway.yaml
✓ File size:     3376 bytes

✓ Completed configuration files for 2-building-resilience

Workshop environment setup complete!
Configuration files created in the following directories:
  1-agent-gateway/
    ├── agent.yaml
    └── gateway.yaml
  2-building-resilience/
    ├── agent.yaml
    └── gateway.yaml
```

{{% /tab %}}
{{% /tabs %}}

```text { title="Initial Directory Structure" }
[WORKSHOP]
├── 1-agent-gateway
├── 2-building-resilience
├── 3-dropping-spans
├── 4-sensitive-data
├── 5-transform-data
├── 6-routing-data
├── loadgen
├── otelcol
└── setup-workshop.sh
```

<!--
{{% notice note %}}
[**jq**](https://jqlang.org/download/) を使える環境を推奨します（Splunkワークショップインスタンスにはデフォルトでインストールされています）。この軽量なコマンドラインツールはJSONデータの処理と整形に役立ち、OpenTelemetry Collectorから出力されるトレース、メトリクス、ログを確認しやすくなります。
{{% /notice %}}
-->
{{% /exercise %}}
