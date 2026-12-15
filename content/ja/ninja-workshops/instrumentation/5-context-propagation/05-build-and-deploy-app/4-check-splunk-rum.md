---
title: Splunk RUMで確認する
linkTitle: 4. Splunk RUMで確認する
weight: 4
time: 10 minutes

---
このステップでは、RUMセッションがリクエストにどのようにコンテキストを付加し、それがSplunk Observability Cloudでどのように表示されるかを確認します。これは、APMの問題がRUMにどのように反映されるかを示す「問題のある状態」です。

## RUMリクエストパス

1. **http://(your-instance-url):30080** を開きます
2. ブラウザのDevTools → **Network** タブを開きます
3. 異なる商品で3〜5件の注文を行います
4. Networkタブで `POST /api/orders` リクエストを調べます
5. リクエストに `traceparent` ヘッダー（Splunk RUMが挿入したもの）が含まれていることを確認します

ヘッダーの例

```
traceparent: 00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-01
```

ブラウザは正しく計装されており、リクエストを期待どおりに処理しているように見えます。

{{% notice title="注意" style="green" icon="running" %}}
デプロイ後、RUMデータが表示されるまで **2〜5分** かかります。
{{% /notice %}}

## Splunk RUMで確認する

1. **Digital Experience → Session Search** に移動します
2. **Environment → `workshop-$INSTANCE`** でフィルタリングします
3. 最近のセッションを開きます
4. `fetch` リクエストを探します
5. APM相関リンクが表示されるのは 'api/catalog` だけです。

![rum](../images/rumsesh-b4.png)

{{% notice title="注意" style="green" icon="running" %}}
catalogのパスはエッジゲートウェイを通りません。catalog-apiはfrontend-apiから直接呼び出されます。

   Browser → frontend NGINX → frontend-api → catalog-api

 そのため、他の箇所でコンテキスト伝播が断絶していても、SplunkはServer-Timingと、catalogの呼び出しを含むfrontend-apiのトレースを使って、GET /api/catalogのfetchをバックエンドのAPMと相関付けることができます。
{{% /notice %}}

## チェックポイント

RUMとAPMのどちらも **断絶状態** を示しています。

現時点では、他のサービスへのAPM相関リンクは表示されていません。これは、ゲートウェイが `storefront-api` に到達する前に `traceparent` ヘッダーを除去してしまうため、RUMがバックエンドのAPMトレースにリンクできないからです。Splunk RUMは、相関付けに `Server-Timing` と一致するトレースIDを利用しています。

次のステップで、これらの問題を解決します。
