---
title: 検証
weight: 6
---

## すべてのコンポーネントの確認

以下の包括的なチェックを実行して、すべてが動作していることを確認します。

```bash
echo "=== Cluster Nodes ==="
kubectl get nodes

echo -e "\n=== Cilium Components ==="
kubectl get pods -n kube-system -l k8s-app=cilium

echo -e "\n=== Hubble Components ==="
kubectl get pods -n kube-system | grep hubble

echo -e "\n=== Tetragon ==="
kubectl get pods -n tetragon

echo -e "\n=== Splunk OTel Collector ==="
kubectl get pods -n otel-splunk
```

**期待される出力:**

- 2つのノードが `Ready` 状態
- Cilium Pod: 2つが実行中（ノードごとに1つ）
- Hubble relayとtimescape: 実行中
- Tetragon Pod: 2つが実行中 + オペレーター
- Splunk Collector Pod: 実行中

## メトリクスエンドポイントの確認

各コンポーネントからメトリクスにアクセスできることをテストします。

```bash
# Test Cilium metrics
kubectl exec -n kube-system ds/cilium -- curl -s localhost:9962/metrics | head -20

# Test Hubble metrics
kubectl exec -n kube-system ds/cilium -- curl -s localhost:9965/metrics | head -20

# Test Tetragon metrics
kubectl exec -n tetragon ds/tetragon -- curl -s localhost:2112/metrics | head -20
```

各コマンドはPrometheus形式のメトリクスを返すはずです。

## Splunk Observability Cloud での確認

### Infrastructure Navigator の確認

1. Splunk Observability Cloudアカウントにログインします
2. **Infrastructure** → **Kubernetes** に移動します
3. クラスター `isovalent-demo` を見つけます
4. クラスターがメトリクスを報告していることを確認します

### Isovalent メトリクスの検索

**Metrics** に移動し、以下を検索します。

- `cilium_*` - Ciliumのネットワーキングメトリクス
- `hubble_*` - ネットワークフローのメトリクス
- `tetragon_*` - ランタイムセキュリティのメトリクス

{{% notice title="ヒント" style="tip" %}}
インストール後、Splunk Observability Cloudにメトリクスが表示され始めるまで2〜3分かかる場合があります。
{{% /notice %}}

## ダッシュボードの表示

### カスタムダッシュボードの作成

1. **Dashboards** → **Create** に移動します
2. 主要なメトリクスのチャートを追加します

**Cilium Endpoint State:**

```text
cilium_endpoint_state{cluster="isovalent-demo"}
```

**Hubble Flow Processing:**

```text
hubble_flows_processed_total{cluster="isovalent-demo"}
```

**Tetragon Events:**

```text
tetragon_dns_total{cluster="isovalent-demo"}
```

### クエリの例

**DNS クエリレート:**

```text
rate(hubble_dns_queries_total{cluster="isovalent-demo"}[1m])
```

**ドロップされたパケット:**

```text
sum by (reason) (hubble_drop_total{cluster="isovalent-demo"})
```

**ネットワークポリシーの適用:**

```text
rate(cilium_policy_l7_total{cluster="isovalent-demo"}[5m])
```

## トラブルシューティング

### Splunk にメトリクスが表示されない

メトリクスが表示されない場合は、以下を行います。

1. **Collector のログを確認します:**

   ```bash
   kubectl logs -n otel-splunk -l app=splunk-otel-collector --tail=200
   ```

2. **スクレイプターゲットを確認します:**

   ```bash
   kubectl describe configmap -n otel-splunk splunk-otel-collector-otel-agent
   ```

3. **ネットワーク接続を確認します:**

   ```bash
   kubectl exec -n otel-splunk -it deployment/splunk-otel-collector -- \
     curl -v https://ingest.<YOUR-REALM>.signalfx.com
   ```

### Pod が実行されていない

CiliumまたはTetragonのPodが実行されていない場合は、以下を行います。

1. **Pod のステータスを確認します:**

   ```bash
   kubectl describe pod -n kube-system <cilium-pod-name>
   ```

2. **ログを表示します:**

   ```bash
   kubectl logs -n kube-system <cilium-pod-name>
   ```

3. **ノードの準備状況を確認します:**

   ```bash
   kubectl get nodes -o wide
   ```

## クリーンアップ

すべてのリソースを削除してAWSの課金を避けるには、以下を実行します。

```bash
# Delete the OpenTelemetry Collector
helm uninstall splunk-otel-collector -n otel-splunk

# Delete the EKS cluster (this removes everything)
eksctl delete cluster --name isovalent-demo --region us-east-1
```

{{% notice title="警告" style="warning" %}}
クリーンアップ処理には10〜15分かかります。課金を避けるため、すべてのリソースが削除されたことを確認してください。
{{% /notice %}}

## 次のステップ

統合が動作するようになったので、次のことを試してみてください。

- サンプルアプリケーションをデプロイしてネットワークトラフィックを生成する
- ネットワークポリシーを作成し、その適用状況をモニタリングする
- ドロップされたパケットやセキュリティイベントに対するアラートをSplunkで設定する
- HTTP/gRPCトラフィックに対するHubbleのL7可視性を調べる
- Tetragonを使用してプロセスの実行とファイルアクセスをモニタリングする

{{< checkpoint "Isovalent Enterprise PlatformとSplunk Observability Cloudの統合が完了しました！" >}}
