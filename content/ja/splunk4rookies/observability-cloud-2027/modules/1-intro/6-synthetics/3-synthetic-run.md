---
title: 3. Synthetic実行の詳細
weight: 3
---

実行の詳細ページには、この特定のテスト実行中にSyntheticユーザーが体験した内容が表示されます。失敗のサマリーでは影響を受けたトランザクションとステップが特定され、フィルムストリップと動画では、失敗に至るまでのアプリケーションの動作を確認できます。

{{% exercise title="失敗したテスト実行を調べる" %}}

* **失敗のサマリー (1)** を確認します。*Synthetic transaction*、*失敗したステップ*、*報告されたエラー* をメモします。
* **Filter** by a synthetic transaction, page, or step (2) を開き、Synthetic transactionsの下にある **Place Order** を選択します。これにより、ジャーニーのチェックアウト部分に表示が限定されます。
* **フィルムストリップ (3)** を左から右へ確認し、テストの進行に伴って *Astronomy Shop* がどのように表示されたかを確認します。
* **Video** ペインで **Play (4)** を選択し、記録されたテストのジャーニーを再生します。

最後のスクリーンショットと動画を、失敗のサマリーと比較します。テストがタイムアウトしたときに、Syntheticユーザーが何を待っていたかを特定します。

<!-- * Use your mouse to scroll left and right through the filmstrip to see how the site was being rendered during the test run.
* In the Video pane, press on the play button **▶** **(1)** to see the test playback.
* Using the filter above the filmstrip, under the heading **Filter by a synthetic transaction, page, or step** **(2)**, click on **Place Order** under **Synthetic transactions**. -->

![waterfall](../images/synth-waterfall.webp)

{{< quiz question="どのステップが失敗しましたか？また、テストがタイムアウトした原因となった条件は何ですか？" >}}
{{< quiz-option correct=true >}}ステップ6のconfirm checkout。確認のテキストが時間内に表示されませんでした。{{< /quiz-option >}}
{{< quiz-option >}}ステップ1のホームページを開く操作。サイトがまったく読み込まれなかったためです。{{< /quiz-option >}}
{{< quiz-option >}}ステップ3のカートへの追加。商品が在庫切れだったためです。{{< /quiz-option >}}
{{< quiz-feedback >}}
**ステップ6（confirm checkout）が失敗しました。期待される確認テキスト「We’ve sent you a confirmation email」が許容時間内に表示されなかったため、テストがタイムアウトしました。**
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
