---
title: AI POD ダッシュボードの確認
linkTitle: 7. AI POD ダッシュボードの確認
weight: 7
time: 10 minutes
---

このセクションでは、Splunk Observability CloudのAI PODダッシュボードを確認し、NVIDIA、Pure Storage、およびWeaviateからのデータが期待通りに取得されていることを確認します。

## OpenTelemetry Collector の設定を更新する

以下のHelmコマンドを実行して、Collectorの設定変更を適用できます

``` bash
{ [ -z "$CLUSTER_NAME" ] || \
  [ -z "$ENVIRONMENT_NAME" ] || \
  [ -z "$USER_NAME" ]; } && \
  echo "Error: Missing variables" || \
  helm upgrade splunk-otel-collector \
  --set="clusterName=$CLUSTER_NAME" \
  --set="environment=$ENVIRONMENT_NAME" \
  --set="splunkObservability.accessToken=$ACCESS_TOKEN" \
  --set="splunkObservability.realm=$REALM" \
  -f ./otel-collector-values.yaml \
  -n $USER_NAME \
  splunk-otel-collector-chart/splunk-otel-collector
```

> 注意: `Missing variables` というエラーが表示された場合は、環境変数を再度定義する必要があります。以下のコマンドを実行する前に、参加者番号を追加してください
>
> ``` bash
> export PARTICIPANT_NUMBER=<your participant number>
> export USER_NAME=workshop-participant-$PARTICIPANT_NUMBER
> export CLUSTER_NAME=ai-pod-$USER_NAME
> export ENVIRONMENT_NAME=ai-pod-$USER_NAME
> export SPLUNK_INDEX=splunk4rookies-workshop
> ```

## AI POD 概要ダッシュボードタブの確認

Splunk Observability Cloudで `Dashboards` に移動し、`Built-in dashboard groups` に含まれている `Cisco AI PODs Dashboard` を検索してください。ダッシュボードがOpenShiftクラスター名でフィルタリングされていることを確認してください。チャートは以下の例のように表示されるはずです

![Kubernetes Pods](../../images/Cisco-AI-Pod-dashboard.png)

## Pure Storage ダッシュボードタブの確認

`PURE STORAGE` タブに移動し、ダッシュボードがOpenShiftクラスター名でフィルタリングされていることを確認してください。チャートは以下の例のように表示されるはずです

![Pure Storage Dashboard](../../images/PureStorage.png)

## Weaviate Infrastructure Navigator の確認

WeaviateはAI PODにデフォルトで含まれていないため、すぐに使えるAI PODダッシュボードには含まれていません。代わりに、Infrastructure Navigatorの1つを使用してWeaviateのパフォーマンスデータを確認できます。

Splunk Observability Cloudで `Infrastructure` -> `AI Frameworks` -> `Weaviate` に移動してください。対象の `k8s.cluster.name` でフィルタリングし、以下の例のようにNavigatorが表示されていることを確認してください

![Kubernetes Pods](../../images/WeaviateNavigator.png)
