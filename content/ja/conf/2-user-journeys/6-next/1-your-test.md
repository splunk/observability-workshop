---
title: 1. 自分のサイトをテストする！
weight: 1
---

{{% exercise title="自分のPlaygroundでテストを始める" %}}
[Splunkのウェブサイト](https://www.splunk.com/en_us/download/observability-cloud-free-edition.html)にアクセスし、登録してSplunk Observability Cloud Free Editionを入手します。

メールに記載されたリンクからアクセスしてサインインします。少なくとも月に1回サインインすれば、必要な期間Free Editionを使い続けられます！

この演習はWorkshop組織でも完了 **できます**。テストは後でクリーンアップされます。ただし、自分の組織でテストを作成すれば、今後もテストを実行し続け、自分のペースで試し続けることができます。

1. Digital Experience > Syntheticsに移動し、`Create` をクリックして新しい **Uptime test** を追加します。
1. 自分の組織が所有するパブリックURLを指定し、頻度を設定して、テストを実行するパブリックロケーションを設定します。
1. `Try Now` をクリックして、テスト設定が期待どおりに動作することを確認します。
1. （オプション）アップタイムが95%未満、またはダウンタイムが1%を超えた場合のDetectorを作成し、ロケーションごとのインサイトが得られるようにロケーションで分割します。チームやWebhookに接続する前に、まず自分のメールアドレスを追加してアラートのノイズを評価します。
1. テストを保存して、そのエンドポイントの正常性の監視を始めましょう！
1. （オプション）今度は5分または15分ごとに実行する **Browser test** で同じ手順を繰り返します。結果から何がわかりますか？

{{% notice title="留意点" style="primary"  icon="lightbulb" %}}自分の組織では、Syntheticテストエージェントがボットとしてブロックされる可能性があります。これはセキュリティ上は良いことです！レルムに応じて[パブリックテストロケーション](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/advanced-test-configurations/public-locations)を許可リストに追加するか、専用ホストがある場所で[プライベートロケーション](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/advanced-test-configurations/private-locations)からテストを実行することを検討してください。プライベートロケーションは、ファイアウォールの内側にあるエンドポイントのテストにも使用できます。{{% /notice %}}

{{% /exercise %}}
