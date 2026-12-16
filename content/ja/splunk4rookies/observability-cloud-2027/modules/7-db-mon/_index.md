---
title: データベースの問題の発見
weight: 7
layout: chapter
time: 45 minutes
description: 遅いレコメンデーションのリクエストを PostgreSQL までたどり、実行計画を調べて、Database Monitoring でクエリのパフォーマンス低下の根本原因を特定します。
draft: true
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/7-db-mon/
params:
  images:
    - images/slow-recommendations.webp
---

<!-- Adapted from the Splunk DB-Mon demo. -->

{{< persona role="オンコールのSRE" >}}
{{< persona-situation >}}Astronomy Shopの商品レコメンデーションの読み込みが遅いことがあると、お客様から報告がありました。アプリケーションは結果を返していますが、データベースの呼び出しに数秒かかっています。{{< /persona-situation >}}
{{< persona-goal >}}負荷の高いクエリを特定し、それが遅い理由を説明して、根拠に基づいた改善計画を開発チームに渡します。{{< /persona-goal >}}
{{< /persona >}}

Splunk Observability Cloudの **Database Monitoring** を使うと、アプリケーションが呼び出しを行った後にデータベースの内部で何が起きているかを調査できます。このモジュールでは、遅いレコメンデーションのリクエストをAPMからPostgreSQLまでたどり、クエリのパフォーマンス低下を明らかにします。

## 概要

このハンズオンモジュールでは、次のことを行います。

- **APM service map** で、遅いデータベース依存先を特定します。
- **Database Monitoring** で、負荷の高いクエリを見つけます。
- そのクエリの **正規化された SQL** と **実行計画** を読みます。
- **AI によるクエリの要約とレコメンデーション** を、根拠と照らし合わせて評価します。
- 根本原因を説明し、修正を検証する方法を提案します。

所要時間は約 **45 分** です。調査を完了するために、データベース管理者である必要やSQLを書く必要はありません。

{{% notice title="ワークショップ環境" style="info" %}}
インストラクターが、PostgreSQLのモニタリングとレコメンデーションのクエリのシナリオを有効にしたAstronomy Shopの環境を用意します。スクリーンショットは環境の一例です。名前、所要時間、行数、AIの回答は、皆さんのセッションでは異なる場合があります。この演習ではAPMとDatabase Monitoringの間を手動で移動するため、トレースとの直接の相関には依存しません。
{{% /notice %}}

{{< pager prev="/en/splunk4rookies/observability-cloud-2027/modules/" prevLabel="レッスン一覧に戻る" >}}

{{< presenter >}}

## ファシリテーターの前提条件

セッションの前に、次のことを確認します。

- デプロイされているAstronomy Shopのバージョンがデカルト積のレコメンデーションクエリのシナリオに対応しており、Database MonitoringでPostgreSQLのテレメトリと実行計画を利用できること。
- AIの支援を含む **Database Monitoring** を利用できること。
- 参加者のアクセス権で **Summarize** ボタンと **AI recommendations** タブが動作すること。

**`recommendationCartesianQuery`** が **ON** になっており、最近のトラフィックに遅いレコメンデーションのクエリが含まれていることを確認します。フィーチャーフラグはAstronomy Shopのフロントエンドの `/feature` パスで確認できます。共有環境の場合は、環境の担当者に確認を依頼します。

セッションの前に **Summarize** と **Generate recommendations** をテストします。このワークショップではAI recommendationsの問題が報告されています。生成に失敗した場合は、用意されている例のスクリーンショットを使い、それが例としての根拠であることを明確に伝えます。

| 症状 | ファシリテーターの確認事項 |
| --- | --- |
| Database Monitoring が表示されない | 選択した組織で機能が利用可能であることと、参加者のアクセス権を確認します。 |
| PostgreSQL インスタンスが表示されない | データベースの収集、環境フィルター、時間範囲を確認します。 |
| 遅いレコメンデーションのクエリが表示されない | デプロイされているシナリオ、`recommendationCartesianQuery` フラグ、最近のデモトラフィックを確認し、新しいテレメトリが届くまで待ちます。 |
| クエリは表示されるが実行計画がない | 実行計画の収集と、最近キャプチャされた実行があることを確認します。 |
| AI のコントロールが使えない | AI が利用可能であることを確認します。参加者は、用意されている例のスクリーンショットと SQL を読み解くことはできます。その際は、ライブの根拠と明確に区別します。 |

{{< /presenter >}}
