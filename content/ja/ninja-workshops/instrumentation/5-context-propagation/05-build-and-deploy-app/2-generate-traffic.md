---
title: トラフィックの生成
linkTitle: 2. トラフィックの生成
weight: 2
time: 15 minutes

---

このステップでは、Cosmic Observatory Shopにトラフィックを生成します。

## アプリケーションへのアクセス

ノートPCで新しいSSHウィンドウを開き、以下を入力します。

```
ssh -p 2222 \
  -L 30080:localhost:30080 \
  -L 15672:localhost:15672 \
  user@1.111.11.111 //Change this to your actual ssh user & IP Address for your instsance
```

このセッションは開いたままにしておきます。続いて、ブラウザでCosmic Observatory Shopを開きます。

```
http://localhost:30080
```

望遠鏡、アイピース、天体写真撮影機材などの天文機器カタログが表示されます...

![cosmic-shop](../images/cosmic-shop.png)

オプション - RabbitMQ管理UI（ログイン: `guest` / `guest`）

```
http://localhost:15672 
```

![rabbitmq](../images/rabbitmq.png)

UIが読み込まれない場合は、ロードバランサーのポートを確認し、port-forwardを使用します。

```bash
docker ps --filter name=k3d-cosmic-shop-serverlb --format '{{.Ports}}'
kubectl -n cosmic-shop port-forward svc/rabbitmq 15672:15672
```

## 初期トラフィックの生成

1. `http://localhost:30080` でショップを開きます
2. メールアドレスを入力します（例: `observer@cosmic.shop`）
3. 任意の商品の **Purchase** をクリックします
4. モーダルで注文を確認します

トレースデータを生成するために、これを数回繰り返します。
