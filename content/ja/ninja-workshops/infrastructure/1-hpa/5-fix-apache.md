---
title: Apache の問題の修正
linkTitle: 5. Apache の問題の修正
weight: 5
---

## 1. Kubernetes リソース

特に本番環境のKubernetesクラスターでは、CPUとメモリは貴重なリソースです。クラスター運用者は通常、Podが必要とするCPUとメモリを指定するよう求めます。これにより、スケジューラーは十分な容量のあるノードにPodを配置できます。

これは、コンテナの仕様に `resources` セクションを追加することで行います

```yaml
resources:
  limits:         # Maximum amount of CPU & memory for peak use
    cpu: "8"      # Maximum of 8 CPU cores allowed at peak use
    memory: "4Mi" # Maximum allowed 4 MiB of memory
  requests:       # Expected amount of CPU & memory for normal use
    cpu: "6"      # Requesting 6 CPU cores
    memory: "2Mi" # Requesting 2 MiB of memory
```

詳細については、こちらを参照してください: [**Resource Management for Pods and Containers**](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/)

コンテナがメモリの `limit` を超えると、Kubernetesはノード上の他のワークロードを保護するために、コンテナを強制終了して再起動します（`OOMKilled`）。

Podの `requests` を満たすだけの未割り当てのCPUまたはメモリがどのノードにもない場合、スケジューラーは容量が空くまでPodを `Pending` 状態のままにします。

## 2. CPU リクエストの修正

{{% exercise title="CPUのリクエストとリミットを下げる" %}}

変更を加える前に、Splunk Observability Cloudの **Alerts & Detectors** で、`apache` Namespaceに対してどのディテクターが発火したかを確認します（Kubernetes NavigatorやLog Observerでも確認できます）。

`~/workshop/k3s/apache-hpa.yaml` を編集して、CPUリソースを削減します

```bash
vim ~/workshop/k3s/apache-hpa.yaml
```

`resources` セクションを見つけて、CPU limitを `1` に、CPU requestを `0.5` に設定します

```yaml
resources:
  limits:
    cpu: "1"
    memory: "4Mi"
  requests:
    cpu: "0.5"
    memory: "2Mi"
```

ファイルを保存します（`Esc` を押してから `:wq!` を入力します）。

StatefulSetを削除して再作成し、Kubernetesが新しいCPUリクエストで `apache-hpa-0` をスケジュールするようにします（StatefulSetの `RollingUpdate` コントローラーは、`Pending` のままになっているPodを置き換えません）

```bash
kubectl delete -f ~/workshop/k3s/apache-hpa.yaml -n apache
kubectl apply -f ~/workshop/k3s/apache-hpa.yaml -n apache
```

変更が適用されたことを確認します

```bash
kubectl describe statefulset apache-hpa -n apache
```

ターミナル（`kubectl get pods -n apache`）とSplunk Observability CloudでPodのステータスを監視します。

{{< quiz question="CPUリクエストを修正した後、apache-hpa-0 Podが正常な状態を維持できないのはなぜですか？" >}}
{{< quiz-option >}}0.5 CPUのリクエストでも、ノードに対してまだ大きすぎるため。{{< /quiz-option >}}
{{< quiz-option correct=true >}}4MiのメモリリミットがApacheには低すぎるため、コンテナがOOMKilledになり、CrashLoopBackOffに陥るため。{{< /quiz-option >}}
{{< quiz-option >}}Apacheのサービスが誤ったポートでリッスンしているため。{{< /quiz-option >}}
{{< quiz-feedback >}}
CPUリクエストを下げるとPodはノードにスケジュールされますが、すぐに `4Mi` のメモリリミットを超えてしまいます（`OOMKilled`）。そのため、Podは再起動を繰り返し、Apacheのメトリクスが途切れます。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

## 3. メモリリミットの修正

{{% exercise title="メモリのリクエストとリミットを増やす" %}}

StatefulSetを直接編集して、負荷がかかった状態でもApacheが動作できるだけのメモリを割り当てます

```bash
kubectl edit statefulset apache-hpa -n apache
```

`resources` セクションを以下のように更新します

```yaml
resources:
  limits:
    cpu: "1"
    memory: 32Mi
  requests:
    cpu: 500m
    memory: 16Mi
```

保存して終了します（`Esc` を押してから `:wq!` を入力します）。`apache-hpa-0` は `CrashLoopBackOff` のままになっているため、Podを削除して、StatefulSetが更新されたメモリリミットですぐに再作成するようにします

```bash
kubectl delete pod apache-hpa-0 -n apache
```

Podが **Running** で正常であることを確認します

```bash
kubectl get pods -n apache
kubectl describe statefulset apache-hpa -n apache
```

**Apache web servers (OTel) Navigator**（`k8s.cluster.name = <your_cluster>` でフィルタリング）で、メトリクスが安定して送信されるようになったことを確認します。

{{% /exercise %}}
