---
title: 4. APM サービスブレイクダウン
weight: 4
---

{{% exercise %}}

* Service Mapで **wire-transfer-service** を選択します。
* 右側のペインで {{% button style="grey"  %}}Breakdown{{% /button %}} をクリックします。
* 一覧から `tenant.level` を選択します。
* Service Mapに戻り、**gold**（最も価値の高いユーザー層）をクリックします。
* {{% button style="grey"  %}}Breakdown{{% /button %}} をクリックして `version` を選択します。これはサービスのバージョンを示すタグです。
* **silver** と **bronze** についても同じ操作を繰り返します。
{{< quiz question="表示されている内容から何がわかりますか？" >}}
{{< quiz-option correct=true >}}すべての `tenant.level` が `v350.10` の影響を受けている。{{< /quiz-option >}}
{{< quiz-option >}}影響を受けているテナントレベルは1つだけ。{{< /quiz-option >}}
{{< quiz-option >}}`v350.9` がエラーの原因になっている。{{< /quiz-option >}}
{{< quiz-feedback >}}
**すべての `tenant.level` が `v350.10` の影響を受けています**
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

**wire-transfer-service** が **gold**、**silver**、**bronze** の3つのサービスに分割されて表示されます。さらに各テナントは、バージョン（`v350.10` と `v350.9`）ごとに2つのサービスに分割されています。

![APM Service Breakdown](../images/apm-service-breakdown.webp)

{{% notice title="スパンタグ" style="info" %}}
スパンタグを使ってサービスを分割できるのは、非常に強力な機能です。顧客、バージョン、リージョンなどの違いによって、サービスのパフォーマンスがどう異なるかを確認できます。この演習では、**wire-transfer-service** の `v350.10` がすべての顧客に問題を引き起こしていることがわかりました。
{{% /notice %}}

次に、トレースを掘り下げて何が起きているのかを確認する必要があります。
