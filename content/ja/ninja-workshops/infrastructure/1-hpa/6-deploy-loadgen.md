---
title: ロードジェネレーターのデプロイ
linkTitle: 6. ロードジェネレーターのデプロイ
weight: 6
---

それでは、`apache-hpa` Podに負荷をかけてみましょう。これを行うには、クライアントとして動作する別のPodを起動します。このPodは無限ループで実行され、`apache-hpa-svc` サービスにHTTP `GET` リクエストを送信し続けます。

## 1. loadgen YAML の確認

{{% exercise title="ロードジェネレーターの確認とデプロイ" %}}

`~/workshop/k3s/loadgen.yaml` を確認します

```bash
cat ~/workshop/k3s/loadgen.yaml
```

このマニフェストは、`busybox` の2つのレプリカを持つ `ReplicaSet` を作成します。各レプリカは `apache-hpa-svc` にHTTPリクエストを送信し続けます

```yaml
apiVersion: apps/v1
kind: ReplicaSet
metadata:
  name: loadgen
  labels:
    app: loadgen
spec:
  replicas: 2
  selector:
    matchLabels:
      app: loadgen
  template:
    metadata:
      name: loadgen
      labels:
        app: loadgen
    spec:
      containers:
      - name: infinite-calls
        image: busybox
        command:
        - /bin/sh
        - -c
        - "while true; do wget -q -O- http://apache-hpa-svc.apache.svc.cluster.local; done"
```

`loadgen` Namespaceを作成し、ロードジェネレーターをデプロイします

```bash
kubectl create namespace loadgen
kubectl apply -f ~/workshop/k3s/loadgen.yaml --namespace loadgen
```

`loadgen` NamespaceでPodが実行されていることを確認します

```bash
kubectl get pods -n loadgen
```

{{< quiz question="loadgenを開始すると、Apache Navigatorのどのメトリクスが大幅に増加しますか？" >}}
{{< quiz-option correct=true >}}リクエストレート（requests/sec）、アクティブなワーカー数、PodのCPU使用率。{{< /quiz-option >}}
{{< quiz-option >}}メモリ使用量のみ。リクエストは単純なHTTP GETなので、CPUは横ばいのままです。{{< /quiz-option >}}
{{< quiz-option >}}Podの再起動回数。Apacheが負荷によってクラッシュするためです。{{< /quiz-option >}}
{{< quiz-feedback >}}
`GET /` リクエストのたびに `apache-hpa` のCPUを消費するCGIハンドラーが実行されるため、リクエストのスループット、ビジー状態のワーカー数、コンテナのCPU使用量が増加します。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

## 2. ロードジェネレーターのスケール

`ReplicaSet` は、指定された数の同一のPodレプリカを常に維持します。Podが失敗すると新しいPodを作成し、希望するレプリカ数を増やすとスケールアップし、減らすとスケールダウンします。

{{% exercise title="loadgenを4レプリカにスケール" %}}

`loadgen` ReplicaSetを4レプリカにスケールします

```bash
kubectl scale replicaset/loadgen --replicas 4 -n loadgen
```

コマンドラインとSplunk Observability Cloudの両方からレプリカが実行されていることを確認します

```bash
kubectl get replicaset loadgen -n loadgen
```

![ReplicaSet](../images/k8s-workload-replicaset.webp)

ロードジェネレーターを2〜3分間実行し、**Kubernetes Navigator** と **Apache Navigator** でCPUとリクエストのメトリクスへの影響を観察します。

{{% /exercise %}}
