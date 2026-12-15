---
title: Solarwinds Content Pack のインストール
linkTitle: 4.1 Solarwinds Content Pack のインストール
weight: 1
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

このセクションでは、SolarWinds Content Packをインストールして設定し、SolarWindsのアラートをITSIに取り込みます。これで、ベンダー間の相関に必要な2ソースのアラートパイプラインが完成します。

{{% exercise title="Solarwinds Content Packをインストールする" %}}

**1.** ITSIで、**Configuration** > **Data Integrations** に移動します。

**2.** **Integrations library** の **Alerts** セクションで、**Solarwinds** を選択します。

{{% notice style="Info" %}}
SolarWinds Content Packには、ITSI用の構築済みフィールドマッピングとアラートテンプレートが含まれています

![Content Pack for Solarwinds](../../images/solarwinds-content-pack.png?width=40vw)
{{% / notice %}}

**3.** 接続のタイトルに `Solarwinds Alerts` と入力します。

**4.** サーチには以下のSPLを使用します。

```text
index=netops sourcetype="solarwinds:alert:hec"
```

**5.** **Validate** をクリックします。

**6.** **Lookback period** を **5 minutes** に設定します。

{{% notice style="Info" %}}
検証により、接続を保存する前にサーチがSolarWindsのイベントを返していることが確認されます

![Validate Connection](../../images/solarwinds-validate.png?width=40vw)
{{% / notice %}}

**7.** **Signature** を `title` に設定します。

{{% notice style="Info" %}}
Signatureフィールドは各アラートの種類を一意に識別し、ITSI内での重複排除に使用されます

![Signature](../../images/solarwinds-signature.png?width=40vw)
{{% / notice %}}

**8.** **Severity ID** マッピングを **Mapping rule** に更新し、タイプとして **Value case mapping** を使用します

**9.** `severity_id` **is equal to (not case sensitive)** を `1` に設定し、**then use** を `Normal` にします

**10.** ifステートメントの残りの部分に以下の値をマッピングします。

`severity_id` **is equal to (not case sensitive)** を `2` に設定し、**then use** を `Low` にします

`severity_id` **is equal to (not case sensitive)** を `3` に設定し、**then use** を `Medium` にします

`severity_id` **is equal to (not case sensitive)** を `4` に設定し、**then use** を `High` にします

`severity_id` **is equal to (not case sensitive)** を `5` に設定し、**then use** を `Critical` にします

最後に、**else use this default value** を `Info` に設定します

{{% notice style="Info" %}}
SolarWindsの重大度の値をITSIの重大度スケールにマッピングして、エピソードに正しい優先度が表示されるようにします

![Severity ID Mapping](../../images/solarwinds-severity.png?width=40vw)
{{% / notice %}}

**11.** **subcomponent** を `vendor_region` に更新します。

{{% notice style="Info" %}}
subcomponentフィールドは各SolarWindsアラートを対応するサイトに紐付け、ベンダー間の相関を可能にします

![Subcomponent](../../images/solarwinds-subcomponent.png?width=40vw)
{{% / notice %}}

**12.** **additional fields** を展開し、**description** を `signature` に設定します。

{{% notice style="Info" %}}
追加フィールドは、ITSIでエピソードを確認するときに表示される追加のコンテキストを提供します

![Additional Fields](../../images/solarwinds-additional-fields.png?width=40vw)
{{% / notice %}}

**13.** Scheduleを **Run Every Minute** に設定します。

**14.** **Service Association** セクションに `NY HQ`、`Store-SJC10`、`Store-SJC12` を追加します

**15.** **Enable throttling** トグルをオンにします

**16.** **Suppress period** を **5 minutes** ごとに設定します

**17.** 右上の **Preview Results** をクリックします（**注:** プレビューで結果が表示されない場合があります。イベントは **Create a custom NEAP** セクションで確認します）

**18.** **Save and Activate** をクリックします

{{% notice style="Info" %}}
保存する前にPreview Resultsで変換後のフィールドを確認し、マッピングが正しいことを確かめます

![Save and Activate](../../images/solarwinds-save-activate.png?width=40vw)
{{% / notice %}}

{{% notice style="Primary" title="よくできました！" %}}
SolarWindsのアラートが、Catalyst CenterのイベントとともにITSIに取り込まれるようになりました。両方のソースが正規化され、相関の準備が整いました。

次のセクションでは、両方のベンダーのアラートをサイトごとに単一のエピソードにグループ化するカスタムNEAPを構築します。
{{% / notice %}}

{{% /exercise %}}
