---
title: EKS セットアップ
weight: 3
---

## ステップ 1: Helm リポジトリの追加

必要なHelmリポジトリを追加します。

```bash
# Add Isovalent Helm repository
helm repo add isovalent https://helm.isovalent.com

# Add Splunk OpenTelemetry Collector Helm repository
helm repo add splunk-otel-collector-chart https://signalfx.github.io/splunk-otel-collector-chart

# Update Helm repositories
helm repo update
```

## ステップ 2: EKS クラスター設定の作成

`cluster.yaml` という名前のファイルを作成します。

```yaml
apiVersion: eksctl.io/v1alpha5
kind: ClusterConfig
metadata:
  name: isovalent-demo
  region: us-east-1
  version: "1.30"
iam:
  withOIDC: true
addonsConfig:
  disableDefaultAddons: true
addons:
- name: coredns
```

**主な設定の詳細:**

- `disableDefaultAddons: true` - AWS VPC CNIとkube-proxyを無効にします（Ciliumが両方を置き換えます）
- `withOIDC: true` - サービスアカウント用のIAMロールを有効にします（CiliumがENIを管理するために必要です）
- `coredns` アドオンはDNS名前解決に必要なため残します

{{% notice title="デフォルトのアドオンを無効にする理由" style="info" %}}
CiliumはeBPFを使用した独自のCNI実装を提供しており、デフォルトのAWS VPC CNIよりも高性能です。デフォルトのアドオンを無効にすることで競合を避け、すべてのネットワーキングをCiliumに任せます。
{{% /notice %}}

## ステップ 3: EKS クラスターの作成

クラスターを作成します（約15〜20分かかります）。

```bash
eksctl create cluster -f cluster.yaml
```

クラスターが作成されたことを確認します。

```bash
# Update kubeconfig
aws eks update-kubeconfig --name isovalent-demo --region us-east-1

# Check pods
kubectl get pods -n kube-system
```

**期待される出力:**

- CoreDNSのPodは `Pending` 状態になります（これは正常です。CNIを待っている状態です）
- ワーカーノードはまだありません

{{% notice title="注意" style="warning" %}}
CNIプラグインがないと、PodはIPアドレスもネットワーク接続も取得できません。CoreDNSはCiliumがインストールされるまでPendingのままです。
{{% /notice %}}

## ステップ 4: Kubernetes API サーバーのエンドポイントの取得

Ciliumの設定にはこのエンドポイントが必要です。

```bash
aws eks describe-cluster --name isovalent-demo --region us-east-1 \
  --query 'cluster.endpoint' --output text
```

このエンドポイントを保存しておいてください。Ciliumのインストール手順で使用します。

## ステップ 5: Prometheus CRD のインストール

CiliumはメトリクスにPrometheusのServiceMonitor CRDを使用します。

```bash
kubectl apply -f https://github.com/prometheus-operator/prometheus-operator/releases/download/v0.68.0/stripped-down-crds.yaml
```

{{< checkpoint "EKSクラスターが作成できたので、Cilium、Hubble、Tetragonをインストールする準備が整いました！" >}}
