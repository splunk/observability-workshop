---
title: 5. 検索を保存して結果を確認する
weight: 5
time: 6 minutes
---

検索を保存しておくと、この調査に戻ったり、修正後に新しい注文を確認したりできます。このワークショップには正規の無料注文はないため、金額がプラスの完了済みの購入で請求額がゼロのものは調査が必要です。

{{% exercise title="調査を保存する" %}}

1. connection、index、環境、checkoutサービス、`order placed` イベントはそのままにします。個々のケースを調べるために使った注文ID、トレースID、Pod、プロモーションコードの絞り込みは削除します。
2. 影響を受けた注文を開き、`app.order.amount.charged.usd` の値 `0` を選択します。**More (⋯)** → **Add to filter** を選択し、検索を実行して請求額ゼロの注文に絞り込みます。
3. 一致した注文を調べ、`app.order.amount.usd` がプラスであることを確認します。保存した検索で見つかるのは請求額ゼロの注文です。対応者はイベントの詳細で注文の全額を確認します。
4. **Save as** → **Save query** を選択します。**`<your-name> — zero-charge orders`** のような一意の名前を入力します。

短い説明を追加し、クエリの範囲を確認します。インストラクターから共有を求められない限り、公開共有はオフのままにします。**Save** を選択し、**Saved Queries** でクエリを見つけます。クエリを開き直すときは、目的の調査期間を設定し直してください。

![Save Query form containing the zero-charge filter, checkout service, workshop environment, and log index](../images/save-zero-charge-query.jpg "保存する前にクエリの名前と範囲を確認します。")

{{% /exercise %}}

請求額ゼロで絞り込んでおけば、別のプロモーションが同じ問題を起こした場合にもこの検索が役立ちます。実際のアプリケーションでは、結果を解釈する際に、承認済みの無料注文やその他の正当な例外を考慮してください。

{{% notice title="任意: SPLで条件を正確に表す" style="info" %}}
SPLに慣れている場合は、次の検索で両方の金額の条件を表せます。indexと環境はワークショップの値に置き換えてください。**Builder と SPL はクエリの状態を別々に保持する** ため、モードを切り替えるときは検索全体を入力します。

```spl
index="astronomy-shop" deployment.environment="rookies26-revleak-demo" service.name="checkout" "order placed"
| where 'app.order.amount.usd' > 0 AND 'app.order.amount.charged.usd' = 0
```

同じ調査期間を使って、この結果と調べた注文を比較します。
{{% /notice %}}

チームが価格ルールを修正した後、新しい購入に正しく請求されていることをどのように確認するかを計画します。ワークショップ中に、インストラクターがこれらの確認方法を実演する場合があります。

{{% notice style="blue" title="調査完了" icon="wine-bottle" %}}
照合で見つかった差異から調査を始め、**Logs** を使ってその原因を説明しました。注文完了のイベントを見つけ、金額、割引、プロモーションの列を結果に追加しました。これにより、影響を受けた注文と受けていない注文を同じテーブルで比較し、請求額ゼロの原因となったプロモーションを特定できました。さらに、調査を再利用できるよう保存し、回復の確認方法を計画しました。

リクエストの健全性を示すシグナルとビジネス上の結果は、それぞれ異なる問いに答えます。今回の調査では、構造化されたログがその両者を結び付けました。
{{% /notice %}}

{{< pager next="/splunk4rookies/observability-cloud-2027/modules/" nextLabel="モジュール一覧に戻る" >}}
