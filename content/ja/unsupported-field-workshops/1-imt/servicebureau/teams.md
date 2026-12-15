---
title: Teams
linkTitle: 6.1 Teams
weight: 1
---

* Teamsの紹介
* チームを作成し、メンバーをチームに追加する

---

## 1. Teams の紹介

Observability Cloudを使用する際に、ユーザーが自分に関係のあるダッシュボードやアラートを確認できるように、ほとんどの組織ではObservability CloudのTeams機能を使用して、メンバーを1つ以上のチームに割り当てます。

理想的には、これは業務上の役割と一致させます。たとえば、DevOpsグループやプロダクトマネジメントグループのメンバーは、Observability Cloudの対応するチームに割り当てられます。

ユーザーはObservability Cloudにログインすると、どのチームダッシュボードをホームページにするかを選択できます。通常は、自分の主な役割に対応するページを選択します。

以下の例では、ユーザーはDevelopment、Operations、Product Managementの各チームのメンバーで、現在はOperationsチームのダッシュボードを表示しています。

このダッシュボードにはUsage、SaaS、APM Business Workflows用のダッシュボードグループが割り当てられていますが、任意のダッシュボードグループをチームダッシュボードにリンクできます。

左上のメニューを使用して割り当てられたチーム間をすばやく移動したり、右側の **ALL TEAMS** ドロップダウンを使用して特定のチームダッシュボードを選択したりできます。また、隣にあるリンクから **ALL Dashboards** にすばやくアクセスすることもできます。

![Teams](../../images/teams-homepage.png)

アラートを特定のチームにリンクすると、チームは関心のあるアラートだけを監視できます。上の例では、現在アクティブなCriticalアラートが1件あります。

チームダッシュボードの説明はカスタマイズでき、チーム固有のリソースへのリンクを含めることもできます（Markdownを使用します）。

---

## 2. 新しいチームの作成

SplunkのTeam UIを使用するには、左上のハンバーガーアイコンをクリックし、**Organizations Settings → Teams** を選択します。

**Team** UIを選択すると、現在のチームの一覧が表示されます。

新しい **Team** を追加するには、{{% button style="blue" %}}Create New Team{{% /button %}} ボタンをクリックします。**Create New Team** ダイアログが表示されます。

![Add Team](../../images/create-new-team.png)

`[YOUR-INITIALS]-Team` という名前で自分のチームを作成し、自分の名前を検索して、名前の横にある **Add** リンクを選択して自分を追加します。以下のようなダイアログになるはずです。

![Add Team complete](../../images/add-to-team.png)

選択したユーザーを削除するには、**Remove** または小さな **x** を押します。

自分のイニシャルでグループが作成され、自分がメンバーとして追加されていることを確認したら、{{% button style="blue" %}}Done{{% /button %}} をクリックします。

**Teams** の一覧に戻り、自分のチームと他の参加者が作成したチームが表示されます。

{{% notice title="Note" style="info" %}}
自分がメンバーになっているチームには、先頭にグレーの **Member** アイコンが表示されます。
{{% /notice %}}

チームにメンバーが割り当てられていない場合は、メンバー数の代わりに青い **Add Members** リンクが表示されます。このリンクをクリックすると **Edit Team** ダイアログが開き、自分を追加できます。

これは、自分のチームの行末にある3つのドット **...** を押して **Edit Team** を選択したときに表示されるダイアログと同じです。

**...** メニューでは、チームの編集（Edit）、参加（Join）、脱退（Leave）、削除（Delete）を行えます（参加と脱退のどちらが表示されるかは、現在メンバーかどうかによって異なります）。

---

## 3. 通知ルールの追加

**Notification Policy** タブをクリックすると、チームごとに通知ルールを設定できます。通知の編集メニューが開きます。

![Base notification menu](../../images/notification-policy.png)

デフォルトでは、チーム全体に適用される一般的な通知ルールを設定できます。

{{% notice title="Note" style="info" %}}
**Email all team members** オプションを選択すると、アラートの種類に関係なく、このチームのすべてのメンバーにアラート情報がメールで送信されます。
{{% /notice %}}

### 3.1 受信者の追加

{{% button style="blue" %}}Add Recipient{{% /button %}} をクリックすると、他の受信者を追加できます。これらの受信者はObservability Cloudのユーザーである必要はありません。

また、**Configure separate notification tiers for different severity alerts** のリンクをクリックすると、アラートレベルごとに個別に設定できます。

![Multiple Notifications](../../images/single-policy.png)

上の画像のように、アラートレベルごとに異なるアラートルールを設定できます。

CriticalとMajorでは、[Splunk On-Call](https://www.splunk.com/en_us/observability/on-call.html) のインシデント管理ソリューションを使用しています。MinorのアラートはチームのSlackチャンネルに送信し、WarningとInfoはメールで送信しています。

### 3.2 通知のインテグレーション

アラート通知をメールで送信するだけでなく、以下のサービスにアラート通知を送信するようにObservability Cloudを設定することもできます。

![Notifications options](../../images/integrations.png)

少し時間を取って、自分のチームの通知ルールをいくつか作成してみてください。
