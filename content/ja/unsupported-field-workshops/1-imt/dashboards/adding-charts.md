---
title: ダッシュボードにチャートを追加する
linkTitle: 3.5 チャートの追加
weight: 5
---

## 1. 既存のダッシュボードに保存する

左上に **YOUR_NAME-Dashboard: YOUR_NAME-Dashboard** と表示されていることを確認します。これは、チャートがこのダッシュボードに保存されることを意味します。

チャートの名前を **Latency History** とし、必要に応じてチャートの説明を追加します。

![Save Chart 1](../../images/M-MoreCharts-1.png)

{{% button %}}Save And Close{{% /button %}} をクリックします。ダッシュボードに戻り、2つのチャートが表示されます。

![Save Chart 2](../../images/M-MoreCharts-2.png)
では、先ほどのチャートを元に、もう1つのチャートをすばやく追加してみましょう。

## 2. チャートのコピー＆ペースト

ダッシュボードの **Latency History** チャート上の3つのドット **`...`** をクリックし、**Copy** をクリックします。

![Copy chart](../../images/M-MoreCharts-3.png)

チャートがコピーされ、ページ左上の **+** の横に、白い1が入った赤い円が表示されます。

ページ上部のプラスアイコンをクリックし、メニューの *Paste Charts* をクリックします（行の末尾にも、1が入った赤い点が表示されているはずです）。

![Past charts](../../images/M-MoreCharts-5.png)

これにより、先ほどのチャートのコピーがダッシュボードに配置されます。

![Three Dashboard](../../images/M-MoreCharts-6.png)

## 3. 貼り付けたチャートを編集する

ダッシュボードにある **Latency History** チャートのどちらかで3つのドット **`...`** をクリックし、**Open** をクリックします（または、チャートの名前（ここでは **Latency History**）をクリックすることもできます）。

再びエディター画面が表示されます。

まず、チャートの右上にあるTimeボックスで、チャートの時間を -1 hour（1時間前から現在まで）に設定します。次に、別のチャートにするために、シグナル「*A*」の前にある目のアイコンをクリックして再び表示させ、シグナル「*C*」を目のアイコンで非表示にし、*Latency history* の名前を **Latency vs Load** に変更します。

![Set Visibility](../../images/M-MoreCharts-7.png)

{{% button style="blue" %}}Add Metric Or Event{{% /button %}} ボタンをクリックします。新しいシグナルのボックスが表示されます。シグナル **D** に `demo.trans.count` と入力して選択します。

![Dashboard Info](../../images/M-MoreCharts-8.png)

チャートに新しいシグナル **D** が追加されます。これはアクティブなリクエストの数を示します。*demo_datacenter:Paris* のフィルターを追加してから、**Configure Plot** ボタンをクリックし、ロールアップを **Auto (Delta)** から **Rate/sec** に変更します。名前を **demo.trans.count** から **Latency vs Load** に変更します。

![rollup change](../../images/M-MoreCharts-9.png)

最後に {{% button %}}Save And Close{{% /button %}} ボタンを押します。ダッシュボードに戻り、3つの異なるチャートが表示されます。

![three charts](../../images/M-MoreCharts-10.png)

「説明」のノートを追加して、チャートを並べてみましょう！
