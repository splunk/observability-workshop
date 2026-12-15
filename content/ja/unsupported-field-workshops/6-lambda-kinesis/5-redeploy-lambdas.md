---
title: Lambda の再デプロイ
linkTitle: 5. Lambda の再デプロイ
weight: 5
---

## Lambda の再デプロイ

manualディレクトリにいる状態のまま、以下のコマンドを実行してLambda関数を再デプロイします。

{{< tabs >}} {{% tab title="Deploy Producer Code" %}}

``` bash
sls deploy -f producer
```

{{% /tab %}} {{% tab title="Expected Output" %}}

``` text
Deploying function producer to stage dev (us-east-1)

✔ Function code deployed (6s)
Configuration did not change. Configuration update skipped. (6s)
```

{{% /tab %}} {{< /tabs >}}

{{< tabs >}} {{% tab title="Deploy Consumer Code" %}}

``` bash
sls deploy -f consumer
```

{{% /tab %}} {{% tab title="Expected Output" %}}

``` text
Deploying function consumer to stage dev (us-east-1)

✔ Function code deployed (6s)
Configuration did not change. Configuration update skipped. (6s)
```

{{% /tab %}} {{< /tabs >}}

今回のデプロイでは、関数内のコードの変更だけが更新されることに注意してください。設定は変わりません。

サーバーレス関数の詳細を確認します。

{{< tabs >}} {{% tab title="Command" %}}

``` bash
sls info
```

{{% /tab %}} {{< /tabs >}}

エンドポイントの値は変わっていないはずです。

![5-redeploy-1-endpoint-value](../images/5-redeploy-1-endpoint-value.png)

## もう一度トラフィックを送信する

`curl` コマンドを使用して、producer関数にペイロードを送信します。コマンドオプション `-d` の後にメッセージのペイロードを指定します。

nameの値を自分の名前に変えて、Lambda関数に自分の超能力を伝えてみましょう。`YOUR_ENDPOINT` は、前のステップで確認したエンドポイントに置き換えてください。

{{< tabs >}} {{% tab title="Command" %}}

``` bash
curl -d '{ "name": "CHANGE_ME", "superpower": "CHANGE_ME" }' YOUR_ENDPOINT
```

{{% /tab %}} {{< /tabs >}}

例

``` bash
curl -d '{ "name": "Kate", "superpower": "Distributed Tracing" }' https://xvq043lj45.execute-api.us-east-1.amazonaws.com/dev/producer
```

メッセージの送信に成功すると、以下の出力が表示されます。

``` json
{"message":"Message placed in the Event Stream: hostname-eventSteam"}
```

失敗した場合は、以下が表示されます。

``` json
{"message": "Internal server error"}
```

この場合は、ラボのファシリテーターに支援を依頼してください。

成功メッセージが表示されたら、さらに負荷を生成します。同じメッセージを5回以上再送信してください。送信するたびに成功メッセージが表示されるはずです。

Lambdaのログ出力を確認します。

{{< tabs >}} {{% tab title="Producer Function Logs" %}}

``` bash
sls logs -f producer
```

{{% /tab %}} {{< /tabs >}}

{{< tabs >}} {{% tab title="Consumer Function Logs" %}}

``` bash
sls logs -f consumer
```

{{% /tab %}} {{< /tabs >}}

ログを注意深く確認してください。

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
違いに気づきましたか？
{{% /notice %}}

Recordを、追加したトレースコンテキストと一緒にログに出力していることに注目してください。トレースの親コンテキストのうち下線が引かれた部分を1つコピーし、後で使うために保存しておきます。

![5-redeploy-2-logs](../images/5-redeploy-2-logs.png)
