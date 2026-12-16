---
title: 3. APM Tag Spotlight
weight: 3
---

{{% exercise title="Tag Spotlightで問題のバージョンを見つける" %}}

* **Tag Spotlight** に入ったら、**Show tags with no values** のトグルがオフになっていることを確認します。

![APM Tag Spotlight](../images/apm-tag-spotlight.webp)

* このビューには一連のカードが表示され、各カードはインデックス化されたタグ（Endpoint、Environment、Versionや、tenant.levelなどのカスタムタグ）を表します。各カードでは、タグの値の分布と、リクエスト数、エラー数、根本原因エラー、レイテンシーのパーセンタイル（P50、P90、P99）などの主要メトリクスを確認できます。

{{< quiz question="問題が何かを特定するタグを明らかにしているのは、どのカードですか？" >}}
{{< quiz-option correct=true >}}versionカード。`v350.10` へのリクエストがエラーと一致している。{{< /quiz-option >}}
{{< quiz-option >}}browserカード。{{< /quiz-option >}}
{{< quiz-option >}}regionカード。{{< /quiz-option >}}
{{< quiz-feedback >}}
**「*version*」カードです。`v350.10` に対するリクエスト数がエラー数と一致しています（100%）。**
{{< /quiz-feedback >}}
{{< /quiz >}}

* 問題を示すタグを特定できたので、エラーについてさらに詳しい情報が見つかるか確認してみましょう。
* ページ上部の **paymentservice** の上にある **APM** リンクをクリックして、**APM Overview** に戻ります。
* **APM Overview** で、右側のペインの **Service Map** をクリックします。
{{% /exercise %}}
