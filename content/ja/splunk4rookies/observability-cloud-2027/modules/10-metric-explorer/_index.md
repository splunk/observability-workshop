---
title: SLOの前にカバレッジを検証する
linkTitle: SLOに嘘をつかせない
weight: 10
time: 60 minutes
authors: ["Diana Omuoyo"]
description: Splunk Observability CloudのMetric Explorerを使用してサービスのSLOを検証し、メトリクスを送信していないエンティティと送信しているエンティティを切り分けます。
aliases:
  - /observability-cloud-2027/10-metric-explorer/
  - /o11y-rookies-26/10-metric-explorer/
  - /splunk4rookies/o11y-rookies-26/modules/10-metric-explorer/
product:
  - ["Metric Explorer", "Metric Explorer", "orange"]
params:
  images:
    - images/metric-showcase.webp
---

このワークショップは、**フリートの一部がSLIをまったく送信していないのに、レイテンシーSLOがグリーンに見えることがある** ことを示すための、ひとつのストーリーで構成されています。

Splunk Metric Explorerを使用して関連エンティティを確認し、関連するメトリクスを見つけます。その後、チャート、ディテクター、ダッシュボード、SLOを備えた2つのObservability Cloudトラックを構築します。

- トラック1: カバレッジ（テレメトリの完全性）
- トラック2: パフォーマンス（レポートしている母集団に対するSLI）

このワークショップは、SRE、アプリケーションオーナー、プラットフォームチームに適しています。

## 背景

Checkoutには99.9%のレイテンシーSLOが設定されています。ここ数週間、一度も違反していません。アプリオーナーは誇らしげです。一方、SREは不安を感じています。前回のデプロイ以降、いくつかのPodの様子が「おかしく」、それらのPodのAPMトレースもまばらだからです。

> [!NOTE]
> このワークショップは、Splunk Observability Cloudで次の **問い** に答えるのに役立ちます。「一部のPodだけが `service.request` メトリクスを送信している場合、SLOは誰のレイテンシーを測定しているのか？」

## 概要

このワークショップでは、以下のアクティビティを扱います。

- **フリートの選択**: `checkout` エンティティに絞り込みます。
- **カバレッジの確認**: `service.request` と `container.cpu.usage` の母集団（%）を読み取ります。
- **関係のマッピング**: 関連するホストで `cpu.utilization` と `memory.utilization` を見つけます。
- **メトリクスの検証**: 両方のトラックをMetrics clipboardにプロットします。
- **カバレッジディテクター**: 100%カバーされているはずのシグナルにHeartbeatを設定します。
- **アセットの構築**: レポートしている母集団に対してのみ、チャート、ディテクター、ダッシュボード、SLOを作成します。

## メトリクス一覧

このワークショップでは、Splunk Distribution of the OpenTelemetry CollectorとSplunk APMからSplunk Observability CloudがAstronomy Shop用に受信する、以下のメトリクス名を使用します。

| メトリクスの種類 | メトリクス名 | 主なエンティティ |
|------------------|-------------|----------------|
| スループット | `service.request`（ロールアップ **count**） | APM Service / Service Instance |
| レイテンシー | `service.request`（ロールアップ **percentile 99**） | APM service / service Instance |
| エラー | `sf_error:True` でフィルタリングした `service.request`（count） | APM Service / Service Instance |
| コンテナCPU | `container.cpu.utilization` | Kubernetes Container / Pod |
| コンテナのReady状態 | `k8s.container.ready` | Kubernetes Container |
| 再起動 | `k8s.container.restarts` | Kubernetes Container |
| Podネットワーク | `k8s.pod.network.io` | Kubernetes Pod |
| Podネットワークエラー | `k8s.pod.network.errors` | Kubernetes Pod |
| ホストCPU | `cpu.utilization` | Host / Node |
| ホストメモリ | `memory.utilization` | Host / Node |
| ホストディスク | `disk.summary_utilization` | Host / Node |
| ホストネットワーク | `network.total` | Host / Node |
| ノードのReady状態 | `k8s.node.condition_ready` | Kubernetes Node |
| Deploymentの正常性 | `k8s.deployment.available` vs `k8s.deployment.desired` | Kubernetes Deployment |

> [!NOTE]
> ワークショップで利用できるデータセットによっては、`checkout` が完全にカバーされている（すべてのバーが100%）場合に、母集団が不均一になるよう `frontend` や `paymentservice` のPodを選択に追加することがあります。
