---
title: 1. はじめに
weight: 1
---

## 概要

このワークショップでは、*「実際に運用しているフリートに対して、正しいSLOを設定しているか？」* という問いに答えていきます。

{{% notice title="注意" style="info" %}}

- Astronomy Shopのテレメトリ（APM、Kubernetes、ホストメトリクス）を含む共有テナントが提供されます。
- ファシリテーターから提供された認証情報でサインインします。
- このラボでは個人のアクセストークンを使用しないでください。
{{% /notice %}}

### サインインしてMetric Explorerを開く

{{% notice title="演習" style="green" icon="running" %}}

1. ブラウザを開き、**Splunk Workshop Realm** にサインインします（認証情報はファシリテーターから提供されます）。

- **注意:** この組織にはすでに必要な `sf_environment:*` の値があります。

2. **Splunk Observability Cloud** のホームページが表示されることを確認します。
3. 左側のナビゲーションから **Metrics → Metric Explorer** を選択します。
4. **Metrics** と **Entities** の2つのタブが表示されることを確認します。
5. フィルターに使用する環境 `astronomy-shop-*` をメモします。ディメンション `sf_environment:astronomy-shop-*` を使用します。

![metric-explorer](../images/01-home.webp)

{{% /notice %}}

### 必要なメトリクスが存在することを確認する

{{% notice title="演習" style="green" icon="running" %}}

1. **Metrics** タブのまま、検索バーに `service.request` と入力し、Search / Applyを押します。結果を確認します。
2. 検索をクリアします。`container.cpu.usage` と入力し、結果を確認します。
![metric-explorer](../images/01-metric-roster.webp)

{{% /notice %}}

{{% notice title="注意" style="info" %}}
フィルター `sf_environment:astronomy-shop-*` を必ず追加してください。
{{% /notice %}}

### 学んだこと

- Metric Explorerに移動してメトリクスを検索する方法。
- 検索にフィルター `astronomy-shop-*` を適用する方法。
