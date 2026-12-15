---
title: OpenTelemetry Collector のインストール
linkTitle: 7. OpenTelemetry Collector のインストール
weight: 7
time: 5 minutes
---

このセクションでは、clusterReceiverのみを有効にしたOpenTelemetry Collectorをインストールします（ワークショップ参加者は自分のNamespaceに独自のエージェントをインストールします）。
次に、このCollectorのインストールによって作成されたClusterRoleを、各ワークショップ参加者のNamespaceにバインドします。

## OpenTelemetry Collector のインストール

まず、Collector用の新しいプロジェクトを作成し、そのプロジェクトに切り替えます。

```bash
oc new-project admin-otel
```

Splunk OpenTelemetry Collector for KubernetesのHelmチャートリポジトリを追加します。

```bash
helm repo add splunk-otel-collector-chart https://signalfx.github.io/splunk-otel-collector-chart
````

リポジトリが最新であることを確認します。

```bash
helm repo update
````

`./admin-otel-collector/admin-otel-collector-values.yaml` ファイルを確認します。このファイルを使用してOpenTelemetry Collectorをインストールします。

Collectorのデータ送信先となるSplunk環境を設定するための環境変数を設定します。

``` bash
export CLUSTER_NAME=ai-pod-workshop-admin
export ENVIRONMENT_NAME=ai-pod-workshop-admin
export SPLUNK_ACCESS_TOKEN=<your access token for Splunk Observability Cloud>
export SPLUNK_REALM=<your realm for Splunk Observability Cloud i.e. us0, us1, eu0, etc.>
```

次に、以下のコマンドを使用してCollectorをインストールします。

```bash
helm install splunk-otel-collector \
  --set="clusterName=$CLUSTER_NAME" \
  --set="environment=$ENVIRONMENT_NAME" \
  --set="splunkObservability.accessToken=$SPLUNK_ACCESS_TOKEN" \
  --set="splunkObservability.realm=$SPLUNK_REALM" \
  -f ./admin-otel-collector/admin-otel-collector-values.yaml \
  -n admin-otel \
  splunk-otel-collector-chart/splunk-otel-collector
```

以下のコマンドを実行して、すべてのCollector Podが実行中であることを確認します。

````
oc get pods -n admin-otel

NAME                                                          READY   STATUS    RESTARTS   AGE
splunk-otel-collector-k8s-cluster-receiver-7b7f5cdc5b-rhxsj   1/1     Running   0          6m40s
````

## 各ワークショップ参加者のサービスアカウント作成と ClusterRole へのバインド

``` bash
for i in {1..30}; do
  ns="workshop-participant-$i"

  oc get ns "$ns" >/dev/null 2>&1 || continue
  oc -n "$ns" create sa splunk-otel-collector 2>/dev/null || true

  oc apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: splunk-otel-collector-${ns}
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: splunk-otel-collector
subjects:
- kind: ServiceAccount
  name: splunk-otel-collector
  namespace: ${ns}
EOF
done
```

また、各NamespaceのServiceAccountにSecurityContextConstraint（SCC）を付与する必要があります。

``` bash
for i in {1..30}; do
  ns="workshop-participant-$i"
  oc get ns "$ns" >/dev/null 2>&1 || continue
  oc -n "$ns" adm policy add-scc-to-user splunk-otel-collector -z splunk-otel-collector
done
```
