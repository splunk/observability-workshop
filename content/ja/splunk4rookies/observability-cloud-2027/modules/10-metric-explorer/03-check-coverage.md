---
title: 3. カバレッジの確認
weight: 3
---

## チャート、ディテクター、SLOにおけるカバレッジの重要性

カバレッジは、SLOが網羅的に計算されることを保証するため重要です。たとえば、選択したcheckout Podのうち70%しか `service.request` メトリクスを送信していない場合、99.9%のレイテンシーSLOは、送信している一部のPodだけを反映していることになります。この分割が **`coverage check`** であり、**Population** のインサイトから読み取ります。

この演習では、カバレッジについて2つのエンティティタイプを確認します。

- APMサービスインスタンス - `service.request`
- Kubernetes Pod - `container.cpu.usage`

### 1. Kubernetes Podでインフラの母集団を読み取る

{{% notice title="演習" style="green" icon="running" %}}

1. Entity Categoryを `Kubernetes` に、Entity Typeを `Pod` にリセットします
2. カバレッジフリートのフィルター `sf_environment:astronomyshop-*`、`service.name:checkout` を維持するか、再適用します
2. `checkout-*` Podを1つ以上選択します
3. **Show Metrics** ボタンをクリックして、メトリクス一覧を開きます。
![metric-explorer](../images/03-sli-podinst.webp)

3. `container.cpu.usage` を見つけるか検索します。Number of Entitiesを読み取り、カバレッジ/インフラの数値として書き留めます。
4. オプションで、`k8s.container.ready` を見つけるか検索します。エンティティ数を読み取ります
5. オプションで、`k8s.container.restarts` を見つけるか検索します。エンティティ数を読み取ります。

> [!NOTE]
> メトリクス一覧ページにフィルターが表示されていることを確認してください。ブラウザの設定によっては、フィルターを再適用する必要がある場合があります

![metric-explorer](../images/03-population-k8s1.webp)

> [!NOTE]
> `container.cpu.usage` と `k8s.container.*` メトリクスはコンテナ数に基づいて計算されます。そのため、表示される `Entities` の数が、選択したPodの数より大きくなることがあります。
{{% /notice %}}

### 2. APMサービスインスタンスでSLIの母集団を読み取る

このサービスのPodがいくつあるか（この例では2つ）がわかったので、`service.request` メトリクスを送信しているサービスインスタンスがいくつあるかを確認しましょう。

{{% notice title="演習" style="green" icon="running" %}}

1. Entitiesタブから、Entity typeを `Application Performance Monitoring` -> `Service Instance` に **変更** します
2. カバレッジフリートのフィルター `sf_environment:astronomyshop-*`、`service.name:checkout` を維持するか、再適用します
3. サービスインスタンスを1つ以上選択します。
4. **Show Metrics** ボタンをクリックして、メトリクス一覧を開きます。
![metric-explorer](../images/03-sli-svcinst.webp)
5. `service.request` を見つけるか検索し、Population列を読み取ります（この例では1/2（50%））。
6. この分数を書き留めます。これが **パフォーマンス/SLIの数値** です。
![metric-explorer](../images/03-sli-population.webp)

{{% /notice %}}

### 沈黙しているセットとレポートしているセットを特定する

上記の演習から、`service.request` の母集団は **1/2、つまり50%** で、`container.cpu.usage` のPodエンティティ数は **2** であることがわかりました。これは、サービスコンテナの両方のインスタンスが `container.cpu.usage` メトリクスをレポートしている一方で、`service.request` メトリクスを送信しているのはそのうち **1つ** だけであることを示しています。

次に、どのサービスインスタンスが計装されていないか、または `service.request` メトリクスを送信していないかを特定する必要があります。これは次のモジュールで行います。

#### 理解度チェック

CheckoutのSLOは `service.request` を使用しています。APM Service Instanceの母集団は **50%（1/2）** で、Podの `container.cpu.usage` は **100%（2/2）** です。このSLOは実際には何を測定しているのでしょうか？

{{< details summary="ここをクリックして回答を表示" >}}
このSLOは、APM MetricSetsをエクスポートしている **1つのPod** のレイテンシーと成功のみを測定しています。他の **沈黙しているPod** も、Kubernetesの観点ではCPUを消費し、トラフィックを処理（または失敗）していますが、SLOにはカウントされません。

これらのワークロードは測定されていないため、それらのPod上の顧客が影響を受けていてもSLOはグリーンのままになり得ます。これは **カバレッジのギャップ** をはっきりと示す例です。
{{< /details >}}

### 学んだこと

- `service.request`、`container.cpu.usage`、`k8s.container.ready`、`k8s.pod.network.io` のPopulationを読み取る方法。
- 沈黙しているPodがあっても「正常な」レイテンシーSLOが存在し得ること。
- **カバレッジ**（テレメトリの欠落）と **パフォーマンス**（レポートしているPodに対するSLI）を分けることが重要な理由。
