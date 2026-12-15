---
title: 3. スパンのドロップ
linkTitle: 3. スパンのドロップ
time: 5 minutes
weight: 5
---

このセクションでは、[**Filter Processor**](https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/main/processor/filterprocessor/README.md) を使用して、特定の条件に基づいてスパンを選択的にドロップする方法を説明します。

具体的には、スパン名に基づいてトレースをドロップします。これは、ヘルスチェックや内部通信のトレースなど、不要なスパンを除外するためによく使われる方法です。ここでは、`"/_healthz"` を含むスパンを除外します。このスパンは通常ヘルスチェックのリクエストに関連するもので、たいていかなり「**ノイズが多い**」ものです。

{{% exercise %}}

> [!IMPORTANT]
> ***すべての*ターミナルウィンドウで `3-dropping-spans` ディレクトリに移動し、`clear` コマンドを実行してください。**

`2-building-resilience` ディレクトリから `*.yaml` を `3-dropping-spans` にコピーしてください。更新後のディレクトリ構造は以下のようになります。

```text { title="Updated Directory Structure" }
.
├── agent.yaml
└── gateway.yaml
```

{{% /exercise %}}

次に、**filter processor** とそれぞれのパイプラインを設定します。
