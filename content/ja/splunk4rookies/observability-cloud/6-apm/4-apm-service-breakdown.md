---
title: 4. APMサービスブレイクダウン
weight: 4
---

{{% exercise title="テナントレベルでブレイクダウンする" %}}

- サービスマップで**paymentservice**を選択します。
- 右側のペインで{{% button style="grey"  %}}Breakdown{{% /button %}}をクリックします。
- リストから `tenant.level` を選択します。
- サービスマップに戻り、**gold**をクリックします。
- {{% button style="grey"  %}}Breakdown{{% /button %}}をクリックして `version` を選択します。これはサービスバージョンを表示するタグです。
- これを**silver**と**bronze**についても繰り返します。
{{< quiz question="表示されている内容からどのような結論が導き出せますか？" >}}
{{< quiz-option correct=true >}}すべての `tenant.level` が `v350.10` の影響を受けています。{{< /quiz-option >}}
{{< quiz-option >}}1つのテナントレベルだけが影響を受けています。{{< /quiz-option >}}
{{< quiz-option >}}`v350.9` がエラーの原因となっているバージョンです。{{< /quiz-option >}}
{{< quiz-feedback >}}
**すべての `tenant.level` が `v350.10` の影響を受けています**
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

これで**paymentservice**が**gold**、**silver**、**bronze**の3つのサービスに分解されているのが確認できます。各テナントは2つのサービスに分解されており、それぞれのバージョン（`v350.10` と `v350.9`）に対応しています。

![APM Service Breakdown](../images/apm-service-breakdown.webp)

{{% notice title="スパンタグ" style="info" %}}

スパンタグを使用してサービスを分解することは非常に強力な機能です。これにより、異なる顧客、異なるバージョン、異なる地域などに対して、サービスがどのようにパフォーマンスを発揮しているかを確認できます。この演習では、**paymentservice**の `v350.10` がすべての顧客に問題を引き起こしていることを特定しました。

{{% /notice %}}

次に、何が起きているかを確認するためにトレースを詳しく調べる必要があります。
