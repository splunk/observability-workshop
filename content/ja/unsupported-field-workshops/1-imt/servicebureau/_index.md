---
title: Service Bureau
linkTitle: 6. Service Bureau
weight: 6
time: 10 minutes
---

* 組織におけるObservability Cloudの使用状況を把握する方法
* Subscription Usageインターフェースを確認して支出を把握する方法
* チームの作成
* チームへの通知ルールの追加
* 使用量の制御

---

## 1. エンゲージメントを把握する

組織内でのObservability Cloudのエンゲージメントを詳しく把握するには、左下の **>>** をクリックし、**Settings → Organization Overview** を選択します。Observability Cloudの組織がどのように使用されているかを示す、以下のダッシュボードが表示されます。

![Organization Overview](../images/engagement.png)

Throttling、System Limits、Entitlements & Engagementなどのさまざまなダッシュボードが表示されます。現在使用しているワークショップ組織のデータはワークショップごとに消去されるため、確認できるデータは少ないかもしれません。

少し時間を取って、このワークショップインスタンスのOrganization Overviewにあるさまざまなダッシュボードとチャートを確認してみてください。

## 2. Subscription Usage

サブスクリプションに対する使用量を確認したい場合は、**Subscription Usage** を選択します。

![Left pane](../images/billing-and-usage-menu.png)

この画面は使用量を計算して取得するため、読み込みに数秒かかることがあります。

## 3. 使用量を理解する

以下のような画面が表示され、現在の使用量、平均使用量、およびカテゴリ（Hosts、Containers、Custom Metrics、High Resolution Metrics）ごとの契約量の概要を確認できます。

これらのカテゴリの詳細については、[Monitor Splunk Infrastructure Monitoring subscription usage](https://docs.splunk.com/Observability/admin/monitor-imm-billing-usage.html) を参照してください。

![Billing and Usage](../images/usage-charts.png)

---

## 4. 使用量を詳しく調べる

上のチャートには、カテゴリごとの現在のサブスクリプションレベルが表示されます（下のスクリーンショットの上部にある赤い矢印の部分）。

また、4つのカテゴリの現在の使用量も表示されます（チャート下部の赤い線の部分）。

この例では、Hostsが25、Containersが0、Custom Metricsが100、High Resolution Metricsが0であることがわかります。

![Billing and Usage-top](../images/usage-detail.png)

下のチャートには、現在の期間（チャートの右上のドロップダウンボックスに表示されています）におけるカテゴリごとの使用量が表示されます。

**Average Usage** と書かれた青い線は、Observability Cloudが現在のSubscription Usage Periodの平均使用量の計算に使用する値を示しています。

![Billing and Usage-Bottom](../images/usage-trends.png)

{{% notice title="Info" style="info" %}}
スクリーンショットからわかるように、Observability Cloudはコスト計算に最大値（High Watermark）や95パーセンタイル値ではなく、実際の1時間あたりの平均使用量を使用します。そのため、超過料金のリスクなしにパフォーマンステストやBlue/Green方式のデプロイメントなどを実施できます。
{{% /notice %}}

表示内容を確認するには、左側の **Usage Metric** ドロップダウンで別のオプションを選択して表示するメトリクスを変更するか、右側のドロップダウンで **Subscription Usage Period** を変更します。

少し時間を取って、さまざまな期間とカテゴリの表示を確認してみてください。

最後に、右側のペインにはサブスクリプションに関する情報が表示されます。

![Billing and Usage-Pane](../images/subscription.png)
