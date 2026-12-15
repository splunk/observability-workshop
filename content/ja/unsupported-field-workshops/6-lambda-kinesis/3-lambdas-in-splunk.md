---
title: Splunk APM での Lambda
linkTitle: 3. Splunk での Lambda
weight: 3
---

## Splunk APM での Lambda

それでは、LambdaのトラフィックがSplunk APMでどのように取り込まれているかを確認しましょう。

## Splunk Observability Cloud に移動する

メインメニューからAPMを選択し、自分のAPM Environmentを選択します。APM Environmentは `$INSTANCE-apm-lambda` の形式になっているはずです。hostnameの値は、ラボホストの4文字の名前です（コマンドプロンプトを見るか、`echo $INSTANCE` を実行して確認できます）。

{{% notice style="note" %}} トレースがSplunk APMに表示されるまで数分かかる場合があります。Environmentの一覧に自分の環境名が表示されるまで、ブラウザを更新してみてください。 {{% /notice %}}

![3-splunk-1-filter](../images/3-splunk-1-filter.png)

`Explore` でService Mapを開き、Lambda関数間の依存関係を確認します。

![3-splunk-2-explore](../images/3-splunk-2-explore.png)

`producer-lambda` と、それが `Kinesis` サービスに対して行っている呼び出しが表示されるはずです。

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
`consumer-lambda` はどうなっているでしょうか？
{{% /notice %}}

![3-splunk-3-map-producer](../images/3-splunk-3-map-producer.png)

`Traces` をクリックし、producer関数の呼び出しを含むトレースと、consumer関数の呼び出しを含むトレースをいくつか調べます。

![3-splunk-4-trace-producer.png](../images/3-splunk-4-trace-producer.png)

`producer-lambda` がKinesisストリームにRecordを格納していることがわかります。しかし、`consumer-function` のアクションはつながっていません！

これは、トレースコンテキストが伝播されていないためです。

このラボの時点では、Kinesisサービスはこれを標準で自動的にはサポートしていません。分散トレースはKinesisの推測されたサービスで止まっており、それより先の伝播を確認できません。

少なくとも、今はまだ...

この問題への対処方法を、ラボの次のセクションで見ていきましょう。
