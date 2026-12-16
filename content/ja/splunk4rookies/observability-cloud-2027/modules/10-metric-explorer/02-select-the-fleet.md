---
title: 2. フリートの選択
weight: 2
---

## エンティティの選択基準が重要な理由

APM Service Instanceは `service.request` を送信し、Kubernetes Podは `container.cpu.usage`、`k8s.container.ready`、`k8s.pod.network.io` などを送信します。このモジュールでは両方のフリートを選択し、モジュール3で再利用します。

{{% notice title="注意" style="info" %}}
メトリクス名から始めると、他のサービスを気づかないうちに含めてしまったり、沈黙している（メトリクスを送信していない）Podを除外してしまったりする可能性があります。最初にフリートを選択することで、分母が見えるようになります。
{{% /notice %}}

### カバレッジトラック用のKubernetes Podを確認する

{{% notice title="演習" style="green" icon="running" %}}

1. Metric Explorerで **Entities** タブを選択します。
2. **Add filters** を開きます。**Entity Type** を **Kubernetes** -> **Pod** に設定します。
![metric-explorer](../images/02-filter-fleet.webp)
3. ワークショップ環境のディメンションフィルターとして、`astronomy-shop-*` に一致する `sf_environment` を追加します。
4. `service.name:checkout` でワークロードフィルターを追加し、Podのデータが返されることを確認します。
![metric-explorer](../images/02-filter-fleet2.webp)

{{% /notice %}}

{{% notice title="注意" style="info" %}}
`checkout` フィルターは、このワークショップにおける主要なSLOのユースケースです。カバレッジのバーが100%の場合は、不均一なカバレッジを確認するために、`frontend` や `paymentservice` のフィルターを **セカンダリグループとして** 追加することがあります。
{{% /notice %}}

### パフォーマンスフリート（APMサービスインスタンス）を確認する

{{% notice title="演習" style="green" icon="running" %}}

1. Entity Typeを **Application Performance Monitoring** -> **Service Instance** に変更します。
![metric-explorer](../images/02-perf-fleet.webp)
2. `sf_environment` を `astronomy-shop-*` でフィルタリングします。
3. `service.name` を `checkout` でフィルタリングします。
![metric-explorer](../images/02-perf-fleet2.webp)

{{% /notice %}}

### 学んだこと

- SLOの分母は、選択したエンティティのセットである必要があること。
- `sf_environment` + `service.name` + Podフィルターを使用してフリートを絞り込む方法。
- 複数選択による母集団のサンプリング。
