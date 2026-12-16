---
title: 10. 統合された防御
weight: 10
---

## 統合が防御のストーリーを完成させる理由

Observability内で脆弱性や攻撃を検出することは、セキュリティジャーニーの一部にすぎません。SecOpsチームは通常、SIEMツールで作業しています。脆弱性や攻撃の検出結果がこれらのツールに届かない場合、セキュリティ管理は重複したチケットや古いエクスポートに逆戻りしてしまいます。

Splunk Secure Applicationは、検出結果をSplunk Enterprise SecurityなどのSIEMソリューションにストリーミングする **通知ルール** によって、このループを閉じます。

### SIEM 統合を通じて SecOps とつながる

脆弱性とエクスプロイトのイベントをSIEMやセキュリティツールにストリーミングする通知ルールを作成することで、SecOpsチームを巻き込めます。これにより、Observabilityの検出結果がリアルタイムでシームレスにSOCのストーリーに取り込まれます。

> [!NOTE]
> このワークショップでは、通知を作成する手順を一通り確認します。実際の統合は設定しません。

{{% exercise title="SIEMの通知ルールを確認する" %}}

1. **APM → Application Security → Notifications** に移動します。
![APM Application Security Notifications tab](../images/10-notification-sel.webp)

2. **Create Notification Rule** をクリックして、通知の設定ビューを開きます。
![Create New Notifications setup](../images/10-notification-btn.webp)
![Create Notification Wizard](../images/10-notification-wiz.webp)
3. 設定の流れを順に見ていきます。
    - **Rule name** - ルール設定の一意の識別子
    - **Rule for** - ルールの対象を、脆弱性と攻撃のどちらのイベントタイプにするかを選択します
    - **Triggers** - このルールが対象とするCVEの深刻度を選択します
    - **Checkbox** - エクスプロイトが記録された場合にのみCVEイベントを送信するかどうかを選択します。送信されるイベントの量が減り、チームはアクティブな脅威にさらされている高リスクの脆弱性に集中できます。
    - **URL** - サポートされている統合のパス（例: Splunk ES HTTP Event Collector）
    - **Bearer token** - Vaultで管理されているシークレットを参照します
    - **Environment** と **Service** のフィルター - このルールを適用するサービスの範囲を選択します。
{{% /exercise %}}

> *「SecOps チームは、ワークフローを重複させることなく、すでに使っているツールでランタイムの脆弱性とエクスプロイトを完全に可視化できるようになります。」*

### 学んだこと

- 通知ルールが、Observabilityネイティブの検出結果をほかのSOCツールに取り込む方法。
- 近代化された防御が、リアルタイムのランタイム検出と既存のSecOpsのワークフローをどのように組み合わせるか。
