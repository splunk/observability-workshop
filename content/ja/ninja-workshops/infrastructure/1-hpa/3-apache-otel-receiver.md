---
title: Apache OTel レシーバー
linkTitle: 3. Apache OTel レシーバー
weight: 3
---

## 1. Apache 用の OTel レシーバーの確認

{{% exercise title="Apacheレシーバーの設定の確認" %}}

YAMLファイル `~/workshop/k3s/otel-apache.yaml` を確認し、以下のコマンドで内容を検証します

```bash
cat ~/workshop/k3s/otel-apache.yaml
```

このファイルには、Apacheデプロイメントを監視するためのOpenTelemetryエージェントの設定が含まれています

```yaml
agent:
  config:
    receivers:
      receiver_creator:
        receivers:
          apache:
            rule: type == "port" && pod.name matches "apache" && port == 80
            config:
              endpoint: http://apache-hpa-svc.apache.svc.cluster.local/server-status?auto
```

{{% /exercise %}}

## 2. OpenTelemetry 設定における観測ルール

上記のファイルには、OTel `receiver_creator` を使用したApacheの観測ルールが含まれています。このレシーバーは、観測されたエンドポイントが設定されたルールに一致するかどうかに基づいて、実行時に他のレシーバーをインスタンス化できます。

設定されたルールは、検出された各エンドポイントに対して評価されます。ルールがtrueと評価された場合、そのルールのレシーバーは、一致したエンドポイントに対して設定どおりに開始されます。

この設定では、OpenTelemetryエージェントに対して、名前が `apache` に一致し、ポート `80` を公開しているPodを探すように指示しています。見つかると、エージェントはApacheレシーバーを開始し、設定されたKubernetes DNSのURL（`/server-status?auto`）からメトリクスを収集します。

{{% exercise title="Apacheレシーバーを追加したCollectorのアップグレード" %}}

既存のSplunk OpenTelemetry Collector Helmリリースをアップグレードして、`otel-apache.yaml` を追加します

{{< tabs >}}
{{% tab title="Helm Upgrade" %}}

```bash
helm upgrade splunk-otel-collector --version {{< latest-otel-version >}} \
--set="splunkObservability.realm=$REALM" \
--set="splunkObservability.accessToken=$ACCESS_TOKEN" \
--set="clusterName=$INSTANCE-k3s-cluster" \
--set="splunkPlatform.endpoint=$HEC_URL" \
--set="splunkPlatform.token=$HEC_TOKEN" \
--set="splunkPlatform.index=splunk4rookies-workshop" \
splunk-otel-collector-chart/splunk-otel-collector \
-f ~/workshop/k3s/otel-collector.yaml \
-f ~/workshop/k3s/otel-apache.yaml
```

{{% /tab %}}
{{< /tabs >}}

{{% /exercise %}}

{{% notice title="注意" style="info" %}}
デプロイメントの **REVISION** 番号が変更されました。これは変更を追跡するのに便利な方法です。

```text
Release "splunk-otel-collector" has been upgraded. Happy Helming!
NAME: splunk-otel-collector
LAST DEPLOYED: Mon Nov  4 14:56:25 2024
NAMESPACE: default
STATUS: deployed
REVISION: 2
TEST SUITE: None
NOTES:
Splunk OpenTelemetry Collector is installed and configured to send data to Splunk Platform endpoint "https://http-inputs-workshop.splunkcloud.com:443/services/collector/event".

Splunk OpenTelemetry Collector is installed and configured to send data to Splunk Observability realm eu0.
```

{{% /notice %}}

## 3. Kubernetes ConfigMaps

ConfigMapは、アプリケーションに注入できるキーと値のペアで構成されるKubernetesのオブジェクトです。ConfigMapを使用すると、設定をPodから分離し、機密性のない設定データのハードコーディングを避けることができます。

OpenTelemetry Collectorは、ConfigMapを使用してエージェントとK8sクラスターレシーバーの設定を保存します。

{{% exercise title="更新されたConfigMapの確認" %}}

default NamespaceのConfigMapを一覧表示します

```bash
kubectl get cm
```

{{< quiz question="Splunk OpenTelemetry Collectorのチャートによって作成されるConfigMapはいくつありますか？" >}}
{{< quiz-option >}}1つ。すべてのCollector Podで共有される単一のConfigMapです。{{< /quiz-option >}}
{{< quiz-option correct=true >}}2つ。エージェント用（otel-agent）とK8sクラスターレシーバー用（otel-k8s-cluster-receiver）です。{{< /quiz-option >}}
{{< quiz-option >}}ありません。設定はコマンドラインフラグとしてのみ渡されます。{{< /quiz-option >}}
{{< quiz-feedback >}}
チャートは2つのCollector用ConfigMapを作成します。DaemonSetのエージェントPod用の `splunk-otel-collector-otel-agent` と、クラスターレシーバーPod用の `splunk-otel-collector-otel-k8s-cluster-receiver` です。
{{< /quiz-feedback >}}
{{< /quiz >}}

`otel-agent` のConfigMapをYAML形式で確認します

```bash
kubectl get cm splunk-otel-collector-otel-agent -o yaml
```

{{% notice title="注意" style="info" %}}
オプション `-o yaml` は、ConfigMapの内容を読みやすいYAML形式で出力します。
{{% /notice %}}

{{< quiz question="otel-apache.yamlの設定は、otel-agentのConfigMap内のどこに表示されますか？" >}}
{{< quiz-option correct=true >}}receivers.receiver_creator.receivers.apacheの下に、Podを照合するルールと /server-status?autoエンドポイントとともに表示されます。{{< /quiz-option >}}
{{< quiz-option >}}Apacheにメトリクスを送信するため、exporters.apacheの下に表示されます。{{< /quiz-option >}}
{{< quiz-option >}}ConfigMapには表示されません。HelmがApache Podに直接渡します。{{< /quiz-option >}}
{{< quiz-feedback >}}
Helmのアップグレードにより、`otel-apache.yaml` はエージェントのConfigMapの `receivers.receiver_creator.receivers.apache` の下にマージされます。そのため、一致するApache Podが現れるとすぐに、エージェントは自動的に `/server-status?auto` からのメトリクス収集を開始します。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
