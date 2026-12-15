---
title: OpenTelemetry Collector のインストール
linkTitle: 2. Collector のインストール
weight: 2
---

## 1. はじめに

{{% notice title="既存のOpenTelemetry Collectorをすべて削除する" style="warning" %}}

他のObservabilityワークショップを完了している場合は、続行する前に、Kubernetesで実行中のCollectorを必ず削除してください。以下のコマンドを実行して削除できます。

``` bash
helm delete splunk-otel-collector
```

{{% /notice %}}

## 2. 環境変数の確認

インスタンスが正しく設定されていることを確かめるため、このワークショップに必要な環境変数が正しく設定されているかを確認します。ターミナルで以下のコマンドを実行します。

``` bash
env
```

出力に以下の環境変数が存在し、値が設定されていることを確認します。

```text
ACCESS_TOKEN
REALM
RUM_TOKEN
HEC_TOKEN
HEC_URL
```

このワークショップでは、上記の環境変数が**すべて**必要です。不足しているものがある場合は、インストラクターに連絡してください。

## 3. OpenTelemetry Collector のインストール

それではCollectorをインストールします。`helm install` コマンドには、以下の追加パラメータを渡しています。

* `--set="operator.enabled=true"` - Kubernetes向けのSplunk OpenTelemetry Collector Operatorを有効にします。
* `--set="splunkObservability.profilingEnabled=true"` - サポートされている言語のCPU / メモリプロファイリングを有効にします。

``` bash
helm repo add splunk-otel-collector-chart https://signalfx.github.io/splunk-otel-collector-chart && helm repo update
```

``` bash
helm install splunk-otel-collector --version {{< legacy-otel-version >}} \
--set="operatorcrds.install=true", \
--set="operator.enabled=true", \
--set="splunkObservability.realm=$REALM" \
--set="splunkObservability.accessToken=$ACCESS_TOKEN" \
--set="clusterName=$INSTANCE-k3s-cluster" \
--set="logsEngine=otel" \
--set="splunkObservability.profilingEnabled=true" \
--set="environment=$INSTANCE-workshop" \
--set="splunkPlatform.endpoint=$HEC_URL" \
--set="splunkPlatform.token=$HEC_TOKEN" \
--set="splunkPlatform.index=splunk4rookies-workshop" \
splunk-otel-collector-chart/splunk-otel-collector \
-f ~/workshop/k3s/otel-collector.yaml
```

インストールが完了したら、**Kubernetes Navigator** に移動して、ホストのデータを確認できます。

**Add filters** をクリックして `k8s.cluster.name` を選択し、自分のワークショップインスタンスのクラスターを選択します。
インスタンス名は、ターミナルセッションのコマンドプロンプトで確認できます。

```bash
echo $INSTANCE
```

ホストのデータが流れていることを確認できたら、APMコンポーネントを始める準備は完了です。

![Kubernetes Navigator](../images/k8s-navigator.png)
