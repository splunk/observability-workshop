---
title: 8. ボーナスアクティビティ！
weight: 8
---

時間に余裕がありますか？いいですね！少し設定をしてみましょう。

{{% exercise title="新しいイベント定義を作成する" %}}

1. DXAプロジェクトでEvent Definitionsタブに移動し、「Pick from page」をクリックします
![DXA Event Definitions table with pick from page button highlighted](../images/dxa-picker.webp)
1. 新しいイベント定義を取得したいページのURLを入力します。このワークショップでは、Astronomy Shopの個別の商品ページなどです。
1. Element Pickerを有効にします
1. ページ上で取得したい要素（「Ask AI」プロンプトの1つや「Show All Reviews」など）を選択します。Element Pickerが対象要素のコードを更新すると同時に、最近取得されたインタラクション数のプレビューを表示する様子を確認します。
1. 選択を確定し、新しいイベント定義がわかりやすく読みやすいものになるようにさらに編集します。要素の条件をより厳密に、またはより緩く編集して、Occurrencesプレビューがどのように変わるかを確認することもできます。
1. 保存します。これで新しいイベント定義をTime Seriesで使用できます！
{{% /exercise %}}

{{% exercise title="時系列分析を作成する" %}}
新しいイベント定義のエンゲージメントを時系列で表示してみましょう。

1. Analysesタブに移動し、New Analysis > Time Seriesをクリックします
1. 新しいイベント定義を最初のシリーズに追加します。シリーズの名前を変更し、必要に応じて他のフィルターを追加します。
1. このイベントを別のイベントと並べて傾向を見ることに意味はありますか？意味があれば、Seriesをもう1つ追加します！
1. 新しいTime Seriesに名前を付けて保存します。
1. チャート上のポイントをクリックし、セッションリプレイがカスタムイベントを取得していることを確認します！
{{% /exercise %}}

{{< quiz question="DXA内でカスタムイベント定義を作成することには、どのような価値がありますか？" >}}
{{< quiz-option correct=true >}}アプリケーションのコードをリリースすることなく、分析を変更できます。{{< /quiz-option >}}
{{< quiz-option >}}新しい分析を作成するたびに、アプリケーションのリリースが必要です。{{< /quiz-option >}}
{{< quiz-option >}}カスタムイベントはRUMを無効にします。{{< /quiz-option >}}
{{< quiz-feedback >}}
アプリケーションにコードの変更をプッシュすることなく、実施できる分析を何度でも好きなだけ変更できます。
{{< /quiz-feedback >}}
{{< /quiz >}}
