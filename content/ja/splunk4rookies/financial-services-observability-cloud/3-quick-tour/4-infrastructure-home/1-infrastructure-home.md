---
title: Infrastructure ナビゲーター
linkTitle: 4.1 Infrastructure ナビゲーター
weight: 2
hidden: true
---

メインメニューの **Infrastructure** をクリックします。Infrastructureホームページは4つのセクションで構成されています。

![Infra main](../images/infrastructure-main.webp)

1. **オンボーディングペイン:** Splunk Infrastructure Monitoringを使い始めるためのトレーニング動画とドキュメントへのリンクです。
2. **時間とフィルターのペイン:** 時間ウィンドウです（トップレベルでは設定できません）。
3. **インテグレーションペイン:** Splunk Observability Cloudにメトリクスを送信しているすべてのテクノロジーの一覧です。
4. **タイルペイン:** 監視対象のサービスの総数をインテグレーション別に表示します。

Infrastructureペインでは、関心のあるインフラストラクチャやテクノロジーを選択できます。さっそくやってみましょう。

{{% exercise %}}

* インテグレーションペイン **(3)** の **Containers** セクションで、調べたいテクノロジーとして **Kubernetes** を選択します。
* **K8s Nodes** と **K8s Workloads** の2つのタイルが表示されます。
* 各タイルの下部には履歴グラフが、上部には発生したアラートの通知が表示されます。すべてのタイルにわたるこの追加情報から、インフラストラクチャの健全性を大まかに把握できます。
* **K8s Nodes** タイルをクリックします。
* 1つ以上のKubernetesクラスターが表示されます。
* {{% button %}}Add filters{{% /button %}} ボタンをクリックします。`k8s.cluster.name` と入力し、検索結果をクリックします。
* 一覧から **[NAME OF WORKSHOP]-k3s-cluster** を選択し、{{% button style="blue" %}}Apply Filter{{% /button %}} ボタンをクリックします。

  ![cluster](../images/k8s-cluster.webp)

* Kubernetesナビゲーターは色で健全性を示します。ご覧のとおり、2つのPod（サービス）が異常で、Failed状態になっています **(1)**。残りは正常に稼働しています。これは共有Kubernetes環境では珍しいことではないため、ワークショップでもこの状況を再現しています。
* 横にある **Nodes dependencies** **(2)** の下のタイル、特にMySQLとRedisのタイルに注目してください。これらは、このeコマースアプリケーションが使用している2つのデータベースです。

{{% /exercise %}}

{{% notice title="ノードの依存関係" style="info" %}}

OpenTelemetry Collectorで監視するように設定されていれば、選択したノード上で動作しているサービスがUIに表示されます。

{{% /notice %}}

{{% exercise %}}

* **Redis** タイルをクリックすると、**Redis instances** ナビゲーターに移動します。**REDIS INSTANCE** の下で **redis-[NAME OF WORKSHOP]** をクリックします。
* **Redis instance** に移動します。このナビゲーターには、eコマースサイトで稼働中のRedisインスタンスのメトリクスデータのチャートが表示されます。
  ![redis](../images/redis-2.webp)
{{< quiz question="このビューにあるInstance dependenciesタイルの名前は何ですか？" >}}
{{< quiz-option correct=true >}}Kubernetes{{< /quiz-option >}}
{{< quiz-option >}}依存関係タイルはない。{{< /quiz-option >}}
{{< quiz-option >}}MySQLタイルだけがある。{{< /quiz-option >}}
{{< quiz-feedback >}}
**はい、Kubernetes のタイルがあります。**
{{< /quiz-feedback >}}
{{< /quiz >}}

* タイルをクリックするとKubernetesナビゲーターに戻ります。今回はPodレベルで、Redisサービスを実行しているPodが表示されます。
* クラスターレベルに戻るには、画面上部の **Cluster** リンク **(1)** をクリックします。

![node](../images/node-link.webp)

{{% /exercise %}}

これで **Splunk Observability Cloud** のツアーは終わりです。

仮想の 💶 をどうぞ。eコマースサイト「Online Boutique」に行って、買い物をしてみましょう。
