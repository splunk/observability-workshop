---
title: Kubernetes への OpenTelemetry Collector のデプロイ
linkTitle: 1. OTel Collector のデプロイ
weight: 1
---

## 1. EC2 インスタンスへの接続

Mac、Linux、またはWindowsデバイスからSSHを使用してワークショップインスタンスに接続できます。インストラクターから提供されたシートへのリンクを開いてください。このシートには、ワークショップインスタンスのIPアドレスとパスワードが記載されています。

{{% notice style="info" %}}
ワークショップインスタンスには、このワークショップ用の正しい **Access Token** と **Realm** が事前設定されています。これらを設定する必要はありません。
{{% /notice %}}

## 2. Helm を使用した Splunk OTel のインストール

{{% exercise title="Splunk OpenTelemetry Collectorのインストール" %}}

Splunk Helmチャートを使用してOpenTelemetry Collectorをインストールします。まず、Splunk Helmチャートリポジトリを追加して更新します

{{< tabs >}}
{{% tab title="helm repo add" %}}

```bash
helm repo add splunk-otel-collector-chart https://signalfx.github.io/splunk-otel-collector-chart && helm repo update
```

{{% /tab %}}
{{% tab title="helm repo add output" %}}

```text
Using ACCESS_TOKEN=<REDACTED>
Using REALM=eu0
"splunk-otel-collector-chart" has been added to your repositories
Using ACCESS_TOKEN=<REDACTED>
Using REALM=eu0
Hang tight while we grab the latest from your chart repositories...
...Successfully got an update from the "splunk-otel-collector-chart" chart repository
Update Complete. ⎈Happy Helming!⎈
```

{{% /tab %}}
{{< /tabs >}}

以下のコマンドでOpenTelemetry Collector Helmチャートをインストールします（**編集しないでください**）

{{< tabs >}}
{{% tab title="helm install" %}}

```bash
helm install splunk-otel-collector --version {{< latest-otel-version >}} \
--set="splunkObservability.realm=$REALM" \
--set="splunkObservability.accessToken=$ACCESS_TOKEN" \
--set="clusterName=$INSTANCE-k3s-cluster" \
--set="splunkPlatform.endpoint=$HEC_URL" \
--set="splunkPlatform.token=$HEC_TOKEN" \
--set="splunkPlatform.index=splunk4rookies-workshop" \
splunk-otel-collector-chart/splunk-otel-collector \
-f ~/workshop/k3s/otel-collector.yaml
```

{{% /tab %}}
{{< /tabs >}}

{{% /exercise %}}

## 3. デプロイの確認

{{% exercise title="CollectorのPodが実行中であることの確認" %}}

`kubectl get pods` を実行してデプロイの進行状況を監視できます。通常、約30秒後に新しいPodが起動して実行中であることが報告されます。

続行する前に、ステータスが **Running** と報告されていることを確認してください。

{{< tabs >}}
{{% tab title="kubectl get pods" %}}

```bash
kubectl get pods
```

{{% /tab %}}
{{% tab title="kubectl get pods Output" %}}

```text
NAME                                                         READY   STATUS    RESTARTS   AGE
splunk-otel-collector-agent-ks9jn                            1/1     Running   0          27s
splunk-otel-collector-agent-lqs4j                            0/1     Running   0          27s
splunk-otel-collector-agent-zsqbt                            1/1     Running   0          27s
splunk-otel-collector-k8s-cluster-receiver-76bb6b555-7fhzj   0/1     Running   0          27s
```

{{% /tab %}}
{{< /tabs >}}

`helm` インストールで設定されたラベルを使用してログを追跡します（終了するには `ctrl + c` を押します）

{{< tabs >}}
{{% tab title="kubectl logs" %}}

```bash
kubectl logs -l app=splunk-otel-collector -f --container otel-collector
```

{{% /tab %}}
{{< /tabs >}}

または、インストール済みの `k9s` ターミナルUIを使用します

![k9s](../images/k9s.webp)

{{% /exercise %}}

{{% notice title="失敗したインストールの削除" style="warning" %}}
Splunk OpenTelemetry Collectorのインストールでエラーが発生した場合は、以下のコマンドを使用してインストールを削除し、やり直すことができます

``` sh
helm delete splunk-otel-collector
```

{{% /notice %}}
