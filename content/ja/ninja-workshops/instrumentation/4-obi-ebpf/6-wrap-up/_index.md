---
title: まとめ
linkTitle: 6. まとめ
weight: 6
type: chapter
time: 5 minutes
description: 主要なポイント、クリーンアップ手順、およびワークショップを拡張するためのアイデアについて説明します。
---

## 主要なポイント

1. **OBI はカーネルから計装を行います。** SDKも、コード変更も、再コンパイルも不要です。eBPFプローブはネットワークレベルでHTTP/gRPCトラフィックを監視します。

2. **コンテキストの伝播はネットワークレベルで行われます。** OBIは送信HTTPリクエストに `Traceparent` ヘッダーを注入し、サービスがトレースについて何も知らなくても、サービス間でトレースをリンクします。

3. **デプロイパターンは一貫しています。** ベアメタル、Docker、Kubernetesのいずれであっても、アプローチは同じです。アプリと一緒にOBIを実行し、コレクターに向けるだけです。

4. **これは実際のエンタープライズの問題を解決します。** レガシーアプリ、コンパイル済みバイナリ、規制上の制約、開発者の抵抗 - OBIはコードを変更することなくオブザーバビリティを提供します。

## クリーンアップ

### Kubernetes

``` bash
kill %1 2>/dev/null; # kill port forward
helm -n obi-workshop uninstall splunk-otel-collector
kubectl delete namespace obi-workshop
```

### Docker

``` bash
cd ~/workshop/obi/02-obi-docker
docker-compose down
```

### Phase 0 (Python)

``` bash
sudo pkill -f ./obi 2>/dev/null
kill %1 2>/dev/null
```

## ワークショップの拡張

すべてのフェーズを完了したら、LLM（Cursor、Copilot、ChatGPTなど）を使用してワークショップを拡張するアイデアをいくつか紹介します。

### 新しいエンドポイントの追加

LLMに `order-processor` に `GET /order-status/:id` エンドポイントを追加するよう依頼してください。OBIは自動的にトレースします。設定の変更は不要です（すでにポート8080を監視しています）。

### 新しいサービスの追加

LLMにポート8082でPython（Flask）の `inventory-service` を作成するよう依頼してください。以下を行う必要があります

- サービスコードとDockerfileを作成する
- `docker-compose.yaml` に追加する
- `obi-config.yaml` にポート8082を追加する

### エラーシナリオの追加

LLMに `payment-service` が20% の確率でランダムに500ステータスで失敗するようにしてもらいます。その後、`order-processor` にリトライロジックを追加します。Splunk APMでエラー率が表示されるのを確認してください。

### レイテンシシミュレーションの追加

LLMに `payment-service` にランダムな100-500msのレイテンシを追加するよう依頼してください。Splunk APMのサービスビューでレイテンシ分布が表示されるのを確認してください。

{{% notice title="注記" style="info" %}}
拡張する際の注意点

- OpenTelemetry SDKを追加**しないでください**：ゼロコード計装がポイントです
- サービスはDockerネットワーク上に維持してください。サービス間呼び出しに `localhost` を使用しないでください
- 新しいポートを追加する場合は `obi-config.yaml` を更新してください
- コード変更後は再ビルドしてください `docker-compose up --build -d`
{{% /notice %}}
