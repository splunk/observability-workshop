---
title: ログから針を見つける
weight: 6
layout: chapter
time: 30 minutes
description: ログのみからインシデントをトリアージします — フィルタリング、グルーピング、パターンの特定を通じて根本原因を見つけます。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/6-logs/
params:
  images:
    - images/lo.webp
hidden: true
---

{{% notice icon="user" style="orange" title="ペルソナ" %}}

あなたは**オンコールの SRE** で、Astronomy Shop アプリケーションのエラー率増加に関するアラートを受信しました。ログを主要な出発点として調査を行うことがあなたのタスクです — トレースもメトリクスダッシュボードもありません。ログだけです。

> [!splunk] **Log Observer** は、ログデータを探索・分析するための Splunk Observability Cloud のノーコードインターフェースです。このモジュールでは、APM や RUM から遷移するのではなく、ログから直接調査を開始するスタンドアロンの調査ツールとしての使い方を学びます。

{{% /notice %}}

このモジュールには2つのシナリオが含まれています

- **シナリオ 1: ログファーストトリアージ** — Log Observer からインシデント調査を開始する完全なウォークスルー
- **シナリオ 2: TBD** — 2つ目の調査シナリオ（開発中）

<!-- TODO screenshot: Log Observer hero image -->

{{< pager prev="/ja/splunk4rookies/o11y-rookies-26/1-modules/"  prevLabel="レッスン一覧に戻る" >}}
