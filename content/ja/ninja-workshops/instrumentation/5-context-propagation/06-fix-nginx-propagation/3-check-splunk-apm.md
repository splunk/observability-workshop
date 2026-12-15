---
title: Splunk APMで確認する
weight: 3
time: 5 minutes

---

このステップでは、以前は切断されていたトレースがSplunk Observability Cloudでどのように表示されるかを確認します。これは「NGINX修正後」の状態です。

```text
Browser (RUM span)
  → Frontend NGINX
    → Edge Gateway NGINX     ← Fix #1: trace headers Fixed
      → Order API
        → Catalog API        ← direct HTTP 
        → Payment Gateway    ← break #2: strips headers to payment-api
          → Payment API
            → RabbitMQ       ← break #3: no trace context in message
              → Fulfillment Worker  ← orphan root trace
```

## Splunkで確認する

1. **APM → Trace Analyzer** に移動します
2. 前のステップでtraceparentからコピーした **traceID** の値を貼り付けます
3. 'api/frontend-api` のAPMトレースが表示されます。

#### 1. トレースが存在することを確認

**APM → Trace Analyzer** ビューで、上記のtraceparentからコピーしたtraceIDの値を貼り付けます。

![nginx-trcsrch](../images/nginx-trace-srch.png)

#### 2. Tracesで部分的な相関を確認

この修正後、frontendのSpanはブラウザ/RUMセッションとトレースIDを共有しているはずです。

![nginx-aft](../images/t-nginx-aft.png)

## チェックポイント

現時点では、他のサービスへのAPM相関リンクは表示されていません。これは、ゲートウェイが `storefront-api` に到達する前に `traceparent` ヘッダーを除去してしまうため、RUMがバックエンドのAPMトレースにリンクできないからです。Splunk RUMは、相関付けに `Server-Timing` と一致するトレースIDを利用しています。

次のステップで、これらの問題を解決します。
