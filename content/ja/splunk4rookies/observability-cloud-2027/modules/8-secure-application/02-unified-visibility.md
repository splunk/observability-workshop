---
title: 2. 統合的な可視性
weight: 2
---

## 統合的な可視性が重要な理由

信頼性とセキュリティが別々のツールにあると、優先順位付けの議論が停滞します。SREは *何が壊れたのか？* と問い、AppSecは *何が悪用可能か？* と問いますが、どちらのビューにも、健全でない状態と高リスクな状態を同時に抱えたサービスは表示されません。

Splunk Secure Applicationは、**APM Overview**、**Service Map**、**サービスごとの Application Security** ワークスペースで、ゴールデンシグナルと並べて脆弱性と攻撃のサマリーを表示します。

エンジニアリング、アプリケーションセキュリティ、SecOpsは、エージェントやワークフローを重複させることなく、1つのセキュリティリスクプロファイルのビューを共有できます。

{{% notice title="エントリーポイント" style="info" %}}
ここからは、Splunk Observability Cloudでアプリケーションセキュリティの指標にアクセスするさまざまな方法を見ていきます。
{{% /notice %}}

### 組織レベルのセキュリティ態勢

ほとんどのアプリケーションオーナーは、脆弱性コンソールから1日を始めるわけではありません。サービスの健全性の詳細が強調表示されるAPMから始めます。

ここでは、この画面から離れることなく、セキュリティリスクを理解し、何から修正すべきかを判断できることを示します。

{{% exercise title="APM Overviewでセキュリティ態勢を確認する" %}}

1. **APM → Overview** に移動します。
2. **environment** フィルターを 'astronomy-shop-*' に設定します。
3. **Services** タブまで下に移動します。

ここで各サービスの行を確認していきます。標準的なヘルスメトリクスに加えて、計装済みサービスのランタイム脆弱性と脅威プロファイルのサマリーが表示され、CriticalとHighのCVEの件数や、悪用された脆弱性の数がわかります。

![APM Overview Services tab showing runtime vulnerability and threat profile summaries alongside service health metrics](../images/02-overview.webp)
{{% /exercise %}}

### Service Map のランタイムセキュリティウィジェット

多くのアプリケーションユーザーが使うもう1つのビューが、連携しているすべてのサービスの配置を示すService Mapです。このビューでは、上位の脆弱性（CVEタイトル、ID、CVSSスコア、ライブラリ）と攻撃アクティビティ（タイプと結果）の要約も、サービスを中心に相関付けた1つのビューで確認できます。

{{% exercise title="Service Mapのランタイムセキュリティウィジェットを確認する" %}}

1. **APM → Service Map** に移動します。
2. **Services** フィルターを開き、**'ad'** を選択します。
3. Service Mapで **`ad`** ノードをクリックします。
4. **Runtime Vulnerabilities** と **Attacks** のウィジェット（画面右側）までスクロールします。

![APM Service Map with the ad service selected, showing Runtime Vulnerabilities and Attacks widgets on the right](../images/02-servicemap.webp)
{{% /exercise %}}

{{% notice title="注意" style="info" %}}
Service Mapのビューでは、関連するすべての依存関係、アプリケーションのトラフィック、パフォーマンスのパターンと並べて問題が示されるため、影響範囲の観点で考えられます。
{{% /notice %}}

### 学んだこと

- エンタープライズレベルで、サービスの健全性を脆弱性・脅威プロファイルと相関付ける方法。
- サービスごとのApplication Securityによって、トリアージをAPMワークスペース内で完結させる方法。
- Service Mapのウィジェットが、トポロジーのコンテキストでセキュリティの問題をどのように示すか。
