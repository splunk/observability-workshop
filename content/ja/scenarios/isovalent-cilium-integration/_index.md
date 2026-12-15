---
title: Isovalent Enterprise Platform と Splunk Observability Cloud の統合
linkTitle: Isovalent Splunk Observability 統合
weight: 6
authors: ["Alec Chamberlain"]
time: 105 minutes
description: Amazon EKS 上に Isovalent Enterprise Platform（Cilium、Hubble、Tetragon）をデプロイし、Splunk Observability Cloud と統合して、eBPF ベースの包括的なモニタリングとオブザーバビリティを実現します。Hubble ダッシュボードを使用した DNS 問題調査のエンドツーエンドデモを含みます。
---

このワークショップでは、**Isovalent Enterprise Platform と Splunk Observability Cloud** を統合し、eBPFテクノロジーを使用してKubernetesのネットワーキング、セキュリティ、およびランタイム動作に対する包括的な可視性を提供する方法を紹介します。

## 学習内容

このワークショップを完了すると、以下のことができるようになります

- ENIモードでCiliumをCNIとして使用するAmazon EKSのデプロイ
- L7可視性を備えたネットワークオブザーバビリティのためのHubbleの設定
- ランタイムセキュリティモニタリングのためのTetragonのインストール
- OpenTelemetryを使用したeBPFベースのメトリクスとSplunk Observability Cloudの統合
- 統合ダッシュボードでのネットワークフロー、セキュリティイベント、インフラストラクチャメトリクスのモニタリング
- eBPFを活用したオブザーバビリティとkube-proxyの置き換えの理解

## セクション

- [概要](./1-overview/_index.md) - CiliumアーキテクチャとeBPFの基礎を理解する
- [前提条件](./2-prerequisites/_index.md) - 必要なツールとアクセス
- [EKS セットアップ](./3-eks-setup/_index.md) - Cilium用のEKSクラスターを作成する
- [Cilium インストール](./4-cilium-installation/_index.md) - Cilium、Hubble、Tetragonをデプロイする
- [Splunk 統合](./5-splunk-integration/_index.md) - メトリクスをSplunk Observability Cloudに接続する
- [検証](./6-verification/_index.md) - 統合を検証する
- [デモスクリプト](./7-demo/_index.md) - エンドツーエンドのDNS調査シナリオを実施する

{{% notice title="ヒント" style="primary" icon="lightbulb" %}}
この統合では、Linuxカーネル内で直接動作する高パフォーマンス・低オーバーヘッドのオブザーバビリティのためにeBPF（Extended Berkeley Packet Filter）を活用しています。
{{% /notice %}}

## 前提条件

- 適切な認証情報が設定されたAWS CLI
- kubectl、eksctl、およびHelm 3.xがインストール済みであること
- EKSクラスター、VPC、EC2インスタンスを作成する権限を持つAWSアカウント
- アクセストークンを持つSplunk Observability Cloudアカウント
- 完全なセットアップに約90分

## 統合のメリット

Isovalent Enterprise PlatformをSplunk Observability Cloudに接続することで、以下のメリットが得られます

- 🔍 **詳細な可視性**: ネットワークフロー、L7プロトコル（HTTP、DNS、gRPC）、およびランタイムセキュリティイベント
- 🚀 **高パフォーマンス**: 最小限のオーバーヘッドによるeBPFベースのオブザーバビリティ
- 🔐 **セキュリティインサイト**: プロセスモニタリング、システムコールトレーシング、およびネットワークポリシーの適用
- 📊 **統合ダッシュボード**: インフラストラクチャおよびAPMデータと並んだCilium、Hubble、Tetragonのメトリクス
- ⚡ **効率的なネットワーキング**: kube-proxyの置き換えとENIモードによるネイティブVPCネットワーキング

## ソースリポジトリ

このワークショップで参照されるすべての設定ファイル、Helm values、およびダッシュボードJSONファイルは、以下のリポジトリで利用できます

- **[isovalent_splunk_o11y](https://github.com/chambear2809/isovalent_splunk_o11y/)** — Helm values、OTel Collector設定、SplunkダッシュボードJSONファイル、および完全な統合ガイド
- **[isovalent-demo-jobs-app](https://github.com/chambear2809/isovalent-demo-jobs-app)** — デモシナリオで使用されるjobs-app Helmチャート（エラーインジェクションおよび修復スクリプトを含む）
