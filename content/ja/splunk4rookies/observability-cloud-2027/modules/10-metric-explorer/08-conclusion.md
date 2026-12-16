---
title: 8. まとめ
weight: 8
---

## ワークショップの振り返り

まず **checkout Pod** を選択し、実際のシグナルで **Population** を読み取り、Podの **Relationships** をマッピングし、**クリップボード** で検証してから、レポートを2つのトラックに分けました。

また、効果的なレポートにつながる重要な要素もいくつか確認しました。
> *「まず、SLOを定義する前にカバレッジを検証します。カバレッジディテクターは、テレメトリが欠落している場合に役立ちます。パフォーマンスディテクターとSLOは、`service.request` を送信するPodにのみ適用されます。」*

### 構築したもの

| トラック | メトリクス | アセット |
|-------|---------|--------|
| **フリート** | `astronomy-shop-*` のcheckout Pod | エンティティの複数選択 + 共有可能なExplorer URL |
| **カバレッジ** | `container.cpu.usage`、`k8s.container.ready` | Heartbeatディテクター 15 / 30 / 60分 |
| **関連ホスト** | `cpu.utilization` | カバレッジとパフォーマンスのダッシュボード上のチャート |
| **パフォーマンス** | `service.request`（p99、count、`sf_error:True`） | チャート、ディテクター、ダッシュボード、レポートしている母集団にスコープを絞ったSLO |

{{% notice title="おめでとうございます" style="info" %}}
「SLOの前にカバレッジを検証する - Splunk Onbservability Cloud Metric Explorerショーケースワークショップ」を完了していただき、ありがとうございます。
{{% /notice %}}
