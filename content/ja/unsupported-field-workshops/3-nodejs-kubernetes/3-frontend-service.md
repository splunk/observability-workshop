---
title: ゼロコンフィグ - Frontend サービス
linkTitle: 3. Frontend サービス
weight: 3
---

## 1. Frontend サービスへのパッチ適用

まず、**APM** で自分の環境が表示されることを確認します。サービスマップに `loadgenerator` というサービスが表示されているはずです。

![APM Service Map](../images/apm-servicemap.png)

次に、`frontend` デプロイメントにアノテーションを追加するパッチを適用し、NodeJS自動インストルメンテーションを注入します。これにより、**APM** で `frontend` サービスを確認できるようになります。この時点では、コードを一切編集していないことに注目してください。

``` bash
kubectl patch deployment opentelemetry-demo-frontend -n otel-demo -p '{"spec": {"template":{"metadata":{"annotations":{"instrumentation.opentelemetry.io/inject-nodejs":"default/splunk-otel-collector"}}}} }'
```

* これにより、`opentelemetry-demo-frontend` Podが再起動します。
* アノテーションの値 `default/splunk-otel-collector` は、`default` namespaceにある `splunk-otel-collector` という名前のインストルメンテーション設定を指しています。
* chartが `default` namespaceにインストールされていない場合は、アノテーションの値を `{chart_namespace}/splunk-otel-collector` に変更します。

数分後、**APM** に `frontend` サービスが表示されます。

![Frontend](../images/apm-frontend.png)

`frontend` サービスをハイライトした状態で **Traces** タブをクリックし、このサービスのトレースを表示します。トレースを1つ選択し、NodeJS向けSplunk Zero-Configuration Auto-Instrumentationが使用されていることを示すメタデータがトレースに含まれていることを確認します。

![Zero Configuration](../images/apm-frontend-trace.png)
