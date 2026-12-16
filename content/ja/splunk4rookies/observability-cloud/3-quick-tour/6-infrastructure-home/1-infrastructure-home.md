---
title: Infrastructureナビゲーター
linkTitle: 6.1 Infrastructureナビゲーター
weight: 2
hidden: true
---

メインメニューの**Infrastructure**をクリックすると、Infrastructureホームページが表示されます。このページは4つの異なるセクションで構成されています。

![Infra main](../images/infrastructure-main.webp)

1. **オンボーディングペイン:** Splunk Infrastructure Monitoringの使用を開始するためのトレーニングビデオとドキュメントへのリンク。
2. **時間とフィルターペイン:** 時間ウィンドウ（トップレベルでは設定できません）
3. **インテグレーションペイン:** Splunk Observability Cloudにメトリクスを送信しているすべてのテクノロジーのリスト。
4. **タイルペイン:** インテグレーション別に分類された、監視されているサービスの総数。

Infrastructureペインを使用して、関心のあるInfrastructure/テクノロジーを選択できます。早速試してみましょう。

{{% exercise title="Kubernetesナビゲーターを探索する" %}}

- インテグレーションペイン（**3**）の**Containers**セクションで、調査したいテクノロジーとして**Kubernetes**を選択します。
- すると、**K8s Nodes**と**K8s Workloads**の2つのタイルが表示されます。
- 各タイルの下部には履歴グラフが表示され、上部にはアラートが発生した通知が表示されます。すべてのタイルで、各タイルのこの追加情報により、Infrastructureの健全性の良い概要が得られます。
- **K8s Nodes**タイルをクリックします。
- Kubernetesクラスターの表示が一つ以上表示されます。
- {{% button %}}Add filters{{% /button %}}ボタンをクリックします。`k8s.cluster.name` と入力し、検索結果をクリックします。
- リストから **[ワークショップ名]-k3s-cluster** を選択し、{{% button style="blue" %}}Apply Filter{{% /button %}}ボタンをクリックします。

  ![cluster](../images/k8s-cluster.webp)

- Kubernetesナビゲーターは色を使用して健全性を示します。ご覧のように、失敗状態（**1**）にある2つの不健全なPodまたはサービスがあります。残りは健全で実行中です。これは共有Kubernetes環境では珍しくないため、ワークショップ用にこの状況を再現しました。
- 側面のタイル、特に**Nodes dependencies**（**2**）の下のMySQLとRedisのタイルに注目してください。これらは私たちのEコマースアプリケーションで使用されている2つのデータベースです。

{{% /exercise %}}

{{% notice title="ノード依存関係" style="info" %}}

UIでは、OpenTelemetry Collectorによって監視するよう設定されている場合、選択したノードで実行されているサービスが表示されます。

{{% /notice %}}

{{% exercise title="Redisインスタンスナビゲーターを開く" %}}

- **Redis**タイルをクリックすると、**Redis instances**ナビゲーターに移動します。**REDIS INSTANCE**の下で **redis-[ワークショップ名]** をクリックします。
- これにより**Redis instance**に移動します。このナビゲーターでは、EコマースサイトのアクティブなRedisインスタンスからのメトリクスデータのチャートが表示されます。
  ![redis](../images/redis-2.webp)
{{< quiz question="このビューでInstance dependenciesに表示されているタイルの名前は何ですか？" >}}
{{< quiz-option correct=true >}}Kubernetes{{< /quiz-option >}}
{{< quiz-option >}}依存関係タイルはない。{{< /quiz-option >}}
{{< quiz-option >}}MySQLのタイルだけ。{{< /quiz-option >}}
{{< quiz-feedback >}}
**はい、Kubernetes のものがあります。**
{{< /quiz-feedback >}}
{{< /quiz >}}

- タイルをクリックすると、Kubernetesナビゲーターに戻りますが、今回はRedisサービスを実行しているPodを表示するPodレベルになります。
- クラスターレベルに戻るには、画面上部の**Cluster**リンク（**1**）をクリックするだけです。

![node](../images/node-link.webp)

{{% /exercise %}}

これで**Splunk Observability Cloud**のツアーは終了です。

仮想の 💶 を持って、私たちのEコマースサイト「Online Boutique」を見て、ショッピングをしましょう。
