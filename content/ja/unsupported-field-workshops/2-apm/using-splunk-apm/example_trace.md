---
title: 2.3 トレースの例
linkTitle: 2.3 トレースの例
weight: 4
---

## トレースの例

![Example Trace](../../images/example-trace.png)

選択したトレースの例について、トレース全体とそのスパンが表示されます。エラーのあるスパンには、横に赤い感嘆符が表示されます。グレーのボックスに **x6** のような数字が表示されている場合は、それをクリックすると、まとめて表示されている `paymentservice` のスパンが展開されます。

![Example Trace](../../images/trace-span.png)

 次に、赤い感嘆符が付いた `paymentservice` のスパンの1つをクリックして展開し、関連するメタデータとエラーの詳細を確認します。このエラーが401エラーによって発生していることがわかります。また、「tenant」や「version」などの有用な情報も表示されています。

![Traces and Spans](../../images/trace-metadata.png)

これで、エラーの原因が **Invalid Request** であることはわかりましたが、具体的にどのリクエストなのかはわかりません。ページの下部にLogsへのコンテキストリンクが表示されているので、このリンクをクリックして、このスパンに関連付けられたログを表示します。

![Logs Link](../../images/logs_link.png)

以下の画像のような **Log Observer** ダッシュボードが表示されます。

![Log Observer](../../images/log_observer.png)

フィルターを使用して、エラーログだけを表示できます。右上にある `ERROR` をクリックし、`Add to filter` をクリックします。

![Error Filter](../../images/error_filter.png)

`severity` が `ERROR` のログエントリだけに絞り込まれ、一覧が短くなります。

![Filtered Results](../../images/filtered_results.png)

いずれかのエントリを選択して詳細を表示します。開発者が誤って本番環境にプッシュしてしまった **Invalid API Token** の使用によって、エラーが発生していたことがわかります！

![Error Details](../../images/error_details.png)

**おめでとうございます**。これでAPMワークショップは完了です。
