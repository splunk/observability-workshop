---
title: Splunk APM、Lambda 関数とトレース、再び！
linkTitle: 7. Splunk APM での更新された Lambda
weight: 7
---

ログの外部でコンテキスト伝播の結果を確認するために、もう一度 [Splunk APM UI](https://app.us1.signalfx.com/#/apm) を参照します。

{{% exercise title="Splunk APMマップでLambda関数を表示する" %}}

もう一度APMで環境のサービスマップを確認してみましょう。

Splunk Observability Cloudで以下を行います。

* メインメニューの `APM` ボタンをクリックします。
* `Environment:` ドロップダウンからご自身のAPM環境を選択します。
* APM概要ページの右側にある `Service Map` ボタンをクリックします。これによりサービスマップビューに移動します。

{{< notice warning >}}
トレースがSplunk APMに表示されるまで数分かかる場合があります。環境のリストにご自身の環境名が表示されるまで、ブラウザの更新ボタンを押してみてください。
{{< /notice >}}

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
違いに気づきましたか？
{{% /notice %}}

* 今回は、伝播されたコンテキストによってリンクされた `producer-lambda` と `consumer-lambda` 関数が見えるはずです！

![Splunk APM, Service Map](../images/09-Manual-ServiceMap.png)

{{% /exercise %}}

{{% exercise title="トレースIDからトレースを見つける" %}}

次に、環境に関連するトレースをもう一度確認します。

* コンシューマー関数のログからコピーしたトレースIDを、Tracesの下の `View Trace ID` 検索ボックスに貼り付け、`Go` をクリックします

![Splunk APM, Trace Button](../images/10-Manual-TraceButton.png)

{{< notice info >}}
トレースIDは、伝播したトレースコンテキストの一部でした。
{{< /notice >}}

最も一般的な2つの伝播規格について読むことができます。

1. [W3C](https:///www.w3.org/TR/trace-context/#traceparent-header)
2. [B3](https://github.com/openzipkin/b3-propagation#overall-process)

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
どちらを使用していますか？

* _NodeJS 関数をサポートする Splunk Distribution of OpenTelemetry JS は、[デフォルト](https://docs.splunk.com/observability/en/gdi/get-data-in/application/nodejs/splunk-nodejs-otel-distribution.html#defaults-of-the-splunk-distribution-of-opentelemetry-js)で `W3C` 標準を使用しています_

{{% /notice %}}

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
ボーナス質問: W3CヘッダーとB3ヘッダーを混在させるとどうなりますか？
{{% /notice %}}

![Splunk APM, Trace by ID](../images/11-Manual-TraceByID.png)

`consumer-lambda` スパンをクリックしてください。

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
送信したメッセージの属性を見つけられますか？
{{% /notice %}}

![Splunk APM, Span Tags](../images/12-Manual-SpanTags.png)

{{% /exercise %}}

確認できたので、後片付けをしましょう。

{{% exercise title="クリーンアップ" %}}

## メッセージの送信を停止する

この計装演習の一部としてデプロイしたリソースはクリーンアップする必要があります。同様に、`producer-lambda` エンドポイントに対してトラフィックを生成していたスクリプトも、まだ実行中であれば停止する必要があります。以下の手順に従ってリソースをクリーンアップしてください。

* `send_message.py` スクリプトがまだ実行中の場合は、次のコマンドで停止します。

```bash
fg
```

* これによりバックグラウンドプロセスがフォアグラウンドに移動します。
* 次に `[CONTROL-C]` を押してプロセスを終了できます。

## すべての AWS リソースを破棄する

以下の手順に従ってリソースを破棄してください。

* `manual` ディレクトリに移動します。

```bash
cd ~/workshop/lambda/manual
```

* 以前にデプロイしたLambda関数とその他のAWSリソースを破棄します。

```bash
terraform destroy
```

* `Enter a value:` プロンプトが表示されたら `yes` と応答します
* これにより、リソースが破棄され、クリーンな環境が残ります

{{% /exercise %}}
