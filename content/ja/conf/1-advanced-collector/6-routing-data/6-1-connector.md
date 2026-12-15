---
title: 6.1 Routing Connector の設定
linkTitle: 6.1 ルーティングの設定
weight: 1
---

この演習では、`gateway.yaml` で **Routing Connector** を設定します。Routing Connectorはメトリクス、トレース、ログを任意の属性に基づいてルーティングできますが、ここでは `deployment.environment` 属性に基づくトレースのルーティングだけを扱います（スパン、ログ、メトリクスのどの属性でも使用できます）。

{{% exercise %}}

**新しい `file` エクスポーターを追加する**: `routing` コネクターには、ルーティング先として個別のターゲットが必要です。データが正しく振り分けられるように、`gateway.yaml` の `exporters` セクションに2つの新しいファイルエクスポーター `file/traces/route1-regular` と `file/traces/route2-security` を作成します。

```yaml
  file/traces/route1-regular:                     # Exporter for regular traces
    path: "./gateway-traces-route1-regular.out"   # Path for saving trace data
    append: false                                 # Overwrite the file each time
  file/traces/route2-security:                    # Exporter for security traces
    path: "./gateway-traces-route2-security.out"  # Path for saving trace data
    append: false                                 # Overwrite the file each time 
```

**ルーティングを有効にする**: `routing` コネクターを追加します。OpenTelemetryの設定ファイルでは、`connectors` はレシーバーやプロセッサーと同様に専用のセクションを持っています。

**Gateway terminal** ウィンドウで `gateway.yaml` を編集し、`#connectors:` セクションを見つけてコメントを解除します。次に、`connectors:` セクションの下に以下を追加します。

```yaml
  routing:
    default_pipelines: [traces/route1-regular]  # Default pipeline if no rule matches
    error_mode: ignore                          # Ignore errors in routing
    table:                                      # Define routing rules
      # Routes spans to a target pipeline if the resourceSpan attribute matches the rule
      - statement: route() where attributes["deployment.environment"] == "security-applications"
        pipelines: [traces/route2-security]     # Security target pipeline 
```

{{% /exercise %}}

設定ファイルのデフォルトパイプラインは、キャッチオールとして機能します。ルーティングルールテーブルのどのルールにも一致しないすべてのデータ（この演習ではスパン）のルーティング先になります。このテーブルには、`["deployment.environment"] == "security-applications"` というルールに一致するスパンのターゲットとなるパイプラインが定義されています。

`routing` の設定が完了したら、次はこれらのルーティングルールを適用するための `pipelines` を設定します。
