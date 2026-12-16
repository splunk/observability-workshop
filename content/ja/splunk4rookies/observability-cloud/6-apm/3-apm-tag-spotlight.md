---
title: 3. APM Tag Spotlight
weight: 3
---

{{% exercise title="paymentserviceのTag Spotlightを開く" %}}

- **paymentservice**のタグを表示するには、**paymentservice**をクリックし、右側の機能ペインの**Tag Spotlight**をクリックします（画面の解像度によっては下にスクロールする必要があるかもしれません）。
- **Tag Spotlight**に入ったら、**Show tags with no values**トグルがオフになっていることを確認してください。

{{% /exercise %}}

![APM Tag Spotlight](../images/apm-tag-spotlight.webp)

**Tag Spotlight**のビューは、チャートとカードの両方で設定可能です。デフォルトでは**Requests & Errors**に設定されています。

また、カードに表示されるタグメトリクスを設定することも可能です。以下の任意の組み合わせを選択できます

- Requests
- Errors
- Root cause errors
- P50 Latency
- P90 Latency
- P99 Latency

また、**Show tags with no values**トグルがオフになっていることも確認してください。

{{% exercise title="Tag Spotlightで問題のバージョンを見つける" %}}

{{< quiz question="どのカードが問題を特定するタグを明らかにしていますか？" >}}
{{< quiz-option correct=true >}}「Version」カードです。`v350.10` に対するリクエスト数がエラー数と一致しています。{{< /quiz-option >}}
{{< quiz-option >}}「Browser」カードです。{{< /quiz-option >}}
{{< quiz-option >}}「Region」カードです。{{< /quiz-option >}}
{{< quiz-feedback >}}
**「Version」カードです。`v350.10` に対するリクエスト数がエラー数と一致しています（つまり 100%）**
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

**paymentservice**の問題を引き起こしているバージョンを特定したので、エラーについてさらに詳しい情報が見つかるか確認してみましょう。ページ上部の **← Tag Spotlight** をクリックして、サービスマップに戻ります。
