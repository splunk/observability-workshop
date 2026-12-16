---
title: 3. ビジネスイベントを見つける
weight: 3
time: 6 minutes
---

checkoutは購入を処理する間に複数のメッセージを出力します。**`order placed`** イベントを使って完了した購入に絞り込み、各注文の金額と請求額の比較に使うフィールドを調べます。

{{% exercise title="注文のビジネスフィールドを調べる" %}}

1. ステップ2で設定した検索範囲と調査期間はそのままにします。
2. **Add Filter → Keyword** を選択し、**`order placed`** と入力して **include** を選択します。**Run search** を選択します。
3. **Logs table** の行を1つ開き、JSON本文の `message` フィールドが `order placed` であることを確認します。

    これらの完了イベントにより、調査対象の購入を一貫した条件でそろえられます。

4. JSON本文または **Fields** リストで **`app.order.amount.usd`** と **`app.order.amount.charged.usd`** を探します。この2つは、ステップ4で列として追加するフィールドです。現地通貨の金額と区別するには、以下の一覧を参照してください。

| フィールド | 意味 |
| --- | --- |
| `app.order.id` | 注文を識別します |
| `app.order.currency` | 購入者の通貨 |
| `app.order.amount` | その通貨での注文の全額 |
| `app.order.amount.charged` | その通貨での請求額 |
| `app.order.amount.usd` | 注文の全額を USD で表したもの |
| `app.order.amount.charged.usd` | 請求額を USD で表したもの |

行をまたいで同じ通貨基準で注文金額と請求額を比較するには、2つのUSDフィールドを使います。現地通貨の金額は通貨が異なる場合があるため、JPYの金額とUSDの金額はそのままでは比較できません。

![A completed order with matching full and charged amounts in its structured business fields](../images/order-fields-healthy.jpg "例: 影響を受けていない完了済みの注文。注文 ID と金額は環境によって異なります。")

イベントの詳細ペインを閉じて結果テーブルに戻ります。検索フィルターと時間範囲は変更しないでください。

{{% /exercise %}}

個々の注文は影響を受けていない場合もあります。次は、金額のフィールドを列として追加し、同じ検索でより多くの注文を比較できるようにします。
