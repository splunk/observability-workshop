---
title: OpenTelemetryで.NETアプリケーションを計装する
linkTitle: 4. OpenTelemetryで.NETアプリケーションを計装する
weight: 4
time: 20 minutes
---

## Splunk Distribution of OpenTelemetry のダウンロード

このワークショップでは、NuGetパッケージを使用せず、Splunk Distribution of OpenTelemetryを
手動でインストールします。

最新の `splunk-otel-dotnet-install.sh` ファイルをダウンロードすることから始めます。
これを使用して.NETアプリケーションを計装します

``` bash
cd ~/workshop/docker-k8s-otel/helloworld

curl -sSfL https://github.com/signalfx/splunk-otel-dotnet/releases/latest/download/splunk-otel-dotnet-install.sh -O
```

インストールプロセスの詳細については、[Splunk Distribution of OpenTelemetry .NET の手動インストール](https://docs.splunk.com/observability/en/gdi/get-data-in/application/otel-dotnet/instrumentation/instrument-dotnet-application.html#install-the-splunk-distribution-of-opentelemetry-net-manually)
を参照してください。

## ディストリビューションのインストール

ターミナルで、以下のようにディストリビューションをインストールします

{{< tabs >}}
{{% tab title="Script" %}}

``` bash
SKIP_RELEASE_VERIFICATION=true sh ./splunk-otel-dotnet-install.sh
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` bash
Warning: GitHub release and artifact attestation verification is skipped. The ZIP archive will not be verified.
Downloading v1.16.0 for linux-glibc (/tmp/splunk-otel-dotnet.XXXX/splunk-opentelemetry-dotnet-linux-glibc-x64.zip)...
```

{{% /tab %}}
{{< /tabs >}}

> 注意: 現在のバージョンの `splunk-otel-dotnet-install.sh` は、ダウンロードしたアーカイブを GitHub CLI で検証します。この検証は GitHub API を呼び出すため、`gh auth login` または `GH_TOKEN` が必要です。このラボでは GitHub アカウントを使用しないため、リリース検証をスキップします。

## 計装の有効化

次に、OpenTelemetry計装を有効化できます

``` bash
. $HOME/.splunk-otel-dotnet/instrument.sh
```

## デプロイメント環境の設定

デプロイメント環境を設定して、データがSplunk Observability Cloud内の独自の
環境に流れるようにしましょう

``` bash
export OTEL_RESOURCE_ATTRIBUTES=deployment.environment=otel-$INSTANCE
```

## 計装を使用したアプリケーションの実行

以下のようにアプリケーションを実行できます

```
dotnet run
```

## チャレンジ

Linuxインスタンスから.NETアプリケーションによってエクスポートされているトレースをどのように確認できるでしょうか？

{{< details summary="答えを見るにはここをクリック" >}}
これを行う方法は2つあります

1. `dotnet run` コマンドの開始時に `OTEL_TRACES_EXPORTER=otlp,console` を追加することで、トレースがOTLP経由でコレクターに書き込まれるとともに、コンソールにも書き込まれるようになります。

``` bash
OTEL_TRACES_EXPORTER=otlp,console dotnet run 
```

1. あるいは、トレースパイプラインにデバッグエクスポーターを追加することで、トレースがコレクターログに書き込まれるようになります。

``` yaml
  pipelines:
    traces:
      receivers: [jaeger, otlp, zipkin]
      processors:
      - memory_limiter
      - batch
      - resource_detection
      #- resource/add_environment
      exporters: [otlp_http, debug]
```

{{< /details >}}

## アプリケーションへのアクセス

アプリケーションが実行中になったら、2つ目のSSHターミナルを使用してcurlでアクセスします

``` bash
curl http://localhost:8080/hello
```

以前と同様に、`Hello, World!` が返されるはずです。

トレースログを有効にした場合は、以下のようなトレースがコンソールまたはコレクターログに書き込まれているのを確認できるはずです

````
info: Program[0]
      /hello endpoint invoked anonymously
Activity.TraceId:            c7bbf57314e4856447508cd8addd49b0
Activity.SpanId:             1c92ac653c3ece27
Activity.TraceFlags:         Recorded
Activity.ActivitySourceName: Microsoft.AspNetCore
Activity.DisplayName:        GET /hello/{name?}
Activity.Kind:               Server
Activity.StartTime:          2024-12-20T00:45:25.6551267Z
Activity.Duration:           00:00:00.0006464
Activity.Tags:
    server.address: localhost
    server.port: 8080
    http.request.method: GET
    url.scheme: http
    url.path: /hello
    network.protocol.version: 1.1
    user_agent.original: curl/7.81.0
    http.route: /hello/{name?}
    http.response.status_code: 200
Resource associated with Activity:
    splunk.distro.version: 1.8.0
    telemetry.distro.name: splunk-otel-dotnet
    telemetry.distro.version: 1.8.0
    service.name: helloworld
    os.type: linux
    os.description: Ubuntu 22.04.5 LTS
    os.build_id: 6.8.0-1021-aws
    os.name: Ubuntu
    os.version: 22.04
    host.name: derek-1
    host.id: 20cf15fcc7054b468647b73b8f87c556
    process.owner: splunk
    process.pid: 16997
    process.runtime.description: .NET 8.0.11
    process.runtime.name: .NET
    process.runtime.version: 8.0.11
    container.id: 2
    telemetry.sdk.name: opentelemetry
    telemetry.sdk.language: dotnet
    telemetry.sdk.version: 1.9.0
    deployment.environment: otel-derek-1
````

## Splunk Observability Cloud でのアプリケーションの確認

セットアップが完了したので、トレースが**Splunk Observability Cloud**に送信されていることを確認しましょう。アプリケーションが初回デプロイされた場合、データが表示されるまでに数分かかる場合があることに注意してください。

**APM** -> **Overview** に移動し、**Environment** ドロップダウンを使用してご自身の環境（つまり `otel-instancename`）を選択します。

すべてが正しくデプロイされている場合、サービスのリストに `helloworld` が表示されるはずです

![APM Overview](../images/apm_overview.png)

右側の**Service Map**をクリックしてサービスマップを表示します。

![Service Map](../images/service_map.png)

次に、右側の**Traces**をクリックして、このアプリケーションでキャプチャされたトレースを確認します。

![Traces](../images/traces.png)

個別のトレースは以下のように表示されるはずです

![Traces](../images/trace.png)

> 次のステップに進む前に、Ctrl + C を押して Helloworld アプリを終了してください。
