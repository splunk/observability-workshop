---
title: Lambda 関数のデプロイとトレースデータの生成
linkTitle: 6. Lambda 関数の再デプロイ
weight: 6
---

トレースデータを収集したい関数やサービスに手動計装を適用する方法がわかったので、Lambda関数を再度デプロイして、`producer-lambda` エンドポイントに対するトラフィックを生成していきましょう。

新しいディレクトリにいるので、ここでもう一度Terraformを初期化する必要があります。

{{% exercise title="Lambda関数の再デプロイ" %}}

* 以下のコマンドを実行して `workshop/lambda/manual` ディレクトリに移動します。

```bash
cd ~/workshop/lambda/manual
```

* 次のコマンドを実行して、この新しいディレクトリでTerraformを初期化します

```bash
terraform init
```

それでは、これらのリソースも再度デプロイしましょう！

* 問題がないことを確認するために、**terraform plan** コマンドを実行します。

```bash
terraform plan
```
  
* 続いて、**terraform apply** コマンドを使用して **main.tf** ファイルからLambda関数とその他のサポートリソースをデプロイします。

```bash
terraform apply
```

* **Enter a value:** プロンプトが表示されたら **yes** と応答します

* これにより、以下のような出力が得られます。

```bash
Outputs:

base_url = "https://______.amazonaws.com/serverless_stage/producer"
consumer_function_name = "_____-consumer"
consumer_log_group_arn = "arn:aws:logs:us-east-1:############:log-group:/aws/lambda/______-consumer"
consumer_log_group_name = "/aws/lambda/______-consumer"
environment = "______-lambda-shop"
lambda_bucket_name = "lambda-shop-______-______"
producer_function_name = "______-producer"
producer_log_group_arn = "arn:aws:logs:us-east-1:############:log-group:/aws/lambda/______-producer"
producer_log_group_name = "/aws/lambda/______-producer"
```

見ての通り、base_urlの最初の部分とロググループARN以外は、このワークショップの自動計装部分をこの同じ時点まで実行したときと出力は概ね同じはずです。

{{% /exercise %}}

{{% exercise title="`producer-lambda` にトラフィックを送信する" %}}

もう一度、`name` と `superpower` をメッセージとしてエンドポイントに送信します。これはトレースコンテキストとともに、Kinesisストリーム内のレコードに追加されます。

* 以下のコマンドを実行して `workshop/lambda/manual` ディレクトリに移動します。

```bash
cd ~/workshop/lambda/manual
```

* `send_message.py` スクリプトをバックグラウンドプロセスとして実行します。

```bash
nohup ./send_message.py --name CHANGEME --superpower CHANGEME &
```

* 次に、response.logsファイルの内容を確認して、**producer-lambda** エンドポイントへの呼び出しが成功しているか確認します。

```bash
cat response.logs
```

* メッセージが成功していれば、画面に表示される行の中に次の出力が表示されるはずです。

```bash
{"message": "Message placed in the Event Stream: hostname-eventStream"}
```

* 失敗した場合は、次のように表示されます。

```bash
{"message": "Internal server error"}
```

{{< notice warning >}}
これが発生した場合は、ワークショップ進行役の一人に支援を求めてください。
{{< /notice >}}

{{% /exercise %}}

{{% exercise title="ログの確認" %}}

ログがどのようになっているか見てみましょう。

* **producer.logs** ファイルを確認します。

```bash
cat producer.logs
```

* そして **consumer.logs** ファイルを確認します。

```bash
cat consumer.logs
```

ログを注意深く調べてください。

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
違いに気づきましたか？
{{% /notice %}}

#### `consumer.logs` ファイルからトレース ID をコピーする

今回は、consumer-lambdaのロググループが、伝播した `tracecontext` とともに、メッセージを `record` としてログに記録しているのが確認できます。

トレースIDをコピーするには、以下を行います。

* `Kinesis Message` ログの1つを見てみましょう。その中には `data` ディクショナリがあります
* ネストされた `tracecontext` ディクショナリを見るために、`data` をより詳しく見てください
* `tracecontext` ディクショナリ内には、`traceparent` というキーと値のペアがあります
* `traceparent` キーと値のペアには、探しているトレースIDが含まれています
  * `-` で区切られた4つの値のグループがあります。トレースIDは2番目の文字グループです
* **トレース ID をコピーして保存してください。** このワークショップの後のステップで必要になります

![Lambda Consumer Logs, Manual Instruamentation](../images/08-Manual-ConsumerLogs.png)

{{% /exercise %}}
