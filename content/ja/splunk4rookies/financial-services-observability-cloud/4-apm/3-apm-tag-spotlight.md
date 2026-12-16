---
title: 3. APM Tag Spotlight
weight: 3
---

{{% exercise %}}

* **wire-transfer-service** のタグを表示するには、**wire-transfer-service** をクリックし、右側のFunctionsペインで **Tag Spotlight** をクリックします（画面の解像度によっては、下にスクロールする必要があります）。**Tag Spotlight** に移動したら、**Show tags with no values** トグルがオフになっていることを確認します。

{{% /exercise %}}

![APM Tag Spotlight](../images/apm-tag-spotlight.webp)

**Tag Spotlight** のビューは、チャートとカードの両方で設定できます。デフォルトのビューは **Requests & Errors** です。

カードに表示するタグのメトリクスも設定できます。次の項目を任意に組み合わせて選択できます。

* Requests
* Errors
* Root cause errors
* P50 Latency
* P90 Latency
* P99 Latency

また、**Show tags with no values** トグルがオフになっていることも確認してください。

カードをスクロールして、wire-transfer-serviceのテレメトリが提供するタグを確認してみましょう。

{{% exercise %}}

{{< quiz question="問題が何かを特定できるタグを示しているのはどのカードですか？" >}}
{{< quiz-option correct=true >}}versionカード。`v350.10` へのリクエスト数がエラー数と一致している。{{< /quiz-option >}}
{{< quiz-option >}}browserカード。{{< /quiz-option >}}
{{< quiz-option >}}regionカード。{{< /quiz-option >}}
{{< quiz-feedback >}}
***version* カードです。`v350.10` へのリクエスト数がエラー数と一致しており、100% です。**
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

問題を引き起こしている **wire-transfer-service** のバージョンを特定できたので、エラーについてさらに詳しい情報を探してみましょう。ブラウザの戻るボタンを押して、Service Mapに戻ります。
