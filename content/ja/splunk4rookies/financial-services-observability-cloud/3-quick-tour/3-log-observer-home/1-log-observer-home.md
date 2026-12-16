---
title: Log Observer ホームページ
linkTitle: 3.1 Log Observer ホームページ
weight: 2
---

メインメニューの **Log Observer** をクリックします。Log Observerホームページは4つのセクションで構成されています。

![Lo Page](../images/log-observer-main.webp)

1. **オンボーディングペイン:** Splunk Log Observerを使い始めるためのトレーニング動画とドキュメントへのリンクです。
2. **フィルターバー:** 時間、インデックス、フィールドでフィルタリングできます。クエリを保存することもできます。
3. **ログテーブルペイン:** 現在のフィルター条件に一致するログエントリの一覧です。
4. **フィールドペイン:** 現在選択されているインデックスで利用できるフィールドの一覧です。

{{% notice title="Splunkのインデックス" style="info" %}}

一般に、Splunkの「インデックス」とは、データが保存される指定の場所を指します。データを入れるフォルダーやコンテナのようなものです。Splunkのインデックス内のデータは、検索や分析がしやすいように整理・構造化されています。特定の種類のデータを保存するために、異なるインデックスを作成できます。たとえば、Webサーバーのログ用のインデックスと、アプリケーションのログ用の別のインデックスを用意する、といった使い方です。

{{% /notice %}}

{{% notice title="ヒント" style="primary" icon="lightbulb" %}}

Splunk EnterpriseやSplunk Cloudを使用したことがあれば、ログから調査を始めることに慣れているでしょう。次の演習で見るように、Splunk Observability Cloudでも同じことができます。ただし、このワークショップでは、調査にすべての **OpenTelemetry** シグナルを使用します。

{{% /notice %}}

簡単な検索演習をしてみましょう。

{{% exercise %}}

* 時間枠を **-15m** に設定します。
* フィルターバーの {{% button style="gray" %}}Add Filter{{% /button %}} をクリックし、ダイアログで **Fields** をクリックします。
* **cardType** と入力して選択します。
* **Top values** の下で **visa** をクリックし、**=** をクリックしてフィルターに追加します。
* {{% button style="blue" %}}Run search{{% /button %}} をクリックします。

  ![logo search](../images/log-filter-bar.webp?width=920px)

* Logsテーブルのログエントリのいずれかをクリックし、エントリに `cardType: "visa"` が含まれていることを確認します。
* 完了したすべての送金注文を探してみましょう。フィルターバーの {{% button style="gray" %}}Clear All{{% /button %}} をクリックして、前のフィルターを削除します。
* もう一度フィルターバーの {{% button style="gray" %}}Add Filter{{% /button %}} をクリックし、**Keyword** を選択します。**Enter Keyword...** ボックスに `order` と入力してEnterキーを押します。
* {{% button style="blue" %}}Run search{{% /button %}} をクリックします。
* これで、`order` という単語を含むログ行だけが表示されているはずです。まだ多くのログ行があり、その中には対象のサービス以外のものも含まれている可能性があるため、さらに絞り込みましょう。
* フィルターをもう1つ追加します。今回は **Fields** ボックスを選択し、**Find a field ...** 検索ボックスに `severity` と入力して選択します。
  ![severity](../images/find-severity.webp?width=15vw&classes=left)
* **Top values** の下で **error** をクリックし、**=** をクリックしてフィルターに追加します。
* {{% button style="blue" %}}Run search{{% /button %}} をクリックします。
* これで、過去15分間に完了しなかった送金注文の一覧が表示されているはずです。

{{% /exercise %}}

次に、**Splunk Synthetics** を確認しましょう。
