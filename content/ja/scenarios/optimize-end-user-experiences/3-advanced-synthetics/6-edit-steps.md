---
title: テストステップの編集
linkTitle: 6. テストステップの編集
weight: 6
---

ステップを編集するには、{{< button >}}+ Edit steps or synthetic transactions{{< /button >}} ボタンをクリックします。ここから、各ステップに意味のある名前を付けていきます。

各ステップに、意味のある読みやすい名前を付けます。たとえば次のようになります。

- **Step 1**: **Go to URL** というテキストを **Go to Homepage** に置き換えます
- **Step 2**: **Select Typewriter** というテキストを入力します
- **Step 3**: **Add to Cart** と入力します
- **Step 4**: **Place Order** と入力します

![Editing browser test step names](../_img/browser-edit.png)

{{% notice note %}}
必要に応じて、テストステップを [Transactions](https://docs.splunk.com/observability/en/synthetics/browser-test/set-up-transactional-browser-test.html#add-transactions) にグループ化し、上図のようにトランザクション名を編集します。これは、リソースのウォーターフォールがURLごとに分割されないSingle Page Apps（SPA）で特に役立ちます。トランザクションに基づいてチャートやアラートを作成することもできます。
{{% /notice %}}

{{% button style="blue" %}}< Return to test{{% /button %}} をクリックしてテスト設定ページに戻り、{{% button style="blue" %}}Save{{% /button %}} をクリックしてテストを保存します。

テストダッシュボードに戻り、テスト結果が表示され始めます。

![Browser KPIs chart](../_img/browser-kpis.png)

**おめでとうございます！** Splunk Synthetic MonitoringでReal Browser Testの作成に成功しました。次に、テスト結果をより詳しく見ていきます。
