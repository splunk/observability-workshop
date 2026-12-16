---
title: 4. 実行計画を理解する
weight: 4
draft: true
---

**正規化されたクエリ（normalized query）** は、リテラル値を `?` などのプレースホルダーに置き換えたもので、似たステートメントをまとめやすくします。**実行計画（execution plan）** は、PostgreSQLがクエリをどのように処理するか（テーブルの読み取り、行の結合、ソート、結果の返却）を表します。

{{% exercise title="実行計画で処理の流れを追う" %}}

1. 詳細ペインの上部にある **Query statement** を読みます。`products`、`product_tags`、カテゴリとタグのフィルター、relevance scoreによる並べ替えを確認します。
2. **JOIN** の条件を確認します。テーブル同士はどのように関連付けられているでしょうか？
3. **Explain plans** タブを開き、必要に応じて実行計画を選択して、**List** ビューと **Graph** ビューを切り替えます。計画のコストの大部分を占めているのはどのノードでしょうか？

![Normalized query and execution-plan List view showing row estimates and a high-cost Sort above a Nested Loop](../images/execution-plan.webp)

{{% /exercise %}}

{{< quiz question="JOINの条件は、productsとproduct_tagsをどのように関連付けていますか？" >}}
{{< quiz-option >}}各商品のIDを、各タグの商品IDと照合している。{{< /quiz-option >}}
{{< quiz-option >}}同じカテゴリを持つ商品とタグを照合している。{{< /quiz-option >}}
{{< quiz-option correct=true >}}関連付けていない。ON ? = ? は、各テーブルの列ではなく、2つのプレースホルダーの値を比較している。{{< /quiz-option >}}
{{< quiz-feedback >}}
JOINの条件は `ON ? = ?` です。`products` の列と `product_tags` の列ではなく、2つのプレースホルダーの値を比較しているため、商品とその商品自身のタグを結び付けるものがありません。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{< quiz question="計画のコストの大部分を占めているのはどのノードですか？" >}}
{{< quiz-option >}}productsテーブルのスキャン。{{< /quiz-option >}}
{{< quiz-option >}}Nested Loop。{{< /quiz-option >}}
{{< quiz-option correct=true >}}Nested Loopの上にあるSort。{{< /quiz-option >}}
{{< quiz-option >}}Limit。{{< /quiz-option >}}
{{< quiz-feedback >}}
推定される計画コストの大部分は **Sort** が占めています。Limitが適用される前に、Nested Loopが生成するすべての行を並べ替える必要があるためです。計画コストはプランナーによる推定値であり、経過時間の測定値ではありません。
{{< /quiz-feedback >}}
{{< /quiz >}}

## 行数の爆発を説明する

JOINの条件が `ON ? = ?` であることに注目してください。`products` の列と `product_tags` の列ではなく、2つのプレースホルダーの値を比較しています。このシナリオでは元の条件が常に真になるため、条件に合うすべての商品が、条件に合うすべてのタグと一致します。プレースホルダーはリテラル値を隠しているため、`? = ?` だけでは、正規化されたクエリの条件が必ず常に真であるとは言えません。

JOINは、各商品をその商品に関連するタグと結び付けるべきものです。その関連付けがなく条件が常に真であれば、条件に合うすべての商品が、条件に合うすべてのタグと組み合わされます。これが **デカルト積（Cartesian product）** です。その結果、PostgreSQLはLimitを適用する前に、はるかに大きな中間結果をソートすることになります。

スクリーンショットでは、実行計画は約 **1k 件の商品** と **10k 件の商品タグ** を推定しており、Sortに入る行は **10,000k（1,000 万）行** になっています。この推定値を自分の実行計画と比較してください。件数は異なる場合があります。

SQLと実行計画をあわせて見ると、関連付けが欠けていることがわかります。Nested Loop自体は欠陥ではなく、正規化されたプレースホルダーだけでは元の値はわかりません。列同士の関連付けの欠落、実行計画の推定行数、その後に続く負荷の高いソートという組み合わせに注目します。

{{% notice title="コストは経過時間ではない" style="info" %}}
スクリーンショットでは、Sortに約 **94% of plan cost** と表示されています。これは、経過時間の94% がソートに費やされたという測定値ではありません。プランナーの推定値と観測されたクエリの所要時間は分けて考え、推定行数と実際に処理された行数を区別します。
{{% /notice %}}

{{< quiz question="LIMITを指定したクエリでも負荷が高くなることがあるのはなぜでしょうか？" >}}
{{< quiz-option correct=true >}}データベースは、制限された行を返す前に、大きな中間結果を結合してソートする必要がある場合があるため。{{< /quiz-option >}}
{{< quiz-option >}}LIMITにより、計画全体を通じてその行数だけが処理されることが保証されるため。{{< /quiz-option >}}
{{< quiz-option >}}Sortノードがあるということは、常にデータベースが壊れていることを意味するため。{{< /quiz-option >}}
{{< quiz-feedback >}}
LIMITは最終的な結果を制限するものです。それより前の処理で多くの行を処理しないことを保証するものではありません。本来のJOINの関連付けを復元すれば、ソートに流れ込む不要な組み合わせを解消できます。
{{< /quiz-feedback >}}
{{< /quiz >}}
