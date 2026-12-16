---
title: 4. シナリオ 3 — イメージのプル
weight: 4
draft: true
---

{{< presenter >}}
`/Feature` で **S-Degraded-deployments** を **off** にしてから、**S-imagePullBackoff** を **on** にします。ダミーのDeployment **`cart-imagepull`** が表示されるまで、30秒ほど待ちます。

イメージは `ghcr.io/splunk/opentelemetry-demo/otel-cart:lastest` で、`latest` ではなく **`lastest`** というタイプミスがあります。ライブの `cart` は変更**されません**。
{{< /presenter >}}

Podの障害は頻繁に起こり、原因がわかりにくいことがよくあります。ログ、イベント、メトリクスを自分でつなぎ合わせることなく、どのPodが失敗していて、**なぜ**失敗しているのかを1か所で確認できる必要があります。`CrashLoopBackOff` や `ImagePullBackOff` といったKubernetesでよくある理由は、追加の設定なしで確認できるべきです。

{{% exercise title="ImagePullBackOffのPodを見つける" %}}

* Kubernetes（new experience）で **Pods** を開きます。フィルターは `k8s.cluster.name` = **[NAME OF WORKSHOP]-k3d-cluster** のままにします。
* **Status でソート**します。ここでのStatusは、FailedやPendingだけでなく、**コンテナの理由コード**（例: `ImagePullBackOff`）です。これが、長いトラブルシューティングのループを省く近道です。
* 名前が **`cart-imagepull`** で始まるPodを見つけます。**ImagePullBackOff** と表示されているはずです。

このダミーは、ライブのAstronomy Shopの `cart` サービスでは**ありません**。

<!-- TODO screenshot: Pods list sorted by Status showing cart-imagepull ImagePullBackOff -->

{{% /exercise %}}

{{% exercise title="イメージタグが間違っていることを証明する" %}}

* **`cart-imagepull`** Podを開きます。
* **Pod lifecycle** タブを開きます。Podがこの状態でどのくらい止まっているかを確認します。
* その時刻とステータスのPodの **events** の行を選択します。次のイメージのプルでバックオフしていることがわかります。

  `ghcr.io/splunk/opentelemetry-demo/otel-cart:lastest`

* **YAML** タブを開きます。右側で `spec` → `containers` → `[0]` → `image` を展開します。タグは **`lastest`** で、**`latest`** のタイプミスです。

<!-- TODO screenshot: cart-imagepull events plus YAML image field showing :lastest -->

{{< quiz question="cart-imagepullがImagePullBackOffで止まっているのはなぜですか？" >}}
{{< quiz-option correct=true >}}イメージタグがlatestではなくlastestとつづりを間違えているため。{{< /quiz-option >}}
{{< quiz-option >}}ライブのcartのDeploymentがゼロにスケールされたため。{{< /quiz-option >}}
{{< quiz-option >}}ノードがMemoryPressureの状態にあり、kubeletがイメージをプルしないため。{{< /quiz-option >}}
{{< quiz-feedback >}}
**イメージタグが latest ではなく lastest とつづりを間違えているため。**
イベントにはkubeletがそのURLのプルでバックオフしていることが表示され、YAMLでは `spec.containers[0].image` が `:lastest` を使っていることを確認できます。レジストリにそのようなタグはないため、PodはReadyになりません。ライブの `cart` は変更されていません。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

{{% notice title="情報" style="info" %}}
**追加設定なしで使える理由コード。** Podをコンテナのステータスでソートすれば、すぐに *ImagePullBackOff* だとわかります。イベントにはURLが表示され、YAMLにはタイプミスが表示されます。`CrashLoopBackOff` などKubernetesでよくある他の障害でも、メトリクス、イベント、設定を1か所で確認しながら同じ手順で調査できます。
{{% /notice %}}
