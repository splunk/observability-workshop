---
title: 2. シナリオ 1 — ノイジーネイバー
weight: 2
draft: true
---

{{< presenter >}}
`/Feature` で **S-Noisy-neighbor** だけを有効にします。他の `S-*` フラグは**オフ**のままにします。ダミーのDeployment `otel-collector-noisy` と `storefront-spread` が表示されるまで、30秒ほど待ちます。

メモリを確保するサイズは**大きくしないでください**。ダミーは256Miを確保しており、ショップのノードをMemoryPressureにすることなくメモリの外れ値になるようにしています。

**1ノード**のワークショップクラスターで想定される表示: `storefront-spread` は **5 needed, 1 running, 4 pending**。3ノードのクラスターでは3 running, 2 pendingです。
{{< /presenter >}}

Astronomy Shopのクラスターを担当するSREです。何かが余分なメモリを確保していて、あるDeploymentはすべてのPodを起動できていません。ノイジーネイバーと影響範囲を見つけましょう。

{{% exercise title="メモリの外れ値を見つける" %}}

* Kubernetes（new experience）で **Nodes** を開きます。フィルターが `k8s.cluster.name` = **[NAME OF WORKSHOP]-k3d-cluster** のままであることを確認します。
* ノードを開きます。**Ready** になっているはずです。
* ノードから **related entities** を開き、**Pod** の一覧を表示します。
* **memory per pod** チャートを見つけます（またはPodをメモリでソートします）。名前が **`otel-collector-noisy`** で始まるPodを特定します。

このダミーのコレクターは、ショップのテレメトリを送信しているライブのSplunk OpenTelemetry Collectorでは**ありません**。ノードをダウンさせずにノイジーネイバーを観察できるよう、**256Mi** を確保しているサンドボックスのプロセスです。

<!-- TODO screenshot: Node related pods with otel-collector-noisy as the memory outlier -->

{{% /exercise %}}

{{% exercise title="ノイジーネイバーの振る舞いを確認する" %}}

* **`otel-collector-noisy`** Podを開きます。
* **Logs** を開きます。次のような行を探します。

  `sandbox: allocated N/256 MiB (creating node memory condition)`

  その後に次の行が続きます。

  `sandbox: still holding 256 MiB`

これらのログは、サンドボックスのスクリプトがメモリの確保状況を出力したものです。このインシデントにおける「アプリがどう振る舞っているか」を示すシグナルです。

<!-- TODO screenshot: otel-collector-noisy pod logs showing sandbox allocation messages -->

{{% /exercise %}}

{{% exercise title="スケジューリングの影響範囲を測る" %}}

* related entitiesからDeployment **`storefront-spread`** を開きます。
* **desired** のレプリカ数と **running** のレプリカ数を比較します。一般的な1ノードのワークショップクラスターでは、**5 needed** と **1 running** が表示され、残りは **Pending** になります。
* **Pod の一覧**を開き、**Pending** のPodを1つ選びます。
* **Pod lifecycle** タブを開きます。タイムラインには、スケジューリングの失敗が表示されます。Podを受け入れられるノードが足りていません（たとえば単一ノードのクラスターでは `0/1 nodes available`）。
* **YAML** タブを開きます。`affinity` を検索します（`Ctrl+F` / `Cmd+F`）。`spec` の下に、`kubernetes.io/hostname` に対する **required** の `podAntiAffinity` があるはずです。

このルールは「これらのPodを2つ同じノードに配置しない」という意味です。レプリカが5つでノードが5つ未満の場合、余ったPodはPendingのままになります。

<!-- TODO screenshot: storefront-spread pending pod YAML showing required podAntiAffinity -->

{{< quiz question="storefront-spreadの余ったPodがPendingになっているのはなぜですか？" >}}
{{< quiz-option correct=true >}}hostnameに対するrequiredのPod anti-affinityがあり、レプリカ数がノード数より多いため。{{< /quiz-option >}}
{{< quiz-option >}}ライブのSplunk OpenTelemetry Collectorがメモリ不足になり、それらを退避させたため。{{< /quiz-option >}}
{{< quiz-option >}}クラスターにCPUの空きがなく、kubeletがpause Podをスケジュールしないため。{{< /quiz-option >}}
{{< quiz-feedback >}}
**hostname に対する required の Pod anti-affinity があり、レプリカ数がノード数より多いため。**
`storefront-spread` は5つのレプリカを要求し、そのうち2つを同じノードに配置することを禁止しています。1ノードのワークショップクラスターでは、そのうち1つのPodしか実行できず、残りはPendingのままになります。ノイジーネイバー（`otel-collector-noisy`）は別のメモリ消費プロセスであり、スケジューリングを妨げている原因ではありません。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

{{% notice title="情報" style="info" %}}
**原因と影響を1つの流れで。** メモリの外れ値を特定し、**さらに**影響範囲をスケジュールできないDeploymentまでたどりました。

レプリカを持つコンポーネント（たとえばコレクターのゲートウェイ）では、anti-affinityは通常正しい考え方です。レプリカを分散させれば、1つのノードの障害でサービス全体が止まることはありません。スケジューリングを壊すのは、**required** のルールとノード不足の組み合わせです。ノードエージェントのコレクターは通常、代わりに **DaemonSet**（ノードごとに1つのPod）として実行されます。このパターンでは、このanti-affinityは使いません。

Pod lifecycleは状態の変化とイベントを重ねて表示するため、PodがPendingで止まったのが*いつ*で*なぜ*なのかを後から確認できます。
{{% /notice %}}
