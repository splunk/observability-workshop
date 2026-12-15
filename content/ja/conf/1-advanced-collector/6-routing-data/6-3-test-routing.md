---
title: 6.3 Routing Connector のテスト
linkTitle: 6.3 Routing Connector のテスト
weight: 3
---

{{% exercise %}}

このセクションでは、**Gateway** に設定した `routing` ルールをテストします。期待される結果は、`loadgen` が生成した `span` のうち `["deployment.environment"] == "security-applications"` ルールに一致するものが、`gateway-traces-route2-security.out` ファイルに送られることです。

**Gateway を起動する**: **Gateway terminal** ウィンドウで **Gateway** を起動します。

```bash
../otelcol --config gateway.yaml
```

**Agent を起動する**: **Agent terminal** ウィンドウで **Agent** を起動します。

```bash
../otelcol --config agent.yaml
```

**通常のスパンを送信する**: **Loadgen terminal** ウィンドウで、`loadgen` を使用して通常のスパンを送信します。

```bash
../loadgen -count 1
```

**Agent** と **Gateway** の両方にデバッグ情報が表示されます。Gatewayは新しい `gateway-traces-route1-regular.out` ファイルも生成します。このファイルが通常のスパンの送信先になったためです。

{{% notice title="ヒント" style="primary" icon="lightbulb" %}}
`gateway-traces-route1-regular.out` を確認すると、`loadgen` が送信した `span` が含まれています。また、空の `gateway-traces-route2-security..out` ファイルも作成されています。ルーティング設定では、一致するスパンがまだ処理されていなくても、出力ファイルがすぐに作成されるためです。
{{% /notice %}}

**セキュリティスパンを送信する**: **Loadgen terminal** ウィンドウで、`security` フラグを使用してセキュリティスパンを送信します。

```bash
../loadgen -security -count 1
```

再び **Agent** と **Gateway** の両方に、送信したスパンを含むデバッグ情報が表示されます。今回は、**Gateway** が `gateway-traces-route2-security.out` ファイルに1行書き込みます。このファイルは、`deployment.environment` リソース属性が `"security-applications"` に一致するスパンの出力先です。

{{% tabs %}}
{{% tab title="リソース属性の一致を検証" %}}

```bash
jq -c '.resourceSpans[] as $resource | $resource.scopeSpans[].spans[] | {spanId: .spanId, deploymentEnvironment: ($resource.resource.attributes[] | select(.key == "deployment.environment") | .value.stringValue)}' gateway-traces-route2-security.out
```

{{% /tabs %}}
{{% tab title="出力" %}}

```json
{"spanId":"cb799e92e26d5782","deploymentEnvironment":"security-applications"}
```

{{% /tab %}}
{{% /tabs %}}

このシナリオは何度でも繰り返すことができ、各トレースは対応する出力ファイルに書き込まれます。

{{% /exercise %}}

> [!IMPORTANT]
> それぞれのターミナルで `Ctrl-C` を押して、**Agent** と **Gateway** のプロセスを停止してください。

## まとめ

このセクションでは、異なるスパンを送信してその送信先を確認することで、Gatewayのrouting connectorをテストしました。

- **通常のスパン**は `gateway-traces-route1-regular.out` に正しくルーティングされました。一致する `deployment.environment` 属性を持たないスパンが、デフォルトパイプラインに流れることを確認できました。

- **セキュリティ関連のスパン**は `gateway-traces-route2-security.out` にルーティングされました。`"deployment.environment": "security-applications"` に基づくルーティングルールが期待どおりに機能することを確認できました。

出力ファイルを調べることで、OpenTelemetry Collectorが*スパン属性を正しく評価し、適切な宛先にルーティングしている*ことを確認しました。これにより、ルーティングルールを使ってテレメトリデータをユースケースごとに効果的に分離し、振り分けられることが検証できました。

このアプローチを発展させ、追加のルーティングルールを定義して、さまざまな属性に基づいてスパン、メトリクス、ログをさらに分類することもできます。
