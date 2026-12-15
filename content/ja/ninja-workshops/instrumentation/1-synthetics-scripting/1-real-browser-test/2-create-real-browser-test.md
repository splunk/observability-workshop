---
title: 1.2 Real Browser Test の作成
weight: 2
---

先ほど保存した記録はローカルのファイルにすぎません。アラートを発報することも、午前3時にロンドンから実行することも、昨日のチェックアウトが遅かったかどうかを教えてくれることもありません。記録をSplunk Synthetic Monitoringのテストにすることで、これらがすべて可能になります。同じユーザージャーニーを選択したクラウドロケーションから継続的に実行し、その結果はメトリクス、ログ、トレースと同じObservability Cloudの組織に送られます。

Splunk Observability Cloudで **Synthetics** に移動します。ランディングページには、Synthetic Monitoringの3つのチェックタイプが表示されます。

- **Browser tests** — 今回構築する、完全なChromiumで実際のユーザージャーニーを実行するチェック
- **Uptime tests** — ポートとHTTPの可用性を軽量にチェック
- **API tests** — マルチステップのHTTPトランザクションのチェック（パート2で構築します）

{{% button style="blue" %}}Add new test{{% /button %}} をクリックし、ドロップダウンから **Browser test** を選択します。

![Add new test](../../img/add-new-test.png)

**Browser test content** 設定ページが表示されます。ここでは、先ほどエクスポートしたJSONをインポートし、テストを実行する場所と頻度を設定し、オンコールのエンジニアが実行結果をひと目で読めるように各ステップに名前を付けます。

![New Test](../../img/new-test.png)
