---
title: Digital Experience Analytics
weight: 9
layout: chapter
time: 45–60 minutes
authors: ["Sarah Ware"]
description: DXAを使用して、Astronomy Shopにおけるユーザー行動、摩擦、コンバージョンを理解します。コードの変更は必要ありません。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/9-dxa/
product:
  - ["Digital Experience Analytics", "Digital Experience Analytics", "navy"]
params:
  images:
    - images/funnel.webp
---

**Digital Experience Analytics（DXA）** は、RUMのセッションデータを、エンドユーザーのコンバージョン、摩擦、機能の利用状況に関する実用的なインサイトに変える、Splunk Observability Cloudのソリューションです。このモジュールでは、Astronomy Shop向けに事前設定されたDXAプロジェクトを探索します。追加の計装やコードの変更は必要ありません。

{{< persona role="プロダクトマネージャー" >}}
{{< persona-situation >}}経営陣は、チェックアウトのコンバージョン改善と、**Ask AI** が価値を生んでいるかどうかの見極めを求めています。RUMデータはすでにあり、コードの変更を待たずに答えを出す必要があります。{{< /persona-situation >}}
{{< persona-goal >}}チェックアウトのどこで離脱が起きているか、そしてAsk AIが使われているかどうかを示します。{{< /persona-goal >}}
{{< /persona >}}

## 概要

このハンズオンモジュールでは、以下を行います。

- Astronomy Shopを閲覧して **実際のユーザーセッションを生成** します
- **DXAを操作** し、既存のRUMデータにどのようにコンテキストを追加するかを理解します
- カスタム計装なしで分析を支える **イベント定義を確認** します
- 時系列とセッションリプレイで **機能の利用状況を分析** します
- レイジクリックやデッドクリックなどの **フラストレーションシグナルをモニタリング** します
- **コンバージョンファネルを調査** し、チェックアウトでの離脱を確認します
- **ユーザーセグメントを比較** し、的を絞った改善の機会を見つけます

背景については、[Introduction to Digital Experience Analytics](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/introduction-to-digital-experience-analytics) のドキュメントを参照してください。

{{% notice title="注意" style="info" %}}
ワークショップのテナントには、分析、イベント定義、ユーザーセグメントを含む事前設定済みのDXAプロジェクトが用意されています。ここではこれらの成果物を探索して解釈します。ゼロから構築するわけではありません。
{{% /notice %}}
