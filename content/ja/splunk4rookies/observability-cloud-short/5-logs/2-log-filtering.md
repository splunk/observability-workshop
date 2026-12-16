---
title: 2. ログのフィルタリング
weight: 2
---

{{% exercise title="エラーログに絞り込む" %}}

* ログ内のエラーメッセージだけに焦点を当てる必要があります。
* **Group By** **(1)** ドロップダウンボックスをクリックし、フィルターを使用して **severity** を見つけます。
* 選択したら {{% button style="blue" %}}Apply{{% /button %}} ボタンをクリックします（チャートの凡例がdebug、error、infoを表示するように変わることに注目してください）。

![legend](../images/severity-logs.webp)

* エラーログのみを選択するには、凡例の「error」という単語 **(2)** をクリックし、**Add to filter** を選択します。次に、ページ上部の {{% button style="blue" %}}Run Search{{% /button %}} をクリックします。

![Error Logs](../images/log-observer-errors.webp)

{{% /exercise %}}

次に、ログエントリの詳細を見ていきます。
