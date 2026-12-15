---
title: NGINX修正の再デプロイ
weight: 1
time: 5 minutes

---

## 保存後の再デプロイ

ファイルを保存しただけでは、実行中のゲートウェイは更新 **されません**。NGINXが新しい設定を読み込むように、ConfigMapを適用してDeploymentを再起動する必要があります。

以下を実行します。

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
cd ~/workshop/context-propagation
kubectl apply -f deploy/k8s/gateway-config.yaml
kubectl -n cosmic-shop rollout restart deployment/gateway
kubectl -n cosmic-shop rollout status deployment/gateway --timeout=180s
```

Podに変更が反映されたことを確認します。

```bash
kubectl -n cosmic-shop exec deploy/gateway -- grep traceparent /etc/nginx/conf.d/default.conf
```

{{% /tab %}}
{{% tab title="出力例" %}}

```
proxy_set_header traceparent $http_traceparent;
```

{{% /tab %}}
{{< /tabs >}}

## 検証チェックリスト

再デプロイが完了した後、以下のコマンドを実行します。

#### 1. ゲートウェイPodが再起動したことを確認

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
kubectl -n cosmic-shop rollout status deployment/gateway
kubectl -n cosmic-shop get pods -l app=gateway
```

{{% /tab %}}
{{% tab title="出力例" %}}

```
deployment "gateway" successfully rolled out

NAME                       READY   STATUS    RESTARTS   AGE
gateway-xxxxxxxxxx-xxxxx   1/1     Running   0          30s
```

AGEが最近の値になっている必要があります（設定変更後にPodが再作成されたため）。

{{% /tab %}}
{{< /tabs >}}

#### 2. ConfigMapにトレースヘッダーが含まれていることを確認

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
kubectl -n cosmic-shop get configmap gateway-nginx-config -o yaml | grep traceparent
```

{{% /tab %}}
{{% tab title="出力例" %}}

```
  proxy_set_header traceparent $http_traceparent;
```

出力に `traceparent`、`tracestate`、`baggage` が表示されます。

{{% /tab %}}
{{< /tabs >}}

#### 3. traceparentがorder-apiに届いていることを確認

既知のトレースヘッダーを付けて、**エッジゲートウェイ経由で** リクエストを送信します。

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
kubectl -n cosmic-shop port-forward svc/gateway 8888:80 &
sleep 2

TRACE_ID="deadbeefdeadbeefdeadbeefdeadbeef"
curl -s -H "traceparent: 00-${TRACE_ID}-deadc0dedeadbeef-01" \
  -X POST http://localhost:8888/api/orders \
  -H "Content-Type: application/json" \
  -d '{"productId":"eyepiece-plossl-set","quantity":1,"customerEmail":"trace-test@cosmic.shop"}' \
  | python3 -m json.tool

kill %1 2>/dev/null
```

{{% /tab %}}
{{% tab title="出力例" %}}

```json
{
    "message": "Order created",
    "order": { "orderId": "ORD-...", ... },
    "traceHint": {
        "traceId": "deadbeefdeadbeefdeadbeefdeadbeef",
        ...
    }
}
```

`traceHint.traceId` は、`traceparent` ヘッダーで送信したトレースIDと一致するはずです。これにより、ゲートウェイがヘッダーを `order-api` に転送したことを確認できます。

{{% /tab %}}
{{< /tabs >}}

## トラブルシューティング

このステップで発生する可能性のある問題と推奨される対処法を以下に示します。

{{< details summary="トラブルシューティングガイドを表示するにはここをクリック" >}}

#### 問題1: 修正後もトレースが切断されたまま

- `deploy/k8s/gateway-config.yaml` を **保存** し、**`make fix-nginx`**（または手動の `kubectl apply` と再起動のコマンド）を実行したことを確認してください
- ゲートウェイPodが再起動したことを確認します: `kubectl -n cosmic-shop get pods -l app=gateway`
- ConfigMapを確認します: `kubectl -n cosmic-shop get configmap gateway-nginx-config -o yaml | grep traceparent`
- Pod内で確認します: `kubectl -n cosmic-shop exec deploy/gateway -- cat /etc/nginx/conf.d/default.conf`
- **新しい** トラフィックを生成します。古いトレースは遡って変更されません

#### 問題2: ConfigMapを更新したのにPodが古い設定のまま

NGINXは、既存のPodでConfigMapボリュームの変更をホットリロードしません。YAMLを編集した後は、必ず **`rollout restart deployment/gateway`** を実行してください。

#### 問題3: CORSプリフライトでヘッダーが除去される

NGINXにCORSを追加する場合は、`Access-Control-Allow-Headers` に `traceparent` と `tracestate` が含まれていることを確認してください。

```nginx
add_header Access-Control-Allow-Headers 'Content-Type, traceparent, tracestate, baggage';
```

{{< /details >}}
