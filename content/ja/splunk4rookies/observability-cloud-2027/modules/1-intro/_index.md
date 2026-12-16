---
title: Observability Cloud入門
linkTitle: 入門
weight: 1
layout: chapter
time: 60 minutes
description: 1時間で、完全に計装されたKubernetesマイクロサービスアプリケーションを対象に、Splunk Observability Cloudを使ったハンズオン形式のトラブルシューティングを体験します。
badge: "New"
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/1-intro/
product:
  - ["APM", "Application Monitoring", "pink"]
  - ["RUM", "Real User Monitoring", "blue"]
  - ["LOGS", "Observability Logs", "magenta"]
  - ["Synthetics", "Synthetic Monitoring", "purple"]
params:
  images:
    - images/featured-o11y.webp
---
{{< presenter >}}
ワークショップを始める前に、Astronomy Shopのフィーチャーフラグを設定します。

* ワークショップ用に提供された *Astronomy Shop URL* を開きます。
* URLの末尾に `/Feature` を追加して、*Feature* ページを開きます。
* **paymentFailure** 以外の有効なデモンストレーションをすべて無効にします。
* **paymentFailure** を **50%** に設定します。

これにより支払いリクエストの約半数が失敗し、ワークショップの演習に必要なテレメトリが生成されます。

![Feature flag configuration with paymentFailure set to 50%](images/flagd-payment.webp)
{{< /presenter >}}

## はじめに

Splunk Observability Cloudを使った問題のトラブルシューティングを、ハンズオンで体験します。Kubernetes上で稼働し、リアルタイム分析のためにメトリクス、トレース、ログを送信している、完全に計装されたマイクロサービスアプリケーション **Astronomy Shop** を使用します。

{{% notice title="注意" style="info" %}}
ワークショップを実施する環境によって、Splunk Observabilityスイートのヘッダーの見た目が異なる場合があります。

* **Cisco Cloud Control** — 明るい（白い）ヘッダー
* **Splunk Observability Cloud** — 暗いヘッダー

![Cisco Cloud Control and Splunk Observability headers](images/headers.webp)

左側のナビゲーションとページタイトルを頼りに手順を進めてください。画面とスクリーンショットでヘッダーの色が異なっていても気にする必要はありません。ワークショップには影響しません。
{{% /notice %}}

<!-- Shop assistant / Agent Observability is the optional 2-ai module, not this intro hour. -->

## ワークショップの概要

この1時間のハンズオンセッションでは、以下の内容を扱います。

* **実ユーザーデータの生成** - Astronomy Shopのウェブサイトを閲覧して、メトリクス、トレース、ログを生成します
* **RUM** - パフォーマンスの悪いブラウザセッションを特定し、トラブルシューティングを開始します
* **APM** - フロントエンドのRUMトレースをバックエンドのAPMトレースに結び付け、異常やエラーを検出します
* **Logs** - トレースからRelated Contentをたどり、支払い失敗の原因を特定します
* **Synthetics** - 毎分実行されるSyntheticテストで、24時間365日の監視を設定します
* **AIを使ったトラブルシューティング** - AI Assistant、AI SRE、Cisco Cloud Control AI Canvasによって、根本原因分析がどのように加速されるかを確認します
* **ほかに何ができるのか？** - Agent Observability、Database Monitoring、Application Securityなど、このワークショップで扱わない機能を紹介します
