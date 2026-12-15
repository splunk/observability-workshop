---
title: 前提条件
weight: 2
---

## 必要なツール

このワークショップを始める前に、以下のツールがインストールされていることを確認してください。

### AWS CLI

```bash
# Check installation
aws --version

# Should output: aws-cli/2.x.x or higher
```

### kubectl

```bash
# Check installation
kubectl version --client

# Should output: Client Version: v1.28.0 or higher
```

### eksctl

```bash
# Check installation
eksctl version

# Should output: 0.150.0 or higher
```

### Helm

```bash
# Check installation
helm version

# Should output: version.BuildInfo{Version:"v3.x.x"}
```

## AWS の要件

- 以下を作成する権限を持つAWSアカウント
  - EKSクラスター
  - VPCとサブネット
  - EC2インスタンス
  - IAMロールとポリシー
  - Elastic Network Interface
- 認証情報が設定されたAWS CLI（`aws configure`）

## Splunk Observability Cloud

以下が必要です。

- Splunk Observability Cloudアカウント
- インジェスト権限を持つ **Access Token**
- **Realm** の識別子（例: us1、us2、eu0）

{{% notice title="Splunkの認証情報の取得" style="tip" %}}
Splunk Observability Cloudで以下を行います。

1. **Settings** → **Access Tokens** に移動します
2. **Ingest** 権限を持つ新しいトークンを作成します
3. URLからレルムを確認します: `https://app.<realm>.signalfx.com`
{{% /notice %}}

## コストに関する考慮事項

### AWS のコスト（概算）

- **EKS コントロールプレーン**: 約 $73/月
- **EC2 ノード（m5.xlarge × 2）**: 約 $280/月
- **データ転送**: 変動
- **EBS ボリューム**: 約 $20/月

**合計の見積もり**: ラボ環境で約 $380〜400/月

### Splunk のコスト

- メトリクスの量（DPM - Data Points per Minute）に基づきます
- テスト用に無料トライアルを利用できます

{{% notice title="警告" style="warning" %}}
継続的な課金を避けるため、ワークショップの完了後は忘れずにリソースをクリーンアップしてください。
{{% /notice %}}

## 所要時間の目安

- **EKS クラスターの作成**: 15〜20分
- **Cilium のインストール**: 10〜15分
- **統合のセットアップ**: 10分
- **合計**: 約90分
