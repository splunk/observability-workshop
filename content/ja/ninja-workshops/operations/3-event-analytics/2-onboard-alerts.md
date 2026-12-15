---
title: "決済アラートをオンボードする"
linkTitle: "2. アラートのオンボード"
description: "Generic 接続を作成し、AI 支援の検証を使って既存の決済データのマッピングを開始します。"
time: "15 minutes"
weight: 2
---

**Data Integrations** は、監視ツールやアプリケーションからのアラートを **ITSI Event Analytics** に取り込むためのガイド付きの方法を提供します。各接続は、受信するレコードを選択し、そのフィールドをマッピングし、 **ITSI** がレコードを処理するタイミングを制御します。これにより、運用チームは再現可能なオンボーディングのワークフローを得られ、さまざまなツールからのシグナルをトリアージと調査のための共通の場所に集められます。詳しくは [**ITSI** のアラートオンボーディングのドキュメント](https://help.splunk.com/en/splunk-it-service-intelligence/splunk-it-service-intelligence/detect-and-act-on-notable-events/5.0/third-party-alerting/ingest-and-normalize-third-party-alerts-into-itsi)を参照してください。

インテグレーションライブラリには、サポートされている監視ツール用のテンプレートが含まれています。このワークショップでは、 **Generic inbound notification** を使用してカスタムの決済アラートをオンボードします。 **Generic** を使うと、カスタムアプリケーションからのアラートなど、専用のベンダーインテグレーションがないアラートについて、ソースのサーチとフィールドマッピングを定義できます。

**Scenario Generator** によって、決済のシグナルはすでに **Splunk** にインデックスされています。それらのレコードを選択する接続を1つ作成し、AI支援の検証を使ってマッピングの候補を提示させます。次の演習では、そのマッピングを確認して接続を有効化し、 **ITSI** がアラートをグループ化と調査に使用できるようにします。

## アラートデータを選択する

**1.** **Configuration → Data Integrations** を開きます。 **Integrations library → Alerts** で **Generic** を選択します。

![Integrations library showing the Generic inbound notification tile](../images/integrations-library.jpg)

エディターには、**Define connection**、**Select data ingest method**、**Map data fields for ingest and configuration**、**Enrichment**、**Schedule**、**Association**、**Throttling** の7つのセクションが1つのページにあります。次の演習でも、このエディターを引き続き使用します。

**2.** **Define connection** で、 **Title** に `WS50 Payment Alerts` と入力します。

保存する前にスペルを確認してください。接続のタイトルは作成後に変更できません。

**3.** **Search** エディターに次の内容を入力します。

```spl
index=test_event_index sce=POS_CUST_*
| eval extracted_host=mvindex(extracted_host,0)
| table _time message service extracted_host event_severity_type sce
```

このサーチは、決済インシデントのファミリーを選択します。アラートを記述し、そのソースを識別するために必要なフィールドを残します。 `eval` は、このデータで同じエイリアスが繰り返されている箇所からホストの値を1つ選択します。

監視ツールは一般に、状態が正常に戻ったときにクリアイベントを送信します。その形式はツールによって異なり、あるソースは復旧ステータスを送信し、別のソースは特定のメッセージを送信します。 **ITSI** はそのシグナルを使ってエピソードのライフサイクルを自動化でき、オペレーターはキューを引き続き対応が必要なインシデントに絞り込めます。

決済データには、 `message=end` というクリアシグナルが含まれています。これはサーチ結果に残しておきます。後ほど、このシグナルを関連するアラートと同じグループにまとめ、エピソードのイベント収集を停止し、エピソードを自動的に **Normal** と **Resolved** に設定するように **ITSI** を設定します。

## 候補を生成して確認する

**4.** **Validate** ドロップダウンを開いて **Validate with AI** を選択し、 **Validate with AI** ボタンをクリックします。

**5.** 返されたサンプルとマッピングの候補を確認します。決済の症状、そのサービス、そのホストを見つけます。結果が決済シナリオのものであることを確認します。

AI支援は、ソースを解釈するための出発点になります。次のステップでは、オペレーターに表示される内容を決めるフィールド、特に重大度とソースの識別情報を確認します。

**6.** 同じページの **Map data fields for ingest and configuration** に進みます。正規化の演習のために、接続のエディターは開いたままにしておきます。

> AIによる検証でエラーが報告された場合は、同じドロップダウンから **Validate** を選択して標準の検証を実行し、次の演習で明示的なマッピングを使用します。標準の検証でもマッピングエディターは使用可能になりますが、AIによる候補は生成されません。

{{% notice title="チェックポイント" style="primary" %}}
サーチの検証が完了し、マッピングエディターが使用可能になりました。AIによる検証を使った場合は、決済レコードと照らし合わせて確認するための候補が得られています。接続を有効化する前に、次の演習の明示的なマッピングに進みます。
{{% /notice %}}
