---
title: Apache のデプロイ
linkTitle: 4. Apache のデプロイ
weight: 4
---

## 1. Apache デプロイメント YAML の確認

{{% exercise title="apache-hpa.yamlの確認" %}}

YAMLファイル `~/workshop/k3s/apache-hpa.yaml` を確認し、以下のコマンドで内容を検証します

```bash
cat ~/workshop/k3s/apache-hpa.yaml
```

このファイルは、`ghcr.io/splunk/apache-hpa` イメージ（`mod_status` を有効にした軽量なApache `httpd` サーバーと、リクエストごとにCPUを消費する小さなGo CGIエンドポイントを含むもの）の単一レプリカを持つ `StatefulSet` と、ポート80を公開する `Service` を定義しています。

ApacheのようなWebサーバーは通常ステートレス（永続ストレージを必要としない）ですが、このワークロードを `StatefulSet` としてデプロイすると、各レプリカに予測可能な連番のPod名（`apache-hpa-0`、`apache-hpa-1` など）が付けられるため、ワークショップ中にスケーリングの様子を追いやすくなります。

```yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: apache-hpa
spec:
  updateStrategy:
    type: RollingUpdate
  selector:
    matchLabels:
      run: apache-hpa
  serviceName: "apache-hpa-svc"
  replicas: 1
  template:
    metadata:
      labels:
        run: apache-hpa
    spec:
      containers:
      - name: apache-hpa
        image: ghcr.io/splunk/apache-hpa:latest
        ports:
        - containerPort: 80
        resources:
          limits:
            cpu: "8"
            memory: "4Mi"
          requests:
            cpu: "6"
            memory: "2Mi"

---
apiVersion: v1
kind: Service
metadata:
  name: apache-hpa-svc
  labels:
    run: apache-hpa
spec:
  ports:
  - port: 80
  selector:
    run: apache-hpa
```

{{% /exercise %}}

## 2. Apache のデプロイ

{{% exercise title="apache Namespaceの作成とapache-hpaのデプロイ" %}}

`apache` Namespaceを作成し、Apacheアプリケーションをクラスターにデプロイします

```bash
kubectl create namespace apache
kubectl apply -f ~/workshop/k3s/apache-hpa.yaml -n apache
```

StatefulSetが作成されたことを確認します

```bash
kubectl get statefulset -n apache
```

Splunk Observability Cloudで **Apache web servers (OTel) Navigator** と **Log Observer** を確認します。Log Observerでは、`k8s.namespace.name = apache` と `k8s.cluster.name = <your_cluster>` でフィルタリングします。

{{< quiz question="Apache web servers (OTel) Navigatorにまだメトリクスが表示されないのはなぜですか？" >}}
{{< quiz-option >}}Apache OTelレシーバーのルールが誤ったポートを指しているため。{{< /quiz-option >}}
{{< quiz-option correct=true >}}クラスターに6 CPUのリクエストを満たすだけのCPUがないため、apache-hpa-0 PodがPendingのままになっているため。{{< /quiz-option >}}
{{< quiz-option >}}apache NamespaceがOpenTelemetry Collectorの対象から除外されているため。{{< /quiz-option >}}
{{< quiz-feedback >}}
Log Observer（および `kubectl describe pod apache-hpa-0 -n apache`）には `FailedScheduling` が表示されます。このPodは `6` CPUをリクエストしていますが、これはワークショップのノードで利用可能なCPUを超えているため、Podは起動せず、Apacheのメトリクスも報告されません。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
