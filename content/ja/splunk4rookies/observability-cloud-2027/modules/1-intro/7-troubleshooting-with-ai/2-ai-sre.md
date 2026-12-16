---
title: 2. AI SRE
weight: 2
---

AI Assistantは、皆さんの質問に答えます。

**AI SRE** は、さらに一歩進んでいます。Splunk Observability Cloudの *エージェント型* の機能で、問題が発生するとすぐに動き出し、インシデントのライフサイクル全体にわたって作業します。

| ステージ | 内容 |
| :--- | :--- |
| **計装**      | **コードはオブザーバビリティに対応できていますか？** エキスパートレベルのテレメトリを提供し、コードを生まれながらにオブザーバブルにします。 |
| **検出** | **適切な問題についてアラートを受け取れますか？** アラートストームではなく1つのインシデントにまとめられ、ディテクターを作成する必要もありません。 |
| **トラブルシューティング** | **根本原因は何ですか？** あらゆるアラートについて、証拠に裏付けられた根本原因を提示します。 |
| **修復** | **正しい修正は何ですか？** 人間が介在し、承認した修正をコードとインフラストラクチャに適用します。 |

全体を通じて、**AI Assistant** を使って追加の質問ができます。また、**Splunk MCP Server** を使うと、同じオブザーバビリティデータを独自のAIエージェントやツールで利用できます。

それでは、いくつかをさらに詳しく見ていきましょう。

## AI計装エージェント

このワークショップで調査したことがすべてうまくいったのは、Astronomy Shopがすでに適切に計装されていたからです。実際には、十分なテレメトリがないまま本番環境に到達するコードが多く、AIが生成したコードも例外ではありません。計装エージェントは、リリース前にコードが *生まれながらにオブザーバブル* であるようにします。

計装エージェントは、VS Code、Cursor、Kiro、Windsurf向けの無料のオープンソース拡張機能である **Splunk Observability Studio** を通じて提供されます。AIコーディングエージェント（Claude Code、Codex、Cursor、Kiro、GitHub Copilotなど）に、再現可能なOpenTelemetryワークフローを提供します。

1. **Audit**：`/otel-audit` は、コードを変更せずにサービスのオブザーバビリティのギャップをスキャンし、検出結果を優先度順にまとめたレポートを作成します。どの検出結果を修正するかは自分で選択します。
2. **Instrument**：`/otel-instrument` は、選択した検出結果に対して、自動計装、カスタムスパン、メトリクス、ログなどのOpenTelemetry計装を追加します。
3. **Verify**：`/otel-verify` はサービスを実行し、新しいテレメトリが出力されていると仮定するのではなく、実際に出力されていることを証明します。

![OpenTelemetry audit report for a Go service, listing findings in priority order with a Select option on each](../images/ai-sre-instrumentation-audit.webp)

各実行の最後には、何が変更されたか、それによってオブザーバビリティがどのように向上するか、そしてそれを証明するテレメトリを示すレポートが表示されます。

![OpenTelemetry instrumentation report showing the selected finding, what changed, and verified telemetry proof](../images/ai-sre-instrumentation-verify.webp)

Observability Studioは、エディター内でローカルのテレメトリエクスプローラーも実行します。そのため、何かをデプロイする前に、トレース、メトリクス、ログを調べ、OpenTelemetryのセマンティック規約に照らして検証できます。準備ができたら、追加のスキルを使って、監査結果をSplunk Observability Cloud用のディテクターやダッシュボードに変換できます。

## AIトラブルシューティングエージェント

先ほど調査した支払いの失敗が、午前3時にアラートをトリガーしたと想像してください。AIトラブルシューティングエージェントがあれば、オンコールのエンジニアがアラートを開く頃には、最初の調査はすでに完了しています。アラートは、メールやSlackなどの外部通知から、または **Alerts** ページから開くことができます。

ここでは、次の内容を確認できます。

* **Alert summary**：発生したシグナルと、その背後にあるディテクターとルール。（この例では、このアラートが多数のアラートをまとめたインシデントの一部であることに注目してください。）
* **Root cause**：最も可能性の高い原因と推奨される次のステップをAIが生成した要約
* アラートが発生した時期（1回以上）の詳細を時系列で示すチャート
その下には、**Impact summary**（影響の範囲）、**Troubleshooting tools**（ディテクターやその他の関連コンテンツへのリンク）など、さらに詳しい情報があります。

![Alert Overview tab showing the impact summary and AI-generated root cause for a payment failure](../images/ai-sre-troubleshooting-agent.webp)

ここから、推奨されるアクションに従って問題に対処できます。

## AI修復エージェント

一部の種類のアラートでは、修復エージェントが、人間が実行する具体的な手順を提示し、出力を共有しながら、解決まで導きます。

次は、修復エージェントを使ってイメージプルのバックオフ（image pull backoff）の問題を解決する例です。

![Kubernetes image pull backoff issue that is being remediated](../images/ai-sre-remediation-agent.webp)

## UIを超えて：MCPとエージェント

すべての調査がブラウザから始まるわけではありません。**Splunk MCP Server** は、APMの環境、サービス、トレース、メトリクスなどのObservability Cloudのデータを、MCP対応の任意のAIクライアントに公開します。下の例では、エンジニアが `pizza-time` 環境で何が起きているかを質問しています。アシスタントは、ストアフロントのチェックアウトエラーの原因として、失敗した支払いリクエストの可能性が高いと特定しています。

![An AI client reports payment failures and a storefront checkout alert alongside the APM service map for pizza-time](../images/ai-sre-mcp.webp)
