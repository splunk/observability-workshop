---
title: Horizontal Pod Autoscaling (HPA) のセットアップ
linkTitle: 7. HPA のセットアップ
weight: 7
---

Kubernetesでは、`HorizontalPodAutoscaler` がワークロードリソース（`Deployment` や `StatefulSet` など）を自動的に更新し、需要に合わせてPodの数をスケーリングします。

水平スケーリングは、負荷の増加に対してPodを追加することで対応します。これは、既存のPodにより多くのCPUやメモリを割り当てる垂直スケーリングとは異なります。

負荷が減少し、レプリカ数が `minReplicas` を超えている場合、HorizontalPodAutoscalerはワークロードをスケールダウンします。

## 1. HPA のセットアップ

{{% exercise title="hpa.yamlの確認と適用" %}}

`~/workshop/k3s/hpa.yaml` を確認します

```bash
cat ~/workshop/k3s/hpa.yaml
```

このマニフェストは、`apache-hpa` StatefulSetを対象とするHPAを作成します

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: apache-hpa
  namespace: apache
spec:
  maxReplicas: 4
  metrics:
  - type: Resource
    resource:
      name: cpu
      target:
        averageUtilization: 50
        type: Utilization
  - type: Resource
    resource:
      name: memory
      target:
        averageUtilization: 75
        type: Utilization
  minReplicas: 1
  scaleTargetRef:
    apiVersion: apps/v1
    kind: StatefulSet
    name: apache-hpa
```

適用すると、`apache-hpa` は、平均CPU使用率がリクエスト（`500m`）の50% を超えるか、平均メモリ使用率がリクエスト（`16Mi`）の75% を超えると、1〜4 Podの範囲で自動スケールします。

HPAを適用し、そのステータスを確認します

```bash
kubectl apply -f ~/workshop/k3s/hpa.yaml
kubectl get hpa -n apache
```

Kubernetes Navigatorの **Workloads** または **Node Detail** タブを開き、`apache-hpa` がスケールアウトする様子（`apache-hpa-1`、`apache-hpa-2`、`apache-hpa-3`）を確認します。次に、**Apache web servers (OTel) Navigator** でスループットがどのように変化するかを確認します。

{{% /exercise %}}

## 2. HPA レプリカ数の増加

{{% exercise title="maxReplicasを24に増やしてHPAの安定化を観察する" %}}

HPAを編集し、`maxReplicas` を `4` から `24` に増やします

```bash
kubectl edit hpa apache-hpa -n apache
```

保存して終了します（`Esc` を押してから `:wq!` を入力します）。HPAがスケールアウトし、Splunk Observability Cloudのメトリクスが更新されるまで2〜3分待ってから、`kubectl get hpa -n apache`、`kubectl get pods -n apache`、およびKubernetes Navigatorの **HPA** ビューを確認します。

{{< quiz question="maxReplicasを24に増やした後、HPAが24レプリカすべてに達する前にスケーリングを停止するのはなぜですか？" >}}
{{< quiz-option >}}StatefulSetは16レプリカを超えてスケールできないため。{{< /quiz-option >}}
{{< quiz-option correct=true >}}レプリカを追加すると負荷がより多くのPodに分散され、平均CPU使用率が目標の50% まで下がるため（または、クラスターの割り当て可能なCPUが不足し、余分なPodがPendingのままになるため）。{{< /quiz-option >}}
{{< quiz-option >}}HPAはloadgenのレプリカ数までしかPodをスケールしないため。{{< /quiz-option >}}
{{< quiz-feedback >}}
HPAがレプリカを追加すると、`loadgen` からの一定の負荷がより多くの `apache-hpa` Podに分散され、平均CPU使用率が目標の `50%` 付近で落ち着きます。そのため、HPAは `24` レプリカすべてを無条件に使い切るのではなく、需要が満たされた時点でスケーリングを停止します。割り当て可能なCPUが少ない小規模なクラスターでは、ノードに収まらないPodは、容量が追加されるか負荷が下がるまで `Pending` のままになります。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

**おめでとうございます！** ワークショップが完了しました。
