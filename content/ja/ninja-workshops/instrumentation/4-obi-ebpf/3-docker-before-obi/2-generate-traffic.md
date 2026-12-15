---
title: 2. トラフィックの生成
weight: 2
---

## フロントエンドへのアクセス

{{% exercise %}}

curlを使用してトラフィックを生成します

``` bash
curl -s http://localhost:3000/create-order | jq
```

{{% /exercise %}}

以下のようなJSONレスポンスが表示されます

``` json
{
  "order": "confirmed",
  "payment": {
    "status": "success",
    "transaction_id": "txn-a1b2c3d4e5f6",
    "amount": 42
  }
}
```

リクエストは3つのサービスすべてを通過しました。しかし、現時点では誰も監視していません。

## コードの確認

ソースコードを確認し、計装がまったく行われていないことを確認してください

{{% exercise %}}

``` bash
grep -r "opentelemetry\|otel\|tracing\|instrument" ~/workshop/obi/02-obi-docker/frontend/
grep -r "opentelemetry\|otel\|tracing\|instrument" ~/workshop/obi/02-obi-docker/order-processor/
grep -r "opentelemetry\|otel\|tracing\|instrument" ~/workshop/obi/02-obi-docker/payment-service/
```

{{% /exercise %}}

3つのコマンドはすべて何も返しません。アプリケーションコードには**トレースヘッダー、SDK、計装が一切ありません**。
