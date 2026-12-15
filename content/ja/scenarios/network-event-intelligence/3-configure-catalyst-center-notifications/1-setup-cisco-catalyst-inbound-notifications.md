---
title: Cisco Catalyst インバウンド通知の設定
linkTitle: 3.1 Cisco Catalyst インバウンド通知の設定
weight: 1
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

ITSI 4.21には、Cisco MerakiおよびCatalyst Centerアラート用のネイティブデータインテグレーションが含まれています。推奨される方法は、アラートを正規化するために必要な設定が事前に構成されたデフォルトの接続を有効にすることです。デフォルトの構成は、お客様固有のユースケースに合わせてカスタマイズできます。

このセクションでは、ロケーション間でイベントを相関できるようにアラートをカスタマイズし、サービスのヘルスが正常に戻ったときにエピソードが自動的に解決されるようにステータスマッピングを更新します。

{{% exercise title="アラートインテグレーションの設定" %}}

**1.** ITSIで、**Configuration** > **Data Integrations** に移動します。

**2.** **Integrations library** の **Alerts** セクションで、**Cisco Catalyst Center** を選択します。

{{% notice style="Info" %}}
Data IntegrationsライブラリのAlertsセクションには、Catalyst CenterとMeraki用の事前構築済み接続が含まれています

![Data Integrations](../../images/data-integrations-alerts.png?width=40vw)
{{% / notice %}}

**3.** **+ Add Connection** をクリックします。

{{% notice style="Info" %}}
カスタム接続を追加すると、サーチ、フィールドマッピング、スロットリングの動作をデフォルトとは独立して制御できます

![Add Connection](../../images/add-connection.png?width=40vw)
{{% / notice %}}

**4.** 名前に `Catalyst Center Alerts` と入力します。以下のサーチを使用します

```splunk
index=netops sourcetype="cisco:dnac:issue"
| eval itsi_site = case( isnotnull(SiteNameHierarchy) AND SiteNameHierarchy!="", mvindex(split(SiteNameHierarchy, "/"), 3), isnotnull(DeviceName) AND DeviceName!="", "Store-" . mvindex(split(DeviceName, "-"), 0) )
```

**5.** **Validate** をクリックします

**6.** **Lookback period** を **5 minutes** に設定します

{{% notice style="Info" %}}
検証により、保存前にサーチがイベントを返し、フィールドマッピングが正しいことが確認されます

![Validate Connection](../../images/validate-connection.png?width=40vw)
{{% / notice %}}

**7.** **Source** を **Mapping rule** に更新し、タイプに **Coalesce** を使用します

**8.** 最初のフィールドとして `DeviceName` を、2番目のフィールドとして `SiteName` を選択します

**9.** **else use the default value** フィールドに `IssueSpecificEntityValue` と入力します

{{% notice style="Info" %}}
Sourceフィールドは、ITSIエピソード内でアラートの発生元を識別するために使用されます

![Update Source](../../images/cat-center-notification-config-1.png?width=40vw)
{{% / notice %}}

**10.** **Severity ID** マッピングを **Mapping rule** に更新し、タイプとして **Value case mapping** を使用します

**11.** `IssueStatus` **is equal to (not case sensitive)** を `resolved` に設定し、**then use** を `Normal` にします

**12.** ifステートメントの残りの部分に以下の値をマッピングします

`vendor_severity` **is equal to (not case sensitive)** を `P1` に設定し、**then use** を `Critical` にします

`vendor_severity` **is equal to (not case sensitive)** を `P2` に設定し、**then use** を `High` にします

`vendor_severity` **is equal to (not case sensitive)** を `P3` に設定し、**then use** を `Medium` にします

`vendor_severity` **is equal to (not case sensitive)** を `P4` に設定し、**then use** を `Low` にします

最後に、**else use this default value** を `Info` に設定します

{{% notice style="Info" %}}
Catalyst Centerの重大度の値をITSIの重大度スケールにマッピングして、エピソードに正しい優先度が表示されるようにします

![Severity ID Mapping](../../images/severity-mapping.png?width=40vw)
{{% / notice %}}

**13.** **Title** フィールドを `IssueSpecificSummary` に変更します

**14.** **subcomponent** を `itsi_site` に更新します

**15.** **Run every** を **1 minute** に変更します

**16.** **Service Association** セクションに `NY HQ`、`Store-SJC10`、`Store-SJC12` を追加します

**17.** **Entity Lookup Field** に `SiteNameHierarchy` を使用します

**18.** **Enable throttling** トグルをオンにします

**19.** **Suppress period** を **5 minutes** ごとに設定します

**20.** 右上の **Preview Results** をクリックします（**注:** プレビューで結果が表示されない場合があります。イベントは **Create a custom NEAP** セクションで確認します）

**21.** **Save and Activate** をクリックします

{{% notice style="Info" %}}
subcomponentフィールドは、各アラートをITSI内の対応するCatalyst Centerサイトサービスにリンクするものです

![Subcomponent Configuration](../../images/subcomponent-config.png?width=40vw)
{{% / notice %}}

{{% notice style="Primary" title="よくできました！" %}}
Catalyst Centerのアラートが、正規化されたNotable Eventとしてサイトサービスにリンクされた状態でITSIに取り込まれるようになりました。

次のセクションでは、ITSIが両方のベンダーからのイベントを相関できるように、SolarWindsを2番目のアラートソースとして追加します。
{{% / notice %}}

{{% /exercise %}}
