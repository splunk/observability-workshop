---
title: SplunkでAPMを確認する
weight: 2
time: 5 minutes
 
---
 このステップでは、Splunk Observability CloudでAPMのエンドツーエンドの相関全体がどのように見えるかを確認します。

## Splunk APMで確認する

### トレースを確認する

1. RUMセッションから、RUMにリンクされたトレースを開きます
    または（`traceparent` ヘッダー、またはUIで完了した購入リクエストのトレースIDを貼り付けます）

前のステップのRUMセッションに移動するRUM相関のハイパーリンクが表示されます。

![trace-aft1](../images/s-trace-aft.png)

### Service Mapを確認する

1. **APM → Service Map** に移動します
2. 環境でフィルタリングします: `workshop-$INSTANCE`
3. すべてのサービスがトラフィックのエッジ付きで表示されていることを確認します
   - `frontend-api` → `catalog-api`
   - `frontend-api` → `order-api`（gateway経由）
   - `frontend-api` → `payment-gateway` → `payment-api`
   - `payment-api` → `fulfillment-worker`（RabbitMQ経由）

これは、すべてのサービス層とインフラストラクチャ層にわたって期待されるE2E相関を示しています。

![servicemap-aft1](../images/servicemap-aft.png)
