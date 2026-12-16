---
title: カスタムチャートの追加
linkTitle: 2. カスタムチャートの追加
weight: 3
---

ワークショップのこのパートでは、ダッシュボードに追加するチャートを作成し、以前に作成したディテクターにもリンクします。これにより、テストの動作を確認し、1つ以上のテスト実行がSLAに違反した場合にアラートを受け取れるようになります。

{{% exercise %}}

* ダッシュボードの上部にある **+** をクリックし、**Chart** を選択します。
  ![new chart screen](../images/new-chart.webp)
* まず、{{% button style="grey" %}}Untitled chart{{% /button %}} 入力フィールドで、チャートに **Requests by version & error** という名前を付けます。
* この演習では棒グラフ（縦棒グラフ）を使用するので、チャートオプションボックスの3番目のアイコン {{% icon icon="chart-bar" %}} をクリックします。
* **Plot editor** の **Signal** ボックスに `spans.count`（これはテストの実行時間です）と入力し、Enterキーを押します。
* {{% button style="blue" %}}Add filter{{% /button %}} をクリックし、`sf_service:wire-transfer-service` を選択します。
* 現在は、テストを実行する各リージョンごとに色の異なるバーが表示されています。これは不要なので、分析を追加して表示を変更します。
* {{% button style="blue" %}}Add analytics{{% /button %}} ボタンをクリックします。
* ドロップダウンから **Sum** オプションを選び、`sum:aggregation` を選択してから、`version`、`sf_error` の順にクリックして、この2つのディメンションでグループ化します。メトリクスが集計され、チャートが変化することに注目してください。
![new chart screen](../images/spans-sum-version-error.webp)
* {{% button style="blue" %}}Save and close{{% /button %}} ボタンをクリックします。
* ダッシュボードで、チャートを下のスクリーンショットのように配置します。
  ![Service Health Dashboard](../images/service-health-dashboard.webp)
* 最後のタスクとして、ページ上部（**Event Overlay** の横）にある3つのドット **...** をクリックし、**View fullscreen** をクリックします。これは、壁掛けのTVモニターに表示するときに使うビューです（元に戻るにはEscキーを押します）。

{{% /exercise %}}

{{% notice title="ヒント" style="primary" icon="lightbulb" %}}

時間があれば、APMまたはInfrastructureのメトリクスを使って、ダッシュボードにもう1つカスタムチャートを追加してみてください。既製の **Kubernetes** ダッシュボードグループからチャートをコピーすることもできます。または、APMメトリクス `traces.count` を使って、特定のエンドポイントのエラー数を示すチャートを作成することもできます。

{{% /notice %}}

 最後に、ワークショップのまとめを行います。
