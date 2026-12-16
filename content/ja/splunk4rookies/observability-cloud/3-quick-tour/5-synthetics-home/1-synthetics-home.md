---
title: Syntheticsホームページ
linkTitle: 5.1 Syntheticsホームページ
weight: 2
---

メインメニューの**Digital Experience**をクリックし、Synthetic Monitoringの下にある**Synthetic Tests**をクリックします。これにより、Syntheticsホームページに移動します。このページには、役立つ情報を提供するか、Syntheticテストを選択または作成できる3つの明確なセクションがあります。

![Synthetic main](../images/synthetics-main.webp)

1. **オンボーディングペイン:** Splunk Syntheticsの使用を開始するためのトレーニングビデオとドキュメントへのリンク。
2. **テストペイン:** 設定されているすべてのテスト（**Browser**、**API**、**HTTP**）のリスト。
3. **Create New Test:** 新しいSyntheticテストを作成するためのドロップダウン。

{{% notice title="情報" style="info" %}}
ワークショップの一環として、実行しているアプリケーションに対するデフォルトのブラウザテストを作成しています。テストペイン（**2**）でそれを見つけることができます。名前は**Workshop Browser Test for**で、その後にワークショップの名前が続きます（インストラクターがそれを提供しているはずです）。
{{% /notice %}}
ツアーを続けるために、ワークショップの自動ブラウザテストの結果を見てみましょう。

{{% exercise title="Syntheticsの概要を開く" %}}

- テストペインで、ワークショップの名前を含む行をクリックします。結果は次のようになります。

![Synthetics-overview](../images/synthetics-test-overview.webp)

- 注意：Syntheticテストページでは、最初のペインに過去1日、8日、30日間のサイトのパフォーマンスが表示されます。上のスクリーンショットに示すように、テストが過去に十分遡って開始された場合のみ、対応するチャートに有効なデータが含まれます。ワークショップでは、これはワークショップが作成された時期によって異なります。
- Performance KPIドロップダウンで、デフォルトの4時間から過去1時間に時間を変更します。
{{< quiz question="テストはどのくらいの頻度で、どこから実行されていますか？" >}}
{{< quiz-option correct=true >}}1分ごとに、ラウンドロビン方式でフランクフルト、ロンドン、パリから。{{< /quiz-option >}}
{{< quiz-option >}}1時間に1回、単一のロケーションから。{{< /quiz-option >}}
{{< quiz-option >}}ユーザーがサイトにアクセスしたときだけ。{{< /quiz-option >}}
{{< quiz-feedback >}}
**テストは1分間隔でラウンドロビン方式により、フランクフルト、ロンドン、パリから実行されています。**
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

次に、**Splunk Infrastructure Monitoring（IM）** を使用して、アプリケーションが実行されているインフラストラクチャを調べてみましょう。
