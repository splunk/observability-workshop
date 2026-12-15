---
title: 5.2 環境のセットアップ
linkTitle: 5.2 環境のセットアップ
weight: 2
---

{{% exercise %}}

**Gateway を起動する**: **Gateway terminal** で次のコマンドを実行します。

```bash { title="Start the Gateway" }
../otelcol --config=gateway.yaml
```

**Agent を起動する**: **Agent terminal** で次のコマンドを実行します。

```bash { title="Start the Agent" }
../otelcol --config=agent.yaml
```

**Load Generator を起動する**: **Loadgen terminal** ウィンドウで次のコマンドを実行し、**JSON を有効にして** Load Generatorを起動します。

```bash { title="Log Generator" }
../loadgen -logs -json -count 5
```

`loadgen` は、JSON形式のログを5行 `./quotes.log` に書き込みます。

{{% /exercise %}}
