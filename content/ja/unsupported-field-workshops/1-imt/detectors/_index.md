---
title: ディテクターを利用する
linkTitle: 4. ディテクター
weight: 4
time: 10 minutes
---

* チャートからディテクターを作成する
* アラート条件を設定する
* プリフライトチェックを実行する
* ミューティングルールを設定する

---

## 1. はじめに

Splunk Observability Cloudでは、ディテクター（検出器）、イベント、アラート、通知を使用して、特定の条件が満たされたときに情報を受け取ることができます。たとえば、CPU使用率が95%に達したときや、同時ユーザー数が上限に近づいてAWSインスタンスを追加で立ち上げる必要がありそうなときに、SlackチャンネルやOpsチームのメールアドレスにメッセージを送信したい場合があるでしょう。

これらの条件は1つまたは複数のルールとして表現され、ルール内の条件が満たされたときにアラートが発生します。ディテクターに含まれる個々のルールは、重要度に応じてInfo、Warning、Minor、Major、Criticalのラベルが付けられます。

## 2. ディテクターの作成

**Dashboards** で、前のモジュールで作成した **Custom Dashboard Group** をクリックし、ダッシュボードの名前をクリックします。

![Custom Dashboard Group](../images/custom-dashboard-group.png)

このダッシュボードのチャートから、新しいディテクターを作成します。**Latency vs Load** チャート上のベルのアイコンをクリックし、**New Detector From Chart** をクリックします。

![New Detector](../images/new-detector.png)

**Detector Name** の横にあるテキストフィールドで、提案されたディテクター名の前に **自分のイニシャルを追加** してください。

{{% notice title="ディテクターの名前" style="info" %}}
提案されたディテクター名の前に、必ず自分のイニシャルを追加してください。

次のような名前になります: **XYZ's Latency Chart Detector**
{{% /notice %}}

{{% button style="blue" %}}Create Alert Rule{{% /button %}} をクリックします。

![Create Alert Rule](../images/create-alert-rule.png)

Detectorウィンドウの **Alert signal** では、アラートの対象となるシグナルに、**Alert on** 列で（青い）ベルが付いています。このベルは、どのシグナルがアラートの生成に使用されているかを示しています。

{{% button style="blue" %}}Proceed to Alert Condition{{% /button %}} をクリックします。

![Alert Signal](../images/alert-signal.png)

## 3. アラート条件の設定

**Alert condition** で **Static Threshold** をクリックし、{{% button style="blue" %}}Proceed to Alert Settings{{% /button %}} をクリックします。

![Alert Condition](../images/alert-condition.png)

**Alert Settings** で、**Threshold** フィールドに値 **`290`** を入力します。同じウィンドウで、右上の **Time** を過去1日（**-1d**）に変更します。

---

## 4. アラートのプリフライトチェック

5秒後にプリフライトチェックが行われます。**Estimated alert count** を確認してください。現在のアラート設定では、1日に受信するアラートの数は **3** になります。

![Alert Threshold](../images/alert-threshold.png)

{{% notice title="プリフライトチェックについて" style="info" %}}
アラート条件を設定すると、UIは現在の設定に基づいて、右上に設定された時間枠（ここでは過去1日）の中でどのくらいのアラートが発生するかを予測します。

プラットフォームはただちに現在の設定でシグナルの分析を開始し、「プリフライトチェック」と呼ばれる処理を行います。これにより、プラットフォーム内の過去のデータを使用してアラート条件をテストし、設定が妥当であること、意図せず大量のアラート（アラートストーム）を発生させないことを確認できます。Splunk Observability Cloudでのみ利用できる、シンプルかつ非常に強力な方法で、アラート設定から当て推量をなくせます。

ディテクターのプレビューについての詳細は、次のリンクを参照してください。
[Preview detector alerts.](https://docs.splunk.com/Observability/alerts-detectors-notifications/preview-detector-alerts.html#nav-Preview-detector-alerts)
{{% /notice %}}

{{% button style="blue" %}}Proceed to Alert Message{{% /button %}} をクリックします。

---

## 5. アラートメッセージ

**Alert message** の **Severity** で **Major** を選択します。

![Alert Message](../images/alert-message.png)

{{% button style="blue" %}}Proceed to Alert Recipients{{% /button %}} をクリックします。

**Add Recipient** をクリックし、最初の選択肢として表示されている自分のメールアドレスをクリックします。

![Add Recipient](../images/add-recipient.png)

{{% notice title="Notification Services" style="info" %}}
これは、そのメールアドレスを入力したときと同じです。または、**E-mail...** をクリックして別のメールアドレスを入力することもできます。

これは、プラットフォームで利用できる多くの **Notification Services** の一例です。トップメニューの **Integrations** タブに移動し、**Notification Services** を見ると確認できます。
{{% /notice %}}

---

## 6. アラートの有効化

{{% button style="blue" %}}Proceed to Alert Activation{{% /button %}} をクリックします。

**Activate...** で {{% button style="blue" %}}Activate Alert Rule{{% /button %}} をクリックします。

![Activate Alert](../images/activate-alert.png)

アラートをより早く受け取りたい場合は、ルールを編集して、値を **`290`** から **`280`** などに下げてください。

**Time** を **-1h** に変更すると、過去1時間のメトリクスに基づいて、選択した閾値でどれだけのアラートを受け取る可能性があるかを確認できます。

ナビゲーションバーの ![alerts and detectors button](../images/alerts-and-detectors.png?classes=inline&height=25px) をクリックし、**Detectors** をクリックします。必要に応じて、自分のイニシャルでフィルタリングできます。作成したディテクターがここに表示されます。表示されない場合は、ブラウザを更新してください。

![Detector List](../images/detectors.png)

**おめでとうございます**！最初のディテクターを作成し、有効化しました！
