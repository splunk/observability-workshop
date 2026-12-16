---
title: ほかに何ができるのか？
linkTitle: 8. ほかに何ができるのか？
weight: 8
type: chapter
time: 5 minutes
description: Agent ObservabilityからDatabase Monitoring、Application Securityまで、このワークショップで扱わなかったSplunk Observability Cloudの機能を簡単に紹介します。
---

1時間で、**RUM**、**APM**、**Logs**、**Synthetics**、**AI** を使って、1つの問題をブラウザからログファイルの1行までたどりました。これは、Splunk Observability Cloudでできることのほんの一部です。ここでは、そのほかの機能を簡単に紹介します。ハンズオンワークショップがあるものはリンクを掲載しているので、引き続き学習できます。

## Agent Observability

**AIエージェント** を組み込んだアプリケーションが増えています。AIエージェントはLLMを呼び出し、ツールを使用し、自ら判断を下します。こうしたエージェントは、誤った回答、トークンコストの暴走、遅いツール呼び出し、プロンプトインジェクションなど、新しい形で失敗します。**Splunk Agent Observability** は、エージェント型アプリケーションや生成AIアプリケーションの内部を可視化します。

* すべてのエージェントセッション、LLM呼び出し、ツール呼び出しをトレースします。
* レイテンシー、エラー、**トークンの使用量とコスト** を追跡します。
* ハルシネーション、関連性、有害性などの観点から、応答の **品質** を評価します。
* プロンプトインジェクションや機密データの漏えいなど、**セキュリティとプライバシーのリスク** を明らかにします。

**AI Infrastructure Monitoring** は、AIアプリケーションが依存するLLMサービス、モデルサービングプラットフォーム、ベクトルデータベース、GPUを監視することで、これを補完します。

➡️ 試してみる：[Observability CloudでのSplunk Agent Observability](/ninja-workshops/ai/5-splunk-agent-observability-o11y-cloud/)

## Database Monitoring

APMで遅いデータベース呼び出しが見つかったとき、**Database Monitoring** はその *理由* を示します。アプリケーションのトレースを、そのトレースが実行するクエリに結び付けるため、次のことができます。

* データベースプラットフォーム全体で、最もコストが高く最も遅いクエリを見つけます。
* **実行計画** を調べ、クエリが実際にどのように実行されるかを理解します。
* データベースの負荷を、その原因となっているサービスやエンドポイントと関連付けます。
* **AI Assistant** を使って、クエリを要約し、最適化を推奨します。

## Application Security（Secure Application）

APMを支えているのと同じ計装で、アプリケーションを保護することもできます。**Splunk Secure Application** は、サービスが実際に読み込んで実行しているライブラリの **ランタイムの脆弱性** を検出します。また、それらに対する **攻撃** も、発生した時点で検出します。次のことができます。

* CVEスコアだけでなく、実際のランタイムでの露出度に基づいて脆弱性に優先順位を付けます。
* どのサービスと環境が影響を受けているかを確認します。
* 検出された攻撃を、関連するトレースとあわせて調査します。
* 脆弱なライブラリをアップグレードする際のリスクの評価を、AI Assistantに依頼します。

➡️ 試してみる：[Application Security](/splunk4rookies/observability-cloud-2027/modules/8-secure-application/)

## Digital Experience AnalyticsとBusiness Journeys

**RUM** は、アプリケーションがどのように動作しているかを示します。**Digital Experience Analytics（DXA）** は、ユーザーがどこで不満を感じているか、どの機能を利用しているか、コンバージョンファネルのどこで離脱しているかなど、ユーザーがどのように *行動* しているかを示します。コードを変更する必要はありません。**Business Journeys** は、技術的なテレメトリを、閲覧 → カート → チェックアウトのような複数ステップのビジネスプロセスに結び付けるため、技術的な問題がビジネスに与える影響を測定できます。

➡️ 試してみる：[Digital Experience Analytics](/splunk4rookies/observability-cloud-2027/modules/9-dxa/)

## インフラストラクチャとKubernetesの監視

Astronomy ShopはKubernetes上で稼働しており、すべてのホスト、ノード、Pod、コンテナがメトリクスを送信しています。**Infrastructure Monitoring** は、クラウドサービス、Kubernetes、ホスト、数百のインテグレーションに対応するリアルタイムのナビゲーターとダッシュボードを提供します。また、プロアクティブなKubernetesのトラブルシューティング機能や、設定不要で一般的な問題をアラートする **AutoDetect** ディテクターも含まれています。

## メトリクス、ディテクター、SLO

Splunk Observability Cloudは、リアルタイムのストリーミングメトリクスエンジンの上に構築されています。**Metric Explorer** と **SignalFlow** を使うと、あらゆるメトリクスを分析できます。**Detectors** は、静的なしきい値、急激な変化、過去の傾向からの異常に基づいてアラートを発します。**Service Level Objectives（SLO）** は、ユーザーにとって重要な目標に対する信頼性を追跡します。

➡️ 試してみる：[SLOの前にカバレッジを検証する](/splunk4rookies/observability-cloud-2027/modules/10-metric-explorer/)

## ネットワークの可視性

**ThousandEyes** との統合により、Syntheticテストに、ユーザーのロケーションからアプリケーションまでのネットワーク経路を含めることができます。**Cisco Cloud Control** と組み合わせると、前のセクションで見たように、問題がネットワークにあるのかアプリケーションにあるのかを判断できます。

## インシデント対応

ディテクターの通知、**Incidents**、インシデント通知ルールによって、**Splunk On-Call**、Slack、Microsoft Teams、ServiceNow、Webhookなどを通じて、適切な担当者にアラートが届けられます。さらに **AI SRE** によって、対応者は根本原因の調査をいち早く始められます。

## OpenTelemetryとObservability Studioによる計装

このワークショップのすべては、メトリクス、トレース、ログのオープンスタンダードである **OpenTelemetry** の上に構築されています。**Splunk Distribution of the OpenTelemetry Collector** とゼロコード計装により、すばやくデータを送信し始められます。**Splunk Observability Studio** は、AIの助けを借りて、計装、検証、ダッシュボード、ディテクターをIDEにもたらします。

## その他

* **Profiling**：CPUとメモリを消費しているコードの行を正確に特定します。
* **Usage Analytics**：メトリクスのカーディナリティとコストを把握して最適化します。
* すべてのチームのための **Dashboards**。一般的なテクノロジー向けの組み込みダッシュボードも含まれます。
* **Splunk Platform integration**：Log Observer Connect、Related Content、Splunk Cloud PlatformおよびSplunk Enterpriseとの統合ID。
* **Splunk MCP Server**：オブザーバビリティデータを独自のAIエージェントやツールで利用できます。

{{% notice title="引き続き探索しましょう" style="info" icon="compass" %}}
[Splunk4Rookies Observability Cloudのモジュール](/splunk4rookies/observability-cloud-2027/modules/)の一覧から、次のワークショップを選んでください。また、[Splunk Observability Cloudのドキュメント](https://help.splunk.com/en/splunk-observability-cloud/get-started/splunk-observability-cloud-overview/splunk-observability-cloud-overview)で詳細を確認することもできます。
{{% /notice %}}
