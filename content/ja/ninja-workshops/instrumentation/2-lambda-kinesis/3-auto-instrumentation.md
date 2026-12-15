---
title: 自動計装
linkTitle: 3. 自動計装
weight: 3
time: 15 mins
---

ワークショップの最初の部分では、OpenTelemetryによる自動計装によって、OpenTelemetry Collectorが関数の記述言語を自動検出し、それらの関数のトレースの取得を開始する仕組みを示します。

まず、`workshop/lambda/auto` ディレクトリとそのファイルの一部を見てみましょう。ここにはワークショップの自動計装部分のすべてのコンテンツがあります。

* 以下のコマンドを実行して **workshop/lambda/auto** ディレクトリに移動します。

```bash
cd ~/workshop/lambda/auto
```

* このディレクトリの内容を確認します。

```bash
ls
```

出力には以下のファイルとディレクトリが含まれるはずです。_

```bash
handler             outputs.tf          terraform.tf        variables.tf
main.tf             send_message.py     terraform.tfvars
```

`main.tf` ファイルをより詳しく見てみましょう。

```bash
cat main.tf
```

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}

* このテンプレートによってどのAWSリソースが作成されているか特定できますか？
* OpenTelemetry計装がどこでセットアップされているか特定できますか？
  * ヒント: Lambda関数の定義を調べてください
* 以前に設定した環境変数によってどの計装情報が提供されているか判断できますか？
{{% /notice %}}

各Lambda関数の環境変数が設定されているセクションが見つかるはずです。

```bash
environment {
  variables = {
    SPLUNK_ACCESS_TOKEN = var.o11y_access_token
    SPLUNK_REALM = var.o11y_realm
    OTEL_SERVICE_NAME = "producer-lambda"
    OTEL_RESOURCE_ATTRIBUTES = "deployment.environment=${var.prefix}-lambda-shop"
    AWS_LAMBDA_EXEC_WRAPPER = "/opt/nodejs-otel-handler"
    KINESIS_STREAM = aws_kinesis_stream.lambda_streamer.name
  }
}
```

これらの環境変数を使用することで、いくつかの方法で自動計装を構成しています。

* 環境変数を設定して、データのエクスポート先となるSplunk Observability Cloud組織をOpenTelemetry Collectorに伝えています。

```bash
SPLUNK_ACCESS_TOKEN = var.o11y_access_token
SPLUNK_REALM = var.o11y_realm
```

* また、OpenTelemetryが関数/サービスを識別し、それが属する環境/アプリケーションを認識するのに役立つ変数も設定しています。

```bash
OTEL_SERVICE_NAME = "producer-lambda" # consumer-lambda in the case of the consumer function
OTEL_RESOURCE_ATTRIBUTES = "deployment.environment=${var.prefix}-lambda-shop"
```

* コードの言語に基づいて、トレースデータを自動的に取得するために関数のハンドラーに適用する必要があるラッパーをOpenTelemetryに知らせる環境変数を設定しています。

```bash
AWS_LAMBDA_EXEC_WRAPPER - "/opt/nodejs-otel-handler"
```

* `producer-lambda` 関数の場合、レコードを配置するKinesisストリームを関数に知らせるための環境変数を設定しています。

```bash
KINESIS_STREAM = aws_kinesis_stream.lambda_stream.name
```

* これらの値は、前提条件のセクションで設定した環境変数、および、このTerraform構成ファイルの一部としてデプロイされるリソースから取得されます。

また、各関数にSplunk OpenTelemetry Lambda layerを設定する引数も確認できるはずです。

```bash
layers = var.otel_lambda_layer
```

* OpenTelemetry Lambda layerは、Lambda関数の呼び出し時にテレメトリデータを収集、処理、およびエクスポートするために必要なライブラリと依存関係を含むパッケージです。
* すべてのOpenTelemetryサポート言語のライブラリと依存関係を持つ汎用のOTel Lambda layerがありますが、関数をさらに軽量化するための言語固有のLambda layerも存在します。
  * 各AWSリージョンの関連するSplunk OpenTelemetry Lambda layer ARN（Amazon Resource Name）と最新バージョンは[こちら](https://github.com/signalfx/lambda-layer-versions/blob/main/splunk-apm/splunk-apm.md)で確認できます

次に、`producer-lambda` 関数のコードを見てみましょう。

* 以下のコマンドを実行して `producer.mjs` ファイルの内容を表示します。

```bash
cat ~/workshop/lambda/auto/handler/producer.mjs
```

* このNodeJSモジュールにはプロデューサー関数のコードが含まれています。
* 基本的に、この関数はメッセージを受け取り、そのメッセージを対象のKinesisストリームにレコードとして配置します

`auto` ディレクトリの内容に慣れたところで、ワークショップ用のリソースをデプロイし、Lambda関数からトレースデータを生成していきます。

{{% exercise title="Lambda関数のデプロイ" %}}

`main.tf` ファイルで定義されたリソースをデプロイするには、まずTerraformがそのファイルと同じフォルダで初期化されていることを確認する必要があります。

* `auto` ディレクトリに移動します。

```bash
cd ~/workshop/lambda/auto
```

* 次のコマンドを実行して、このディレクトリでTerraformを初期化します

```bash
terraform init
```

* このコマンドは同じフォルダにいくつかの要素を作成します
  * `.terraform.lock.hcl` ファイル: リソースを提供するために使用するプロバイダーを記録します
    * `.terraform` ディレクトリ: プロバイダーの構成を保存します
  * 上記のファイルに加えて、`apply` サブコマンドを使用してterraformを実行すると、デプロイされたリソースの状態を追跡するために `terraform.tfstate` ファイルが作成されます。
  * これらにより、Terraformは `auto` ディレクトリの `main.tf` ファイル内で定義されたとおりに、リソースの作成、状態、破棄を管理できます

このディレクトリでTerraformを初期化したら、リソースのデプロイに進むことができます。

* まず、**terraform plan** コマンドを実行して、Terraformが問題なくリソースを作成できることを確認します。

```bash
terraform plan
```

* これにより、リソースをデプロイするプランといくつかのデータが出力され、意図したとおりに動作することを確認できます。
  * プランに表示される値の一部は、作成後に判明するか、セキュリティ上の理由でマスクされていることに注意してください。

* 次に、**terraform apply** コマンドを実行して、**main.tf** ファイルからLambda関数とその他のサポートリソースをデプロイします。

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

* Terraformの出力は **outputs.tf** ファイルで定義されています。
* これらの出力は、ワークショップの他の部分でもプログラム的に使用されます。

{{% /exercise %}}

{{% exercise title="`producer-lambda` にトラフィックを送信する" %}}

デプロイしたLambda関数からトレースを取得し始めるには、トラフィックを生成する必要があります。`producer-lambda` 関数のエンドポイントにメッセージを送信し、それをKinesisストリームにレコードとして配置し、その後 `consumer-lambda` 関数によってストリームから取得されるようにします。

* `auto` ディレクトリに移動します。

```bash
cd ~/workshop/lambda/auto
```

`send_message.py` スクリプトは、コマンドラインで入力を受け取り、JSONディクショナリに追加し、whileループの一部として `producer-lambda` 関数のエンドポイントに繰り返し送信するPythonスクリプトです。

* `send_message.py` スクリプトをバックグラウンドプロセスとして実行します
  * `--name` と `--superpower` 引数が必要です。これらはトレースに表示されるカスタムタグです
    * `--name` には、`jsmith` のように名前を短くしたものを指定します
    * `--superpower` には、`flight`、`super-strength`、`observability` のような、ご自身の楽しい特技を入力します
    * どちらにもスペースを含めないでください

```bash
nohup ./send_message.py --name CHANGEME --superpower CHANGEME &
```

* メッセージが成功した場合は、以下のような出力が表示されるはずです。

```bash
[1] 179789
nohup: ignoring input and appending output to 'nohup.out'
```

* ここで重要な情報は2つあります。
  * 1行目のプロセスID（この例では `79829`）、および
  * `appending output to nohup.out` メッセージ
    * `nohup` コマンドはスクリプトがバックグラウンドに送られた時に切断されないようにします。また、コマンドからのcurl出力を、現在いるフォルダと同じフォルダにあるnohup.outファイルにキャプチャします。
    * `&` はシェルプロセスにこのプロセスをバックグラウンドで実行するよう指示し、シェルが他のコマンドを実行できるようにします。

* 次に、`response.logs` ファイルの内容を確認して、`producer-lambda` エンドポイントへのリクエストが成功したことを確認します。

```bash
cat response.logs
```

* メッセージが成功していれば、画面に表示された行の中に次の出力が表示されるはずです。

```bash
{"message": "Message placed in the Event Stream: {prefix}-lambda_stream"}
```

* 失敗した場合は、次のように表示されます。

```bash
{"message": "Internal server error"}
```

{{< notice warning >}}
この場合は、ワークショップ進行役の一人に支援を求めてください。
{{< /notice >}}

{{% /exercise %}}

{{% exercise title="Lambda関数のログを表示する" %}}

次に、Lambda関数のログを確認しましょう。

* **producer-lambda** のログを表示するには、**producer.logs** ファイルを確認します。

```bash
cat producer.logs
```

* **consumer-lambda** のログを表示するには、**consumer.logs** ファイルを確認します。

```bash
cat consumer.logs
```

ログを注意深く調べてください。

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}

* OpenTelemetryが読み込まれているのが見えますか？`splunk-extension-wrapper` のある行に注目してください
  * **splunk-extension-wrapper** が読み込まれているのを見るために `head -n 50 producer.logs` または `head -n 50 consumer.logs` の実行を検討してください。

{{% /notice %}}

{{% /exercise %}}
