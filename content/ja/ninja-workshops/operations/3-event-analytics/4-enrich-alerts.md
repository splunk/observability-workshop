---
title: "アラートにサポートのコンテキストを追加する"
linkTitle: "4. アラートのエンリッチメント"
description: "準備済みのルックアップを使用して、決済アラートにサポートチームとビジネス重要度を追加します。"
time: "10 minutes"
weight: 4
---

適切に構成されたアラートは、何がどこで起きたかを伝えます。エンリッチメントは、次のオペレーターが行動するのに役立つコンテキストを追加します。そのコンポーネントをサポートしているのはどのチームか、ビジネスにとってどの程度重要か、次のステップを担うのは誰か、といった情報です。この情報をアラートに追加することで、担当者を探したり、どのインシデントから調査するかを決めたりする時間を減らせます。

[エンリッチメントポリシー](https://help.splunk.com/en/splunk-it-service-intelligence/splunk-it-service-intelligence/detect-and-act-on-notable-events/5.0/third-party-alerting/overview-of-enrichment-policies-in-itsi)は、ホストなどのアラートのフィールドをルックアップのレコードと照合する方法と、一致したときに追加するフィールドを定義します。既存のルックアップを使用することも、資産インベントリ、サービスオーナーシップのディレクトリ、構成管理データベース（CMDB）の情報を含むCSVをインポートすることもできます。このポリシーを **Data Integration** の接続に関連付けると、その参照情報が受信するアラートに取り込まれ、オペレーターがトリアージで利用できるようになります。

ここでは、準備済みの決済ルックアップを使用して `support_team` と `business_criticality` を追加します。ゲートウェイのアラートには、サポートチームとして `payments-operations` が示され、決済の症状とあわせてビジネス重要度が高いことが表示されます。これらのフィールドは、オペレーターが適切なチームを選び、ビジネスへの影響を評価するのに役立ちます。ただし、アラートの **Owner** や **Severity** が自動的に変わるわけではありません。

## エンリッチメントポリシーを作成する

**1.** **Configuration → Data Integrations → Integrations library** に移動し、 **Enrichment policies** までスクロールします。 **General enrichment policy** と表示された **Generic** タイルを選択してエンリッチメントポリシーの一覧を開き、 **Create mapping** を選択します。

ウィザードには、 **Configure settings**、**Map data**、**Review** の3つのステップがあります。

**2.** **Configure settings** で、次の値を入力します。

| 設定 | 値 |
| --- | --- |
| Policy name | `WS50 Payment Context` |
| Description | `Workshop metadata for the three payment incident services.` |
| Data source | **Existing** |
| Lookup | `ws50_payment_context` |

**3.** **Map data** に進みます。 **Match fields** で `src` を選択します。これは、一致するレコードを見つけるために使うホストの識別情報が入ったルックアップの列です。

**4.** **Fields to add to events** で、ソースフィールドとして `business_criticality` と `support_team` を選択します。これらの値によって、オペレーターはアラートとあわせてビジネスとオーナーシップのコンテキストを得られます。

**5.** **Review** に進み、次の行を確認します。

| src | support_team | business_criticality |
| --- | --- | --- |
| `online_payment_gateway_host` | `payments-operations` | `High` |
| `pos_system_service_host` | `retail-operations` | `High` |
| `web_application_host` | `digital-experience` | `High` |

![Enrichment policy review showing the host match field and support context for all three payment services](../images/enrichment-review.jpg)

**6.** **Save** を選択します。

## コンテキストを接続に関連付ける

**7.** **Data Integrations → Deployed integrations → Generic** に移動し、先ほど作成した `WS50 Payment Alerts` のインバウンド通知の設定を開き直します。

**8.** **Enrichment → Source 1** で `WS50 Payment Context` を選択します。

**9.** ルックアップの `src` 照合フィールドには、接続のフィールドのドロップダウンから `extracted_host` を選択します。

このドロップダウンには、生の入力データのフィールドが含まれています。 `extracted_host` は、ルックアップの `src` 列と一致するホストの値を提供します。正規化でも、このホストをアラートのソースとして使用しています。

**10.** 接続をプレビューし、決済ゲートウェイの行を確認します。次の内容が含まれるようになったことを確認します。

| フィールド | 期待される値 |
| --- | --- |
| `support_team` | `payments-operations` |
| `business_criticality` | `High` |

**11.** 更新した接続を保存します。次の演習では、ライブのアラートをエピソードにまとめて開きます。

> コンテキストが表示されない場合は、 `WS50 Payment Context` が関連付けられていること、ルックアップの `src` フィールドに `extracted_host` が渡されていることを確認します。新しく生成されたアラートを確認してください。この変更の確認には、以前に生成されたアラートは使えません。

{{% notice title="チェックポイント" style="primary" %}}
接続のプレビューで決済アラートに期待どおりのサポートチームとビジネス重要度が表示され、更新した接続が保存されています。症状そのものは変えずに、次のオペレーターが担当を特定するのに役立つコンテキストを追加しました。次は、関連するアラートをエピソードにまとめます。
{{% /notice %}}
