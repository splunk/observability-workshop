---
title: ブラウザテストの先へ
linkTitle: 5. ブラウザテストの先へ
weight: 5
time: 5 minutes
---

ブラウザテストは、関係するリソースやエンドポイントにかかわらず、顧客がワークフローを完了できることを証明します。

アップタイムテストは、エンドユーザーがタスクを完了するために必要な重要な**エンドポイント**の健全性に焦点を当てます。これらのテストははるかに軽量で、ずっと高い頻度で実行できます。そのため、ブラウザテストがワークフローの健全性を評価している間に、アップタイムテストはそれらのワークフローを構成する個々の部分の健全性をピンポイントで確認できます。

## アップタイムテストを追加する

**アップタイムテスト**は、1つのリクエストを送信してそのレスポンスについて報告します。追加の検証を任意で設定することもできます。記録するメトリクスは、応答時間、DNS時間、最初のバイトまでの時間の3つです。

{{% exercise title="HTTPアップタイムテストを作成する" %}}

* **Digital Experience** > **Synthetic tests** から {{% button style="blue" %}}Create new test{{% /button %}} を選択し、**HTTP test** を選びます。
* **Name** に次のように入力します。

  ```text
  [NAME OF WORKSHOP]-[YOUR INITIALS]-storefront-uptime
  ```

* 前回と同じカスタムプロパティ `workshop:[NAME OF WORKSHOP]` と `owner:[YOUR INITIALS]` を追加します。
* **Request** セクションで、メソッドを **GET** に設定し、`https://` を含めてAstronomy ShopのURLを入力します。
* {{% button style="grey" %}}Try now{{% /button %}} を選択して、リクエストが成功することを確認します。
* **Test configuration** で、いくつかのロケーションを選び、頻度を **1 minute** に設定します。
* {{% button style="blue" %}}Create{{% /button %}} を選択します。

![HTTP uptime test configuration](../images/synth-uptime-test.webp)

{{< quiz question="ブラウザテストは約半分の確率で失敗します。このアップタイムテストは何を報告するでしょうか？" >}}
{{< quiz-option correct=true >}}100% に近いアップタイム。このテストは支払いのステップまで到達しない。{{< /quiz-option >}}
{{< quiz-option >}}ブラウザテストと同じ、約50% のアップタイム。{{< /quiz-option >}}
{{< quiz-option >}}ショップがダウンしているので、0% のアップタイム。{{< /quiz-option >}}
{{< quiz-feedback >}}
ストアフロントはページを問題なく配信しています。失敗しているのは支払いのステップだけで、このテストはそこまで進みません。アップタイムテストは「稼働しているか？」に対する、安価で信頼できる答えです。もしこれが唯一の監視だったら、チェックアウトのインシデント全体が気づかれないままだったでしょう。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
詳しくは、[Set up an uptime test](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/uptime-tests-for-port-and-http/set-up-an-uptime-test) を参照してください。

## テストタイプの使い分け

| テストタイプ | 答える問い | 用途 |
| --- | --- | --- |
| **Browser** | エンドユーザーはこのワークフローを完了できるか、そして使い心地はどうか？ | 売上やコンバージョンにつながる経路、ログイン、複数ステップのフロー、JavaScript を実行するあらゆるもの |
| **HTTP uptime** | この URL は応答しているか、そしてどのくらい速いか？ | 多数のエンドポイントにわたる幅広い可用性のカバー |
| **Port uptime** | この TCP または UDP ポートは接続を受け付けているか？ | HTTP 以外のサービス: データベース、メール、メッセージブローカー |
| **API** | 複数ステップのシーケンスも含め、これらのエンドポイントは正しいデータを返すか？ | バックエンドのAPI仕様（コントラクト）、認証フロー、モバイルアプリやパートナーが依存するあらゆるもの |
| **SSL certificate** | 証明書は有効で、信頼されていて、期限切れが迫っていないか？ | 自分たちが所有するすべてのホスト名。自ら招く障害を防ぐため |

{{< notice tip >}}
UptimeやSSLのような一部のテストタイプは実行コストが低いため、重要なエンドポイントや証明書を監視するために**高い頻度で実行**しやすくなっています。これらを、より複雑なBrowserテストやAPIテストと組み合わせて、エンドユーザーの成功をプロアクティブにカバーします。
{{< /notice >}}

## ボーナス: API テスト

時間に余裕がありますか？　Astronomy Shopのフロントエンドは、いくつかのJSONエンドポイントを通じてバックエンドと通信しています。これらは、ブラウザもレンダリングも使わずに直接監視できます。

{{% exercise title="商品カタログのエンドポイントをテストする" %}}

* {{% button style="blue" %}}Create new test{{% /button %}} を選択し、**API test** を選びます。名前は `[NAME OF WORKSHOP]-[YOUR INITIALS]-products-api` にします。
* **Steps** の横にある **Add requests** を選択します。
* 最初のリクエストに `List products` という名前を付け、メソッドを **GET** に設定して、次のように入力します。

  ```text
  https://<YOUR SHOP URL>/api/products
  ```

* **Validation** セクションで、ショップで見た商品名がレスポンスボディに含まれていることをアサートします。
* {{% button style="grey" %}}Try now{{% /button %}} を使ってエンドポイントが応答することを確認してから、ステップを保存してテストを作成します。

{{< notice >}}
APIテストではリクエストを連結し、あるレスポンスの値を保存して次のリクエストで使えます — トークンを抽出し、そのトークンを使って認証が必要なエンドポイントを呼び出す、といった使い方です。これにより、単なるヘルスチェックではなく、実際のバックエンドのAPI仕様（コントラクト）を確認するのに役立ちます。
{{< /notice >}}

{{% /exercise %}}
詳しくは、[Set up an API test](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/api-tests-for-endpoints/set-up-an-api-test) を参照してください。

## 始める前に知っておくこと

自分のアプリケーションやエンドポイントのテストを始めるときは、次の点に注意してください。

* **ボット対策。** サイトがSyntheticテストのエージェントをブロックすることがあります。これはセキュリティ対策が機能している証拠です。Observability Cloudのレルムの[パブリックロケーション](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/advanced-test-configurations/public-locations)を許可リストに追加し、アナリティクスツールがSyntheticのトラフィックを除外するように設定されていることを確認して、レポートが汚染されないようにします。
* **パブリックなインターネット上にないもの。** 社内アプリケーション、本番前の環境、ファイアウォールの内側にあるエンドポイントには、[プライベートロケーション](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/advanced-test-configurations/private-locations)を使ってアクセスできます。プライベートロケーションは、自分たちのインフラストラクチャ上で実行するコンテナで、ネットワークの内側からテストを実行します。
