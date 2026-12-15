---
title: ThousandEyes Integration with Splunk Observability Cloud
linkTitle: ThousandEyes Integration
weight: 5
type: chapter
authors: ["Alec Chamberlain"]
time: 120 minutes
description: Kubernetes に ThousandEyes Enterprise Agent をデプロイし、シンセティックデータを Splunk Observability Cloud にストリーミングし、ThousandEyes と Splunk APM 間の双方向ドリルダウンを有効にします。
---

このワークショップでは、**ThousandEyes と Splunk Observability Cloud** を統合し、シンセティックモニタリングとオブザーバビリティデータ全体にわたる統一的な可視性を提供する方法を紹介します。

## 学習内容

このワークショップを完了すると、以下のことができるようになります

- ThousandEyes Enterprise Agentをコンテナ化されたワークロードとしてKubernetesにデプロイする
- 付属のSpring PetClinicアプリケーションを内部Kubernetesテストターゲットとしてデプロイする
- OpenTelemetryを使用してThousandEyesメトリクスをSplunk Observability Cloudと統合する
- ThousandEyesとSplunk APMが同じリクエストにリンクできるように分散トレーシングを設定する
- 内部Kubernetesサービスおよび外部依存関係に対するシンセティックテストを作成する
- Splunk Observability Cloudダッシュボードでテスト結果を監視する
- ThousandEyesからSplunk APMトレースに移動し、元のThousandEyesテストに戻る

## セクション

### コアパス

- [概要](/scenarios/thousandeyes-integration/1-overview/) - ThousandEyesのエージェントタイプとアーキテクチャを理解する
- [デプロイメント](/scenarios/thousandeyes-integration/2-deployment/) - KubernetesにEnterprise Agentをデプロイする
- [Splunk 統合](/scenarios/thousandeyes-integration/3-splunk-integration/) - ThousandEyesメトリクスをSplunk Observability Cloudにストリーミングする
- [分散トレーシング](/scenarios/thousandeyes-integration/4-distributed-tracing/) - ThousandEyesとSplunk APM間のサポートされた双方向ドリルダウンを有効にする

### シナリオ拡張

- [Kubernetes テスト](/scenarios/thousandeyes-integration/4-distributed-tracing/3_create_tests/) - シンセティックモニタリングとトレース相関のための内部テストを作成する
- [RUM（近日公開）](/scenarios/thousandeyes-integration/5-rum-thousandeyes/) - 利用可能なデモを確認する

### サポート

- [トラブルシューティング](/scenarios/thousandeyes-integration/7-troubleshooting/) - よくある問題と解決策

{{% notice title="Tip" style="primary" icon="lightbulb" %}}
このシナリオは2つの連携した統合と考えてください：OpenTelemetryストリームがThousandEyesメトリクスをSplunkに取り込み、分散トレーシングがSplunk APMからThousandEyesへの逆方向のパスを提供します。
{{% /notice %}}

## 前提条件

- Kubernetesクラスター（v1.16+）
- 選択したnamespaceにリソースをデプロイするためのRBAC権限（注：このワークショップではdefault namespaceを使用します）
- Enterprise Agentトークンへのアクセス権を持つThousandEyesアカウント
- インジェストトークンへのアクセス権とAPMルックアップ用のAPIトークンを作成する権限を持つSplunk Observability Cloudアカウント

## 統合のメリット

ThousandEyesをSplunk Observability Cloudに接続することで、以下のメリットが得られます

- 🔗 **統一的な可視性**：シンセティックテスト結果をRUM、APMトレース、インフラストラクチャメトリクスと相関させる
- 📊 **強化されたダッシュボード**：既存のSplunkオブザーバビリティメトリクスと並べてThousandEyesデータを可視化する
- 🔄 **双方向ドリルダウン**：ThousandEyes Service MapからSplunkトレースに移動し、Splunk APMからリクエストを生成したThousandEyesテストに戻る
- 🚨 **一元化されたアラート**：Splunk内でThousandEyesテスト結果に基づいてアラートを設定する
- 🔍 **根本原因分析**：問題がネットワーク関連（ThousandEyes）かアプリケーション関連（APM）かを迅速に特定する
- 📈 **包括的な分析**：Splunkの強力な分析エンジンでシンセティックモニタリングのトレンドを分析する
