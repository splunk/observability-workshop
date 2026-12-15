---
title: セットアップ
linkTitle: 1. セットアップ
weight: 1
---

このラボを終えるころには、トレーシングのスーパーヒーローになっているはずです！

このラボでは、AWS Lambda上で動作し、AWS Kinesisを介してメッセージを送受信する小規模なサーバーレスアプリケーションで、分散トレースがどのように構築されるかを学びます。

![1-architecture](../images/1-architecture.png)

## 前提条件

EC2ラボホストには、すでにラボのコンテンツが用意されているはずです。

このラボで必要なo11y-lambda-labフォルダがホームディレクトリにあることを確認します。

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
cd ~ && ls
```

{{% /tab %}}
{{% tab title="Output" %}}

``` text
o11y-lambda-lab
```

{{% /tab %}}
{{< /tabs >}}

{{% notice style="note" %}} 見つからない場合は、以下のコマンドを実行してラボのコンテンツを取得します。

``` bash
git clone https://github.com/kdroukman/o11y-lambda-lab.git
```

{{% /notice %}}

## 環境変数の設定

Splunk Observability CloudのOrganization（Org）で、アクセストークンとRealmの値を取得します。

前のラボで設定した環境変数を設定し直してください。このラボでは異なる名前を使用している場合があるため、以下の環境変数名と一致させるよう注意してください。

{{< tabs >}}
{{% tab title="Export Environment Variables" %}}

``` ini
export ACCESS_TOKEN=CHANGE_ME \
export REALM=CHANGE_ME \
export PREFIX=$INSTANCE
```

{{% /tab %}}
{{< /tabs >}}

## 自動計装の serverless テンプレートの更新

自動計装のServerlessテンプレートを更新し、環境変数の新しい値を反映します。

{{< tabs >}}
{{% tab title="Substitute Environment Variables" %}}

``` bash
cat ~/o11y-lambda-lab/auto/serverless_unset.yml | envsubst > ~/o11y-lambda-lab/auto/serverless.yml
```

{{% /tab %}}
{{< /tabs >}}

更新されたserverless.ymlの内容を出力して確認します（該当するセクションまでスクロールアップする必要がある場合があります）。

{{< tabs >}}
{{% tab title="Check file contents" %}}

``` bash
cat ~/o11y-lambda-lab/auto/serverless.yml
```

{{% /tab %}}
{{% tab title="Expected Content" %}}

``` yaml
# USER SET VALUES =====================              
custom: 
  accessToken: <updated to your Access Token>
  realm: <updated to your Realm>
  prefix: <updated to your Hostname>
#====================================== 
```

{{% /tab %}}
{{< /tabs >}}

## 手動計装テンプレートの更新

手動計装のServerlessテンプレートを更新し、環境変数の新しい値を反映します。

{{< tabs >}}
{{% tab title="Substitute Environment Variables" %}}

``` bash
cat ~/o11y-lambda-lab/manual/serverless_unset.yml | envsubst > ~/o11y-lambda-lab/manual/serverless.yml
```

{{% /tab %}}
{{< /tabs >}}

更新されたserverless.ymlの内容を出力して確認します（該当するセクションまでスクロールアップする必要がある場合があります）。

{{< tabs >}}
{{% tab title="Check file contents" %}}

``` bash
cat ~/o11y-lambda-lab/manual/serverless.yml
```

{{% /tab %}}
{{% tab title="Expected Content" %}}

``` yaml
# USER SET VALUES =====================              
custom: 
  accessToken: <updated to your Access Token>
  realm: <updated to your Realm>
  prefix: <updated to your Hostname>
#====================================== 
```

{{% /tab %}}
{{< /tabs >}}

## AWS 認証情報の設定

AWS Access Key IDとAWS Secret Access Keyの値が提供されます。以下のコマンドのAWS_ACCESS_KEY_IDとAWS_ACCESS_KEY_SECRETを、これらの値に置き換えてください。

{{< tabs >}}
{{% tab title="Set AWS Credentials" %}}

``` bash
sls config credentials --provider aws --key AWS_ACCCESS_KEY_ID --secret AWS_ACCESS_KEY_SECRET
```

{{% /tab %}}
{{< /tabs >}}

このコマンドにより、AWS認証情報が記入された `~/.aws/credentials` ファイルが作成されます。

ここで使用しているslsは、AWS Lambda関数を開発・デプロイするためのServerlessフレームワークです。このコマンドはラボ全体を通して使用します。

これでセットアップは完了です。準備が整いました！
