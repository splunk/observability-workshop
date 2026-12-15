---
title: 1.6 Config Builderへの設定のアップロード
linkTitle: 1.6 設定YAMLのアップロード
weight: 6
time: 7 minutes
---

変更を加える前に `agent_config.yaml` をアップロードして、そのコンポーネントとパイプラインを確認します。

{{% exercise title="Config Builderでagent_config.yamlを開く" %}}

ブラウザを実行しているコンピューターで、`agent_config.yaml` を使えるようにします。

{{< tabs id="config-builder-upload-file" >}}
{{% tab title="同じコンピューター" %}}

セットアップスクリプトがコンピューター上に作成した `[WORKSHOP]/1-agent/agent_config.yaml` を使用します。

{{% /tab %}}
{{% tab title="Splunk Showインスタンス" %}}

[OBS1184のCollector設定例](https://github.com/splunk/observability-workshop/blob/main/workshop/ninja/advanced-otel/agent_config.yaml)を開きます。GitHubで **Download raw file** を選択し、ブラウザを実行しているコンピューターに `agent_config.yaml` を保存します。

クラウドへのエクスポートを有効にした標準のSplunk Showセットアップでは、セットアップスクリプトがこれと同じ設定をインスタンスにダウンロードします。ローカルのコンピューターにもう1つのコピーを直接ダウンロードすれば、`scp` による転送や、それに伴って起こりうるSSH接続やファイルパスの問題なしに、Config Builderに必要なファイルを用意できます。

{{% /tab %}}
{{< /tabs >}}

1. Splunk Observability Cloudで、**Data Management > OTel Collector Config Builder** を開きます。
2. `agent_config.yaml` をアップロードまたはインポートします。
3. **Component Inventory**、**Pipelines**、**Collector YAML** を開きます。

{{% notice title="認証情報をConfig Builderに入れない" style="warning" %}}
`workshop-env.sh` ではなく、`agent_config.yaml` をアップロードします。YAMLに含まれるのは環境変数への参照ですが、`workshop-env.sh` にはアクセストークンが含まれている場合があります。
{{% /notice %}}

{{% expand title="このCollector設定の仕組み" %}}

Collectorには、3種類のシグナルに対して8つのパイプラインがあります。そのうち6つは、Splunk Distribution of the OpenTelemetry Collectorのバージョン `0.161.0` のデフォルトのCollector設定に由来します。`/workshop` で終わる2つのパイプラインは、このワークショップ用です。

| パイプライン | 目的 | エクスポート先 |
| --- | --- | --- |
| `traces` | Jaeger、OpenTelemetry Protocol（OTLP）、Zipkinでトレースを受信する | デバッグ出力、`agent-traces.out`、および任意でSplunk APM |
| `metrics` | 10秒ごとにホストメトリクスを収集する | クラウドモードではSplunk Observability Cloud、ローカルモードでは `nop` |
| `metrics/internal` | Collectorの内部メトリクスを収集する | クラウドモードではSplunk Observability Cloud、ローカルモードでは `nop` |
| `logs/signalfx` | プロセスリストのイベントを収集する | クラウドモードではSplunk Observability Cloud、ローカルモードでは `nop` |
| `metrics/workshop` | 起動時と、その後1時間ごとにCPUを収集する | デバッグと `agent-metrics.out` |
| `logs` | デフォルトのOTLPとFluent Forwardの経路を維持する | `splunk_hec` と `splunk_hec/profiling`。ライブラボでは、HECの環境変数は引き続き任意 |
| `logs/entities` | ディスカバリーがレシーバーを追加したときにエンティティデータを送信する | Splunk Observability Cloudのエンティティエンドポイント |
| `logs/workshop` | OTLP/HTTPで受信し、`quotes.log` を読み取る | デバッグと `agent-logs.out` |

ワークショップ用のパイプラインはサンプルデータをローカルファイルに書き込むため、ワークショップのログを他のシステムに送信せずに演習を進められます。8つのパイプラインはすべて、1つの `agent_config.yaml` ファイルに含まれています。

`/workshop` パイプラインを分けることで、Splunkディストリビューションのデフォルトのパイプラインをそのまま残しつつ、ハンズオンでの検証用に `debug` エクスポーターと `file` エクスポーターを追加しています。これにより、本番のテレメトリを配信するという標準パイプラインの本来の動作を変えずに、ワークショップのデータをローカルで確認できます。

`health_check` は、ポート `13133` でreadinessエンドポイントを提供します。`resource/add_mode` は `otelcol.service.mode=agent` を追加し、このCollectorが処理したデータを識別できるようにします。

{{% /expand %}}

このConfig Builderのプロジェクトは、第2章から第4章まで開いたままにしておきます。

{{% /exercise %}}

{{< checkpoint "8つのCollectorパイプラインがConfig Builderに表示されています。" >}}
