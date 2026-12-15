---
title: Splunk Show の使い方
weight: 2
time: false
---

## Observability ワークショップのテンプレート

Splunk Showには、Observabilityワークショップ用のテンプレートが2種類あります。目的に最も合うものを選択してください。

| ワークショップの種類 | 説明 | テンプレート | |
| ------------- | ----------- | -------- | - |
| **Splunk4Rookies - Astronomy Shop** | 初心者向けのワークショップテンプレートです。**OpenTelemetry Collector** と **Astronomy Shop** アプリケーションが事前にデプロイされます。参加者はブラウザだけでワークショップに参加し、最後まで進められます。 | [**Astronomy Shop**](https://show.splunk.com/template/1147/) | ![Rookies](../images/rookies.webp) |
| **Splunk4Rookies - Online Boutique** | 初心者向けのワークショップテンプレートです。**OpenTelemetry Collector** と **Online Boutique** アプリケーションが事前にデプロイされます。参加者はブラウザだけでワークショップに参加し、最後まで進められます。 | [**Online Boutique**](https://show.splunk.com/template/262/) | ![Rookies](../images/rookies.webp) |
| **Splunk4Ninjas - Observability** | **上級**ユーザー向けのワークショップテンプレートです。ハンズオンに必要なツールをすべて備えたインスタンスがセットアップされます。起動時にはリソースは何もデプロイ・実行されていないため、参加者が必要に応じて構成・デプロイできます。 | [**Ninjas**](https://show.splunk.com/template/428/) | ![Ninjas](../images/ninjas.webp) |

{{% notice  style="primary" title="**Ninja ワークショップのみ**" icon="user-ninja" %}}

**Estimated Participants** に想定する参加者数を設定し、**O11y Shop Quantity** フィールドにも同じ値を設定します。

{{% /notice %}}

> [!TIP]
> 直前に参加する人に備えて、**10%〜20%** 多めにプロビジョニングしてください。

---

### 構成時の重要なポイント

インスタンスをプロビジョニングする際は、以下の点に注意してください。

1. **稼働時間**
   - **Operating hours** を **Run always (24/7)** に設定します。
   - これにより、インスタンスが一時停止されるのを防ぎます。一時停止されるとIPアドレスが変わり、RUMとSyntheticsの構成が機能しなくなる可能性があります。

2. **DNS 名**
   - インスタンスに **DNS name** を割り当てます。
   - これにより、ワークショップ中にSplunk Observability Cloudで環境を見つけて管理しやすくなります。

3. **Splunk Observability Cloud の Realm と SWiPE ID**
   - Splunk Observability Cloudの **Realm** を選択します。
   - ワークショップ用に生成した **SWiPE ID** を入力します。

4. 適切なイベントタイプ（**Normal Workshop**、**Private Event**、**Public Event**）を選択します。

---

### その他のリソース

Splunk Showの使い方の詳細は、[**Splunk Show ユーザーガイド**](https://splunk.show/userguide)を参照してください。
