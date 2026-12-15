---
title: "決済サービスと生のアラートを確認する"
linkTitle: "1. 環境を把握する"
description: "用意されたサービスのコンテキストを確認し、ITSI に取り込むシグナルを調べます。"
time: "5 minutes"
weight: 1
---

アラート接続を設定する前に、その接続が対象とする環境を把握しておきます。3つの決済サービスを確認し、それぞれの生レコードを調べます。これは、正規化したアラートが元の症状を正しく表しているかを確認する際の基準になります。

## サービスのコンテキストを確認する

**1.** インストラクターから提供されたURLと認証情報を使用して **Splunk** インスタンスにサインインします。 **IT Service Intelligence** を開きます。

**2.** **Service Analyzer → Default Analyzer** に移動します。

**3.** **Filter services** に `Web Application` と入力して選択します。 **Show service dependencies** を選択して、このサービスが依存するサービスも含めます。

**Tile View** で、選択したサービス、その依存サービス、それぞれのKPIを確認します。これらの測定値は、アラートと、そのアラートが影響しうる顧客体験とを結び付けるのに役立ちます。サービスの色と値はデータの更新に合わせて変化します。

依存関係のビューには、他の小売サービスも含まれています。この演習では、その広いコンテキストの中にある3つの決済サービスを追います。

![Service Analyzer showing the payment services and their KPIs](../images/service-analyzer-payment-services.jpg)

**4.** **Tree View** に切り替えます。 **Web Application** から **Online Payment Gateway** と **POS System Service** への依存関係をたどります。チェックアウトの遅延は、このつながりのより下流にあるサービスの問題が表面化したものである可能性があります。ツリーは、個々のアラートの調査を始める前に、そのコンテキストを対応者に示します。

![Tree View showing Web Application and its service dependencies](../images/service-analyzer-payment-tree.jpg)

## ソースレコードを確認する

**5.** 左側のナビゲーションで **Search** を選択し、次のサーチを貼り付けます。

```spl
index=test_event_index sce=POS_CUST_*
| eval extracted_host=mvindex(extracted_host,0)
| table _time message service extracted_host event_severity_type sce
```

**6.** タイムピッカーを **Presets → Last 15 minutes** に設定して **Search** を選択し、 **Statistics** タブを開きます。

{{% notice style="info" %}}
**AI Assistant** のポップオーバーがタイムピッカーのオプションを覆っている場合は、閉じてから続行します。
{{% /notice %}}

**7.** ゲートウェイのレコードを1件と、POSまたはWebのレコードを1件確認します。次のフィールドを使って各シグナルを把握します。

| フィールド | 確認するポイント |
| --- | --- |
| `_time` | レコードが発生した日時。 |
| `message` | レコードが表す症状。 |
| `service` | 症状を報告しているサービス。 |
| `extracted_host` | **ITSI** のエンティティに関連付けるホスト。 |
| `event_severity_type` | `Error` や `Medium` などのソースの重大度。 |
| `sce` | このシナリオで使用するインシデント識別子。 |

これらのイベントは、異なるサービスからの個別のアラートです。次のステップでは、選択したレコードをNotable Eventに変換します。その後、関連するアラートを共通のエピソードにまとめる **Notable Event Aggregation Policy** を作成します。
