---
title: 3. ログタイムラインチャート
weight: 3
---

Log Observerで特定のビューを持った後、そのビューをダッシュボードで使用できると、将来的に問題の検出や解決にかかる時間を短縮するのに非常に役立ちます。ワークショップの一環として、これらのチャートを使用する例示的なカスタムダッシュボードを作成します。

**ログタイムライン**チャートの作成を見ていきましょう。ログタイムラインチャートは、時間経過に伴うログメッセージを視覚化するために使用されます。ログメッセージの頻度を確認し、パターンを特定するための優れた方法です。また、環境全体でのログメッセージの分布を確認するための素晴らしい方法でもあります。これらのチャートはカスタムダッシュボードに保存できます。

{{% exercise %}}

まず、関心のある列のみに情報量を減らします

- **ログテーブル**の上にあるテーブル設定{{< icon "settings" >}}アイコンをクリックして**Table Settings**を開き、`_raw` のチェックを外し、次のフィールドが選択されていることを確認します：`k8s.pod.name`、`message`、`version`。
  ![Log Table Settings](../images/log-observer-table.webp)
- タイムピッカーから固定時間を削除し、**Last 15 minutes**に設定します。
- すべてのトレースでこれを機能させるには、フィルターから `trace_id` を削除し、フィールド `service.name=paymentservice` と `sf_environment=[WORKSHOPNAME]` を追加します。
- **Save**をクリックし、**Save to Dashboard**を選択します。
  ![save it](../images/save-query.webp)
- 表示されるチャート作成ダイアログボックスで、**Chart name**として `Log Timeline` を使用します。
- {{% button style="blue" %}}Select Dashboard{{% /button %}}をクリックし、ダッシュボード選択ダイアログボックスで{{% button style="blue" %}}New dashboard{{% /button %}}をクリックします。
- **New dashboard**ダイアログボックスに、新しいダッシュボードの名前を入力します（説明を入力する必要はありません）。次の形式を使用します：`Initials - Service Health Dashboard`、そして{{% button style="blue" %}}Save{{% /button %}}をクリックします。ダッシュボード名はこの後すぐに必要になるので、メモしておいてください。
- リスト内で新しいダッシュボードが強調表示されていることを確認し（**1**）、{{% button style="blue" %}}OK{{% /button %}}（**2**）をクリックします。
  ![Save dashboard](../images/dashboard-save.webp)
- **Chart Type**として**Log Timeline**が選択されていることを確認します。
  ![log timeline](../images/log-timeline.webp?classes=left&width=25vw)
- {{% button %}}Save{{% /button %}}ボタンをクリックします（この時点では**Save and go to dashboard**をクリック**しないで**ください）。

{{% /exercise %}}

次に、**ログビュー**チャートを作成します。
