---
title: 6. データのルーティング
linkTitle: 6. データのルーティング
time: 10 minutes
weight: 8
---

OpenTelemetryの [**Routing Connector**](https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/connector/routingconnector) は、特定の条件に基づいてデータ（`traces`、`metrics`、または `logs`）を異なるパイプラインや宛先に振り分けることができる強力な機能です。これは、テレメトリデータのサブセットに対して異なる処理やエクスポートのロジックを適用したい場合に特に便利です。

例えば、*本番環境* のデータをあるエクスポーターに送信し、*テスト* や *開発環境* のデータを別のエクスポーターに送信したい場合があります。同様に、サービス名、環境、スパン名などの属性に基づいて特定のスパンをルーティングし、カスタムの処理やストレージロジックを適用することもできます。

{{% exercise %}}

> [!IMPORTANT]
> ***すべての*ターミナルウィンドウで `6-routing-data` ディレクトリに移動し、`clear` コマンドを実行してください。**

`5-transform-data` ディレクトリから `*.yaml` を `6-routing-data` にコピーしてください。更新後のディレクトリ構造は以下のようになります。

```text { title="Updated Directory Structure" }
.
├── agent.yaml
└── gateway.yaml
```

{{% /exercise %}}

次に、routing connectorと各パイプラインを設定します。
