---
title: Infrastructure 演習 - パート 2
linkTitle: パート 2
weight: 2
time: 10 minutes
---

これはInfrastructure Monitoring演習のパート2です。ここまでで単一のクラスターが表示されているはずです。

![Alt Cluster](../images/k8s-cluster.webp)

* Kubernetes Navigatorでは、クラスターは黒い線で囲まれた四角形で表されます。
* その中にノードまたはコンピュートエンジンを表す1つ以上の青い四角形が含まれています。
* さらにその中にPodを表す1つ以上の色付きボックスが含まれています（サービスが実行される場所です）。
* ご想像の通り、**green** は正常を意味し、**red** は問題があることを意味します。

赤いボックスまたはタイルが2つあるので、何が起きているのか、そしてこれがOnline Boutiqueサイトに影響するかどうかを確認しましょう。

{{% exercise %}}

* まず、作業する時間ウィンドウを過去15分に設定します。フィルターペインのタイムピッカーを **-4h** から **Last 15 minutes** に変更してください。
* マウスをクラスター、ノード、Pod（**green** と **red** の両方）の上にホバーしてください。
* 表示される情報ペインにオブジェクトの状態が表示されます。**red** のPodは **Pod Phase: Failed** と表示されていることに注意してください。これはクラッシュして動作していないことを意味します。
* クラスターに関する情報を提供するCluster Metricチャートを確認してください（クラスターイメージの下にあるチャートです）。メモリ消費量やノードあたりのPod数など、クラスターの全般的な健全性に関する情報が提供されます。
* **red** のPodに対してフラグは立ちません。クラッシュしたPodはKubernetesのパフォーマンスに影響しないためです。
* Splunk Kubernetes Analyzerがより有用な情報を提供してくれるか確認しましょう。**K8s Analyzer** をクリックしてください。
{{% notice title=" Spunk Kubernetes Analyzer" style="info" %}}

Splunk Kubernetes Analyzerは、Splunk Observability Cloudのバックグラウンドで実行されるスマートプロセスで、異常間の関係を検出するように設計されています。

{{% /notice %}}

* **K8s Analyzer** は、2つの **red** Podが類似していることを検出しているはずです（各行の後の2で示されます）。また、同じNamespaceで実行されていることも検出されます。
* K8s analyzerビューで、どのnamespaceか見つけられますか？（ヒント: `k8s.namespace.name` を探してください）。
* 次に、ノードレベルでもこれを確認したいので、ノードにドリルダウンします。まず、クラスターの上にマウスをホバーし、黒いクラスターラインの内側のノードの周りに青い線が表示され、左上に ![blue triangle ](../images/node-blue-traingle.webp?classes=inline) が見えるまで待ちます。
* 三角形をクリックしてください。ビューに各Pod内の小さなボックスが表示されるはずです。これらは実際のコードを実行するコンテナを表しています。*K8s Analyzer* がこの問題がノードレベルでも発生していることを確認するはずです。

![Analyser result](../images/k8s-analyser-result.webp?width=20vw)

* **K8s node** をクリックしてください。ノードメトリクスが表示されます。チャートを確認すると、development namespaceには2つのPodしかないことがわかります。
* フィルターペインで `k8s.namespace.name=development` でフィルタリングするとより見やすくなります。**# Total Pods** チャートには2つのPodのみが表示され、**Node Workload** チャートには *test-job* のみが表示されており、失敗しています。

{{% notice title="Spunk Kubernetes Analyzer" style="info" %}}

上記のシナリオは、チームがさまざまなステージでアプリケーションをデプロイする共有Kubernetes環境では一般的です。Kubernetesはこれらの環境を完全に分離するように設計されています。

{{% /notice %}}

{{% /exercise %}}

Online Boutiqueサイトを構成するPodはいずれもdevelopment namespaceで実行されておらず、他のすべてのPodはgreenです。これらのPodは影響しないと安全に判断できるので、さらにいくつかの項目を確認していきましょう。
