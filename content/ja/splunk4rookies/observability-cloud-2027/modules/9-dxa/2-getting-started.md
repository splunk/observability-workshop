---
title: 2. DXAを始める
weight: 2
---

**Digital Experience Analytics（DXA）** は、RUMがすでに収集しているセッションデータの上に分析レイヤーを追加することで、Splunk Real User Monitoring（RUM）とSynthetic Monitoringを補完します。DXAを使うと、プロダクトチームは毎回クエリを書いたりアプリケーションコードを変更したりすることなく、摩擦のポイントを特定し、ユーザージャーニーを改善し、コンバージョン率を高め、機能のエンゲージメントを向上できます。

詳しくは [Introduction to Digital Experience Analytics](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/introduction-to-digital-experience-analytics) を参照してください。

## 主要な概念

DXAでは、作業を4つの構成要素で整理します。

| 概念 | 目的 |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Projects** | 製品やアプリケーションごとの共同ワークスペース |
| **Event definitions** | 分析を支える、名前付きのユーザーアクション（クリック、ナビゲーション、エラー）。RUMセッションからすでに取り込まれているものに加えて、DXAのUIでカスタムイベント定義を追加できます。 |
| **User segments** | 属性、行動、セッション条件に基づくユーザーのグループ |
| **Analyses** | ビジュアライゼーション（時系列、コンバージョンファネル、ジャーニーマップ） |

DXAのプロジェクトについて詳しくは、[Digital Experience Analyticsのプロジェクトに関するドキュメント](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/set-up-digital-experience-analytics/projects-in-digital-experience-analytics) を参照してください。

{{% notice title="計装" style="info" %}}
DXAは、Splunk RUMと同じRUMエージェントと計装を使用します。このワークショップのAstronomy Shopはすでに計装済みです。後で自分の環境にDXAをセットアップする必要がある場合は、[Set up Digital Experience Analytics](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/set-up-digital-experience-analytics) を参照してください。
{{% /notice %}}

{{% exercise title="DXAに移動する" %}}

1. インストラクターから提供された認証情報を使用して、**Splunk Observability Cloud** にサインインします。
2. 左側のナビゲーションから **Digital Experience → Digital Experience Analytics** を開きます。
3. ワークショップの **Astronomy Shop** プロジェクトを開きます（正確なプロジェクト名はファシリテーターが案内します）。
4. プロジェクトのタブを確認します。
    - Overview
    - Event Definitions
    - User Segments
    - Analyses

{{< quiz question="RUMダッシュボードとセッションリプレイがすでにあるのに、DXAからどのような価値を得ようとしているのでしょうか？" >}}
{{< quiz-option correct=true >}}DXAは、コードを変更することなく、ファネル、フラストレーション、セグメント、機能の利用状況を追加します。{{< /quiz-option >}}
{{< quiz-option >}}DXAはRUMに置き換わり、セッションリプレイを削除します。{{< /quiz-option >}}
{{< quiz-option >}}DXAはRUMの概要ダッシュボードのコピーにすぎません。{{< /quiz-option >}}
{{< quiz-feedback >}}
RUMは、ユーザーセッションで *何が起きたか*（ページの読み込み、エラー、パフォーマンス）を時系列で教えてくれます。

DXAは *ユーザーへの影響* を示し、RUMデータに分析の視点を加えます。DXAは、再利用可能なイベント定義、コンバージョンファネル、フラストレーションの傾向、ユーザーセグメントによってこれを実現します。これらは、セッションレベルのデータを「ユーザーは新機能を使っているか？」や「チェックアウトのコンバージョンはどこで失われているか？」といったビジネス上の問いに結び付けます。すべてコードを変更せずにUIで設定できます。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

ワークショップのプロジェクトには、次に確認する構築済みの分析が含まれています。まずは、**イベント定義** が生のRUMインタラクションを名前付きの再利用可能なイベントにどのように変換するかを見てみましょう。
