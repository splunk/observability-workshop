---
title: Cisco Enterprise Networks Content Pack のインストール
linkTitle: 2.1 Cisco Enterprise Networks Content Pack のインストール
weight: 1
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

このセクションでは、Cisco Enterprise Networks Content Packをインストールします。このContent Packは、Ciscoネットワークインフラストラクチャ向けの構築済みのサービス、KPI、データインテグレーションを提供します。

{{% exercise %}}
**1.** ITSIで **Configuration -> Data Integrations** に移動します

**2.** Data Integrationsの下にあるタブで **Content Library** を選択します

{{% notice style="Info" %}}
ここでは、Splunk App for Content Packsで利用できるすべてのすぐに使えるインテグレーションを確認できます

![Data Integrations](../../images/content-library.png?width=40vw)
{{% / notice %}}

**3.** **Content Pack for Cisco Enterprise Networks** を選択し、**Proceed** をクリックします

{{% notice style="Info" %}}
このページでは、Content Packに含まれる内容の概要を確認できます

![Content Pack for Cisco Enterprise Networks](../../images/content-pack-overview.png?width=40vw)
{{% / notice %}}

**5.** **Add all 14 objects** が有効になっていることを確認します

**6.** **Import As Enabled** トグルを有効にします

**重要: Add a prefix to your new objects セクションにはプレフィックスを入力しないでください**

**7.** **Install Selected** をクリックします

{{% notice style="Info" %}}
Install Selectedをクリックする前に、Add all 14 objectsとImport As Enabledの両方がオンになっていることを確認します

![Install Selected](../../images/install-selected.png?width=40vw)
{{% / notice %}}

**8.** **Install** をクリックします。

{{% notice style="Info" %}}
本番環境では、大きな変更を行う前にバックアップを取得することがベストプラクティスです

![Install](../../images/install-confirm.png?width=40vw)
{{% / notice %}}

**9.** インストールが完了したことを確認します。

{{% notice style="Info" %}}
サマリーで、すべてのオブジェクトが正常にインストールされたことを確認できます

![Installation Complete](../../images/installation-complete.png?width=40vw)
{{% / notice %}}

{{% notice style="Primary" title="よくできました！" %}}
Cisco Enterprise Networks Content Packがインストールされました！

次のセクションでは、Content Packを使用してCatalyst CenterのサイトをITSIのサービスとして自動的にインポートする方法を確認します。

**Configure Services** をクリックし、ワークショップの次のセクションに進みます。
{{% / notice %}}

{{% / exercise %}}
