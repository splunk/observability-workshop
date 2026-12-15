---
title: セットアップ（ユーザー）
linkTitle: 2. セットアップ（ユーザー）
weight: 2
time: 10 minutes
---

![Lambda application, not yet manually instrumented](../images/01-Architecture.png)

## Observability ワークショップインスタンス

Ubuntuが動作する事前設定済みのEC2インスタンスが提供されます。

ワークショップのインストラクターから、割り当てられたワークショップインスタンスの認証情報が提供されます。

インスタンスには以下の環境変数が既に設定されているはずです。

- **ACCESS_TOKEN**: Observability Cloudにデータを取り込むためのトークン
- **REALM**: ワークショップで使用するRealm

ワークショップ中に使用するAWSのキーとシークレットも提供されます。

AWS CLIとTerraformが使用できることを確認しましょう。

## AWS Command Line Interface (awscli)

AWS Command Line Interface、または `awscli` は、AWSリソースと対話するために使用されるAPIです。このワークショップでは、特定のスクリプトがデプロイするリソースと対話するために使用されます。

Splunkが提供するワークショップインスタンスには、既に **awscli** がインストールされているはずです。

- インスタンスに **aws** コマンドがインストールされているか、次のコマンドで確認します。

```bash
which aws
```

予想される出力は以下のとおりです。

```bash
/usr/local/bin/aws
```

- インスタンスに **aws** コマンドがインストールされていない場合は、次のコマンドを実行します。

```bash
sudo apt install awscli
```

## Terraform

Terraformは、リソースを構成ファイルで定義することで、デプロイ、管理、破棄するためのInfrastructure as Code（IaC）プラットフォームです。TerraformはHCLを使用してこれらのリソースを定義し、さまざまなプラットフォームやテクノロジのための複数のプロバイダーをサポートしています。

このワークショップでは、コマンドラインでTerraformを使用して、以下のリソースをデプロイします。

1. AWS API Gateway
2. Lambda関数
3. Kinesisストリーム
4. CloudWatchロググループ
5. S3バケット
    - _およびその他のサポートリソース_
  
Splunkが提供するワークショップインスタンスには、既に **terraform** がインストールされているはずです。

- インスタンスに **terraform** コマンドがインストールされているか確認します。

```bash
which terraform
```

予想される出力は以下のとおりです。

```bash
terraform () {
        echo "Using API_TOKEN=XXX" >&2
        echo "Using REALM=us1" >&2
        command terraform "$@"
}
```

- インスタンスに **terraform** コマンドがインストールされていない場合は、以下のTerraformが推奨するインストールコマンドを実行してください。

```bash
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform
```

## ワークショップディレクトリ (Lambda)

ワークショップディレクトリ `lambda` は、今日使用する例のLambdaベースのアプリケーションの自動計装と手動計装の両方を完了するための、すべての設定ファイルとスクリプトを含むリポジトリです。

- ホームディレクトリにワークショップディレクトリがあることを確認します。

```bash
cd ~/workshop/lambda && ls
```

予想される出力は以下のようになります。

```bash
auto  iam_role  manual
```

## AWS と Terraform の変数を設定する

### AWS の変数

AWS CLIでは、サービスによってデプロイされたリソースにアクセスし管理するための認証情報が必要です。このワークショップでは、TerraformとPythonスクリプトの両方がタスクを実行するためにこれらの変数を必要とします。

- このワークショップのために **awscli** を _**access key ID**_、_**secret access key**_ および _**region**_ で構成します。

```bash
aws configure
```

このコマンドは以下のようなプロンプトを表示するはずです。キー IDとシークレットキーを入力し、リージョンを `us-east-1` に設定し、出力形式はデフォルトのままにします。

```bash
AWS Access Key ID [None]: XXXXXXXXXXXXXXXX
AWS Secret Access Key [None]: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
Default region name [None]: us-east-1
Default outoput format [None]:
```

次のコマンドで動作を確認できます。

```bash
aws lambda list-functions
```

空の結果か、いくつかの関数を含む結果が表示され、エラーにならなければ成功です。成功したら `q` を押して終了します。

### Terraform の変数

Terraformでは、機密情報や動的データを .tf設定ファイルにハードコーディングさせないようにするとともに、それらの値をリソース定義全体で再利用できるようにするため、変数の受け渡しをサポートしています。

このワークショップでは、OpenTelemetry Lambda layerの適切な値でLambda関数をデプロイするため、Splunk Observability Cloudの取り込み値のため、そして環境とリソースを独自で即座に認識できるようにするための変数をTerraformで必要とします。

Terraform変数（variable）は以下の方法で定義されます。

- 変数を _**main.tf**_ ファイルまたは _**variables.tf**_ に定義する
- 以下のいずれかの方法で変数の値を設定する
  - ホストレベルで環境変数を設定し、その定義と同じ変数名を使用して、接頭辞として _**TF_VAR**__ をつける
  - _**terraform.tfvars**_ ファイルに変数の値を設定する
  - terraform apply実行時に引数として値を渡す

このワークショップでは、_**variables.tf**_ と _**terraform.tfvars**_ ファイルの組み合わせを使用して変数を設定します。

- **vi** または **nano** のいずれかを使用して、**auto** または **manual** ディレクトリにある _**terraform.tfvars**_ ファイルを開きます。

```bash
vi ~/workshop/lambda/auto/terraform.tfvars
```

- 変数に値を設定します。**CHANGEME** プレースホルダーをインストラクターから提供された値に置き換えてください。

```bash
o11y_access_token = "CHANGEME"
o11y_realm        = "CHANGEME"
otel_lambda_layer = ["CHANGEME"]
prefix            = "CHANGEME"
```

これらの値は次の方法で取得できます。

- `o11y_access_token`: `export | grep ACCESS_TOKEN` を実行し、返された値を使用します
- `o11y_realm`: ご自身のRealm（`us1`、`eu0` など）
- `otel_lamba_layer`: [こちら](https://github.com/signalfx/lambda-layer-versions/blob/main/splunk-apm/splunk-apm.md)に記載されている `us-east-1` の値を使用します
- `prefix`: インスタンス名です。`echo $INSTANCE` を実行して取得できます

これらの値はインストラクターと一緒に確認できます。

ファイルを保存してエディタを終了します。

最後に、編集した `terraform.tfvars` ファイルをもう一方のディレクトリにコピーします。

```bash
cp ~/workshop/lambda/auto/terraform.tfvars ~/workshop/lambda/manual
```

## ファイル権限の修正（オプション）

これらのファイルは実行可能になっているはずですが、念のため権限を設定しておきましょう。

```bash
chmod +x ~/workshop/lambda/auto/send_message.py
chmod +x ~/workshop/lambda/manual/send_message.py
```

これで前提条件が整いましたので、ワークショップを始めることができます！
