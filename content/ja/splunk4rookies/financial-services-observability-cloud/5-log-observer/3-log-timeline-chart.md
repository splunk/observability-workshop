---
title: 3. Log Timeline チャート
weight: 3
---

Log Observerで特定のビューを作成したら、そのビューをダッシュボードで使えるようにしておくと、今後の問題の検出や解決にかかる時間の短縮に非常に役立ちます。このワークショップでは、これらのチャートを使用するカスタムダッシュボードの例を作成します。

**Log Timeline** チャートの作成を見ていきましょう。Log Timelineチャートは、ログメッセージを時系列で可視化するために使用します。ログメッセージの頻度を確認し、パターンを特定するのに最適です。また、環境全体でのログメッセージの分布を確認するのにも適しています。これらのチャートはカスタムダッシュボードに保存できます。

{{% exercise %}}

まず、表示する情報を必要な列だけに絞り込みます。

* **Logs table** の上にあるConfigure Table {{% icon icon="cog" %}} アイコンをクリックして **Table Settings** を開き、`_raw` のチェックを外して、`k8s.pod.name`、`message`、`version` の各フィールドが選択されていることを確認します。
  ![Log Table Settings](../images/log-observer-table.webp)
* タイムピッカーから固定の時間を解除し、**Last 15 minutes** に設定します。
* すべてのトレースで機能するように、フィルターから `trace_id` を削除し、`sf_service=wire-transfer-service` と `sf_environment=[WORKSHOPNAME]` の各フィールドを追加します。
* **Save** をクリックし、**Save to Dashboard** を選択します。
  ![save it](../images/save-query.webp)
* 表示されるチャート作成ダイアログボックスで、**Chart name** に `Log Timeline` と入力します。
* {{% button style="blue" %}}Select Dashboard{{% /button %}} をクリックし、Dashboard Selectionダイアログボックスで {{% button style="blue" %}}New dashboard{{% /button %}} をクリックします。
* **New dashboard** ダイアログボックスで、新しいダッシュボードの名前を入力します（説明は不要です）。`Initials - Service Health Dashboard` の形式で入力し、{{% button style="blue" %}}Save{{% /button %}} をクリックします。
* リストで新しいダッシュボードがハイライトされていることを確認し **(1)**、{{% button style="blue" %}}OK{{% /button %}} をクリックします **(2)**。
  ![Save dashboard](../images/dashboard-save.webp)
* **Chart Type** として **Log Timeline** が選択されていることを確認します。
  ![log timeline](../images/log-timeline.webp?classes=left&width=25vw)
* {{% button %}}Save{{% /button %}} ボタンをクリックします（この時点では **Save and goto dashboard** をクリック**しないでください**）。

{{% /exercise %}}

次に、**Log View** チャートを作成します。
