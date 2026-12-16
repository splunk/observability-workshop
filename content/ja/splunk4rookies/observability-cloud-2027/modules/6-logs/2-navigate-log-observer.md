---
title: 2. 調査の範囲を決める
weight: 2
time: 6 minutes
---

すべての比較が同じアプリケーションと期間を対象にするよう、最初に調査の範囲をはっきり決めます。

{{% exercise title="Logsを開いて環境を選択する" %}}

1. Splunk Observability Cloudのメインナビゲーションから **Logs** を開きます。この演習では **Builder** を使います。
2. インストラクターから提供された **connection** と **index** を選択します。
3. タイムピッカーで **Custom → Absolute** を選択し、インストラクターから提供された調査期間を入力します。表示されているタイムゾーンを確認してから **Apply** を選択します。結果を比較している間は、この期間を変更しないでください。
4. 以前の調査で残っているトレースID、重大度などのフィルターを削除します。
5. **Add Filter → Fields** を選択し、`deployment.environment` を検索してフィールドを選択します。ワークショップの環境名を入力し、**include** を選択します。`service.name = checkout` についても同じ操作を繰り返します。
6. **Run search** を選択します。

{{% /exercise %}}

**timeline** は、条件に一致するログのアクティビティを要約したものです。**Logs table** には個々のイベントが含まれ、**Fields** リストを使うとイベントの構造化された属性を調べられます。

![Checkout logs scoped to the workshop environment, one index, and a fixed investigation window](../images/checkout-scope.jpg)

checkoutは複数のサービスにまたがって注文を取りまとめ、複数の種類のイベントを出力します。次のページでは、購入の完了を記録するイベントを選びます。

{{% notice title="範囲の確認" style="info" %}}
checkoutのイベントが表示されない場合は、connection、index、環境、時間範囲をインストラクターと確認してください。検索結果が空であることは、アプリケーションが健全であることや、差異が解消されたことの根拠にはなりません。
{{% /notice %}}
