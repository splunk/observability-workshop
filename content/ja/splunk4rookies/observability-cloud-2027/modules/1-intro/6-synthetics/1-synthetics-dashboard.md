---
title: 1. Syntheticsダッシュボード
weight: 1
---

{{% exercise title="Syntheticテストを見つける" %}}

* Splunk Observability Cloudのメインメニューで **Digital Experience (1)** を選択し、**Synthetics tests (2)** を選択します。構成済みのSyntheticテストの一覧が開きます。

![Open Synthetics tests from the Digital Experience menu](../images/get-to-synth.webp)

* ワークショップの前半で、**RUM** と **APM** から、*PlaceOrder* 操作中にユーザーが失敗を経験していることがわかりました。スケジュールされたSyntheticテストでも、同じ問題が検出されたかどうかを確認しましょう。

  * **Test types** を **Browser (3)** に設定します。
  * **Search** に **[NAME OF WORKSHOP] (4)** と入力して、ワークショップのブラウザテストを表示します。
  * **Last run status** を **All (5)** に設定します。フィルターに個別のオプションが表示される場合は、すべてのステータスが選択されていることを確認します。これにより、最新の実行が成功していると、以前に失敗した実行があるテストが表示されなくなる、という事態を防げます。
  * ワークショップの **browser test (6)** の **青い** 名前を選択して、テスト結果を開きます。

  ![Transaction Filter](../images/failed-run-results.webp)

{{% /exercise %}}
