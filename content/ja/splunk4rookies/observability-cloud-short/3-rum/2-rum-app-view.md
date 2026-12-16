---
title: 2. アプリケーションビュー
weight: 2
---

{{% exercise title="RUMダッシュボードを探索する" %}}

- **UX Metrics**、**Front-end Health**、**Back-end Health**、**Custom Events**、**Network Requests**、**Pages**、**Map View** ごとにメトリクスを分類し、過去のメトリクス（デフォルトでは1時間）と比較するダッシュボードビューが表示されます。

![RUM Dashboard](../images/rum-metric-map-charts.webp)

- このページで利用できるタブは次のとおりです。
  - **UX Metrics** Page Views、Page Load、Web Vitalsのメトリクス
  - **Front-end Health** JavaScript ErrorsとLong Taskの時間および回数の内訳
  - **Back-end Health** Network Errors、Requests、Time to First Byte
  - **Custom Events** カスタムイベントのREDメトリクス（Rate、Error、Duration）
  - **Network Requests** ネットワークURLのグループ化と主要メトリクス
  - **Pages** URLのグループ化、主要メトリクス、Web Vitals
  - **Map View** 地域別のリクエスト

- 各タブをクリックして、データを確認します。

{{< tabs >}}
{{% tab title="質問" %}}

1. **Custom Events** タブのチャートを確認すると、レイテンシーのスパイクを明確に示しているチャートはどれですか？
2. **Map View** タブで、最もリクエスト量が多いのはどこですか？

{{% /tab %}}
{{% tab title="回答" %}}

1. **Custom Event Latency P75**
2. **アイルランド**

{{% /tab %}}
{{< /tabs >}}

- **Custom Events** タブが表示されていることを確認します。
- 問題のあるユーザーセッションを特定するために、**Custom Event Latency P75** チャートのレイテンシーのスパイクを使用します。
- **Custom Event Latency** チャートで、チャートタイトルの下にある **see all** **(1)** リンクをクリックします。

![RUM See All](../images/rum-see-all.webp)

{{% /exercise %}}
