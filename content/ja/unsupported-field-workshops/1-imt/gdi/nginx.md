---
title: K3s への NGINX のデプロイ
linkTitle: 2.1 NGINX のデプロイ
menuPost: " <i class='fa fa-user-ninja'></i>"
weight: 3
---

* NGINX ReplicaSetをK3sクラスターにデプロイし、NGINXのデプロイメントが検出されることを確認します。
* 負荷テストを実行してメトリクスを生成し、そのメトリクスがSplunk Observability Cloudに送信されていることを確認します！

---

## 1. NGINX の起動

Splunk UIで **WORKLOADS** タブを選択し、実行中のPodの数を確認します。クラスター上のワークロードの概要が表示されます。

![Workload Agent](../../images/k8s-workloads.png)

デフォルトのKubernetes Podの中に、ノードごとに1つのエージェントコンテナが実行されていることに注目してください。この1つのコンテナが、このノードにデプロイされるすべてのPodとサービスを監視します！

次に、**MAP** タブを選択し、もう一度自分のクラスターを選択して、デフォルトのクラスターノードビューに戻ります。

AWS/EC2またはMultipassのシェルセッションで、`nginx` ディレクトリに移動します。

{{< tabs >}}
{{% tab title="Change Directory" %}}

```bash
cd ~/workshop/k3s/nginx
```

{{% /tab %}}
{{< /tabs >}}
  
---

## 2. NGINX のデプロイメントの作成

`nginx.conf` ファイルを使用してNGINXのConfigMap[^1] を作成します。

{{< tabs >}}
{{% tab title="Kubectl Configmap Create" %}}

```bash
kubectl create configmap nginxconfig --from-file=nginx.conf
```

{{% /tab %}}
{{% tab title="Kubectl Create Configmap Output" %}}
configmap/nginxconfig created
{{% /tab %}}
{{< /tabs >}}

続いて、デプロイメントを作成します。

{{< tabs >}}
{{% tab title="Kubectl Create Deployment" %}}

```bash
kubectl create -f nginx-deployment.yaml
```

{{% /tab %}}
{{% tab title="Kubectl Create Deployment Output" %}}
deployment.apps/nginx created
service/nginx created
{{% /tab %}}
{{< /tabs >}}

次に、NGINXに対する負荷テストを作成するためのオープンソースツールであるLocust[^2] をデプロイします。

{{< tabs >}}
{{% tab title="Kubectl Create Deployment" %}}

```bash
kubectl create -f locust-deployment.yaml
```

{{% /tab %}}
{{% tab title="Kubectl Create Deployment Output" %}}
deployment.apps/nginx-loadgenerator created
service/nginx-loadgenerator created
{{% /tab %}}
{{< /tabs >}}

デプロイメントが成功し、LocustとNGINXのPodが実行されていることを確認します。

Splunk UIを開いている場合は、新しいPodが起動し、コンテナがデプロイされていく様子が表示されます。

PodがRunning状態に移行するまでの時間は20秒程度です。Splunk UIでは、以下のスクリーンショットのようなクラスターが表示されます。

![back to Cluster](../../images/cluster.png)

もう一度 **WORKLOADS** タブを選択すると、NGINX用の新しいReplicaSetとデプロイメントが追加されていることがわかります。

![NGINX loaded](../../images/k8s-workloads-nginx.png)

---

シェルでも確認してみましょう。

{{< tabs >}}
{{% tab title="Kubectl Get Pods" %}}

```bash
kubectl get pods
```

{{% /tab %}}
{{% tab title="Kubectl Get Pods Output" %}}
NAME                                                          READY   STATUS    RESTARTS   AGE
splunk-otel-collector-k8s-cluster-receiver-77784c659c-ttmpk   1/1     Running   0          9m19s
splunk-otel-collector-agent-249rd                             1/1     Running   0          9m19s
svclb-nginx-vtnzg                                             1/1     Running   0          5m57s
nginx-7b95fb6b6b-7sb9x                                        1/1     Running   0          5m57s
nginx-7b95fb6b6b-lnzsq                                        1/1     Running   0          5m57s
nginx-7b95fb6b6b-hlx27                                        1/1     Running   0          5m57s
nginx-7b95fb6b6b-zwns9                                        1/1     Running   0          5m57s
svclb-nginx-loadgenerator-nscx4                               1/1     Running   0          2m20s
nginx-loadgenerator-755c8f7ff6-x957q                          1/1     Running   0          2m20s
{{% /tab %}}
{{< /tabs >}}

---

## 3. Locust の負荷テストの実行

オープンソースの負荷生成ツールであるLocustは、EC2インスタンスのIPアドレスの8083番ポートで利用できます。Webブラウザで新しいタブを開いて `http://{==EC2-IP==}:8083/` にアクセスすると、Locustが実行されていることを確認できます。

![Locust](../../images/nginx-locust.png)

**Spawn rate** を2に設定し、**Start Swarming** をクリックします。

![Locust Spawn Rate](../../images/nginx-locust-spawn-rate.png)

これにより、アプリケーションに緩やかな負荷が継続的にかかり始めます。

![Locust Statistics](../../images/nginx-locust-statistics.png)

上のスクリーンショットのとおり、ほとんどのリクエストは失敗として報告されます。背後のアプリケーションをまだデプロイしていないため、これは想定どおりです。それでもNGINXはアクセスの試行を報告しているので、そのメトリクスを確認できるはずです。

**Dashboards → Built-in Dashboard Groups  → NGINX → NGINX Servers** を選択して、UIにメトリクスが表示されていることを確認します。**Overrides** フィルターで `k8s.cluster.name:` を使用し、ターミナルで `echo $INSTANCE-k3s-cluster` を実行して返されるクラスター名を探します。

![NGINX Dashboard](../../images/nginx-dashboard.png)

[^1]: ConfigMapは、機密性のないデータをキーと値のペアで保存するために使用されるAPIオブジェクトです。Podは、ConfigMapを環境変数、コマンドライン引数、またはボリューム内の設定ファイルとして利用できます。ConfigMapを使用すると、環境固有の設定をコンテナイメージから切り離せるため、アプリケーションの移植が容易になります。

[^2]: [Locust とは？](https://locust.io/)
