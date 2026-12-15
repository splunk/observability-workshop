---
title: "アラートを正規化して有効化する"
linkTitle: "3. アラートの正規化"
description: "一貫したフィールドマッピングを確認し、重大度を設定して、決済アラートをエンティティとサービスに関連付けます。"
time: "10 minutes"
weight: 3
---

監視ツールは、同じ状態を異なるフィールド名や重大度ラベルで表すことがあります。 **正規化** は、それらの値を **ITSI** の[標準化されたイベントモデル](https://help.splunk.com/en/splunk-it-service-intelligence/splunk-it-service-intelligence/detect-and-act-on-notable-events/5.0/third-party-alerting/ingest-and-normalize-third-party-alerts-into-itsi)にマッピングし、ソースをまたいでサーチやグループ化ポリシーが利用できる共通の構造をアラートに与えます。読みやすいタイトルは症状を説明し、一貫した重大度は優先順位付けに役立ち、信頼できるソースは影響を受けたコンポーネントを特定します。オペレーターは、ツールごとの形式の解釈にかける時間を減らし、アラート同士をより簡単に比較できます。

有用な正規化では、アラート同士の関係を説明するフィールドも保持します。この演習では、各サービスとホストに加えて決済インシデントの識別子を保持し、AIによる候補を確認し、アラートを準備済みのサービスのコンテキストに関連付けます。これらのフィールドは、後でグループ化を設定するときに、繰り返し発生する症状と、決済サービスをまたいで関連するアラートとを区別するのに役立ちます。これは、[調査に重要なフィールドを正規化するという **Splunk Lantern** のガイダンス](https://lantern.splunk.com/Get_Started_with_Splunk_Software/Working_with_event_analytics_in_ITSI)に沿ったものです。

前の演習から引き続き、 `WS50 Payment Alerts` のエディターで作業します。

## AIが提示したフィールドマッピングを確認する

AI支援の検証は、生レコードを調べ、そのフィールドが **ITSI** のイベントモデルにどう対応するかを提示します。これにより、新しいアラートソースのオンボーディングに必要な手作業が減ります。それでも、正規化したアラートがソースの意味を保つように、候補は自分で確認します。

**1.** **Map data fields for ingest and configuration** で、提示されたソースフィールドのマッピングを次の表と比較します。違いがあれば修正します。標準の **Validate** を使った場合は、これらのマッピングを明示的に設定します。

| ターゲットフィールド | マッピングタイプ | フィールド |
| --- | --- | --- |
| Source | Composition | **Field: extracted_host** |
| Signature | Composition | **Field: message** |
| Vendor Severity | Composition | **Field: event_severity_type** |
| Title | Composition | **Field: message** |
| Subcomponent | Composition | **Field: service** |

名前をリテラルのテキストとして入力するのではなく、名前付きの **Field:** トークンを選択します。これにより、 **ITSI** がアラートを作成するときに各レコードの値が使用されます。

![Payment alert mappings for source, message, severity, and service context](../images/alert-field-mappings.jpg)

## ワークフローと識別用のフィールドを設定する

これらのフィールドは、アラートをどのように扱い、どのように識別したいかを表します。AIが候補を提示していても、明示的に設定します。

**2.** 次の値を設定します。

| ターゲットフィールド | マッピングタイプ | フィールドまたは値 |
| --- | --- | --- |
| Event Type | Composition | リテラル `alert` |
| Owner | Composition | リテラル `unassigned` |
| Status | Composition | **New** を選択 |
| Producer App | Composition | リテラル `Payment Alerts` |
| Event Fingerprint | Composition | **Field: service**、**Field: extracted_host**、**Field: sce**、**Field: event_severity_type** |

リテラルの値は、テキストを入力して **(New value)** を選択します。Statusは、既存の **New** オプションを選択します。

フィンガープリントは、サービス、ホスト、インシデント識別子、ソースの重大度を組み合わせたものです。4つのフィールドトークンを上の表の順に選択します。リテラルの区切り文字は必要ありません。たとえば、ゲートウェイのアラートでは `Online Payment Gatewayonline_payment_gateway_hostPOS_CUST_0Error` が生成されます。

ソースの重大度を含めることで、末尾が `Error` のゲートウェイの症状と、末尾が `Info` のクリアイベントとで、フィンガープリントが異なるものになります。これにより、繰り返し発生する症状がスロットリングされている間も、復旧シグナルが **ITSI** に届きます。

**3.** **Additional field options** を展開して、次のように設定します。

| ターゲットフィールド | マッピングタイプ | フィールドまたは値 |
| --- | --- | --- |
| Source ID | Composition | **Field: extracted_host** |
| Producer Event ID | Composition | **Field: sce** |
| **ITSI Instructions** | Composition | リテラル `Review the episode timeline and supporting logs.` |

**後で使用するグループ化の方法には Producer Event ID が必要です**。フィンガープリントは、同じサービス、ホスト、インシデント、ソースの重大度から繰り返し発生するアラートを識別します。 **Producer Event ID** は `sce` だけにマッピングしたままにします。これにより、関連するサービスとそのクリアイベントに共通するインシデント識別子が保持されます。集約ポリシーでProducer Event IDを有効にしても効果があるのは、受信するアラートでこのフィールドに値が入っている場合だけです。

**ITSI Instructions** は、指示のテキストを入力して **(New value)** を選択します。 **Escape** キーを押してセレクターを閉じます。

## このソースの重大度をマッピングする

監視製品によって使用する重大度ラベルは異なります。ある製品の `Error` が、別の製品の `High` と同じ意味であることもあります。これらの値を正規化することで、ベンダー本来のラベルを参照用に残しつつ、オペレーターに一貫した優先度のスケールを提供できます。

サンプルには、 `Error`、`Medium`、`Info` など、少数のソース重大度しか含まれていないかもしれません。このサンプルにない重大度も正しく扱えるように、テンプレートにある幅広いマッピングはそのまま残します。

**4.** **Severity ID** の横にある **Reset** をクリックして、テンプレートの値のケースマッピングを復元します。既存のケースとデフォルト値はそのまま残します。

**5.** ケースの末尾、デフォルトの前に、条件をもう1つ追加します。

| 設定 | 値 |
| --- | --- |
| Field | **Field: vendor_severity** |
| Operator | **is equal to (not case sensitive)** |
| Value | `Error` |
| Then use | **High** |

既存の **High** の重大度オプションを選択します。このルールは `vendor_severity` を読み取ります。このフィールドには元の `event_severity_type` の値が入ります。デフォルト値の **Info** はそのまま残します。

![Severity case mapping showing Error mapped to High](../images/severity-mapping.jpg)

## 接続を関連付けて有効化する

**6.** **Enrichment** は次の演習で設定するので、ここではそのままにします。 **Schedule** で **Basic schedule** を選択し、 **Run Every** を **minute** に設定します。これにより、接続が1分ごとに実行されます。

**7.** サーチの最後の検証が終わったら、 **Association** を設定します。

| 設定 | 値 |
| --- | --- |
| Service association | **Online Payment Gateway**、**POS System Service**、**Web Application** |
| Entity Lookup Field | `extracted_host` |

これにより、アラートのホストの識別情報が、用意されたエンティティとサービスのコンテキストに関連付けられます。検証を再度実行した場合は、保存する前にこれらのサービスの選択を確認し直してください。

![Connection association with the three payment services and extracted_host entity lookup](../images/connection-association.jpg)

**8.** **Enable throttling** をオンにして、 **Suppress period** を `1` 分に設定します。 **Throttle incoming events with same severity** はオフのままにします。

スロットリングは、同じ **Event Fingerprint** を持つアラートの繰り返しを減らします。これにより、エピソードには、繰り返されるソースレコードをすべて含めることなく、観測の有用な流れが残ります。抑制期間を短くすると、長くした場合よりもその流れが多く残ります。フィンガープリントはすでにソースの重大度によって症状とクリアイベントを区別しているため、同じ重大度に関する追加のオプションはオフのままにします。

**Suppress period** を **1 minute** に設定すると、 **ITSI** はソースのサーチに `earliest=-1m latest=now` を自動的に追加します。期間を変更するとこの時間範囲も更新されるため、自分で入力する必要はありません。時間範囲がSPLに含まれるようになるため、 **Search time range** コントロールは無効になります。このワークショップでは、スケジュールと抑制期間を1分のままにしておきます。

![Example payment search with time bounds added by throttling](../images/generic-alert-connection.jpg)

**9.** **Preview results** を選択し、 **Online Payment Gateway** のアラートを展開します。次の値を確認します。

| フィールド | 期待される値 |
| --- | --- |
| `title` | 元のイベントメッセージ |
| `src` と `src_id` | `online_payment_gateway_host` |
| Severity | **High**（ソースの重大度 `Error` からマッピング） |
| `producer_app` | `Payment Alerts` |
| `producer_event_id` | レコードの `sce` の値 |
| `event_fingerprint` | 末尾が `Error` |

プレビューにクリアイベント（`message=end`）が含まれている場合、そのフィンガープリントの末尾は `Info` になります。そのProducer Event IDは、同じインシデントのものと一致するはずです。

次に、 **POS System Service** と **Web Application** のアラートを確認します。

| サービス | 期待される `src` と `src_id` | ソースの重大度 → **ITSI** の重大度 |
| --- | --- | --- |
| POS System Service | `pos_system_service_host` | `Medium` → **Medium** |
| Web Application | `web_application_host` | `Error` → **High** |

同じインシデントのアラートは同じ **Producer Event ID** を共有し、各アラートはそれぞれのサービスとホストの識別情報を保持します。

**10.** **Save and activate** を選択します。接続を有効化した時刻を控えておき、接続が新しいNotable Eventを生成している間にエンリッチメントに進みます。

> プレビューのフィールドが正しくない場合は、この接続でそのマッピングを修正し、もう一度プレビューします。検証の後は、サービスの関連付けを確認し直してください。

{{% notice title="チェックポイント" style="primary" %}}
接続が有効になり、正規化された出力には、読みやすいメッセージ、期待どおりのソースと重大度、意図したサービスとエンティティのコンテキストが含まれています。これで、アラートにはオペレーターが評価を始めるために必要な情報が含まれるようになりました。
{{% /notice %}}
