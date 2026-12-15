---
title: ITSI のサービスと KPI の検証
linkTitle: 2.2 ITSI のサービスと KPI の検証
weight: 2
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

ITSI 4.21では、手動のインポート作業がガイド付きのワークフローと構築済みのデータインテグレーションに置き換えられています。Content Packには、MerakiとCatalyst Centerのサービス階層を自動的に検出して構築するサービスインポートモジュールが含まれています。

{{% exercise title="サービスのインポートとアラートの設定" %}}

{{% notice title="ヒント" style="primary" icon="lightbulb" %}}
Catalyst CenterのImport Servicesページに戻るには、**Configuration** > **Data Integrations** > **Content Library** > **Cisco Enterprise Networks** に移動します。
{{% / notice %}}

**1.** **Service Import Modules** で **Cisco Catalyst Center** を選択します。

{{% notice style="Info"  %}}
サービス階層の自動インポートは、**Catalyst Center** と **Meraki** の両方でサポートされています

![Service Import Modules](../../images/service-import-modules.png?width=40vw)
{{% / notice %}}

**2.** Catalyst Center Hostと利用可能なすべてのサービスを選択します。**Next** をクリックします。

{{% notice style="Info" %}}
Catalyst Centerのホストと、ITSIサービスとしてインポートする利用可能なすべてのサイトを選択します

![Select Services](../../images/select-services.png?width=40vw)
{{% / notice %}}

**3.** **Default Service Sandbox** を選択します。**Next** をクリックします。

{{% notice style="Info" %}}
サービスは、本番のITSIに公開される前にレビューのためサンドボックスにインポートされます

![Default Service Sandbox](../../images/default-service-sandbox.png?width=40vw)
{{% / notice %}}

**4.** インポートされるサービスを確認します。**Import** をクリックします。

{{% notice style="Info" %}}
Importをクリックする前に、作成されるCatalyst Centerサイトサービスの一覧全体を確認します

![Review Services](../../images/review-services.png?width=40vw)
{{% / notice %}}

**5.** Service Sandboxを確認します。**Publish** をクリックします。事前チェックが完了したら、**Next** をクリックします。

{{% notice style="Info" %}}
サンドボックスでサービス階層を確認してから公開し、ITSIでサービスをアクティブにします

![Service Sandbox](../../images/service-sandbox-publish.png?width=40vw)
{{% / notice %}}

**6.** **Configuration** > **Service Monitoring** > **Service and KPI Management** に移動します。

**7.** **Select All** チェックボックスを使用して、すべてのサービスを選択します

**8.** すべてのサービスを選択した状態で、**Bulk Action** > **Enable** をクリックします。

{{% notice style="Info" %}}
Service and KPI ManagementページのBulk Actionを使用して、インポートしたすべてのサービスを一度に有効にします

![Service and KPI Management](../../images/service-kpi-management.png?width=40vw)
{{% / notice %}}

**9.** **Enable** をクリックします。数分後にKPIにデータが表示されます。

{{% notice style="Info" %}}
有効化の操作を確定します。数分以内にKPIの計算が始まります

![Enable KPIs](../../images/enable-kpis.png?width=40vw)
{{% / notice %}}

{{% notice style="Primary" title="よくできました！" %}}
CSVやルックアップの作成、SPLの記述、サービス依存関係の手動設定を一切行わずに、Catalyst Centerのすべてのサービスをインポートできました。なかなか便利ですね。

次のセクションに進み、設定が正しく動作していることを検証します。
{{% / notice %}}

{{% /exercise %}}
