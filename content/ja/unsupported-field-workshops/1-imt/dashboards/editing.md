---
title: チャートを編集する
linkTitle: 3.1 チャートの編集
weight: 1
---

## 1. チャートの編集

**SAMPLE CHARTS** ダッシュボードを選択し、**Latency histogram** チャートの3つのドット **`...`** をクリックして、**Open** をクリックします（または、チャートの名前（ここでは **Latency histogram**）をクリックすることもできます）。

![Sample Charts](../../images/latency-histogram-open.png)

チャートエディターのUIに、**Latency histogram** チャートのプロットオプション、現在のプロット、シグナル（メトリクス）が表示されます。

![Latency Histogram](../../images/latency-histogram.png)

**Plot Editor** タブの **Signal** には、現在プロットしている **`demo.trans.latency`** というメトリクスが表示されます。

![Plot Editor](../../images/plot-editor.png)

いくつかの **Line** プロットが表示されます。**`18 ts`** という数字は、18個のメトリクス時系列をチャートにプロットしていることを示しています。

さまざまなチャートタイプのアイコンをクリックして、それぞれの視覚化を確認してください。アイコンの上にカーソルを移動すると、その名前が表示されます。たとえば、Heat Map（ヒートマップ）のアイコンをクリックします。

![Chart Types](../../images/M-Editing-2.png)

チャートがヒートマップに変わります。

![Change to Heatmap](../../images/change-to-heatmap.png)

{{% notice title="Note" style="info" %}}
さまざまなチャートを使用してメトリクスを視覚化できます。目的の視覚化に最も適したチャートタイプを選択してください。

各チャートタイプの詳細については、[Choosing a chart type.](https://docs.splunk.com/Observability/data-visualization/charts/chart-types.html#chart-types) を参照してください。
{{% /notice %}}

チャートタイプの **Line** をクリックすると、折れ線グラフが表示されます。

![Line Chart](../../images/M-Editing-3b.png)

## 2. 時間枠の変更

**Time** ドロップダウンから **Past 15 minutes** を選択して、チャートの時間枠を広げることもできます。

![Line Chart](../../images/line-chart.png)

## 3. データテーブルの表示

**Data Table** タブをクリックします。

![Data Table](../../images/data-table.png)

18行が表示されます。各行はメトリクス時系列を表し、いくつかの列を持っています。これらの列は、メトリクスのディメンションを表しています。`demo.trans.latency` のディメンションは次のとおりです。

- `demo_datacenter`
- `demo_customer`
- `demo_host`

**`demo_datacenter`** 列を見ると、メトリクスを取得しているデータセンターが **Paris** と **Tokyo** の2つあることがわかります。

チャートの線上でカーソルを横に移動させると、それに応じてデータテーブルが更新されます。チャートの線の1つをクリックすると、データテーブルに固定された値（pinned value）が表示されます。

---

ここでもう一度 **Plot editor** をクリックしてデータテーブルを閉じ、このチャートを後で使えるようにダッシュボードに保存しましょう！
