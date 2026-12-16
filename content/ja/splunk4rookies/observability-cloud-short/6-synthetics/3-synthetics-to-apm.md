---
title: 3. SyntheticsからAPMへ
weight: 3
---

{{% exercise title="SyntheticsからAPMに移動する" %}}

* ウォーターフォールで **POST checkout** で始まるエントリを見つけます。見つからない場合は、前の画面に戻り、**Run results** ページから別の失敗した実行結果を選択します。

![Place Order](../images/run-results-place-order.webp)

* **>** **(1)** をクリックしてメタデータセクションを開きます。収集されたメタデータを確認し、**Response Headers** の下にある **server-timing** ヘッダーに注目します。このヘッダーにより、テスト実行をバックエンドのトレースに関連付けることができます。
* ウォーターフォールの **POST checkout** の行にある青い {{% icon icon="link" %}} **APM** **(2)** リンクをクリックします。

![APM trace](../images/apm-trace.webp)

* **paymentservice** **(1)** で1つ以上のエラーが表示されていることを確認します。
* 同じエラーであることを確認するために、**Logs** **(2)** のRelated Contentをクリックします。
* 前の演習を繰り返して、エラーのみに絞り込みます。
* エラーログを表示して、無効なトークンが原因で支払いが失敗したことを確認します。

{{% /exercise %}}
