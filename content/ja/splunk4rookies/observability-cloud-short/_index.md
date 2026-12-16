---
title: Observability Cloud（1時間）
weight: 2
authors: ["Robert Castley", "Pieter Hagen"]
time: 1 hour
description: "稼働中のアプリケーションのトラブルシューティングを、トレース、ログ、ユーザーインサイトを使って1時間で体験します。"
show_toc: false
badge: "Deprecated"
params:
  images:
    - images/card-hero.webp
difficulty: Rookie
---

## はじめに

Splunk Observability Cloudを使って問題をトラブルシューティングする実践的な経験を積みます。Kubernetes上で動作し、完全に計装されたマイクロサービスアプリケーションを使用します。このアプリケーションは、リアルタイム分析のためにメトリクス、トレース、ログを送信しています。

## ワークショップの概要

この1時間のハンズオンセッションでは、次の内容を扱います。

- **実際のユーザーデータの生成** - オンラインブティックのウェブサイトを閲覧して、メトリクス、トレース、ログを生成します
- **RUM** - パフォーマンスの悪いブラウザセッションを特定し、トラブルシューティングを開始します
- **APM** - フロントエンドのRUMトレースをバックエンドのAPMトレースに結び付けて、異常やエラーを検出します
- **Log Observer** -「Related Content」を使って、APMトレースから関連するログに移動します
- **Synthetics** - 1分ごとに実行される合成テストで、24時間365日の監視を設定します

>**オンラインブティックを使って、データを生成する必要があります。ショッピングに行きましょう！**
