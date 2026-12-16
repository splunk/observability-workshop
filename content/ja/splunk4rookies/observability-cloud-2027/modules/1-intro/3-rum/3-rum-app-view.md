---
title: 3. アプリケーションビュー
weight: 3
---

{{% exercise title="RUMダッシュボードを確認する" %}}

Astronomy Shopの詳細なRUMダッシュボードが表示されています。上部のフィルターには、現在分析しているアプリケーション、環境、データソース、時間範囲が表示されます。

デフォルトでは、選択した時間範囲を以前の期間（デフォルトでは1日）と比較して表示する場合があります。これにより、アプリケーションの利用状況、パフォーマンス、エラーの変化や異常なパターンに気づきやすくなります。

![RUM Dashboard](../images/rum-metric-map-charts.webp)

ダッシュボードは複数のタブで構成されています。

* **UX Metrics** — ページビュー、ページ読み込みのパフォーマンス、ルート変更、Core Web Vitalsを確認します。
* **Front-end Health** — アプリケーションが遅く感じられたり応答しなくなったりする原因となる、JavaScriptエラーや長時間実行されるブラウザタスクを調査します。
* **Back-end Health** — ネットワークリクエスト、リクエストエラー、Time to First Byte（TTFB）を確認します。TTFBは、ブラウザがレスポンスを受信し始めるまでの速さを測定します。
* **Custom Workflows** — 購入の完了など、重要なユーザージャーニーを確認します。チャートにはリクエストレート、エラー、所要時間が表示されます。
* **Pages** — 個々のページやURLのグループごとに、トラフィック、パフォーマンス、Web Vitalsを比較します。
* **Network Requests** — アプリケーションのネットワーク呼び出しと、その主要なパフォーマンスメトリクスおよびエラーメトリクスを確認します。
* **Map View** — アプリケーションのアクティビティが記録された地理的な場所を確認します。

各タブを選択して、チャートを確認してください。現時点ですべてのメトリクスを理解する必要はありません。チャートのタイトル、単位、目に見えるスパイクや異常なパターンに注目してください。

{{< quiz question="Custom Workflow Duration P75チャートで、P75の所要時間が最も長いワークフローはどれですか？" >}}
{{< quiz-option >}}AddToCart{{< /quiz-option >}}
{{< quiz-option correct=true >}}PlaceOrder{{< /quiz-option >}}
{{< quiz-option >}}CheckoutError{{< /quiz-option >}}
{{< quiz-option >}}OrderConfirmed{{< /quiz-option >}}
{{< quiz-feedback >}}
**PlaceOrder** は、ほかのワークフローよりもかなり遅くなっています。ほかのワークフローがミリ秒単位で完了するのに対し、**P75 duration** は数秒で、10秒近くに達するスパイクが繰り返し発生しています。値は異なる場合がありますが、同じパターンが見られるはずです。
{{< /quiz-feedback >}}
{{< /quiz >}}

**Map View** タブを開き、アプリケーションのアクティビティがどの場所から来ているかを確認します。結果は、皆さんやほかの参加者がどこからアクセスしているかによって異なります。

* **Custom Workflows** タブ **(1)** を表示していることを確認します。
* 問題のあるユーザーセッションを特定するために、**Custom Workflow Duration P75** チャートのレイテンシーのスパイクを使用します。
* **Custom Workflows Duration** チャートで、チャートタイトルの下にある **see all** **(2)** リンクをクリックします。

![RUM See All](../images/rum-see-all.webp)

{{< notice tip >}}
P75とは？
P75は75パーセンタイルです。P75の所要時間が500ミリ秒であれば、記録されたインタラクションの75%が500ミリ秒以内に完了し、25%はそれより長くかかったことを意味します。
{{< /notice >}}

{{% /exercise %}}
