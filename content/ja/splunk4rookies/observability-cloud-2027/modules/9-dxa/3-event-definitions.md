---
title: 3. イベント定義
weight: 3
---

**イベント定義** はDXAの分析の土台です。クリック、ナビゲーション、エラー、カスタムイベントといったユーザーインタラクションに名前を付けてフィルタリングすることで、ファネル、時系列、セグメントをまたいで同じ行動を一貫して追跡できるようにします。

詳細は [Create and manage event definitions](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/create-and-manage-event-definitions) を参照してください。

## イベントカテゴリ

DXAは4つのイベントカテゴリを認識します。

| カテゴリ | 例 |
| ---------- | ---------- |
| **Interaction** | クリック、タップ、レイジクリック |
| **Navigation** | ルート変更、ドキュメントの読み込み、画面名の変更 |
| **Error** | JavaScriptエラー、アプリケーションのクラッシュ |
| **Custom** | アプリケーションから送信されるユーザー定義のイベント |

## フィルターテンプレート

イベント定義は、フィルターテンプレートを使って実際のユーザーアクションにマッチさせます。

- **Click on element** — `target_xpath` によって `click` イベントにマッチします
- **Click on text** — `target_text` によって `click` イベントにマッチします（例:「Show All Reviews」）
- **Visited URL** — `url.full` によってナビゲーションイベントにマッチします
- **Custom** — 取り込まれた任意のイベント名にマッチします

**element picker** を使うと、プロダクトチームはライブページ上の要素を直接選択してクリックイベントを定義できます。コードの変更は必要ありません。この演習では構築済みの定義を確認します。ワークショップの最後のボーナスアクティビティでは、新しいイベント定義を作成することもできます。

![List of event definitions for Ask AI quick prompts](../images/event-definitions.webp)

{{% exercise title="構築済みのイベント定義を確認する" %}}

1. Astronomy ShopのDXAプロジェクトで、**Event Definitions** タブを選択します。
2. 構築済みの定義の一覧を確認します。次に関連するイベントを探します。
   - **Ask AI** のインタラクションとクイックプロンプト
   - チェックアウトの各ステップ（ホームページ、商品ページ、カート、注文、注文確認）
3. 定義を1つ選択してフィルター条件を確認します。イベントカテゴリとタグによって、何がそのイベントとして数えられるかが定義されていることに注目してください。
4. **Occurrences** プレビューで、実際のワークショップセッションからマッチしたイベントを確認します。

{{< quiz question="マーケティングチームがニュースレター登録キャンペーンを開始します。どのようなイベント定義を作成し、どのフィルターテンプレートを使うでしょうか？" >}}
{{< quiz-option correct=true >}}Newsletter Signupイベントを作成し、Click on text、Click on element、またはCustomを使います。{{< /quiz-option >}}
{{< quiz-option >}}ホームページのページ読み込みイベントを作成します。{{< /quiz-option >}}
{{< quiz-option >}}イベントは不要です。RUMがすでにすべてのクリックを数えています。{{< /quiz-option >}}
{{< quiz-feedback >}}
**Newsletter Signup** のような名前のカスタムイベント定義を作成します。実装に応じて、**Click on text**（「Subscribe」ボタンのラベルにマッチ）または **Click on element**（登録ボタンのXPathにマッチ）を使います。登録が成功したときにアプリがカスタムイベントを送信する場合は、代わりに **Custom** テンプレートを使います。作成した定義は、複数の分析やファネルで再利用できます。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

これらのイベント定義が、次に確認する分析を支えています。まずは機能の利用状況から見ていきましょう。
