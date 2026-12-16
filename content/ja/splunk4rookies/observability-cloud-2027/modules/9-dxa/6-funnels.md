---
title: 6. コンバージョンファネル
weight: 6
---

個々のアクションやフラストレーションシグナルからわかるのは、全体の一部にすぎません。**コンバージョンファネル分析** は、閲覧からチェックアウトまでのような複数ステップのジャーニーをユーザーが完了しているかどうか、そしてどこで離脱しているかを示します。

ドキュメントは [Analyses in Digital Experience Analytics](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/analyses-in-digital-experience-analytics) と [Create conversion funnel analysis](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/analyses-in-digital-experience-analytics/create-conversion-funnel-analysis) を参照してください。

{{% exercise title="チェックアウトファネルを探索する" %}}

1. プロジェクトの **Analyses** タブに戻り、**`Homepage to Order Confirmation`** ファネルを開きます。
2. チャートが **All users** を表示するようにフィルタリングされていることを確認します。

    このファネルは、ホームページからショッピング、チェックアウトまでのユーザーを追跡します。ステップ間の離脱は、先ほど確認したイベント定義に基づいて自動的に記録されます。

    {{% notice title="覚えておきたいこと" style="primary" icon="lightbulb" %}}
    自分のアプリケーションにおける重要なジャーニーについて考えてみてください。モニタリングしたいステップをどのように定義しますか？
    {{% /notice %}}

3. ファネルのビジュアライゼーションを確認し、離脱セグメントをクリックして関連するユーザーセッションを表示します。

![Conversion funnel from homepage to order confirmation showing drop-off percentages at each checkout step](../images/funnel.webp)

このようなファネルは、ユーザーが成功しているかをモニタリングし、どこで失敗しているかをトラブルシューティングし、コンバージョン向上のためにジャーニーを最適化するのに役立ちます。

{{< quiz question="最初に調査する価値が最も高い離脱セグメントはどれですか？" >}}
{{< quiz-option >}}HomepageとClick productの間。{{< /quiz-option >}}
{{< quiz-option >}}Click productとAdd to cartの間。{{< /quiz-option >}}
{{< quiz-option >}}Add to cartとPlace orderの間。{{< /quiz-option >}}
{{< quiz-option correct=true >}}Place orderとOrder confirmationの間。{{< /quiz-option >}}
{{< quiz-feedback >}}
ホームページや商品ページからの離脱、カートの放棄は、ある程度想定内です。**Place order** と **Confirm Order** の間の離脱が多いのは憂慮すべきことです。購入する意思のあるユーザーは確認まで到達するはずだからです。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

## チェックアウトでの離脱を調査する

最も懸念されるセグメントは、注文したのに注文確認に到達しなかったユーザーです。その理由を突き止めましょう。

{{% exercise title="離脱を調べる" %}}

1. **`Homepage to Order Confirmation`** ファネルで、**Place order** と **Confirm Order** の間の離脱セグメントをクリックします。
2. そのセグメントからセッションリプレイを開きます。一時停止したり、タイムラインのイベントをクリックしたり、再生位置を動かしたりして確認します。

{{< quiz question="リプレイでは、エンドユーザーに何が起きていましたか？" >}}
{{< quiz-option >}}注文は確定しましたが、確認ページの読み込みに時間がかかりました。{{< /quiz-option >}}
{{< quiz-option correct=true >}}ユーザーは注文フォームを送信しましたが、確認ページの代わりに、問い合わせ先の電話番号が記載されたエラーメッセージが表示されました。{{< /quiz-option >}}
{{< quiz-option >}}ユーザーは注文フォームを送信する前にカートを放棄しました。{{< /quiz-option >}}
{{< quiz-feedback >}}
多くのワークショップセッションでは、ユーザーが注文フォームを送信すると、確認ページの代わりに、問い合わせ先の電話番号が記載されたエラーメッセージが表示されます。ユーザーは購入を完了しようとして最後のステップで失敗しており、これはコンバージョン率と売上に直接打撃を与えます。

![Session replay showing a checkout error message after the user submits an order](../images/funnel-dropoff-replay.webp)
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

チェックアウトの失敗はすべてのユーザーに影響しますが、その影響は必ずしも均等ではありません。**ユーザーセグメント** を使うと、異なるグループが同じファネルをどのように体験しているかを比較できます。
