---
title: LLM アプリケーションの計装
linkTitle: 9. LLM アプリケーションの計装
weight: 9
time: 10 minutes
---

## OpenTelemetry によるアプリケーションの計装

### 計装パッケージ

アプリケーションからメトリクス、トレース、およびログを取得するために、OpenTelemetryで計装を行いました。
これには、`requirements.txt` ファイルに以下のパッケージを追加する必要がありました（最終的に `pip install` でインストールされます）

````
splunk-opentelemetry==2.14.0
````

また、このアプリケーションのコンテナイメージをビルドするために使用する `Dockerfile` に、追加のOpenTelemetry計装パッケージをインストールする以下の記述を追加しました

``` dockerfile
# Add additional OpenTelemetry instrumentation packages
RUN opentelemetry-bootstrap --action=install
```

次に、`Dockerfile` の `ENTRYPOINT` を変更し、アプリケーション実行時に `opentelemetry-instrument` を呼び出すようにしました

``` dockerfile
ENTRYPOINT ["opentelemetry-instrument", "flask", "run", "-p", "8080", "--host", "0.0.0.0"]
```

最後に、このLangChainアプリケーションからOpenTelemetryで収集されるトレースとメトリクスを強化するために、LangChain用のOpenTelemetry GenAI計装パッケージを追加しました

````
opentelemetry-instrumentation-genai-langchain==1.3b0
````

### 環境変数

OpenTelemetryでアプリケーションを計装するために、アプリケーションのデプロイに使用するKubernetesマニフェストファイルにいくつかの環境変数も含めました

``` yaml
  env:
    - name: OTEL_SERVICE_NAME
      value: "llm-app"
    - name: OTEL_EXPORTER_OTLP_ENDPOINT
      value: "http://splunk-otel-collector-agent:4317"
    - name: OTEL_EXPORTER_OTLP_PROTOCOL
      value: "grpc"
      # filter out health check requests to the root URL
    - name: OTEL_PYTHON_EXCLUDED_URLS
      value: "^(https?://)?[^/]+(/)?$"
    - name: OTEL_PYTHON_DISABLED_INSTRUMENTATIONS
      value: "httpx,requests"
    - name: OTEL_EXPORTER_OTLP_METRICS_TEMPORALITY_PREFERENCE
      value: "delta"
    - name: SPLUNK_PROFILER_ENABLED
      value: "true"
```

### Splunk Agent Observability へのトレースの送信

このアプリケーションは、Splunk Observability Cloud APMに加えて、`requirements.txt` に追加した `splunk-ao` パッケージを使用して **Splunk Agent Observability** にもトレースを送信します。

````
splunk-ao==0.9.0
````

Splunk Agent Observabilityに接続するために、アプリケーションには以下の環境変数が必要です。

| 変数 | 説明 |
| ---------- | ------------- |
| `SPLUNK_AO_O11Y_TOKEN` | Splunk Observability Cloud のアクセストークン |
| `SPLUNK_AO_REALM` | Splunk Observability Cloud のレルム |
| `SPLUNK_AO_PROJECT` | Splunk Agent Observability のプロジェクト名 |
| `SPLUNK_AO_AGENT_STREAM` | トレースの記録先となるエージェントストリーム |

アクセストークンは機密情報のため、Kubernetesの **Secret** に保存します（ワークショップインスタンスの環境変数 `ACCESS_TOKEN` から作成します）。

``` bash
oc create secret generic splunk-ao-o11y-token \
  --from-literal=SPLUNK_AO_O11Y_TOKEN="$ACCESS_TOKEN"
```

その他の値は機密情報ではないため、**ConfigMap** に保存します（ワークショップインスタンスの環境変数 `REALM` と `INSTANCE` を使用します）。

``` bash
oc create configmap splunk-ao-config \
  --from-literal=SPLUNK_AO_REALM="$REALM" \
  --from-literal=SPLUNK_AO_PROJECT="$SPLUNK_AO_PROJECT" \
  --from-literal=SPLUNK_AO_AGENT_STREAM="$INSTANCE"
```

両方が作成されたことを確認します。

``` bash
oc get secret splunk-ao-o11y-token
oc get configmap splunk-ao-config
```

Kubernetesマニフェストファイルではこれらを参照しているため、値は環境変数としてアプリケーションに渡されます。

``` yaml
  env:
    - name: SPLUNK_AO_O11Y_TOKEN
      valueFrom:
        secretKeyRef:
          name: splunk-ao-o11y-token
          key: SPLUNK_AO_O11Y_TOKEN
  envFrom:
    - configMapRef:
        name: splunk-ao-config
```

OpenShiftはコンテナをホームディレクトリのないランダムな非rootユーザーとして実行するため、マニフェストでは `SPLUNK_AO_HOME_DIR` に書き込み可能な場所も設定しています（SDKはそこに `.splunk` ディレクトリを作成します）。

``` yaml
  env:
    - name: SPLUNK_AO_HOME_DIR
      value: "/tmp/.splunk"
```

### Splunk Agent Observability のスパンプロセッサーの追加

トレースをSplunk Agent Observabilityにエクスポートするために、アプリケーションに `SplunkAOSpanProcessor` を追加します。
これは、先ほど定義した環境変数からOTLPヘッダーとトレースのエンドポイントを自動的に構築し、スパンをエクスポートするbatchスパンプロセッサーを登録します。

``` python
from opentelemetry import trace
from splunk_ao import otel

splunk_ao_span_processor = otel.SplunkAOSpanProcessor()
trace.get_tracer_provider().add_span_processor(splunk_ao_span_processor)
```

> [!NOTE]
> 新しい `TracerProvider` を作成するのではなく、`opentelemetry-instrument` がすでに作成したものにスパンプロセッサーを追加します。
> これにより、LangChain 計装のスパンが Splunk Observability Cloud APM と Splunk Agent Observability の両方に送信されます。
