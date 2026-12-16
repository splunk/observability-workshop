---
title: 1. はじめに
weight: 1
---

このワークショップでは、次の内容を学びます。

- Application Securityビューへのさまざまなエントリーポイントからの移動方法。
- ランタイム脆弱性のインベントリを把握し、セキュリティ態勢をアプリケーションの健全性と関連付ける方法。
- 脅威情報に基づくリスクスコアを使用して、検出結果の優先順位を付ける方法。
- 修復のガイド、脆弱性ステータスの管理、ライブラリの衛生状態のレビューを行う方法。
- ランタイム攻撃を調査し、通知をSecOpsと統合する方法。
- AI Assistantの統合機能と破壊的変更の評価機能を使って、本番環境に展開する前に修正を検証する方法。

このワークショップでは、Application Securityのテレメトリ（ランタイム脆弱性、ライブラリインベントリ、攻撃イベント）を含む共有テナントが提供されます。

{{% notice title="注意" style="info" %}}
このテナントは、既存のObservabilityの計装以外に追加のエージェントをデプロイすることなく、APMで計装済みのマイクロサービスで事前に設定されています。
{{% /notice %}}

## Splunk Observability Cloud へのアクセス

{{% exercise title="Splunk Observability Cloudにアクセスする" %}}

1. ブラウザを開き、**Splunk Workshop Realm* にサインインします（認証情報はワークショップのファシリテーターから提供されます）。
2. 左側のナビゲーションで **APM** を展開すると、Application Securityのメニューオプションが表示されます。
3. ワークショップで使用する **environment** フィルターを確認します: `astronomy-shop-*` と `ad`

![Splunk Observability Cloud home page with APM expanded in the left navigation showing Application Security](../images/01-home.webp)

{{% /exercise %}}

### 学んだこと

- ワークショップのテナントにアクセスし、Application Securityのエンタイトルメントを確認する方法。
- ワークショップで実践するコア機能。
- ワークショップのウォークスルーの基盤となる環境とサービス。
