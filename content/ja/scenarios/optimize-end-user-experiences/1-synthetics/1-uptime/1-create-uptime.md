---
title: テストの作成
linkTitle: 1.1 テストの作成
weight: 1
---

1. Syntheticsを開きます
![Synthetics navigation item](../../_img/nav-synthetics.png)

1. 画面右側の {{% button style="blue" %}}Add new test{{% /button %}} ボタンをクリックし、Uptime、HTTP testの順に選択します。
![image](../../_img/create-uptime.png)

1. テスト名には、**チーム名**（ワークショップのインストラクターから提供されます）、イニシャル、そして地域など含めたいその他の情報を入れます。

1. ここでは **GET** リクエストをテストします。URLフィールドに入力します。自分のURLを使うか、[https://online-boutique-eu.splunko11y.com](https://online-boutique-eu.splunko11y.com)、[https://online-boutique-us.splunko11y.com](https://online-boutique-us.splunko11y.com)、[https://www.splunk.com](https://www.splunk.com) などこちらで用意したURLを使ってください。

1. テストを保存する前に {{% button %}}Try now{{% /button %}} をクリックして、選択したロケーションからエンドポイントにアクセスできることを確認します。{{% button %}}Try now{{% /button %}} はサブスクリプションの使用量にカウントされないため、設定に誤りのあるテストで実際のテスト実行を無駄にしないための良い習慣です。
![image](../../_img/try-now.png)

{{% notice title="ヒント" style="primary"  icon="lightbulb" %}}{{% button %}}Try now{{% /button %}} が失敗するよくある原因は、レスポンスコードが2xx以外であることです。それが想定どおりであれば、正しいレスポンスコードのValidationを追加してください。{{% /notice %}}

1. 必要に応じて、レスポンスコード、レスポンスヘッダー、レスポンスサイズなどのValidationを追加します。
![Advanced settings for test configuration](../../_img/uptime-security.png)

1. ロケーションを自由に追加・削除します。エンドポイントがどこから利用可能であるべきかを考慮してください。

1. より重要なエンドポイントほど頻繁にテストするよう、頻度を変更します（最短で1分）。
![image](../../_img/uptime-config.png)

1. "Round-robin" がオンになっていることを確認します。これにより、すべてのロケーションから同時にではなく、一度に1つのロケーションからテストが実行されます。
   - エンドポイントが**非常に**重要な場合は、毎分すべてのロケーションから同時にテストする価値があるかを検討してください。ディテクターのWebhookによる自動化を組み込んでいる場合や、追跡が必要な厳しいSLAがある場合は、できるだけ広くカバーするためにその価値がある*かもしれません*。しかし、調査を主に手動で行う場合や、それほど重要でないエンドポイントの場合は、問題を調査している間に実行されるテストが無駄になる可能性があります。
   - ライセンスは月あたりのテスト実行回数に基づいていることを忘れないでください。Round-robinをオフにすると、テスト実行回数が選択したロケーションの数を掛けた回数になります。

1. テストの実行を開始する準備ができたら、"Active" がオンになっていることを確認し、下にスクロールして {{% button style="blue" %}}Submit{{% /button %}} をクリックしてテスト設定を保存します。
![submit button](../../_img/submit.png)

これで、保存した設定でテストの実行が始まります。水分補給の休憩を取ったら、結果を見ていきましょう！
