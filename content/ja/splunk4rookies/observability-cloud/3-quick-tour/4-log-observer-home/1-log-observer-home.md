---
title: Log Observerホームページ
linkTitle: 4.1 Log Observerホームページ
weight: 2
---

メインメニューの**Logs**をクリックし、**Log Observer**をクリックします。Log Observerホームページは4つの明確なセクションで構成されています。

![Lo Page](../images/log-observer-main.webp)

1. **オンボーディングペイン:** Splunk Log Observerの使用を開始するためのトレーニングビデオとドキュメントへのリンク。
2. **フィルターバー:** 時間、インデックス、フィールドでフィルタリングし、クエリを保存することもできます。
3. **ログテーブルペイン:** 現在のフィルター条件に一致するログエントリのリスト。
4. **フィールドペイン:** 現在選択されているインデックスで利用可能なフィールドのリスト。

{{% notice title="Splunkインデックス" style="info" %}}

一般的に、Splunkでは、「インデックス」はデータが保存される指定された場所を指します。これはデータのフォルダやコンテナのようなものです。Splunkインデックス内のデータは、検索や分析が容易になるように整理され構造化されています。特定のタイプのデータを保存するために異なるインデックスを作成できます。たとえば、Webサーバーログ用のインデックス、アプリケーションログ用の別のインデックスなどがあります。

{{% /notice %}}

{{% notice title="ヒント" style="primary" icon="lightbulb" %}}

以前にSplunk EnterpriseまたはSplunk Cloudを使用したことがある場合は、おそらくログから調査を開始することに慣れているでしょう。以下の演習で見るように、Splunk Observability Cloudでも同様のことができます。ただし、このワークショップでは、調査に**OpenTelemetry**のすべてのシグナルを使用します。

{{% /notice %}}

簡単な検索演習を行いましょう。

{{% exercise title="Log ObserverをVisaのトランザクションでフィルタリングする" %}}

- 時間枠を **-15m** に設定します。
- フィルターバーで{{% button style="gray" %}}Add Filter{{% /button %}}をクリックし、ダイアログで**Fields**をクリックします。
- **cardType**と入力して選択します。
- **Top values**の下で**visa**をクリックし、次に **=** をクリックしてフィルターに追加します。
- {{% button style="blue" %}}Run search{{% /button %}}をクリックします。

  ![logo search](../images/log-filter-bar.webp?width=920px)

- ログテーブルのログエントリの1つをクリックして、エントリに `cardType: "visa"` が含まれていることを確認します。
- 出荷されたすべての注文を見つけましょう。フィルターバーの**Clear All**をクリックして、前のフィルターを削除します。
- フィルターバーで再び{{% button style="gray" %}}Add Filter{{% /button %}}をクリックし、**Keyword**を選択します。次に **Enter Keyword...** ボックスに `order` と入力し、Enterキーを押します。
- {{% button style="blue" %}}Run search{{% /button %}}をクリックします。
- これで `order` という単語を含むログ行のみが表示されるはずです。まだたくさんのログ行があるので、さらにフィルタリングしましょう。
- 別のフィルターを追加します。今回は**Fields**ボックスを選択し、**Find a field ...** 検索ボックスに `severity` と入力して選択します。
  ![severity](../images/find-severity.webp?width=15vw&classes=left)
- **Top values**の下で**error**をクリックし、次に **=** をクリックしてフィルターに追加します。
- {{% button style="blue" %}}Run search{{% /button %}}をクリックします。
- これで、過去15分間に完了できなかった注文のリストが表示されるはずです。

{{% /exercise %}}

次に、**Splunk Synthetics**を確認しましょう。
