---
title: 3. 負荷の高いクエリを見つける
weight: 3
draft: true
---

Database Monitoringを使うと、インスタンスレベルのビューから、そのワークロードの原因となっているクエリへと掘り下げられます。

{{% exercise title="レコメンデーションのクエリを特定する" %}}

1. APMのサービスマップから **APM → Database Monitoring → Overview** を開きます。**PostgreSQL** とワークショップの環境で絞り込み、時間範囲は同じままにします。
2. ワークショップ用のPostgreSQLデータベースを選択します。右側の **Database Instances** でデータベースインスタンスを選択します。複数ある場合は、平均所要時間が最も長いものを選択します。
3. **Workload** タブを開き、**Queries** テーブルを探します。
4. **Total duration**、**Avg. duration**、**Executions** を比較します。次のテキストで始まる、商品レコメンデーションのクエリを探します。

   ```sql
   SELECT p.product_id, p.name, p.price, pt.tag, pt.relevance_score
   FROM products
   ```

5. 平均所要時間と実行回数を控えてから、クエリを選択して詳細を開きます。

![Queries table highlighting the product recommendation query and its multi-second average duration](../images/queries.webp)

{{< quiz question="平均所要時間を、実行回数や合計所要時間と比較するのはなぜでしょうか？" >}}
{{< quiz-option correct=true >}}高速でも頻繁に実行されるクエリは合計で多くの時間を消費することがあり、まれにしか実行されない遅いクエリは個々のリクエストの遅さの説明になることがあるため。{{< /quiz-option >}}
{{< quiz-option >}}実行回数が最も多いクエリが、常にリクエストが遅い原因であるため。{{< /quiz-option >}}
{{< quiz-option >}}合計所要時間と平均所要時間は常に同じ意味であるため。{{< /quiz-option >}}
{{< quiz-feedback >}}
これらの測定値は組み合わせて使います。ここでは、レコメンデーションのクエリの所要時間が数秒であることから、APMで見えた遅い依存先の候補になります。環境、時間範囲、クエリの目的が一致していれば調査の裏付けは強まりますが、それだけで特定のトレースがそのクエリを実行したことの証明にはなりません。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
