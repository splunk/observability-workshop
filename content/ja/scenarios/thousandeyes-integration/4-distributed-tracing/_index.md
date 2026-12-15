---
title: 分散トレーシングと双方向ドリルダウン
linkTitle: 4. Distributed Tracing
weight: 4
time: 25 minutes
description: ThousandEyes と Splunk APM 間のトレース相関を有効にし、調査中にチームが両製品間をシームレスに移動できるようにします。
---

このセクションでは、ThousandEyesとSplunkの連携を本格的な調査ワークフローに変えます。前のセクションでは、ThousandEyesがシンセティックメトリクスをSplunk Observability Cloudにストリーミングしました。このセクションでは、サポートされている **ThousandEyes <-> Splunk APM 分散トレーシング連携** を有効にし、ネットワーク、プラットフォーム、アプリケーションの各チームが同じリクエストを確認しながら両方のツール間を行き来できるようにします。

{{% notice title="なぜこれが重要なのか" style="primary" icon="lightbulb" %}}
これは、2つの環境間の **双方向アクセス** を実現する重要な要素です。ThousandEyesからSplunk APMの関連トレースを開くことができ、Splunk APMから元のThousandEyesテストに戻ることもできます。
{{% /notice %}}

## 学習内容

このセクションを完了すると、以下のことができるようになります

- 内部サービスをインストルメントしてSplunk APMにトレースを送信する
- ThousandEyesの **HTTP Server** または **API** テストで分散トレーシングを有効にする
- Splunk APM用のThousandEyes **Generic Connector** を設定する
- ThousandEyesの **Service Map** を開き、対応するSplunkトレースに直接ジャンプする
- Splunk APMのThousandEyesメタデータを使用して、元のThousandEyesテストに戻る
