---
title: テストを実行して結果を読む
linkTitle: 3. テストを実行して結果を読む
weight: 3
time: 7 minutes
---

テストは5分ごとに実行されるようになりましたが、結果を見るために5分待つ必要はありません。**Run now** を使うと、スケジュール実行と同等の実行をオンデマンドでトリガーできます。

{{% exercise title="オンデマンドで実行をトリガーする" %}}

* テストのページで {{% button style="grey" %}}Run test now{{% /button %}} を選択します。Syntheticsのテスト一覧で、テストの横にある縦の3点 **⋮** から実行することもできます。
* 各実行が終わるのを待ってから次を開始し、**3〜4回**実行をトリガーします。チェックアウトのおよそ半分が失敗するため、数回実行すれば成功と失敗が混ざった結果を確認できます。
* この方法でトリガーした実行は、スケジュール実行と区別するため、結果の一覧で **Manual** とラベル付けされます。

{{< notice >}}
**Try now** とは異なり、これらの実行は保存され、カウントされます。アップタイムの数値に影響し、サブスクリプションの使用量も消費するため、本番環境のテストでは目的を持って使います — 通常は、好奇心を満たすためではなく、修正が効いたことを確認するためです。上限は、テストごとに10分あたり100回のオンデマンド実行です。
{{< /notice >}}

{{% /exercise %}}

## テストの履歴を読む

{{% exercise title="自分のテストを解釈する" %}}

テストのページのまま、上から順に見ていきます。

* **Uptime trends** — 見出しとなる数値です。アップタイムは、期間内で失敗しなかった実行の割合を平均したものです。つまりアップタイムが50% なら、実行の半分が注文までたどり着かなかったことを意味します。
* **Availability** — 同じ情報を時系列で、ロケーション別に分けて表示します。失敗が1つのロケーションに集中している（地域的な問題）のか、すべてのロケーションで発生している（アプリケーションの問題）のかを確認します。今回の不具合はネットワークではなく `payment` サービスにあるため、すべてのロケーションで失敗しているはずです。
* **Performance KPIs** — ブラウザテストが収集する40以上のメトリクスのどれでも表示できるチャートです。メトリクスのセレクターを変更して、**Run duration** と **Largest contentful paint** を比較します。
* **Recent runs** — ロケーション、所要時間、結果を含む個々の実行です。

![Browser test history with uptime, availability, and performance KPIs](../images/synth-test-history.webp)

{{< quiz question="7つのステップのうち、どのステップが失敗していますか？また、失敗しているのはクリックとアサーションのどちらですか？" >}}
{{< quiz-option >}}ステップ3: Open a product。商品カードの**セレクター**が一致しない。{{< /quiz-option >}}
{{< quiz-option >}}ステップ6: Place the order。**クリックそのもの**が失敗する。{{< /quiz-option >}}
{{< quiz-option correct=true >}}ステップ7: Order confirmed。**アサーション**が失敗する。クリックは成功している。{{< /quiz-option >}}
{{< quiz-feedback >}}
失敗するのはステップ7の **Order confirmed** で、失敗しているのはクリックではなく**アサーション**です。**Place the order** のクリックは成功しています。ボタンは存在し、反応しています。届かないのは注文確認です。ステップ6で止まるテストなら、チェックアウトが完全に停止している間も100% のアップタイムを報告していたでしょう。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{< quiz question="Browseは毎回成功し、Checkoutは約半分の実行で失敗しています。トレースを開く前に、このことから何がわかりますか？" >}}
{{< quiz-option correct=true >}}カートへの追加まではショップは健全で、購入の完了だけが失敗している。{{< /quiz-option >}}
{{< quiz-option >}}ホームページも含めて、ショップ全体がダウンしている。{{< /quiz-option >}}
{{< quiz-option >}}失敗は、1つのSyntheticロケーションでのネットワークの問題が原因。{{< /quiz-option >}}
{{< quiz-feedback >}}
商品をカートに追加するところまではすべて健全なので、フロントエンド、商品カタログ、カートはいずれも問題ありません。失敗しているのは、購入を完了する操作だけです。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

## トランザクションを理解する

テストのステップを名前付きのトランザクションにグループ化しているので、ワークフローの重要な部分がどのように動作しているかを把握しやすくなっています。

{{% exercise title="BrowseとCheckoutを比較する" %}}

* 失敗した実行の1つを開き、**Filter by a synthetic transaction, page, or step** コントロールを使って **Browse** と **Checkout** を切り替えます。
* 各トランザクションが、独自の **duration**、**requests**、**size** を報告していることに注目します。実行全体の所要時間では、これらが平均されてしまい、ジャーニーのどちらの部分が悪化したのかがわからなくなります。

{{< notice tip >}}
SLAには、テスト実行の所要時間よりもトランザクションの方が役立ちます。「チェックアウトのトランザクションが8秒以内に完了する」は、測定可能で、焦点が絞られていて、理解しやすい指標です。「テストの実行が45秒以内に終わる」は変数が多すぎます。ステップを追加したときや、それほど重要でない他のリクエストが変わったときにも変化し、ワークフローの1つの部分に限定されていません。
{{< /notice >}}

{{% /exercise %}}

## ラボデータと実データを並べる

Syntheticの実行では **Web Vitals** も収集されます。1ページ目でRUMで見たのと同じLCP、CLS、INPに加えて、**Total Blocking Time** も収集されます。Total Blocking TimeはINPのラボ版の代替指標で、Syntheticの実行では操作を制御できるため、確実に測定できます。

{{% exercise title="実際のユーザーデータに切り替える" %}}

* 実行のメトリクスパネルで、**Web Vitals** セクションを見つけます。各値は、その許容範囲と並べて表示されます。
* Web Vitalの横にある懐中電灯 {{% icon icon="search" %}} アイコンを選択して、対応するセッションを **Tag Spotlight** で開きます。
* **visits** の数を確認します。ここでは、同じURLにアクセスした*実際のユーザー*と *Synthetic の実行*の数を見ています。制御された測定と顧客の実際の体験を、1つのビューで確認できます。

{{% /exercise %}}

これこそが、このモジュール全体で目指している組み合わせです: Syntheticの実行はクリーンで再現性があり、常時稼働する測定を提供し、RUMはその測定が現実と一致しているかどうかを教えてくれます。この後、両方を1つのダッシュボードで確認します。

詳しくは、[Interpret browser test results](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/interpret-browser-test-results) と [Compare run results to Web Vitals with Splunk RUM](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/view-synthetic-tests/compare-run-results-to-web-vitals-with-splunk-rum) を参照してください。

ただし今のところ、チェックアウトが壊れていることを知っているのはテストだけで、他には誰も知りません。これを何とかしましょう。
