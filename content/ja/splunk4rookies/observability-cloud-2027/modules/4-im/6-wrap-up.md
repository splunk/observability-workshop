---
title: 6. まとめ
weight: 6
draft: true
---

{{< presenter >}}
`/Feature` で、**S-Resource-management** を含め、残っている `S-*` フラグを**オフ**にします。ダミーのPod（`email-oom`、および残っている `cart-imagepull` / `paymentservice` / `storefront-spread`）が消えるまで待ちます。**S-TEST-shelltester** はオフのままにします。
{{< /presenter >}}

{{% notice style="blue" title="おめでとうございます" icon="wine-bottle" %}}

**Splunk Infrastructure Monitoring** とAPMを使って、ノイジーネイバーからOOMの再起動サイクルまで、Astronomy Shopで発生した4つのKubernetesの問題を調査しました。

{{% /notice %}}

## 達成したこと

1. Kubernetesのnew experienceで**自分のクラスターでフィルタリング**しました
2. **ノイジーネイバー**（`otel-collector-noisy`）と、`storefront-spread` でのスケジューリングの影響範囲を**見つけました**
3. Kubernetes Overviewから **degraded な Deployment を洗い出しました**（desiredの数に達していない `paymentservice`）
4. ステータスの理由、イベント、YAMLのタイプミス（`lastest`）から **ImagePullBackOff を説明しました**
5. `email-oom` のノコギリ波とOOMKillについて、**APM と Kubernetes を相関させました**

## 調査マップ

| シナリオ | 開始した場所 | 証明したこと |
| -------- | ----------------- | --------------- |
| ノイジーネイバー | Kubernetes Nodes | メモリの外れ値の Pod + required の anti-affinity によりレプリカが Pending のまま |
| Degraded な Deployment | Kubernetes Overview | desired の数を下回る Deployment のインベントリ、同じ YAML の affinity が根本原因 |
| イメージのプル | Status でソートした Pods | イメージタグ `lastest` による `ImagePullBackOff` |
| APM から Kubernetes へ | APM → email → Instances | 100Mi の制限に向かうノコギリ波、プローブの失敗、OOMKill |

{{% notice title="情報" style="info" %}}
このモジュールでは、Kubernetesを**主な**調査の場として使い、最後のシナリオではAPMを入口にしました。Related Contentは引き続き、トレース、インフラストラクチャ、メトリクス、ログを結び付けます。適切な出発点は、インシデントの発生時に手元にあるシグナルによって決まります。
{{% /notice %}}

{{< pager prev="/en/splunk4rookies/observability-cloud-2027/modules/" prevLabel="レッスン一覧に戻る" >}}
