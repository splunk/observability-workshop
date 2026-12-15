---
title: EventiQ Detect で関連するアラートをグループ化する
linkTitle: 5. 関連するアラートのグループ化
description: 決済、POS、チェックアウトの症状を、運用チームが調査できる1つのエピソードにまとめます。
time: 15 minutes
weight: 5
---

1つの障害が、複数のサービスや監視ツールにまたがってアラートを引き起こすことがあります。その場合、オペレーターは繰り返し発生する症状と別個の問題とを切り分け、影響を受けたビジネスサービスを特定し、調査を調整しなければなりません。各アラートを別々のインシデントとして扱うと、ノイズが増え、作業が重複します。

**EventiQ Detect** は、AI支援の推奨と動的な相関を使用して、関連するアラートをエピソードにグループ化するのを支援します。ソースの識別子、一致するフィールド、サービスの関係は、どの症状がまとまるべきかを理解するためのコンテキストをオペレーターに提供します。エピソードは、チームが影響を評価し、トラブルシューティングを始めるための共有の場になります。

このセクションでは、ゲートウェイ、POS、チェックアウトの症状をまとめます。次に、クリアイベントを使ってエピソードの **Normal / Resolved** への移行を自動化し、ソースがインシデントの終了を報告したときの手作業による後処理を減らします。

## グループ化ポリシーを設定する

**1.** **Configuration** > **Event Management** > **Notable Event Aggregation Policies** に移動し、 **Create Notable Event Aggregation Policy** を選択します。

**2.** **Include events** で、次のフィルタリングルールを追加します。

| フィールド | 演算子 | 値 |
| --- | --- | --- |
| `search_name` | **matches** | `DATA_INTEGRATION_CS-WS50 Payment Alerts` |

これにより、ポリシーの対象が、作成した接続からのアラートに限定されます。

**3.** **Dynamic Correlation (EventiQ Detect)** を選択し、 **Detect** をオンにします。 **Grouping fields** で **24 hours** と **Splunk LLM** モデルを選択し、 **Run analysis** を選択します。

**4.** 推奨されたフィールドと一致方法を確認します。サービスの識別子、ソースやエンティティのフィールド、エンリッチメントで追加したフィールドなど、見覚えのある値を探します。

{{% notice style="info" %}}
推奨内容は、選択した分析期間に存在するアラートを反映するため、フィールドの一覧や一致方法はこの例と異なる場合があります。 **24 hours** を選択すると、その期間内の既存の履歴が含まれます。有効化したばかりの接続では、正規化されたアラートが直近の数分間のものしかない場合があります。

新しいワークショップインスタンスでは、最近追加されたフィールドでデータ不足と表示されることがあります。そのようなフィールドは **Exact matching** のままにして続行します。フィールドの一意の値が1つしかないという通知も、Exact matchingを支持するものです。たとえば、すべてのアラートが `business_criticality=High` を持っている場合があります。

推奨された各フィールドの意味を確認します。 **Exact** マッチングは値が等しいものを探します。サービスやホストの完全一致では、そのコンポーネントから繰り返し発生する症状をまとめられますが、サービスが異なれば名前も異なります。共通のインシデント識別子は、それらのサービスをより直接的に結び付けます。サポートチームなどのエンリッチメントで追加したフィールドはコンテキストを加えられますが、チームが同じだけでは、2つのアラートが同じインシデントを表していることの証明にはなりません。

![EventiQ Detect analysis showing recommended grouping fields and matching methods](../images/detect-recommendations.jpg)
{{% /notice %}}

**5.** **Group alerts into episodes based on** で、 **Producer Event ID** と **Service Topology** を明示的に有効にします。

正規化の演習で、 `sce` を **Producer Event ID**（`producer_event_id`）にマッピングしました。接続のプレビューで、このフィールドに値が入っていることを確認します。同じ決済シナリオのアラートとクリアマーカーは、Online Payment Gateway、POS System Service、Web Applicationをまたいでこの識別子を持っています。ポリシーはソースが提供するこの値を使って症状を結び付け、 **Service Topology** はそれらの依存関係のコンテキストを提供します。

**EventIQ Detect** は相関の設定を提案するのに役立ちます。その設定によって意図したアラートがまとまるかどうかは、結果のエピソードを確認して判断します。グループ化だけでは根本原因は特定できません。

**6.** **Filtering Criteria** の右下にある **Preview results** を選択し、 **Last 24 hours** を選択します。エピソードのプレビューを確認し、行を展開して詳細を確認します。

プレビューには、一致する履歴がどのようにグループ化されるかが表示されます。保存すると、ライブのポリシーが受信するアラートを処理します。

**7.** エピソードのブレーク条件で、デフォルトの重大度 **Normal** の条件を次のように置き換えます。

| フィールド | 演算子 | 値 |
| --- | --- | --- |
| `message` | **matches** | `end` |

{{% notice style="info" %}}
この条件により、 `end` マーカーが届いた時点で、エピソードはそれ以上アラートを収集しなくなります。次のサイクルでは新しいエピソードが形成されます。エピソードのブレークと、重大度やステータスの変更は別の操作です。続いてライフサイクルのアクションを設定します。
{{% /notice %}}

## エピソードのライフサイクルを自動化する

**8.** **Next** を選択して **Action Rules** を開き、 **Add Rule** を選択します。 **If** を **the following event occurs** に設定し、次のように入力します。

| フィールド | 演算子 | 値 |
| --- | --- | --- |
| `message` | **matches** | `end` |

**9.** **Then** で、 **the episode** に対して **Change severity to** > **Normal** を選択します。 **and** を選択して、同じく **the episode** に対する **Change status to** > **Resolved** を追加します。 **Do not repeat** は選択したままにします。

![Action rule that changes the episode to Normal and Resolved when message matches end](../images/episode-clearing-action.jpg)

これで、同じクリアイベントによって収集が停止し、エピソードの運用上の状態も更新されます。実際の環境では、監視ソースが提供する復旧シグナルに対してこのルールを設定します。これにより、オペレーターはインシデントを手作業でクローズする時間を減らし、復旧の確認と再発防止により多くの時間を使えます。

**10.** **Next** を選択して **Policy Information** を開きます。次の値を入力し、ポリシーを **Enabled** のままにして、 **Next** を選択してポリシーを作成します。

| フィールド | 値 |
| --- | --- |
| Title | `WS50 Payment Episodes` |
| Description | **`Group payment incident alerts using EventiQ Detect and service topology.`** |

## 作成されたエピソードを確認する

{{% notice title="ヒント" style="primary" %}}
作成した **Notable Event Aggregation Policy** を使った新しいエピソードがすぐに表示されなくても、慌てる必要はありません。ワークショップのシナリオがイベントを一巡するまで数分かかることがあります。数分後に更新すると、新しいエピソードが表示されるはずです。
{{% /notice %}}

**11.** 左側のナビゲーションで **Alerts and Episodes** を選択して **Episode Review** を開きます。 **Add filter** > **Policy** を選択して `WS50 Payment Episodes` を選び、新しく生成されたエピソードを開きます。

**12.** **Events Timeline** を開きます。 **Online Payment Gateway**、**POS System Service**、**Web Application** の症状を見つけ、適用されたポリシーが `WS50 Payment Episodes` であることを確認します。 **Events** テーブルまでスクロールし、最初の列の矢印でアラートの行を展開します。メッセージ、ソース、重大度、`support_team`、`business_criticality` を確認します。エンリッチメントを保存した後に生成されたアラートを使用してください。

![Payment episode showing the workshop policy and alerts from all three services](../images/payment-episode-alerts.jpg)

**13.** サイクルが完了したら、同じエピソード内で `end` イベントを見つけます。エピソードの重大度が **Normal** に、ステータスが **Resolved** になったことを確認します。必要に応じて、次の取り込みとルールエンジンの実行の後にエピソードを更新します。

症状とクリアイベントのProducer Event IDを比較し、それらが同じ決済シナリオに属していることを確認します。用意されたシナリオでは、 **ITSI** が次のインシデントが始まる前にクリアイベントを処理できるように、インシデントの間に短い休止があります。その休止中に新しいエピソードが表示されないのは正常です。

{{% notice title="チェックポイント" style="primary" %}}
ポリシーが関連する決済の症状を1つのエピソードにまとめ、クリアイベントを使ってそのライフサイクルを自動化しています。 **Detect** の推奨を確認し、共通のインシデント識別子を相関に使用し、実際のアラートと照らし合わせて結果を確認しました。

次のセクションに進み、完了したエピソードを **EventiQ Diagnose** で調査します。

{{% /notice %}}

ポリシーを有効にしてから5〜10分経ってもワークショップのエピソードが表示されない場合は、 `WS50 Payment Alerts` が有効になっていること、フィルタリングルールが生成されたサーチ名と完全に一致していることを確認します。サービスや `end` イベントが別々のエピソードに表示される場合は、識別子のマッピングを両側で確認します。接続の **Producer Event ID = Field: sce** と、ポリシーの **Producer Event ID enabled** です。イベントが同じ値を持っていることを確認します。

クリアイベントが見つからない場合は、 **Event Fingerprint** にインシデント識別子の後に **Field: event_severity_type** が含まれていること、スロットリングの期間が **1 minute** であることを確認します。スロットリングは、どのアラートがポリシーに届くかを制限するもので、アラートがどのエピソードに加わるかを決めるものではありません。既存のエピソードには以前の設定による結果が残るため、設定を修正した後は新しいサイクルを確認してください。
