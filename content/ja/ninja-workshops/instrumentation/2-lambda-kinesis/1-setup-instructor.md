---
title: セットアップ（インストラクター）
linkTitle: 1. セットアップ（インストラクター）
weight: 1
time: 5 minutes
---

インストラクターはユーザーを作成し、各ユーザーに `access key id` と `secret access key` を提供します。ユーザーはこれらを使ってterraformを実行し、必要なアーティファクトをビルドします。

### 前提条件

受講者は全員 `Splunk4Ninjas - Observability` インスタンスが必要です。インスタンスをデプロイする際は、顧客名などの 'DNS Prefix' を必ず設定してください。これによりAWS Consoleですべてのリソースを簡単に見つけられます。参加者はワークショップ中にインスタンス名を使用します。

クラスの前の準備として、インストラクターのマシンには以下が必要です。

* AWS CLI
* Terraform

AWS access portalで **access keys** をクリックすると、次の手順の前にこれらをコピーしてターミナルに貼り付けられます。

![Access Keys](../images/14_aws_keys.png)

### IAM ロールを作成する（ワークショップインストラクターのみ）

``` bash
# Copy access keys into terminal first before running these steps
cd ~/workshop/lambda/iam_role
terraform init
terraform plan
terraform apply
# enter yes

# Then display the secret
terraform output -raw workshop_secret_access_key
```

### クラスに以下を提供する

* `workshop_access_key_id`: `terraform apply` の後に表示されたものです
* `workshop_secret_access_key`: 後から `terraform output` でraw出力したキーです。

ダブルクォートの末尾の余分な文字や、その他の余分な文字に注意してください。

### クリーンアップ

{{< notice warning >}}
ワークショップが終了したら、以下のとおりクリーンアップすることが重要です。そうしないと、AWSへのアクセスが開いたままになったり、Lambdaやその他のリソースが実行されたままになったりする可能性があります。
{{< /notice >}}

``` bash
cd ~/workshop/lambda/iam_role
terraform destroy
```

受講者がワークショップ中に破棄しなかったアーティファクトもクリーンアップする必要があります。以下を確認してください。

1. AWS API Gateway
2. Lambda関数
3. Kinesisストリーム
4. CloudWatchロググループ
5. S3バケット
