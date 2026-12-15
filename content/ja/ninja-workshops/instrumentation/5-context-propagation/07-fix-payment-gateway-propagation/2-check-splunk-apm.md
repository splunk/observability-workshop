---
title: SplunkでAPMを確認する
weight: 2
time: 5 minutes

---

## Splunkで確認する

#### 1. Service Mapで部分的な相関を確認する

1. ブラウザでアプリケーション `http://localhost:30080` に移動します
2. Command + Shift + Rでブラウザのセッションを再読み込みします
3. 新しいリクエストを2〜3件生成します
4. **APM → Service Map** に移動します
5. 環境でフィルタリングします: `workshop-$INSTANCE`

{{% notice title="注意" style="green" icon="running" %}}
次の理由により、Service Mapでpayment-gatewayとpayment-apiの間のAPM相関が分断されて表示される場合があります。

1. 選択している時間範囲が広すぎる
2. ヘルスプローブによる孤立したトレースがまだ残っている
{{% /notice %}}

この場合、Service Mapには以下が表示されます。

1. Trace A: frontend-api -> payment-gateway:PORT（gatewayで止まる）
2. Trace B: payment-gateway -> payment-api:PORT（gatewayが独自のルートトレースを開始する）

![gtway-dsj](../images/s1-disjointed.png)

#### 2. 購入フローを確認する

**APM → Traces** ビューで、最近の `frontend-api` のトレースを開きます。トレースのウォーターフォールビューにpayment-apiが表示され、相関が取れていることを確認できます。

![gtway-aft](../images/t-gateway-aft.png)
