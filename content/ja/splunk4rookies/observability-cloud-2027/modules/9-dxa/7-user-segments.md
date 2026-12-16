---
title: 7. ユーザーセグメント
weight: 7
---

**ユーザーセグメント** は、属性（デバイスの種類、地域）、セッションのプロパティ、行動によってユーザーをグループ化します。セグメントを使うと、毎回フィルターを作り直すことなく、モバイルとデスクトップでチェックアウトのコンバージョンを比較するといった、対象を絞った分析ができます。

詳細は [Create user segments](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/create-user-segments) を参照してください。

セグメント定義では、以下を組み合わせられます。

- **User attributes** — デバイスの種類、ブラウザ、地域
- **Session attributes** — セッション時間、エントリーページ
- **User actions** — イベント定義で使われるのと同じ条件
- **Other segments** — ネストされたセグメント参照（循環参照は許可されません）

{{% exercise title="チェックアウトファネルでセグメントを比較する" %}}

1. **Analyses** タブで **`Homepage to Order Confirmation`** ファネルに戻ります。
2. **All users** フィルターを適用した状態での離脱パターンを確認します。
3. フィルターを構築済みのユーザーセグメントに切り替えます。セグメント名はファシリテーターが案内します。一般的な例としては **Mobile users** や **New users** があります。
4. **All users** と選択したセグメントの間で、離脱率とセグメントのサイズを比較します。

![Checkout funnel filtered by a user segment showing segment-specific drop-off rates](../images/funnel-segment-comparison.webp)

{{< quiz question="デバイスの種類でセグメント化すると、修正の優先順位が変わるのはどのような場合ですか？" >}}
{{< quiz-option correct=true >}}モバイルのチェックアウトでの離脱がデスクトップよりはるかに多い場合は、モバイルを先に修正します。{{< /quiz-option >}}
{{< quiz-option >}}デバイスの種類によって、最初に修正するものが変わることはありません。{{< /quiz-option >}}
{{< quiz-option >}}モバイルの結果が悪いなら、デスクトップだけに投資すべきです。{{< /quiz-option >}}
{{< quiz-feedback >}}
モバイルユーザーのチェックアウトでの離脱率がデスクトップユーザーより大幅に高い場合は、デスクトップのみの改善に投資する前に、レスポンシブレイアウトの問題、決済フォームの使いやすさ、タッチターゲットの問題といったモバイル固有の修正を優先します。セグメントを使うと、「チェックアウトが壊れている」という漠然とした発見を、的を絞った行動計画に変えられます。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

{{% notice title="情報" style="info" %}}
一度定義したユーザーセグメントは、プロジェクト内のどの分析でも再利用できます。新規ユーザー、高価値顧客、キャンペーン経由のトラフィックなど、最も重視するオーディエンスのセグメントを作成し、それぞれのエクスペリエンスを継続的に比較しましょう。
{{% /notice %}}

これでDXAの中核となるワークフローを確認しました。学んだことをビジネスの成果に結び付けてみましょう。
