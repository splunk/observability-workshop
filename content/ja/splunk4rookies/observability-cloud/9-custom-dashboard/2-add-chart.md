---
title: コピーしたチャートの追加
linkTitle: 2. コピーしたチャートの追加
weight: 2
hidden: true
---

このセクションでは、**コピー＆ペースト**機能を使用してダッシュボードを拡張します。APMサービスダッシュボードのセクションでいくつかのチャートをコピーしたことを思い出してください。これからそれらのチャートをダッシュボードに追加します。

{{% exercise title="リクエストレートチャートを追加してフィルターする" %}}

- ページ上部の **2+** を選択し、**Paste charts**を選択します。これにより、カスタムダッシュボードにチャートが作成されます。
- 現在、チャートはすべての**Environment**と**Service**のデータを表示しているので、環境と**paymentservice**のフィルターを追加しましょう。
- **Request Rate**単一値チャートの右上にある3つのドット **...** をクリックします。これにより、チャートが編集モードで開きます。
- 新しい画面で、画面中央の{{% button style="blue" %}}sf_environment:\* x{{% /button %}}ボタン（**1**）の**x**をクリックして閉じます。
- {{% button style="blue" %}}**+**{{% /button %}}をクリックして新しいフィルターを追加し、**sf_environment**を選択してからドロップダウンから[WORKSHOPNAME]を選択し、**Apply**を押します。ボタンが **sf_environment:[WORKSHOPNAME]** に変わります。
- {{% button style="blue" %}}sf_service.{{% /button %}}ボタン（**2**）についても同様に、閉じて**sf_service**の新しいフィルターを作成します。ただし、今回は `paymentservice` に変更します。
  ![edit chart](../images/edit-chart.webp)
- {{% button style="blue" %}}Save and close {{% /button %}}ボタン（**3**）をクリックします。
- **Request Rate**テキストチャートについても前の4つのステップを繰り返します。
- 2つのチャートを更新した後、{{% button style="blue" %}}Save{{% /button %}}をクリックします。
- 新しく貼り付けられたチャートはダッシュボードの下部に表示されるので、ダッシュボードを再度整理する必要があります。
- 先ほど学んだドラッグ＆ドロップとリサイズのスキルを使用して、以下の画像のようにダッシュボードを表示させてください。
  ![New dashboard look](../images/copyandpastedcharts.webp)
{{% /exercise %}}

次に、実行中のSyntheticsテストに基づいてカスタムチャートを作成します。
