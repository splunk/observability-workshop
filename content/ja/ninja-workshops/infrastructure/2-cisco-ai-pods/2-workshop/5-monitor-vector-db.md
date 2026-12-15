---
title: ベクトルデータベースのモニタリング
linkTitle: 5. ベクトルデータベースのモニタリング
weight: 5
time: 5 minutes
---

このステップでは、WeaviateベクトルデータベースをモニタリングするためにPrometheusレシーバーを設定します。

## ベクトルデータベースとは？

**ベクトルデータベース** は、テキストや画像などの情報の **意味内容** を捉えた数値的な「ベクトルエンベディング」としてデータを保存し、インデックス化します。従来のデータベースとは異なり、完全一致ではなく概念的に関連するデータポイントを見つける **類似性検索** に優れています。

## ベクトルデータベースはどのように使用されるのか？

ベクトルデータベースは、Large Language Models（LLM）を活用するアプリケーションで広く使用されている **Retrieval Augmented Generation（RAG）** と呼ばれるパターンにおいて重要な役割を果たします。

パターンは以下の通りです

* エンドユーザーがアプリケーションに質問します
* アプリケーションはその質問を受け取り、ベクトルエンベディングを計算します
* アプリケーションは類似性検索を実行し、ベクトルデータベース内の関連ドキュメントを探します
* アプリケーションは元の質問と関連ドキュメントをコンテキストとしてLLMに送信します
* LLMはコンテキストを確認し、アプリケーションにレスポンスを返します

## Prometheus で Weaviate メトリクスを取得する

OpenTelemetry Collectorの設定を変更して、WeaviateのPrometheusメトリクスをスクレイプしましょう。

`otel-collector-values.yaml` ファイルに追加のPrometheus **レシーバー**クリエーターセクションを追加します。`receiver_creator/nvidia` セクションの後、`pipelines` セクションの前に追加してください

``` yaml
      receiver_creator/weaviate:
        # Name of the extensions to watch for endpoints to start and stop.
        watch_observers: [ k8s_observer ]
        receivers:
          prometheus/weaviate:
            config:
              config:
                scrape_configs:
                  - job_name: weaviate-metrics
                    scrape_interval: 60s
                    static_configs:
                      - targets:
                          - '`endpoint`:2112'
            rule: type == "pod" && labels["app"] == "weaviate"
```

Weaviateのメトリクスが `filter/metrics_to_be_included` filterプロセッサーの設定にも追加されていることを確認する必要があります

``` yaml
    processors:
      filter/metrics_to_be_included:
        metrics:
          # Include only metrics used in charts and detectors
          include:
            match_type: strict
            metric_names:
              - DCGM_FI_DEV_FB_FREE
              - ...
              - object_count
              - vector_index_size
              - vector_index_operations
              - vector_index_tombstones
              - vector_index_tombstone_cleanup_threads
              - vector_index_tombstone_cleanup_threads
              - requests_total
              - objects_durations_ms_sum
              - objects_durations_ms_count
              - batch_delete_durations_ms_sum
              - batch_delete_durations_ms_count
```

> 注意: `object_count` から始まる新しいメトリクスのみを追加してください。

また、設定ファイルにResource **プロセッサー**を追加します。`filter/metrics_to_be_included` **プロセッサー**の後、`receivers` セクションの前に以下の設定を追加してください

``` yaml
      resource/weaviate:
        attributes:
          - key: weaviate.instance.id
            from_attribute: service.instance.id
            action: insert
```

この**プロセッサー**は、Weaviateメトリクスの `service.instance.id` プロパティを取得し、`weaviate.instance.id` という新しいプロパティにコピーします。これにより、Splunk Observability Cloudで標準的なOpenTelemetryプロパティとして使用される `service.instance.id` を持つ他のメトリクスと、Weaviateメトリクスをより簡単に区別できるようになります。

Weaviateメトリクス用の新しいメトリクス**パイプライン**も追加する必要があります（Weaviate以外のメトリクスに `weaviate.instance.id` メトリクスが追加されないように、別の**パイプライン**を使用する必要があります）。以下をファイルの末尾に追加してください

``` yaml
        metrics/weaviate:
          exporters:
            - signalfx
          processors:
            - memory_limiter
            - filter/metrics_to_be_included
            - resource/weaviate
            - batch
            - resource_detection
            - resource
          receivers:
            - receiver_creator/weaviate
```

変更した `otel-collector-values.yaml` ファイルの内容を `otel-collector-values-with-weaviate.yaml` ファイルと比較してください。`yaml` ファイルではインデントが重要であり、正確である必要があることを忘れないでください

``` bash
diff otel-collector-values.yaml otel-collector-values-with-weaviate.yaml
```

必要に応じてファイルを更新し、内容が一致することを確認してください。

{{% notice title="まだCollectorを再起動しないでください" style="warning" %}}

OpenShift環境ではCollectorの再起動にノードあたり3分かかるため、すべての設定変更が完了するまで再起動は待ちます。

{{% /notice %}}
