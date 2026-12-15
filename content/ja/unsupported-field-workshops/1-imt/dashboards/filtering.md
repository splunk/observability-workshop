---
title: 3.3 フィルターと数式の使い方
weight: 3
---

## 1 新しいチャートの作成

それでは、新しいチャートを作成し、ダッシュボードに保存してみましょう！

UIの右上にあるプラスアイコンを選択し、ドロップダウンから **Chart** を選択します。
または、{{< button style="blue">}}+ New Chart{{< /button >}} ボタンをクリックして、新しいチャートを作成します。

![Create new chart](../../images/M-Filter-0.png)

次のようなチャートのテンプレートが表示されます。

![Empty Chart](../../images/M-Editing-6.png)

プロットするメトリクスを入力してみましょう。ここでも **`demo.trans.latency`** というメトリクスを使用します。

**Plot Editor** タブの **Signal** に **`demo.trans.latency`** を入力します。

![Signal](../../images/plot-editor.png)

見覚えのある折れ線グラフが表示されるはずです。時間を15分に切り替えてください。

![Signal](../../images/M-Filter-10.png)

## 2. フィルタリングと分析

次に、**Paris** データセンターを選択して分析を行ってみましょう。そのためにはフィルターを使用します。

**Plot Editor** タブに戻り、{{% button style="blue" %}}Add Filter{{% /button %}} をクリックします。候補が自動的に表示されるまで待ち、**`demo_datacenter`** を選択してから **`Paris`** を選択します。

![Filter](../../images/M-Filter-1.png)

**F(x)** 列に分析関数 **`Percentile:Aggregation`** を追加し、値は **`95`** のままにします（枠外をクリックすると確定します）。

![Analytics](../../images/M-Filter-2.png)

**Percentile** 関数やその他の関数の情報は、[Chart Analytics](https://docs.splunk.com/Observability/data-visualization/charts/gain-insights-through-chart-analytics.html#gain-insights-through-chart-analytics) を参照してください。

---

## 3. Timeshift 分析関数の使用

それでは、過去のメトリクスと比較してみましょう。**`...`** をクリックし、ドロップダウンの **Clone** をクリックして、シグナル **A** を複製します。

![Clone Signal](../../images/M-Filter-3.png)

**A** と同じ新しい行が **B** という名前で表示され、両方とも表示・プロットされます。

![Plot Editor](../../images/M-Filter-4.png)

シグナル **B** の **F(x)** 列に分析関数 **Timeshift** を追加して **`1w`**（7日間を表す7dでも可）と入力し、枠外をクリックして確定します。

![Timeshift](../../images/M-Filter-5.png)

右端の歯車をクリックし、**Plot Color** で色（例: ピンク）を選択して、**B** のプロットの色を変更します。

![Change Plot Colour](../../images/M-Filter-6.png)

**Close** をクリックします。

シグナル **A**（過去15分間）のプロットが青で、1週間前のプロットがピンクで表示されています。

より見やすくするために、**Area chart** アイコンをクリックして視覚化の方法を変更します。

![Area Chart](../../images/M-Filter-8.png)

これで、先週のレイテンシーが高かった時間帯がわかります！

次に、Overrideバーの **Time** の隣にあるフィールドをクリックし、ドロップダウンから **`Past Hour`** を選択します。

![Timeframe](../../images/M-Filter-9.png)

---

## 4. 数式の使用

次に、7日間の間隔を空けた1日分のすべてのメトリクス値の差をプロットしてみましょう。

{{% button style="blue" %}}Enter Formula{{% /button %}} をクリックして **`A-B`**（AからBを引いた値）を入力し、**C** を除くすべてのシグナルを目のアイコンで非表示にします（選択を解除します）。

![Formulas](../../images/M-Filter-11.png)

**A** と **B** のすべてのメトリクス値の差だけがプロットされます。プロットにいくつか負の値があるのは、その時点で **B** のメトリクス値が **A** のメトリクス値より大きいことがあるためです。

チャートとディテクターを動かしているSignalFlowを見てみましょう！
