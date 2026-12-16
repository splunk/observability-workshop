---
title: 7. トラック2 - パフォーマンスの計画
weight: 7
---

## パフォーマンスを別のパスにする理由

カバレッジディテクターは、テレメトリが停止したときに通知します。パフォーマンスディテクターは、**レポートしている** checkoutが遅いときやエラーを返しているときに通知します。この2つを混在させると、ノイズが発生するか、フリートの一部だけに基づくグリーンのSLOになってしまいます。

このモジュールでは、パフォーマンスチャート、`service.request` に対するディテクター、カバレッジとパフォーマンスのダッシュボード、そしてレポートしている母集団にスコープを絞ったSLOを作成します。

{{% notice title="注意" style="info" %}}
`service.request` が強い周期性を持つ場合（つまり、トラフィックが営業時間に従う場合）は、静的なレイテンシーのオプションを選択 **しないでください**。組み込みの動的条件やパーセンタイル条件を使用するか、エラー数（`sf_error:True`）を使用してください。
{{% /notice %}}

### クリップボードからパフォーマンスチャートを作成する

Metric Explorerに戻り、関連するフィルター `sf_environment` + `service.name` + `Service Instance` を適用し、`service.request` メトリクスを選択してクリップボードを読み込みます。

{{% notice title="演習" style="green" icon="running" %}}

1. クリップボードで、**Reporting** リストから **`service.request`** を選択します（沈黙しているPodの選択はすべて解除します）。
2. **Create chart** を選択します。
![metric-explorer](../images/07-clipboard-si.webp)
3.Chart Builderに `service.request` と、先ほどと同じフィルターが表示されていることを確認します。
![metric-explorer](../images/07-clipboard-sicr.webp)
3. 1つのプロットで、プロットの分析関数を **percentile 99**（レイテンシー）に設定します。
![metric-explorer](../images/07-clipboard-pct.webp)
![metric-explorer](../images/07-clipboard-pct1.webp)
4.プロットを複製して2つ目のプロットを作成し、分析関数を **count** に設定して `sf_error:True` でフィルタリングします（エラー）。
![metric-explorer](../images/07-clipboard-cnt.webp)
![metric-explorer](../images/07-clipboard-err.webp)
4. チャートのタイトルを `checkout performance - service.request p99 and errors` にします。
![metric-explorer](../images/07-chart-nm.webp)
5. **ユーザーダッシュボードグループ** に、`Checkout - coverage and performance` という名前の新しいダッシュボードとして保存します。

{{% /notice %}}

### パフォーマンスディテクターを作成する

{{% notice title="演習" style="green" icon="running" %}}

1. Metric Explorerのクリップボードウィンドウ（`service.request`、レポートしているPod）に戻り、**Create detector** を選択します。
![metric-explorer](../images/07-create-det.webp)
2. `service.request` に対してアラートを設定します。
![metric-explorer](../images/07-serv-det1.webp)
3. 設定で `Static threshold` を選択します

> [!NOTE]
> この例では、クリップボードの表示は滑らかな日次周期では **なかった** ため、プロットから数値を選んだうえで、p99に **静的しきい値** を使用します。もし周期的 **だった** 場合は、**動的** /期間ベースの組み込み条件を使用するか、代わりに **エラー数**（`sf_error:True`）でアラートを設定します。
![metric-explorer](../images/07-serv-det2.webp)

3. 重大度を `Major` に設定し、メッセージにExplorer URLを貼り付けます。
4. **Recipients**: スキップするか、ファシリテーターから提供されたワークショップのチャンネルを追加します。
5. ルール名を 'checkout-performance-service.request-p99` にして、'Activate..' をクリックします
![metric-explorer](../images/07-serv-detector.webp)

{{% /notice %}}

### カバレッジとパフォーマンスのダッシュボードを仕上げる

{{% notice title="演習" style="green" icon="running" %}}

1. `Checkout - coverage and performance` を開き、Explorerからチャートを追加する（または既存のチャートからコピーする）ことで、以下のチャートを用意します。
   - `container.cpu.usage`（カバレッジ - フリート）
   - `cpu.utilization`（関連する **ホスト**。たどったノードのもの）
   - `k8s.container.restarts`（ギャップが発生する理由）
2. Explorer URLと、モジュール3で得た2つの母集団の分数（`service.request` と `container.cpu.usage`）を含む `Text note` を追加します。
![metric-explorer](../images/07-chart-note.webp)
4. オプションで、`sf_environment`（または `service.name`）の `dashboard variable` を追加します。ダッシュボード右上の3点アイコン -> More dashboards actions -> Dashboard variablesに移動します
![metric-explorer](../images/07-chart-var.webp)
3. オプションで、ダッシュボードのアクションから `Event overlay` を開き（または **Event feed** チャートを追加し）、カバレッジのHeartbeatディテクターとパフォーマンスディテクターがイベントを作成していれば、それらを含めます。
![metric-explorer](../images/07-chart-olay.webp)
{{% /notice %}}

### スコープを明示してSLOを作成する

{{% notice title="演習" style="green" icon="running" %}}

1. **Alerting → Service level objectives → Create SLO** に移動します。
![metric-explorer](../images/07-slo-select.webp)
2. Metric typeは **Service & endpoint**、Environmentはワークショップの `astronomy-shop-*`、Serviceは **`checkout`**、Indicatorは **Request latency** または **Request success** を選択します。
![metric-explorer](../images/07-slo-select1.webp)
3. 目標値（例: 99%）とコンプライアンス期間を設定します。
![metric-explorer](../images/07-slo-select2.webp)
4. アラートについては、**Breach event** をオンのままにします。必要に応じて **Error budget** と **Burn rate** を有効にします。
![metric-explorer](../images/07-slo-select3.webp)
4. 名前を `checkout-performance-slo` にして保存します。

{{% /notice %}}

{{% notice title="注意" style="info" %}}
ファシリテーターの時間が足りない場合は、SLOの作成をスキップし、その説明をダッシュボードのテキストノートとして残します。作成したSLOを、前の手順で作成したダッシュボードに追加することもできます
{{% /notice %}}

#### 理解度チェック

ワークショップの演習を踏まえると、`service.request` に対するcheckoutのレイテンシーSLOを作成するのが妥当なのはどのような場合だと思いますか？

{{< details summary="ここをクリックして回答を表示" >}}
分母を明確に示している場合です。`service.request` を送信している母集団のみを含め、沈黙しているPodは除外します。沈黙しているPodは、SLOではなく `container.cpu.usage` に対するカバレッジのHeartbeatでカバーするのが最適です。
{{< /details >}}

### 学んだこと

- レポートしているPodのみ（つまり沈黙しているPodを除外して）を対象に、`service.request`（p99と `sf_error:True`）のチャートとディテクターを作成する方法。
- ホストの `cpu.utilization` とPodの `container.cpu.usage` を、同じカバレッジとパフォーマンスのダッシュボードに配置できること。
- SLOはカバレッジディテクターができてから検討すべき理由と、レポートしている母集団を文書化することが重要な理由。
