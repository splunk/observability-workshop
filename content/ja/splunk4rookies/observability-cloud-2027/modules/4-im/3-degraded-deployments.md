---
title: 3. シナリオ 2 — Degraded な Deployment
weight: 3
draft: true
---

{{< presenter >}}
`/Feature` で **S-Noisy-neighbor** を **off** にしてから、**S-Degraded-deployments** を **on** にします。`storefront-spread` と `otel-collector-noisy` が消え、ダミーのDeployment **`paymentservice`**（5レプリカ、hostnameに対するrequiredのanti-affinity）が表示されるまで、30秒ほど待ちます。

両方のフラグをオンのままに**しないでください**。Kubernetes Overviewにdegradedのダミーが2つ表示されてしまいます。

このダミーはライブの `payment` / `payment-vA` / `payment-vB` では**ありません**。1ノードのクラスターで想定される表示: **1/5** available。
{{< /presenter >}}

Kubernetesの管理者としては、エンティティからエンティティへと受け身で移動するのではなく、クラスター全体を見渡せる**シングルペインオブグラス**が欲しいところです。インベントリから始めて、要求した数のPodがそろっていないDeploymentにドリルダウンします。

{{% exercise title="DegradedなDeploymentを洗い出す" %}}

* メインメニューから **Infrastructure** を選択し、**Kubernetes Overview** を選択します。
* クラスターのフィルターが **[NAME OF WORKSHOP]-k3d-cluster** のままであることを確認します。このラボでは単一のクラスターのままでかまいません。
* **Inventory** をひととおり確認してから、**Top issues** → **degraded deployments** を開きます。
* **`paymentservice`** を見つけます。desiredのレプリカ数は **5** です。1ノードのワークショップクラスターではrunning / availableは **1**（3ノードのクラスターでは **3**）になるはずです。

これはラボ用に作成したダミーのワークロードです。チェックアウトで使われるライブのAstronomy Shopの `payment` サービスでは**ありません**。

![Kubernetes Overview Top issues showing paymentservice degraded](images/degraded-paymentservice.webp)

{{% /exercise %}}

{{% exercise title="スケジューリングのルールを確認する" %}}

* **`paymentservice`** のDeploymentを開き、次に **Pod の一覧**を開きます。
* **Pending** のPodを1つ選びます。
* **Pod lifecycle** を開きます。シナリオ1と同じ理由でスケジューリングが失敗していることがわかります: 配置ルールを満たすノードが足りていません。
* **YAML** を開き、`affinity` を検索します。`spec` の下に、ここでも `kubernetes.io/hostname` に対する **required** の `podAntiAffinity` があるはずです。

<!-- TODO screenshot: paymentservice pending pod lifecycle and YAML affinity -->

{{< quiz question="Kubernetes Overviewで、degradedなDeploymentとはどういう意味ですか？" >}}
{{< quiz-option correct=true >}}running（available）のPod数が、desiredのレプリカ数より少ない。{{< /quiz-option >}}
{{< quiz-option >}}DeploymentにYAMLがない。{{< /quiz-option >}}
{{< quiz-option >}}クラスター内のすべてのPodがCrashLoopBackOffになっている。{{< /quiz-option >}}
{{< quiz-feedback >}}
**running（available）の Pod 数が、desired のレプリカ数より少ない。**
`paymentservice` は5つのPodを必要としています。hostnameに対するrequiredのanti-affinityと小さなクラスターの組み合わせで余ったPodがPendingのままになるため、OverviewはこのDeploymentをdegradedとして表示します。`storefront-spread` で見たのと同じYAMLの根本原因が、ここではインベントリを起点として現れています。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

{{% notice title="情報" style="info" %}}
**プロアクティブなインベントリ。** Kubernetes Overviewにはdesiredの数に達していないワークロードがすべて表示されるため、アラートを待ったり、どのエンティティを開くべきか推測したりする必要はありません。その一覧から、YAMLのanti-affinityルールまでしっかりドリルダウンできます。これは、KubernetesのSREが製品内でたどり着けることを期待する、設定レベルの根本原因です。
{{% /notice %}}
