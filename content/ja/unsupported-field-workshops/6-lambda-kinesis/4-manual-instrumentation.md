---
title: 手動計装
linkTitle: 4. 手動計装
weight: 4
---

## 手動計装

手動計装したコードが含まれるmanualディレクトリに移動します。

{{< tabs >}} {{% tab title="Command" %}}

``` bash
cd ~/o11y-lambda-lab/manual
```

{{% /tab %}} {{< /tabs >}}

このディレクトリ内のファイルの内容を確認します。serverless.ymlテンプレートを見てみましょう。

{{< tabs >}} {{% tab title="Command" %}}

``` bash
cat serverless.yml
```

{{% /tab %}} {{< /tabs >}}

{{% notice title="ワークショップの質問" style="tip" icon="question" %}}
autoディレクトリにある同じファイルとの違いはありますか？
{{% /notice %}}

diffコマンドで比較してみましょう。

{{< tabs >}} {{% tab title="Diff Command" %}}

``` bash
diff ~/o11y-lambda-lab/auto/serverless.yml ~/o11y-lambda-lab/manual/serverless.yml 
```

{{% /tab %}} {{% tab title="Expected Output" %}}

``` text
19c19
< #======================================    
---
> #======================================   
```

{{% /tab %}} {{< /tabs >}}

違いはありません！（少なくとも、違いはないはずです。違いがある場合は、ラボのファシリテーターに支援を依頼してください）

次に、diffコマンドを使用して、handler.jsをautoディレクトリにある同じファイルと比較します。

{{< tabs >}} {{% tab title="Diff Command" %}}

``` bash
diff ~/o11y-lambda-lab/auto/handler.js ~/o11y-lambda-lab/manual/handler.js 
```

{{% /tab %}} {{< /tabs >}}

多くの違いがあることがわかります！

`cat handler.js` コマンドでファイル全体を表示し、内容を確認してもよいでしょう。

必要な手動計装の処理を行うために、いくつかのOpenTelemetryライブラリを関数に直接インポートしていることに注目してください。

``` js
const otelapi  = require('@opentelemetry/api');
const otelcore = require('@opentelemetry/core');
```

関数内のトレーシングロジックを操作するために、[https://www.npmjs.com/package/@opentelemetry/api](https://www.npmjs.com/package/@opentelemetry/api) を使用しています。また、コンテキストを手動で伝播するためのPropagatorオブジェクトにアクセスするために、[https://www.npmjs.com/package/@opentelemetry/core](https://www.npmjs.com/package/@opentelemetry/core) を使用しています。

## Producer 関数でのトレースコンテキストの注入

以下のコードは、Producer関数内で次の手順を実行します。

1. 現在のアクティブスパンを取得します。
2. Propagatorを作成します。
3. コンテキストのキャリアオブジェクトを初期化します。
4. アクティブスパンのコンテキストをキャリアオブジェクトに注入します。
5. Kinesisストリームに格納しようとしているレコードを変更し、アクティブスパンのコンテキストをconsumerに運ぶキャリアを含めます。

```  js
const activeSpan = otelapi.trace.getSpan(otelapi.context.active());
const propagator = new otelcore.W3CTraceContextPropagator();
let carrier = {};
propagator.inject(otelapi.trace.setSpanContext(otelapi.ROOT_CONTEXT, activeSpan.spanContext()),
    carrier,
    otelapi.defaultTextMapSetter
  );
const data = "{\"tracecontext\": " + JSON.stringify(carrier) + ", \"record\":" + event.body + "}";
console.log(`Record with Trace Context added: 
  ${data}`);
```

## Consumer 関数でのトレースコンテキストの抽出

以下のコードは、Consumer関数内で次の手順を実行します。

1. Producerから取得したコンテキストをキャリアオブジェクトに抽出します。
2. Propagatorを作成します。
3. キャリアオブジェクトからコンテキストを抽出し、Customer関数の親スパンコンテキストにします。
4. 親スパンコンテキストを使って新しいスパンを開始します。
5. ボーナス：メッセージの値を使ったカスタム属性を含め、スパンに属性を追加します！
6. 完了したら、スパンを終了します。

``` js
const carrier = JSON.parse( message ).tracecontext;
const propagator = new otelcore.W3CTraceContextPropagator();
const parentContext = propagator.extract(otelapi.ROOT_CONTEXT, carrier, otelapi.defaultTextMapGetter);
const tracer = otelapi.trace.getTracer(process.env.OTEL_SERVICE_NAME);
const span = tracer.startSpan("Kinesis.getRecord", undefined, parentContext);
                         
span.setAttribute("span.kind", "server");
const body = JSON.parse( message ).record;
if (body.name) {
    span.setAttribute("custom.tag.name", body.name);
}
 if (body.superpower) {
    span.setAttribute("custom.tag.superpower", body.superpower);
}
  --- function does some work
 span.end();
```

それでは、これによってどのような違いが生まれるかを見てみましょう。
