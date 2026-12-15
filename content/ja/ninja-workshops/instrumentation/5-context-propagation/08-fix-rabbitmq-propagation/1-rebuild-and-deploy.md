---
title: RabbitMQ修正の再デプロイ
weight: 1
time: 5 minutes

---

## 保存後のリビルドと再デプロイ

```bash
cd ~/workshop/context-propagation
bash scripts/build-images.sh payment-api fulfillment-worker
bash scripts/import-images-k3d.sh payment-api fulfillment-worker
kubectl -n cosmic-shop rollout restart deployment/payment-api
kubectl -n cosmic-shop rollout restart deployment/fulfillment-worker
kubectl -n cosmic-shop rollout status deployment/payment-api --timeout=180s
kubectl -n cosmic-shop rollout status deployment/fulfillment-worker --timeout=180s
```

## 検証チェックリスト

再デプロイが完了した後、以下のコマンドを実行します。

#### 1. ヘルスエンドポイントがコンテキスト伝播の有効化を報告していることを確認

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
kubectl -n cosmic-shop get pods -l app=fulfillment-worker
kubectl -n cosmic-shop exec deploy/fulfillment-worker -- wget -qO- http://localhost:3006/health
kubectl -n cosmic-shop exec deploy/payment-api -- wget -qO- http://localhost:3005/health
```

{{% /tab %}}
{{% tab title="出力例" %}}

```json
{"status":"ok","service":"payment-api","stage":"payment","rabbitmq":true,"propagation":true}
{"status":"ok","service":"fulfillment-worker","stage":"fulfillment","propagation":true}
```

{{% /tab %}}
{{< /tabs >}}

#### 2. ロールアウトが完了したことを確認

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
kubectl -n cosmic-shop rollout status deployment/payment-api
kubectl -n cosmic-shop rollout status deployment/fulfillment-worker
```

{{% /tab %}}
{{< /tabs >}}

#### 3. 起動ログにコンテキスト伝播が記載されていることを確認

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
kubectl -n cosmic-shop logs deployment/payment-api --tail=3
kubectl -n cosmic-shop logs deployment/fulfillment-worker --tail=3
```

{{% /tab %}}
{{% tab title="出力例" %}}

```
RabbitMQ context propagation: ENABLED
RabbitMQ context propagation: ENABLED
```

{{% /tab %}}
{{< /tabs >}}

## トラブルシューティング

{{< details summary="トラブルシューティングガイダンスはこちらをクリック" >}}

#### 考えられる問題 1. fulfillment workerに孤立したトレースが表示され続ける

- **両方** のファイルを編集したことを確認してください（producerのinjectとconsumerのextract）
- **`make fix-rabbitmq`** を実行したことを確認してください（両方のイメージをリビルドします。再起動だけでは不十分です）
- 両方のヘルスエンドポイントが `"propagation": true` を示していることを確認します
- 修正後に **新しい** 注文を生成します

#### 考えられる問題 2. payment-apiのヘルスだけがtrueになる

consumerのスタブを `extractTraceContext()` に置き換える必要があります。producerだけを修正しても不十分です。

#### 考えられる問題 3. 別のパターン: 自動計装

一部のチームでは、手動のinject/extractの代わりに **`@opentelemetry/instrumentation-amqplib`**（OpenTelemetry JS contrib）を使用しています。

障害モードは同じ（計装が無効または設定ミス）ですが、この場合はpublish/consumeのコードを編集するのではなく、`instrumentation.js` でライブラリを有効にすることで解決します。

このワークショップでは素の `amqplib` を使用しています。Node.jsサービスでは今でも一般的であり、inject/extractの取り決めが明示的になるためです。
{{< /details >}}
