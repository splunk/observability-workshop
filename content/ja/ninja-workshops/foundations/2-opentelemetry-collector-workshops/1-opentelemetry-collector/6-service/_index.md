---
title: OpenTelemetry Collector Service
linkTitle: 6. Service
weight: 6
---

**Service** セクションは、receivers、processors、exporters、extensionsセクションで定義された設定に基づいて、Collectorでどのコンポーネントを有効にするかを設定するために使用します。

{{% notice style="info" %}}
コンポーネントが設定されていても、**Service** セクション内で定義されていない場合、そのコンポーネントは**有効になりません**。
{{% /notice %}}

serviceセクションは3つのサブセクションで構成されています

- extensions
- pipelines
- telemetry

デフォルト設定では、extensionセクションは `health_check`、`pprof`、`zpages` を有効にするよう設定されています。これらは先ほどExtensionsモジュールで設定しました。

``` yaml
service:
  extensions: [health_check, pprof, zpages]
```

それでは、Metric Pipelineを設定しましょう！
