---
title: 1. Kubernetes のエンティティ
weight: 1
draft: true
---

{{< presenter >}}
このページでは、`S-*` フラグはすべて**オフ**のままにします。参加者はKubernetesを開いて自分のクラスターでフィルタリングするだけです。**S-Noisy-neighbor** は次のページで有効にします。
{{< /presenter >}}

Astronomy ShopはKubernetes上で動いています。ノイジーネイバーを追いかける前に、全体像をつかみましょう: 1つのクラスター、そのノード、そしてそれらのノード上のワークロードです。

{{% notice title="Kubernetesの用語" style="info" %}}

**Kubernetes**（K8s）は、コンテナをデプロイして実行するためのオープンソースのプラットフォームです。このワークショップでは、Astronomy Shopをその上でホストしています。

* **クラスター**は、コンテナ化されたアプリケーションを実行する、**ノード**と呼ばれるマシンのグループです。ワークショップのインスタンスは通常**単一ノード**です。
* **Pod** は、デプロイ可能な最小単位で、ネットワークとストレージを共有する1つ以上のコンテナです。
* **Namespace** は、クラスター内の論理的な境界です（例: ショップのNamespace）。
* **ワークロード**（Deployment、DaemonSetなど）は、実行すべきPodのレプリカ数と、それらの再起動のしかたを宣言します。

{{% /notice %}}

{{< notice tip >}}
[NAME OF WORKSHOP]は、インストラクターから割り当てられたワークショップ名に置き換えてください。その名前が **workshop** であれば、クラスターは **workshop-k3d-cluster** です。
{{< /notice >}}

{{% exercise title="Kubernetesを開いて自分のクラスターでフィルタリングする" %}}

* Splunk Observability Cloudのメインメニューから **Infrastructure** を選択します。
* **Kubernetes** を開きます。選択肢が表示された場合は、**new experience** を使います。
* タイムピッカーで、時間範囲を **Last 15 minutes** に設定します。
* 自分のワークショップのクラスターでフィルタリングします。
  * {{% button style="blue" %}}Add Filter{{% /button %}} をクリックします
  * `k8s.cluster.name` を選択します
  * 値を **[NAME OF WORKSHOP]-k3d-cluster** に設定します
  * {{% button style="blue" %}}Apply Filter{{% /button %}} をクリックします

クラスターが1つだけ表示されます。このモジュールの残りの間は、このフィルターを維持してください。

![Kubernetes new experience filtered to the workshop k3d cluster](images/k8s-cluster-filter.webp)

{{% /exercise %}}

{{% notice title="情報" style="info" %}}
共有のObservability組織には多くのクラスターがあります。最初に `k8s.cluster.name` でフィルタリングしておけば、その後のクリック（ノード、Pod、Overview）はすべて**自分の** Astronomy Shopが対象になります。
{{% /notice %}}
