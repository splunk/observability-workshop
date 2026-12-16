---
title: 5. AI の支援を使って調査する
weight: 5
draft: true
---

AIの支援を使ってクエリを説明し、改善案をまとめます。AIの提案を、先ほど調べたSQLと実行計画と比較します。

{{% exercise title="クエリを要約して評価する" %}}

1. **Query statement** で **Summarize** を選択します。
2. **Query summarization** パネルを読みます。クエリが返そうとしているもの（カテゴリとタグで絞り込み、レコメンデーション用に並べ替えた商品、タグ、relevance score）を、自分の言葉で説明します。

   ![Query summarization describing the product recommendation statement](../images/query-summary.webp)

3. 要約パネルを閉じ、**AI recommendations** タブを選択します。表示された場合は **Generate recommendations** を選択し、読み込まれるのを待ちます。
4. 必要に応じて **Suggested query** を展開し、**Original SQL query** と **Optimized SQL query** を比較します。
5. 提案されているJOINの関連付けを探します。例では次のとおりです。

   ```sql
   ON p.product_id = pt.product_id
   ```

   ![AI recommendations comparing the original query with a rewrite joining on product_id](../images/ai-recommendations.webp)

6. **Recommendations** を展開します。**JOIN predicate** に関する指摘を確認し、インデックス、パラメータの型、データベースの統計情報に関するその他の提案も読みます。
7. どの指摘が根本原因に対処するもので、どの提案はデータベースの担当者とさらに評価する必要があるかを説明します。

   ![Expanded recommendations describing the missing JOIN predicate and additional tuning suggestions](../images/recommendation-details.webp)

{{% /exercise %}}

このJOIN述語は、無関係な行同士を組み合わせるのではなく、タグをその商品に結び付けます。インデックスや統計情報を追加で変更するとワークロードが改善する場合もありますが、スキーマ、データ、アプリケーションの要件と照らし合わせて評価する必要があります。

{{% notice title="提案を確認する" style="info" %}}
AIの回答は毎回異なる場合があります。提案された関連付けをスキーマと照らし合わせて確認し、書き換えたクエリが意図した結果を保っていることを確かめます。この演習は改善案をまとめるところで終わります。提案されたSQLを実行したり、共有データベースを変更したりしないでください。AIの支援を利用できない場合やレコメンデーションの生成に失敗した場合は、上記の例と実行計画の根拠を使って、同じ修正案を説明します。
{{% /notice %}}

{{< quiz question="デカルト積に直接対処するレコメンデーションはどれですか？" >}}
{{< quiz-option correct=true >}}商品とその商品に関連するタグを結び付けるJOIN述語を復元する。{{< /quiz-option >}}
{{< quiz-option >}}クエリがより多くのレコメンデーションを返すよう、LIMITを増やす。{{< /quiz-option >}}
{{< quiz-option >}}JOINの関連付けを確認する前に、提案されたインデックスをすべて適用する。{{< /quiz-option >}}
{{< quiz-feedback >}}
関連付けが欠けていることで、不要な組み合わせが生じています。それを復元すれば原因に対処できます。その他のチューニングは、正しさとパフォーマンスを測定した後で評価できます。
{{< /quiz-feedback >}}
{{< /quiz >}}
