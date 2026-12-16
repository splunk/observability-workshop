---
title: 7. APMウォーターフォール
weight: 7
---

**Trace Waterfall** は、トレース内のすべてのスパンを階層的なタイムラインとして表示します。各行は、サービスリクエストやAPI呼び出しなどの1つの作業単位を表します。行の位置はその作業がいつ発生したかを示し、長さはかかった時間を示します。

階層は、作業がサービス間をどのように移動したかを示します。*401* などのエラーバッジは、失敗に関連するスパンを強調表示します。スパンを選択すると、右側のペインにその詳細とタグが表示されます。

{{< notice >}}
**Trace View** は、*analysis panel* と *Span properties* ペインの両方が表示された状態で開くことがあり、ウォーターフォールの表示領域が狭くなります。スペースを広げるには、パネルの切り替え **(1)** を選択してanalysis panelを折りたたみ、X **(2)** を選択してSpan propertiesを閉じます。*Span properties* は、ウォーターフォールでスパンを選択すればいつでも再表示できます。
![panes_open](../images/apm-waterfall-panes-open.webp)
{{< /notice >}}

{{% exercise title="失敗しているpaymentスパンを調べる" %}}

* ウォーターフォールで、`PaymentService/Charge` オペレーションを含むcheckoutのブランチを見つけます。

* 必要に応じてブランチを展開し、赤いエラーバッジまたはHTTPステータス **13** が付いたスパンを探します。

* 失敗している 'payment: charge' スパンを選択します。右側に *Span* propertiesペインが開きます。

* スパンの詳細とタグを確認します。必要に応じてペインをスクロールし、エラー情報とサービスのバージョンを見つけます。

![Trace Waterfall](../images/apm-trace-waterfall.webp)

{{< quiz question="Span Detailsで報告されているエラーメッセージとバージョンは何ですか？" >}}
{{< quiz-option correct=true >}}`Invalid request` と `v350.10`{{< /quiz-option >}}
{{< quiz-option >}}`Timeout` と `v350.9`{{< /quiz-option >}}
{{< quiz-option >}}`Internal Service Error` と `v350.8`{{< /quiz-option >}}
{{< quiz-feedback >}}
**`Internal Service Error` と `v350.10`**。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

失敗しているスパンと、影響を受けたサービスのバージョンを特定しました。次は、**Related Content** を使って関連するログを開き、エラーをさらに調査します。
