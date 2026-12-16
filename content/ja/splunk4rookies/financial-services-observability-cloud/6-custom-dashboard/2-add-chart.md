---
title: コピーしたチャートの追加
linkTitle: 2. コピーしたチャートの追加
weight: 2
hidden: true
---

このセクションでは、**Copy and Paste** 機能を使ってダッシュボードを拡張します。APM Service Dashboardのセクションでいくつかのチャートをコピーしたことを思い出してください。それらのチャートをダッシュボードに追加します。

{{% exercise %}}

* ページ上部の **2+** を選択し、**Paste charts** を選択します。カスタムダッシュボードにチャートが作成されます。
* 現在、チャートにはすべての **Environments** と **Services** のデータが表示されているので、自分のenvironmentと **paymentservice** のフィルターを追加しましょう。
* **Request Rate** 単一値チャートの右上にある3つのドット **...** をクリックします。チャートが編集モードで開きます。
* 新しい画面で、画面中央にある {{% button style="blue" %}}sf_environment:* x{{% /button %}} ボタン **(1)** の **x** をクリックして閉じます。
* {{% button style="blue" %}}**+**{{% /button %}} をクリックして新しいフィルターを追加し、**sf_environment** を選択してドロップダウンから[WORKSHOPNAME]を選び、**Apply** をクリックします。ボタンが **sf_environment:[WORKSHOPNAME]** に変わります。
* {{% button style="blue" %}}sf_service.{{% /button %}} ボタン **(2)** についても同様に閉じて、**sf_service** の新しいフィルターを作成します。ただし、今回は `paymentservice` に変更します。
  ![edit chart](../images/edit-chart.webp)
* {{% button style="blue" %}}Save and close {{% /button %}} ボタン **(3)** をクリックします。
* **Request Rate** テキストチャートについても、前の4つの手順を繰り返します。
* 2つのチャートを更新したら、{{% button style="blue" %}}Save{{% /button %}} をクリックします。
* 貼り付けたチャートはダッシュボードの下部に表示されるので、ダッシュボードをもう一度整理する必要があります。
* 先ほど学んだドラッグ＆ドロップとリサイズの操作で、ダッシュボードを下の画像のようにします。
  ![New dashboard look](../images/copyandpastedcharts.webp)
{{% /exercise %}}

次に、実行中のSyntheticsテストに基づいてカスタムチャートを作成します。
