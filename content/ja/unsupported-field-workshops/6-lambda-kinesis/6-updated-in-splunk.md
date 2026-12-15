---
title: Splunk APM で更新後の Lambda を確認する
linkTitle: 6. Splunk で更新後の Lambda を確認
weight: 6
---

[Splunk Observabilty Cloud](https://app.us1.signalfx.com/#/apm) のAPMに戻ります。

Service Dependency mapに戻ります。

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
違いに気づきましたか？
{{% /notice %}}

![6-updated-1-map](../images/6-updated-1-map.png)

`consumer-lambda` が `producer-lambda` とはっきりつながっていることがわかるはずです。

producerのログからコピーした値を覚えていますか？　EC2ラボホストでもう一度 `sls logs -f consumer` コマンドを実行して、値を取得することもできます。

その値をトレース検索に貼り付けます。

![6-updated-2-trace-search](../images/6-updated-2-trace-search.png)

Goをクリックすると、ログに出力したトレースが見つかるはずです。

![6-updated-3-trace](../images/6-updated-3-trace.png)

`Trace ID` が、伝播したトレースコンテキストを構成する要素の1つであることに注目してください。

一般的な2つの伝播標準について、以下で詳しく読むことができます。

1. W3C: [https://www.w3.org/TR/trace-context/#traceparent-header](https://www.w3.org/TR/trace-context/#traceparent-header)
2. B3: [https://github.com/openzipkin/b3-propagation#overall-process](https://github.com/openzipkin/b3-propagation#overall-process)

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
ここではどちらを使用しているでしょうか？
{{% /notice %}}

関数内で作成しているPropagatorを見れば、答えは明らかなはずです。

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
ボーナス問題: W3CとB3のヘッダーを混在させると、どうなるでしょうか？
{{% /notice %}}

`consumer-lambda` のスパンを展開します。

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
メッセージの属性を見つけられますか？
{{% /notice %}}

![6-updated-4-attributes](../images/6-updated-4-attributes.png)
