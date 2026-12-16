---
title: 1. RUM ダッシュボード
weight: 1
---

メインメニューで **Digital Experience** をクリックし、Real User Monitoringの下にある **Overview** をクリックします。RUMホームページが表示されます。このビューは先ほどの簡単な紹介で既に説明しました。

![multiple apps](../images/rum-dashboard.webp)

{{% exercise title="RUMをワークショップ用にフィルタリングする" %}}

* ドロップダウンが以下のように設定/選択されていることを確認して、ワークショップを選択します
  * **Time frame** が **-15m** に設定されていること。
  * **Environment** で **[NAME OF WORKSHOP]-workshop** が選択されていること。
  * **App** で **[NAME OF WORKSHOP]-store** が選択されていること。
  * **Source** が **All** に設定されていること。
* 次に、**Page Views / JavaScript Errors** チャートの上にある **[NAME OF WORKSHOP]-store** をクリックします。
* 新しいダッシュボードビューが表示され、メトリクスが **UX Metrics**、**Front-end Health**、**Back-end Health**、**Custom Workflows** ごとに分類され、過去のメトリクス（デフォルトでは1時間）と比較されます。

{{% /exercise %}}

![RUM Dashboard](../images/rum-metrics-dashboard.webp)

* **UX Metrics:** Page Views、Page Load、Web Vitalsメトリクス。
* **Front-end Health:** Javascript ErrorsとLong Taskの期間およびカウントの内訳。
* **Back-end Health:** Network Errors、Requests、Time to First Byte。
* **Custom Workflows:** カスタムイベントのREDメトリクス（Rate、Error、Duration）。

{{% exercise title="RUMタブを探索する" %}}

* 各タブ（**UX Metrics**、**Front-end Health**、**Back-end Health**、**Custom Workflows**）をクリックして、データを確認します。

{{< quiz question="Custom Workflowsタブのチャートを確認した場合、レイテンシーのスパイクを示しているチャートはどれですか？" >}}
{{< quiz-option correct=true >}}Custom Workflow Duration{{< /quiz-option >}}
{{< quiz-option >}}Page Views{{< /quiz-option >}}
{{< quiz-option >}}JavaScript Errors{{< /quiz-option >}}
{{< quiz-feedback >}}
***Custom Workflow Duration* チャートです。**
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
