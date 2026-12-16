---
title: ご近所トラブル
weight: 4
draft: true
layout: chapter
time: 45 minutes
description: ノイジーネイバーがリソースを独占しています。インフラストラクチャモニタリングを使って原因を見つける方法を学びます。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/4-im/
params:
  images:
    - images/im.webp
---

{{< presenter >}}
このモジュールには、`k8s-scenario-controller` と `S-*` のFeatureフラグを含むAstronomy Shop **2.0.9+** が必要です。2.0.8のShowインスタンスでは実施しないでください。

Featureフラグは**順番に**使います。対応するシナリオのページに進むまで、`S-*` フラグはすべて**オフ**のままにします。**S-TEST-shelltester** はモジュール全体を通してオフのままにします。

* Astronomy ShopのURLを開き、末尾に `/Feature` を追加します。
* このモジュールを単独で実施する場合は、他の障害デモを無効にします（`paymentFailure` をオフ）。Introの後に実施する場合は、`paymentFailure` を **50%** のままにしてかまいません。
* 各シナリオのページに次の切り替え手順があります。前の `S-*` フラグを**オフ**にしてから次のフラグを有効にし、30秒ほど待ちます。
* まとめ: 残っている `S-*` フラグを**オフ**にします。

Kubernetesでのクラスター名: **`[NAME OF WORKSHOP]-k3d-cluster`**。ワークショップのk3s/k3dインスタンスは通常**1ノード**のため、5レプリカでanti-affinityを設定したDeploymentは **1 Running / 4 Pending** と表示されます。クラスターが3ノードの場合は、3 Running / 2 Pendingになります。
{{< /presenter >}}

{{< persona role="SRE / プラットフォームエンジニア" >}}
{{< persona-situation >}}Astronomy Shopのクラスターの担当者です。PodがPendingになり、あるDeploymentはdegradedに見え、1分前には健全に見えたサービスがすでに再起動しています。{{< /persona-situation >}}
{{< persona-goal >}}メトリクス、イベント、YAMLを手作業でつなぎ合わせることなく、Splunk Observability CloudのKubernetesを使って原因と影響範囲（どのPod、Deployment、サービスが影響を受けているか）を突き止めます。{{< /persona-goal >}}
{{< /persona >}}

> [!splunk] **Infrastructure Monitoring** は、Splunk Observability Cloud で Kubernetes のクラスター、ノード、ワークロード、Pod を表示する場所です。このモジュールでは、Kubernetes の **new experience** を使って、Astronomy Shop で発生する本番環境さながらの4つの問題を調査します。

このモジュールには4つのシナリオがあります。

* **シナリオ 1: ノイジーネイバー** — 余分なメモリを確保しているPodと、スケジュールできないDeploymentを見つけます。
* **シナリオ 2: Degraded な Deployment** — Kubernetes Overviewから始めて、必要な数のPodがそろっていないDeploymentをすべて洗い出します。
* **シナリオ 3: イメージのプル** — `ImagePullBackOff` で止まっているPodを特定し、イメージタグのタイプミスを確認します。
* **シナリオ 4: APM から Kubernetes へ** — APMから始めてクラッシュしているPodにたどり着き、メモリ制限によるOOMの再起動サイクルを確認します。

{{% notice title="インストラクターの合図を待つ" style="info" icon="chalkboard-user" %}}
インストラクターが各シナリオを順番に有効にします。次のシナリオを始める**合図**があるまで、現在のページにとどまってください。先に進むと、Kubernetesのビューが手順と一致しなくなります。
{{% /notice %}}
