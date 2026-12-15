---
title: コレクターの再設定
linkTitle: 2.3 コレクターの再設定
weight: 3
time: 10 minutes
---

## コレクターの再設定

コレクターを再設定するには、次の変更を行います。

* `agent_config.yaml` で
  * **signalfx** エクスポーターをゲートウェイを使うように調整します
  * **otlp** エクスポーターはすでにあるので、そのままにします
  * パイプラインを **otlp** を使うように変更します
* `splunk-otel-collector.conf` で
  * `SPLUNK_GATEWAY_URL` をインストラクターから提供されたURLに設定します

詳細は、こちらの[ドキュメントページ](https://docs.splunk.com/observability/en/gdi/opentelemetry/deployment-modes.html#agent-configuration)を参照してください。

エクスポーターは次のようになります。

``` yaml
exporters:
  # Metrics + Events
  signalfx:
    access_token: "${SPLUNK_ACCESS_TOKEN}"
    #api_url: "${SPLUNK_API_URL}"
    #ingest_url: "${SPLUNK_INGEST_URL}"
    # Use instead when sending to gateway
    api_url: "http://${SPLUNK_GATEWAY_URL}:6060"
    ingest_url: "http://${SPLUNK_GATEWAY_URL}:9943"
    sync_host_metadata: true
    correlation:
  # Send to gateway
  otlp:
    endpoint: "${SPLUNK_GATEWAY_URL}:4317"
    tls:
      insecure: true
```

その他のエクスポーターはそのままで構いませんが、パイプラインを見るとわかるように、使用されなくなります。

パイプラインの変更点は次のとおりです（コメントアウトした項目とコメントを外した項目を確認できます）。

``` yaml
service:
  pipelines:
    traces:
      receivers: [jaeger, otlp, smartagent/signalfx-forwarder, zipkin]
      processors:
      - memory_limiter
      - batch
      - resourcedetection
      #- resource/add_environment
      #exporters: [sapm, signalfx]
      # Use instead when sending to gateway
      exporters: [otlp, signalfx]
    metrics:
      receivers: [hostmetrics, otlp, signalfx, smartagent/signalfx-forwarder]
      processors: [memory_limiter, batch, resourcedetection]
      #exporters: [signalfx]
      # Use instead when sending to gateway
      exporters: [otlp]
    metrics/internal:
      receivers: [prometheus/internal]
      processors: [memory_limiter, batch, resourcedetection]
      # When sending to gateway, at least one metrics pipeline needs
      # to use signalfx exporter so host metadata gets emitted
      exporters: [signalfx]
    logs/signalfx:
      receivers: [signalfx, smartagent/processlist]
      processors: [memory_limiter, batch, resourcedetection]
      exporters: [signalfx]
    logs:
      receivers: [fluentforward, otlp]
      processors:
      - memory_limiter
      - batch
      - resourcedetection
      #- resource/add_environment
      #exporters: [splunk_hec, splunk_hec/profiling]
      # Use instead when sending to gateway
      exporters: [otlp]
```

最後に、`splunk-otel-collector.conf` に `SPLUNK_GATEWAY_URL` を次のように追加します。

``` conf
SPLUNK_GATEWAY_URL=gateway.splunko11y.com
```

次に、コレクターを再起動します。

``` bash
sudo systemctl restart splunk-otel-collector.service
```

ステータスを確認します。

``` bash
sudo systemctl status splunk-otel-collector.service
```

最後に、メトリクスに新しいディメンションが追加されていることを確認します。
![New Dimension](../images/gateway_dimension.png)
