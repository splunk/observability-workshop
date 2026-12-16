---
title: 5. フラストレーションシグナル
weight: 5
---

すべてのユーザーインタラクションが意図どおりに行われ、成功するわけではありません。DXAは **フラストレーションシグナル**（ユーザーが摩擦に直面していることを示す行動上の指標）を追跡するため、チームは問題が解約やサポートチケットにつながる前に修正できます。

代表的なフラストレーションシグナルには、**レイジクリック**（短時間に繰り返されるクリック）、**デッドクリック**（操作できない要素のクリック）、セッション中の **エラー** があります。

{{% exercise title="摩擦をモニタリングする" %}}

1. プロジェクトの **Analyses** タブに戻り、**`Frustration`** 時系列を開きます。
2. チャート、データテーブル、リンクされたセッションリプレイを確認します。

![Time series chart showing rage clicks, errors, and dead clicks over time in the Astronomy Shop](../images/frustration-timeseries.webp)

チャートを見てください。レイジクリック、エラー、デッドクリックといった各種フラストレーションシグナルを時系列で追跡しています。ワークショップのセッションでは、複数のユーザーが摩擦のポイントに直面していることがわかります。リンクされたセッションリプレイをいくつか開いて、ユーザーが何をしていたかを確認します。

{{< quiz question="Astronomy Shopのどの部分が、ユーザーのフラストレーションの原因になっていますか？" >}}
{{< quiz-option >}}商品ページのAsk AIテキスト入力欄。{{< /quiz-option >}}
{{< quiz-option >}}Add To Cartボタン。{{< /quiz-option >}}
{{< quiz-option correct=true >}}Show All Reviewsボタン。{{< /quiz-option >}}
{{< quiz-option >}}通貨セレクター。{{< /quiz-option >}}
{{< quiz-feedback >}}
ユーザーはレビューが展開されると期待して **Show All Reviews** をクリックしますが、何も起こらないため、何度もクリックします。反応しない要素をクリックするのは典型的な **デッドクリック** のパターンで、繰り返しクリックすると **レイジクリック** になります。

![Session replay showing a user rage clicking the non-responsive Show All Reviews button](../images/frustration-replay.webp)
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

{{% notice title="ビジネスへの影響" style="info" %}}
フラストレーションシグナルは、顧客満足度、サポートの問い合わせ件数、解約と相関します。これらを継続的にモニタリングすることで、UXの改善が実際に摩擦を減らしているかどうかを測定できます。これはNPSやリテンションのKPIに直結します。
{{% /notice %}}

個々のフラストレーションイベントは、ユーザーが *どこで* つまずいているかを説明します。**コンバージョンファネル** は、そうしたつまずきがチェックアウトのような重要なジャーニーの完了を妨げているかどうかを明らかにします。
