---
title: 4. 機能の利用状況
weight: 4
---

Astronomy Shopの商品詳細ページにある **Ask AI** 機能を覚えていますか？プロダクトの責任者は、テキスト入力フィールドの下にあるクイックプロンプトを含め、顧客がこの機能を使っているかどうかを知りたいと考えています。

![Ask AI feature with quick prompt buttons on an Astronomy Shop product detail page](../images/ask-ai-astronomy.webp)

**時系列分析** は時間の経過に伴う傾向を可視化し、特定の期間をセッションリプレイで掘り下げられるようにします。利用状況の傾向は、プロダクトチームが機能に投資するか、再設計するか、廃止するかを判断するのに役立ちます。詳しくは [Create a time series analysis](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/analyses-in-digital-experience-analytics/create-a-time-series-analysis) を参照してください。

{{% exercise title="機能の利用状況を理解する" %}}

1. Astronomy ShopのDXAプロジェクトの **Analyses** タブに移動します。
2. 時系列分析 **`AI feature adoption`** を開きます。

    ![Time series chart showing AI feature adoption and quick prompt usage over time](../images/ai-feature-adoption-timeseries.webp)

    チャートを見て、すべてのAIクイックプロンプトが均等に使われているか、あまり人気のないものがあるかを確認します。プロンプトの人気度は、ショッピングの演習中に皆さんやワークショップの参加者がショップをどのように操作したかによって異なります。

    {{< quiz question="機能の利用状況の時系列チャートは、プロダクトチームにとってなぜ役に立つのでしょうか？" >}}
    {{< quiz-option >}}Ask AIのリクエスト中にHTTPエラーを出しているバックエンドのマイクロサービスを特定します。{{< /quiz-option >}}
    {{< quiz-option correct=true >}}利用状況が時間とともに伸びているか、横ばいか、減少しているかを示し、プロダクトへの投資判断に役立ちます。{{< /quiz-option >}}
    {{< quiz-option >}}人気のないクイックプロンプトを自動的に新しいものに置き換えます。{{< /quiz-option >}}
    {{< quiz-feedback >}}
    ユーザーが機能を操作したタイミングを示す時系列は、利用状況が伸びているのか、横ばいなのか、減少しているのかをチームが理解するのに役立ちます。それが、機能を改善するか、配置を変えるか、戦略そのものを見直すかといったプロダクトへの投資判断につながります。
    {{< /quiz-feedback >}}
    {{< /quiz >}}

3. チャート上のデータポイントをクリックして、関連する **セッションリプレイ** を読み込みます。
4. セッションリプレイを開いて再生を確認します。上部にセッションの詳細が表示され、左側のタイムラインと再生バーにインタラクションが表示されます。右側のペインには、エンドユーザーが見て体験した内容が再現されます。

    ![Session replay of a user interacting with the Ask AI feature on a product page](../images/ai-feature-adoption-replay.webp)

    {{< quiz question="機能の利用状況を分析するとき、セッションリプレイはどのような価値をもたらしますか？" >}}
    {{< quiz-option >}}時系列メトリクスを置き換えるので、利用状況のチャートが不要になります。{{< /quiz-option >}}
    {{< quiz-option >}}Ask AI機能によってトリガーされるバックエンドのデータベースクエリをキャプチャします。{{< /quiz-option >}}
    {{< quiz-option correct=true >}}ユーザーが実際に見たものと行ったことを示すことで、利用状況が期待より低い理由を明らかにします。{{< /quiz-option >}}
    {{< quiz-feedback >}}
    メトリクスは利用状況が低いことを教えてくれます。リプレイは *その理由* を示します。たとえば、ユーザーが機能をスクロールして通り過ぎている、ポップアップで機能が隠れている、クイックプロンプトの使い方がわかりにくい、といったことです。
    {{< /quiz-feedback >}}
    {{< /quiz >}}

{{% /exercise %}}

機能の利用状況からは、ユーザーが何を選んで使っているかがわかります。次に、エクスペリエンスがうまくいっていないことを示すシグナルを見てみましょう。
