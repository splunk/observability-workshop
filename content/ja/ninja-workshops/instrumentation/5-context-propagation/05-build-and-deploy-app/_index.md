---
title: アプリケーションのビルドとデプロイ
linkTitle: 05. アプリケーションのビルドとデプロイ
weight: 5
time: 10 minutes

---
このステップでは、Cosmic Observatory Shopの全サービスのDockerイメージをビルドし、k3dローカルレジストリにプッシュして、Kubernetesにフルスタックをデプロイします。

## コンテナイメージのビルド

必要な `env` の値がすべて設定された状態で、以下を実行します。

```bash
cd ~/workshop/context-propagation
make build
```

これにより4つのイメージがビルドされ、 `localhost:5111` にプッシュされます

| イメージ | サービス |
|-------|---------|
| `cosmic-shop/frontend` | Splunk RUM対応のReactショップUI |
| `cosmic-shop/storefront-api` | Splunk APM対応の注文API |
| `cosmic-shop/catalog-api` | Splunk APM対応の商品カタログ |
| `cosmic-shop/order-worker` | Splunk APM対応のRabbitMQコンシューマー |

## 検証チェックリスト - ビルド

#### 1. すべてのイメージがプッシュされたことを確認する

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
curl -s http://localhost:5111/v2/_catalog | python3 -m json.tool
```

{{% /tab %}}
{{% tab title="出力例" %}}

```json
{
    "repositories": [
        "cosmic-shop/catalog-api",
        "cosmic-shop/frontend",
        "cosmic-shop/order-worker",
        "cosmic-shop/storefront-api"
    ]
}
```

{{% /tab %}}
{{< /tabs >}}

#### 2. 関連するすべてのイメージが存在することを確認する

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
docker images | grep '^cosmic-shop/'
```

{{% /tab %}}
{{% tab title="出力例" %}}

```
cosmic-shop/catalog-api:latest      04c6bff29774        364MB         77.7MB        
cosmic-shop/frontend-api:latest         ...             ...            ...    
cosmic-shop/frontend:latest             ...             ...            ...       
cosmic-shop/fulfillment-worker:latest   ...             ...            ...        
cosmic-shop/order-api:latest            ...             ...            ...        
cosmic-shop/payment-api:latest          ...             ...            ...   
cosmic-shop/payment-gateway:latest      ...             ...            ...
```

{{% /tab %}}
{{< /tabs >}}
