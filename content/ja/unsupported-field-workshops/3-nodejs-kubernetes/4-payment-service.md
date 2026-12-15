---
title: ゼロコンフィグ - Payment サービス
linkTitle: 4. Payment サービス
weight: 4
---

## 1. Payment サービスへのパッチ適用

最後に、`paymentservice` デプロイメントにアノテーションを追加するパッチを適用し、NodeJS自動インストルメンテーションを注入します。これにより、**APM** で `paymentservice` サービスを確認できるようになります。

``` bash
kubectl patch deployment opentelemetry-demo-paymentservice -n otel-demo -p '{"spec": {"template":{"metadata":{"annotations":{"instrumentation.opentelemetry.io/inject-nodejs":"default/splunk-otel-collector"}}}} }'
```

これにより `opentelemetry-demo-paymentservice` Podが再起動し、数分後には **APM** に `paymentservice` サービスが表示されます。

![Paymentservice](../images/apm-paymentservice.png)
