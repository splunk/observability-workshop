---
title: EventiQ Diagnose でエピソードを調査する
linkTitle: 6. エピソードの調査
description: AI 支援の調査を使用して、決済の症状を推定原因と裏付けとなる証拠に結び付けます。
time: 15 minutes
weight: 6
---

エピソードは関連する症状をまとめますが、オペレーターは依然として、何が故障したのか、それがビジネスにどう影響したのか、次にどこを調査すべきかを把握する必要があります。その答えを得るには、複数のサービスのアラートとログをつなぎ合わせなければならないことがよくあります。 **EventiQ Diagnose** は、エピソードを分析し、その影響を要約し、裏付けとなる証拠と推奨事項とともに推定原因を提示することで、これを支援します。

ゲートウェイのログを決済エピソードに結び付け、得られた分析を使って調査の焦点を絞ります。どのような対応を取るかを決める前に、ソースの証拠を確認します。

## 裏付けとなる証拠を結び付ける

**1.** **Configuration** > **Event Management** > **EventiQ Diagnose** > **Data Sources** に移動し、 **Add data source** を選択します。

**2.** 次の詳細を入力します。

| フィールド | 値 |
| --- | --- |
| Title | `WS50 Gateway Evidence` |
| Description | `Gateway TLS and certificate logs to support the AI investigation.` |

**3.** サーチのステップで次のSPLを入力し、 **Validate** を選択します。

```splunk
index=test_event_index
((event_severity_type=SourceLog extracted_source=online_payment_gateway_source_log
  (message="*TLS*" OR message="*certificate*" OR message="*trust bundle*" OR message="*handshake*" OR message="*cert package*"))
 OR (sce=POS_CUST_* message="end"))
| eventstats max(eval(if(message="end",_time,null()))) as cycle_end
| eventstats max(eval(if(message="end" AND _time<cycle_end,_time,null()))) as previous_cycle_end
| where event_severity_type="SourceLog" AND _time>previous_cycle_end AND _time<=cycle_end
| sort 0 -_time
| table _time service extracted_host extracted_source message _raw
```

有用な調査には、以前のインシデントで起きた似たエラーではなく、調査対象のインシデントの証拠が必要です。このサーチは、ソースの `end` イベントを使って区間の範囲を決め、分析期間内で最後に完了した区間のゲートウェイのTLSと証明書に関するメッセージを提供します。元のログテキスト、タイムスタンプ、ホストの識別情報を保持しておくことで、提示された原因が、影響を受けたコンポーネントとイベントの順序の両方に合っているかを確認できます。

**4.** **Next** を選択して関連付けのステップに進みます。 `WS50 Payment Episodes` を検索してチェックボックスを選択し、 **Save** を選択します。

![Gateway evidence data source attached to the payment aggregation policy](../images/diagnose-evidence-source.jpg)

## 決済エピソードを調査する

**5.** 左側のナビゲーションで **Alerts and Episodes** を選択して **Episode Review** を開きます。 **Add filter** > **Policy** で `WS50 Payment Episodes` を選択し、3つの決済サービスすべてのアラートを含む、最新の完了済みエピソードを開きます。

そのアラートの中から `end` イベントを探します。設定したクリアアクションによって、エピソードの重大度が **Normal** に、ステータスが **Resolved** に変わったことを確認します。解決済みのエピソードでも、その原因を把握して同じ障害の再発を防ぐために調査できます。

{{% notice style="info" %}}
この調査には、最新の完了済みエピソードを使用します。証拠のサーチでは、完了したサイクルを特定するために、決済サイクルの終了マーカーが2つ必要です。インスタンスが起動した直後の場合や、現在のエピソードがまだアラートを収集している場合は、サイクルが完了するまでそのアラートの確認を続けます。
{{% /notice %}}

**6.** **Actions** を開き、 **Run EventiQ Diagnose** を選択します。エピソードの **Overview** に **AI analysis complete** と表示されるまで待ちます。

**7.** **Summary**、**Impact**、**Suspected root cause** を読み、 **Recommendations** を展開します。

ゲートウェイの証明書やTLS検証の失敗、決済のリトライ、POSへの負荷、チェックアウトの遅延の関係を探します。文言や確信度は、エピソードと利用可能な証拠によって異なる場合があります。

![Completed EventiQ Diagnose overview with a payment-related suspected cause and affected services](../images/diagnose-completed.jpg)

**8.** **Evidence** を開き、 **WS50 Gateway Evidence** を見つけます。検出結果を確認し、 **Open search** を選択して、元のゲートウェイのメッセージとそのタイムスタンプを確認します。エピソードに戻って **Events Timeline** を開き、POSの処理とWebのチェックアウトへの影響を示すアラートを確認します。

インフラストラクチャのエラーを決済とチェックアウトの症状に結び付けることで、チームは障害が起きている可能性の高い箇所に集中できます。ソースの証拠は、修復を担当するチームと共有できる具体的な材料にもなります。

![Gateway evidence with its original timestamp and certificate-related message](../images/diagnose-gateway-evidence.jpg)

**9.** エピソードを使って、次の問いに答えます。

- インシデントを説明できるゲートウェイの障害は何ですか？
- POSの処理とチェックアウトへの影響を示しているのはどのアラートですか？
- ログのタイミングは、提示されたイベントの順序を裏付けていますか？
- 決済とチェックアウトが復旧したことを確認できるサービスヘルスの証拠は何ですか？
- 推奨事項に従う前に、何を検証しますか？

{{% notice title="チェックポイント" style="primary" %}}
決済インシデントの推定原因を説明し、3つのサービスにわたる影響を特定し、自分の評価を裏付ける証拠を示せるようになりました。

最後のチェックポイントに進み、構築した流れを振り返ります。
{{% /notice %}}
