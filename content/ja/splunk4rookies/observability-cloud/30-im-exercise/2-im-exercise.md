---
title: Infrastructure 演習 - パート2
linkTitle: パート2
weight: 2
time: 10 minutes
---

ここからはInfrastructure Monitoring演習のパート2です。現在、単一のクラスターが表示されているはずです。

![Alt Cluster](../images/k8s-cluster.webp)

* Kubernetes Navigatorでは、クラスターは黒い線で囲まれた四角形で表されます。
* その中にはノードまたはコンピューティングエンジンを表す1つ以上の青い四角形が含まれます。
* 各ノードにはPodを表す1つ以上の色付きボックスが含まれます（サービスはここで実行されます）。
* ご想像の通り、**green** は正常を意味し、**red** は問題があることを意味します。

赤いボックスまたはタイルが2つあるので、何が起きているのか、Online Boutiqueサイトに影響があるのか確認しましょう。

{{% exercise title="クラスターとPodの正常性を確認する" %}}

* まず、作業する時間枠を過去15分に設定します。フィルターペインのTime pickerを **-4h** から **Last 15 minutes** に変更してください。
* マウスをクラスター、ノード、Pod（**green** と **red** の両方）の上にホバーしてください。
* 表示される情報ペインに、オブジェクトの状態が表示されます。**red** のPodは **Pod Phase: Failed** と表示されていることに注目してください。これはクラッシュして動作していないことを意味します。
* クラスターに関する情報を提供するCluster Metricチャートを確認してください（クラスター画像の下にあるチャートです）。メモリ消費量やノードあたりのPod数など、クラスターの正常性に関する一般的な情報を提供します。
* **red** のPodについてはフラグが立っていません。クラッシュしたPodはKubernetesのパフォーマンスに影響を与えないためです。
* Splunk Kubernetes Analyzerがより有用な情報を提供できるか確認しましょう。**K8s Analyzer** をクリックしてください。
{{% notice title=" Spunk Kubernetes Analyzer" style="info" %}}

Splunk Kubernetes AnalyzerはSplunk Observability Cloudのバックグラウンドで実行されるスマートプロセスで、異常間の関連性を検出するように設計されています。

{{% /notice %}}

* **K8s Analyzer** は、2つの **red** Podが類似していることを検出しているはずです（各行の後の2で示されます）。また、同じNamespaceで実行されていることがわかります。
* K8s analyzerビューでどのnamespaceかわかりますか？（ヒント: `k8s.namespace.name` を探してください）。
* 次に、ノードレベルでも確認したいので、ノードにドリルダウンします。まず、クラスターの上にマウスをホバーし、黒いクラスターラインの内側、左上に ![blue triangle ](../images/node-blue-traingle.webp?classes=inline) がある青い線がノードの周りに表示されるまで待ちます。
* 三角形をクリックしてください。各Pod内に小さなボックスが表示されるはずです。これらは実際のコードを実行するコンテナを表しています。*K8s Analyzer* は、この問題がノードレベルでも発生していることを確認するはずです。

![Analyser result](../images/k8s-analyser-result.webp?width=20vw)

* **K8s node** をクリックしてください。ノードメトリクスが表示され、チャートを確認すると、development namespaceには2つのPodしかないことがわかります。
* フィルターペインで `k8s.namespace.name=development` でフィルターするとより見やすくなります。**# Total Pods** チャートには2つのPodのみが表示され、**Node Workload** チャートには *test-job* のみがあり、失敗していることがわかります。

{{% notice title="Spunk Kubernetes Analyzer" style="info" %}}

上記のシナリオは、チームがさまざまなステージでアプリケーションをデプロイする共有Kubernetes環境では一般的です。Kubernetesはこれらの環境を完全に分離するように設計されています。

{{% /notice %}}

{{% /exercise %}}

Online Boutiqueサイトを構成するPodはいずれもdevelopment namespaceで実行されておらず、他のすべてのPodはgreenです。これらのPodは影響を与えないと安全に判断できるので、さらにいくつかの項目を確認しましょう。
