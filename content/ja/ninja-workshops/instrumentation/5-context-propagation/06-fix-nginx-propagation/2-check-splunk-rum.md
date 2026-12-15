---
title: Splunk RUMで確認する
linkTitle: Splunk RUMで確認する
weight: 2
time: 5 minutes

---
このステップでは、RUMセッションがリクエストにどのようにコンテキストを付加し、それがSplunk Observability Cloudでどのように表示されるかを確認します。これは、APMの問題がRUMにどのように反映されるかを示す「問題のある状態」です。

## RUMリクエストパス

{{% notice title="注意" style="green" icon="running" %}}
デプロイ後、RUMデータが表示されるまで **2〜5分** かかります。
{{% /notice %}}

1. ブラウザでアプリケーション `http://localhost:30080` に移動します
2. Command + Shift + Rでブラウザのセッションを再読み込みします
3. ブラウザのDevTools → **Network** タブを開きます
4. 注文を行います
5. Networkタブで `POST /api/orders` リクエストを調べます
6. リクエストに `traceparent` ヘッダー（Splunk RUMが挿入したもの）が含まれていることを確認します

ヘッダーの例

```
traceparent: 00-2476afefb1c010fa965d0e96d09c76c4-03d3d28b2b0f6290-01
```

![nginx-trcprnt](../images/traceparent-nginx.png)

{{% notice title="注意" style="green" icon="running" %}}
traceIDの値（青色でハイライトされている部分）をコピーしてください。次のステップで使用します。
{{% /notice %}}

ブラウザは正しく計装されており、リクエストを期待どおりに処理しているように見えます。

## Splunk RUMで確認する

1. **Digital Experience → Session Search** に移動します
2. **Environment → `workshop-$INSTANCE`** でフィルタリングします
3. 最近のセッションを開きます
4. `fetch` リクエストを探します
5. 'api/catalog` のAPM相関リンクが表示されます。
6. ハイパーリンクにカーソルを合わせると、相関付けられたトレースの詳細が表示されます

![rumtrc](../images/nginx-rum-trc.png)
