---
title: ワークショップの概要
linkTitle: 1. 概要
weight: 1
type: chapter
time: 5 minutes
description: ユースケース、アーキテクチャ、前提条件、およびハイブリッドモードとデュアルシグナルモードの違いについて説明します。
---

## ユースケース

組織では現在、APMとしてAppDynamicsを使用しています。データの可視性とガバナンスの取り組みの一環として、経営層はアプリケーションパフォーマンスデータを **Splunk Observability Cloud** にも送信し、Splunkに既にあるインフラストラクチャメトリクス、ログ、その他のシグナルと統合されたビューをチームに提供したいと考えています。

すべてのサービスを別のOpenTelemetry SDKで再計装する代わりに、AppDynamics Java Agentは**デュアルシグナルモード**をサポートしています。単一のエージェントがAppDynamics APMデータとOpenTelemetryトレースの両方を同時に生成します。これにより、AppDynamicsの完全な機能を維持しながら、OpenTelemetry Collectorを介して同じテレメトリをSplunk Observability Cloudにストリーミングできます。

これは、現在AppDynamicsを熟知し依存しているL1およびL2チームにとって特に役立ちます。デュアルインジェストにより、担当するアプリケーションやサービスがクラウドのSaaSプラットフォームでホストされる新しいサービスとより多く接続されるようになっても、コンテキストを維持できます。

## 学習内容

このワークショップを完了すると、以下のことができるようになります

- AppDynamics Java Agentを使用してシンプルなJavaサービスをビルドおよび実行する
- **ハイブリッドモード**と**デュアルシグナルモード**の違いを理解する
- デュアルシグナルモードを有効にして、APMデータをAppDynamicsとSplunk Observability Cloudの両方に送信する
- 両方のプラットフォームでトレースとメトリクスを確認する
- Splunk Observability CloudでAppDynamicsへのワンクリックナビゲーション用の**グローバルデータリンク**を作成する

## アーキテクチャ

このワークショップでは、EC2インスタンス上でSpring Boot Javaアプリケーションを直接実行します。AppDynamics Java AgentはJVMプロセスにアタッチされます。

**フェーズ 1: 通常の AppD 計装:**

```text
Java App + AppD Agent  ──▶  AppD Controller
```

**フェーズ 2: デュアルシグナルモード有効化:**

```text
Java App + AppD Agent  ──▶  AppD Controller        (AppD protocol, unchanged)
                       ──▶  OTel Collector          (OTLP on localhost:4317)
                                 │
                                 ▼
                           Splunk Observability Cloud
```

OpenTelemetry Collectorは同じEC2インスタンス上で実行され、エージェントからOTLPを受信し、トレースとメトリクスをSplunk Observability Cloudにエクスポートします。

**注意:** Collectorを使用せずにエージェントから直接 [OTLP インジェストエンドポイント](https://dev.splunk.com/observability/docs/datamodel/ingest/#Send-data-points) にデータを送信することも可能ですが、OTel設定で使用される一部の属性やアソシエーションが失われる可能性があります。

## ハイブリッドモード vs デュアルシグナルモード

AppDynamics Java Agentは、OpenTelemetryデータを出力するための2つのモードをサポートしています。

この違いを理解することが重要です！

### ハイブリッドモード - 旧式 (GA, Java Agent 22.3+)

- AppDynamicsの**独自の計装ルール**がOTel形式のスパンを生成します
- エージェントは既存の計装を再利用してOTelデータを生成します（古いセマンティックバージョン）
- フレームワークカバレッジはAppDynamicsが計装するものに限定されます
- 有効化: `-Dagent.deployment.mode=hybrid`

### デュアルシグナルモード - 最新版 (Beta, Java Agent 25.6+)

- 完全な [OpenTelemetry Java auto-instrumentation](https://github.com/open-telemetry/opentelemetry-java-instrumentation/) がAppDエージェントと**並行して**実行されます
- 2つの独立した計装エンジンが並列で動作します
- **より広いフレームワークカバレッジ** - OTel Javaエージェントがサポートするすべてのもの
- CPUとメモリの消費量が増加します
- 有効化: `-Dagent.deployment.mode=dual` または環境変数 `AGENT_DEPLOYMENT_MODE=dual`

### このワークショップでデュアルモードを使用する理由

デュアルシグナルモードは、ハイブリッドモードにはない**相関属性**をルートスパンに追加します

| 属性 | 説明 |
| --- | --- |
| `appd.app.name` | AppDynamics アプリケーション名 |
| `appd.tier.name` | AppDynamics ティア名（トレースの途中でティアが変わる場合にも表示されます） |
| `appd.bt.name` | AppDynamics ビジネストランザクション名 |
| `appd.request.guid` | AppDynamics リクエスト GUID |

これらの属性により、**グローバルデータリンク**が有効になります。これはSplunk Observability Cloudのトレース上のクリック可能なリンクで、対応するAppDynamicsのビューに直接ナビゲートできます。さらに、デュアルモードでキャプチャされたAppDynamicsのスナップショットには、Data CollectorsタブにOTelの `TraceId` が含まれるため、双方向のナビゲーションが可能になります。

## 前提条件

ワークショップインスタンスには必要なツールが事前設定されています（または、この [Splunk Show インスタンス](https://show.splunk.com/template/428/) で自分の環境を起動することもできます）。

| 要件 | ワークショップインスタンスでの状態 |
| --- | --- |
| Linux ホスト (Ubuntu) | 提供済み |
| OpenJDK 17 | インストール済み |
| Maven | インストール済み |
| ワークショップアセット | `~/workshop/appd/` にデプロイ済み |

以下も必要です

| 要件 | 取得方法 |
| --- | --- |
| Splunk Observability Cloud アカウント | インストラクターから提供されます |
| **Splunk Access Token** (Ingest) | インスタンスで `echo $ACCESS_TOKEN` を実行 |
| **Splunk Realm** (例: `us0`, `us1`, `eu0`) | インスタンスで `echo $REALM` を実行 |
| **インスタンス名** | インスタンスで `echo $INSTANCE` を実行 |
| AppDynamics Controller アクセス | [SE Lab Controller](https://se-lab.saas.appdynamics.com/controller/) に Cisco 資格情報でログイン |
