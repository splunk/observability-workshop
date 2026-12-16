---
title: 4. APMサービスブレイクダウン
weight: 4
---

{{% exercise title="サービスをバージョン別に分解する" %}}

* Service Mapで **paymentservice** を選択します。
* 右側のペインで {{% button style="grey"  %}}Breakdown{{% /button %}} をクリックします。
* リストから `version` を選択します。
{{< quiz question="表示されている内容からどのような結論が導き出せますか？" >}}
{{< quiz-option correct=true >}}`v350.9` にはエラーがない。`v350.10` に問題がある。{{< /quiz-option >}}
{{< quiz-option >}}両方のバージョンとも正常。{{< /quiz-option >}}
{{< quiz-option >}}`v350.9` のみが失敗している。{{< /quiz-option >}}
{{< quiz-feedback >}}
**`v350.9` にはエラーがありませんが、`v350.10` には明らかに問題があります。**
{{< /quiz-feedback >}}
{{< /quiz >}}

![APM Service Breakdown](../images/apm-service-breakdown.webp)

{{% notice title="スパンタグ" style="info" %}}
スパンタグを使用してサービスを分解するのは非常に強力な機能です。これにより、異なる顧客、異なるバージョン、異なる地域などに対して、サービスがどのようなパフォーマンスを発揮しているかを確認できます。この演習では、**paymentservice** の `v350.10` が問題を引き起こしていることを特定しました。
{{% /notice %}}

* 次に、何が起きているかを確認するためにトレースを詳しく調べる必要があります。**paymentservice** の `v350.10` の赤い円 **(1)** をクリックし、右側のペインの **Traces** **(2)** タブをクリックします。

{{% /exercise %}}
