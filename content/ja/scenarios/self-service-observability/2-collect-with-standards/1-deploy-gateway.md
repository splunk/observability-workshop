---
title: ゲートウェイのデプロイ
linkTitle: 2.1 ゲートウェイのデプロイ
weight: 1
time: 5 minutes
---

## ゲートウェイ

まず **OTel Gateway** をデプロイします。ゲートウェイはワークショップのインストラクターがデプロイしますが、2台目のインスタンスで自分でも試せるように、ここで手順を説明します。

手順

* ツールバーの **Data Management** アイコンをクリックします
* **+ Add integration** ボタンをクリックします
* **Deploy the Splunk OpenTelemetry Collector** ボタンをクリックします
* **Next** をクリックします
* **Linux** を選択します
* モードを **Data forwarding (gateway)** に変更します
* 環境を **prod** に設定します
* このワークショップ用のアクセストークンを選択します
* **Next** をクリックします
* インストーラースクリプトをコピーし、提供されたLinux環境で実行します

ゲートウェイが起動すると……**何も**起こらないことに気付きます。ゲートウェイはデフォルトではデータを送信しません。データを送信するように構成することはできますが、デフォルトでは送信しません。

設定ファイルは次のコマンドで確認できます。

``` bash
sudo cat /etc/otel/collector/splunk-otel-collector.conf
```

使用されている設定が `gateway_config.yaml` であることがわかります。

{{% notice title="Tip" style="primary"  icon="lightbulb" %}}
図は **[otelbin.io](https://www.otelbin.io/)** で作成したものです。クリックすると詳細を確認できます。
{{% /notice %}}

|図|わかること|
|-|-|
|![metrics Config](../images/metrics.png)|**メトリクス**:<br>ゲートウェイは **otlp** または **signalfx** プロトコルでメトリクスを受信し、**signalfx** プロトコルで **Splunk Observability Cloud** に送信します。<br><br>**prometheus metrics** を Splunk に送信するパイプラインもあります。このパイプラインには **internal** というラベルが付いており、コレクター自身のメトリクス用です（つまり、Prometheus を直接受信したい場合は、メインのパイプラインに追加する必要があります）。|
|![traces Config](../images/traces.png)|**トレース**:<br>ゲートウェイは **jaeger**、**otlp**、**sapm**、**zipkin** のいずれかでトレースを受信し、**sapm** プロトコルで **Splunk Observability Cloud** に送信します。|
|![logs Config](../images/logs.png)|**ログ**:<br>ゲートウェイは **otlp** でログを受信し、**Splunk Enterprise (Cloud)**（ログ用）と **Splunk Observability Cloud**（プロファイリングデータ用）の 2 か所に送信します。<br><br>**signalfx** というラベルの付いたパイプラインもあり、**signalfx** を **Splunk Observability Cloud** に送信しています。これらはイベントで、チャートへのイベントの追加やプロセスリストに使用できます。|

ホストメトリクスは表示されず、ゲートウェイ経由で送信しているその他のデータもまだありません。ただし、**internal** メトリクスは送信されています。

新しいチャートを作成してメトリクスを追加すると確認できます。

* 右上の **+** をクリックします
* **Chart** をクリックします
* Plot Aのシグナルに `otelcol_process_uptime` と入力します
* 右側の + でフィルターを追加し、`host.id:<name of instance>` と入力します

次のようなチャートが表示されます。
![Chart of gateway](../images/gateway_metric_chart.png)

**Metric Finder** で、その他のinternalメトリクスを探すこともできます。

## メタデータの追加

コレクター（エージェント）をデプロイする前に、ゲートウェイでメトリクスとトレースにメタデータを追加しましょう。これにより、データがゲートウェイを通過していることがわかります。

[attributes processor](https://docs.splunk.com/observability/en/gdi/opentelemetry/components/attributes-processor.html) を使うと、メタデータを追加できます。

``` bash
sudo vi /etc/otel/collector/agent_config.yaml
```

processorsセクションに次の内容を追加します。

``` yaml
processors:
  attributes/gateway_config:
    actions:
      - key: gateway
        value: oac
        action: insert
```

次に、パイプラインにも追加します（それぞれに `attributes/gateway_config` を追加します）。

``` yaml
service:
  pipelines:
    traces:
      receivers: [jaeger, otlp, smartagent/signalfx-forwarder, zipkin]
      processors:
      - memory_limiter
      - batch
      - resourcedetection
      - attributes/gateway_config
      #- resource/add_environment
      exporters: [sapm, signalfx]
      # Use instead when sending to gateway
      #exporters: [otlp, signalfx]
    metrics:
      receivers: [hostmetrics, otlp, signalfx, smartagent/signalfx-forwarder]
      processors: [memory_limiter, batch, resourcedetection, attributes/gateway_config]
      exporters: [signalfx]
      # Use instead when sending to gateway
      #exporters: [otlp]
```

最後に、ゲートウェイを再起動します。

``` bash
sudo systemctl restart splunk-otel-collector.service
```

ステータスを確認して、正常に動作していることを確かめます。

``` bash
sudo systemctl status splunk-otel-collector.service 
```

## 次のステップ

次に、コレクターをデプロイし、このゲートウェイを使うように構成します。
