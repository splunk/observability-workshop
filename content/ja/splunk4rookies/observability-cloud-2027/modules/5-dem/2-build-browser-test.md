---
title: ブラウザテストを作成する
linkTitle: 2. ブラウザテストを作成する
weight: 2
time: 15 minutes
---

**ブラウザテスト**は、実際のGoogle Chromeブラウザを使い、自分で書いたジャーニーを、選択したロケーションから、設定したスケジュールで実行します。入門モジュールでは、他の人が作成したブラウザテストを確認しました。今度は、自分たちのストアのWebサイトのチェックアウトのジャーニーに対して、自分でテストを作成します。

ブラウザテストはステップとトランザクションで構成されます。

- **ステップ**は1つの操作です — URLに移動する、何かをクリックする、何かが存在することをアサートする、など。ステップには名前があり、テストが失敗したときに読むのはその名前です。
- **Synthetic トランザクション**は、ステップをワークフローの各部分にグループ化します。各トランザクションには独自の **duration**、**requests**、**size** のメトリクスがあるため、たとえば単に「テストが遅くなった」ではなく「チェックアウトが遅くなった」と言えるようになります。

{{% notice title="全員で1つのショップを共有しています" style="warning" %}}
このワークショップでは全員が同じAstronomy Shopアプリを共有しているため、テスト名とカスタムプロパティに各自のイニシャルを使って、自分のテストを識別します。
{{% /notice %}}

## テストを作成する

{{% exercise title="新しいブラウザテストを作成する" %}}

- メインメニューから **Digital Experience** を選択し、**Synthetic tests** を選択します。
- {{% button style="blue" %}}Create new test{{% /button %}} を選択し、**Browser test** を選びます。
- ページ上部の設定スライダーを **Advanced** に設定して、認証やカスタムヘッダーなど、テストのすべての設定オプションを表示します。この演習ではそのすべてを使うわけではありません。
- **Name** に次のように入力します。

  ```text
  [NAME OF WORKSHOP]-[YOUR INITIALS]-checkout
  ```

- **Custom properties** に、次の2つのキーと値のペアを、それぞれ入力するごとにENTERキーを押して追加します。
  - `workshop:[NAME OF WORKSHOP]`
  - `owner:[YOUR INITIALS]`

![Browser test creation page with name and custom properties](../images/synth-create-test.webp)

{{% /exercise %}}

{{< notice tip >}}
カスタムプロパティは、テストが生成するすべてのメトリクスのディメンションになります。そのため後で、誰かがテストを追加するたびにチャートを編集しなくても、`workshop:[NAME OF WORKSHOP]` のタグが付いたすべてのテストを対象とする1つのチャートを作成できます。
{{< /notice >}}

## ステップとトランザクションを追加する

{{% exercise title="チェックアウトのジャーニーをスクリプト化する" %}}

- {{% button %}}Edit steps or synthetic transactions{{% /button %}} をクリックします。
- 最初のSyntheticトランザクションの名前を **Browse** に変更します。
- 2つ目のSyntheticトランザクションを追加し、**Checkout** という名前を付けます。
- 以下のステップを各トランザクションに追加します。

セレクターを使うステップでは、**Selector type** を **CSS** に設定し、表の値を **Selector path** フィールドに貼り付けます。左側の **Step name** のラベルも必ず更新してください。ステップとトランザクションに名前を付けると、結果がよりわかりやすく、読みやすくなります。

| # | トランザクション | ステップ名 | ステップタイプ | セレクターの値 | Wait for navigation |
| --- | --- | --- | --- | --- | --- |
| 1 | Browse | Homepage loads | **Go to URL** | `https://<YOUR SHOP URL>/` | — |
| 2 | Browse | Products load | **Assert element visible** | `[data-cy="product-card"]` | — |
| 3 | Browse | Select product | **Click element** | `[data-cy="product-card"]` | Yes |
| 4 | Browse | Product details | **Assert element visible** | `[data-cy="product-add-to-cart"]` | — |
| 5 | Checkout | Add to cart | **Click element** | `[data-cy="product-add-to-cart"]` | Yes |
| 6 | Checkout | Place order | **Click element** | `[data-cy="checkout-place-order"]` | Yes |
| 7 | Checkout | Confirm order | **Assert text present**、**contains** を使用 | `confirmation email` | — |

{{< notice >}}
**Assert element visible** は、期待する要素がエンドユーザーに*見えている*ことを検証します。要素やテキストがDOMに存在することだけを検証したい場合は、**Assert element/text present** を使えます。
{{< /notice >}}

遅さをどこまで許容するかに応じて、特定のステップの待機時間を調整できます。たとえば、ステップ2と4では **Wait up to** を `500` msに設定します。

![Step editor with Browse and Checkout transactions](../images/synth-steps.webp)

{{< notice tip >}}
このテストの書き方はいくつもあります。たとえばここでは、注文が確定したときに表示されるはずのテキストの一部と照合しています。しかし、エンドユーザーに見える別の要素や別のURLがあれば、それを使ってトランザクションの完了を検証することもできます。時間に余裕があれば、ステップをいろいろ試してみてください。
{{< /notice >}}

{{% /exercise %}}

### ここで使っているベストプラクティス

- **すべてのステップに平易な言葉で名前を付ける。** このテストが午前3時に失敗したとき、アラートは *"Order confirmed"* が失敗したと教えてくれます。これなら対応につながる文ですが、`step 7` ではそうはいきません。
- **ステップをトランザクションにグループ化する。** トランザクションがなければ、実行全体で1つの所要時間しか得られません。トランザクションがあれば、遅い商品ページと遅いチェックアウトを区別できます。
- **クリックではなく、最終的なゴールをアサートする。** ステップ6は、ボタンがクリック可能だったことしか証明しません。顧客が実際に注文できたことを証明するのはステップ7です。だからこそ、`payment` サービスの障害を捉えるのはこのステップなのです。
- **安定したセレクターを優先する。** `[data-cy="product-card"]` は、開発者が意図的に付けた属性です。`.css-4t2fjl` のような動的に生成されるクラス名は、次に誰かがフロントエンドをリビルドしたときに変わってしまいます。そのようなクラス名を使うと、アプリの実際の問題ではなく、テストの設定のせいでテストが失敗することになります。

その他のベストプラクティスについては、Splunk Lanternの [Running Synthetic browser tests の記事](https://lantern.splunk.com/Observability_Use_Cases/Understand_Journeys/Running_Synthetic_browser_tests)を参照してください。

{{< notice tip >}}
Astronomy Shopのホームページには複数の商品が表示され、ステップ3ではセレクターに一致する**最初の**要素をクリックします。ここではそれが意図どおりです。こうすることで、毎回の実行を比較可能に保てます。特定の商品が必要な場合は、代わりにその商品のURLに対して **Go to URL** ステップを使います。
{{< /notice >}}

## ステップを検証する

{{% exercise title="信頼する前に試す" %}}

- ページ上部の {{% button %}}Try now{{% /button %}} をクリックします。テストがすぐに実行され、各ステップの結果が表示されます。
- エラーが報告されたステップがあれば、1つずつ対処します。よくある原因は、セレクターのタイプミスや、ページが切り替わるステップで **Wait for navigation** が設定されていないことです。アプリの遅さを許容したい場合は、待機時間を増やします。

{{< quiz question="Try nowの実行がステップ7で失敗しました。テストは壊れていますか？" >}}
{{< quiz-option correct=true >}}いいえ。ステップ1から6が成功していれば、ステップ7は支払いの不具合を捉えています。{{< /quiz-option >}}
{{< quiz-option >}}はい。アサーションが失敗した場合は、必ずセレクターが間違っています。{{< /quiz-option >}}
{{< quiz-option >}}はい。Try nowはテストが保存されていない場合にのみ失敗します。{{< /quiz-option >}}
{{< quiz-feedback >}}
Astronomy Shopは、支払いの試行のおよそ半分が失敗するように意図的に設定されているため、実行の約半分は注文確認までたどり着きません。ステップ1から6がすべて成功し、失敗しているのがステップ7だけであれば、テストは設計どおりに動作しています — 実際の不具合を検出しているのです。もう一度 **Try now** を実行すると、およそ2回に1回は成功するはずです。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

## テストの実行方法と実行場所を設定する

{{% exercise title="ロケーション、頻度、リトライを設定する" %}}
ページ上部の {{% button style="blue" %}}Return to test{{% /button %}} をクリックします。
**Details** セクションで、次のように設定します。

- **Locations** — できれば近くにあるパブリックロケーションを **1つか2つ** 選びます。ロケーションが多いほどデータは増えますが、共有のワークショップ組織では全員にとってのノイズも増えます。
- **Device** - `Default Desktop` のままにします。デバイスタイプを変更する場合は、画面サイズによって要素が変わることがあるため、適切なビューポート幅で対象の要素を取得し直すのがベストプラクティスです。
- **Frequency** — **5 minutes**。実際の運用では、このような重要なジャーニーは通常1〜5分ごとに実行します。
- **Auto retries** — **on** のままにします。失敗を報告する前に一度リトライするテストなら、エンドユーザーに影響している可能性の低い、パケットの取りこぼしや一時的な異常1回だけで通知が飛ぶことはありません。
- **Round-robin scheduling** — **on** のままにして、テストがロケーションを交互に切り替えて実行されるようにします。オフにすると、すべてのロケーションから同時にテストします。

**Security** セクションで、次のように設定します。

- **TLS/SSL validation** はデフォルトのままにします。ワークショップのショップが自己署名証明書を使っているとインストラクターから伝えられた場合は、**off** にします。そうしないと、すべての実行がチェックアウトにたどり着く前に証明書で失敗します。

画面下部の {{% button style="blue" %}}Create{{% /button %}} をクリックして、ブラウザテストを作成します。

{{% /exercise %}}

{{% notice title="Try nowとRun nowの違い" style="info" %}}
**Try now** の実行は*一時的*です: 何も保存されず、メトリクスも生成されず、アップタイムの数値にも影響しません。そのため、セレクターをまだ修正している段階でも安心して使えます。

次の演習で使う **Run now** は*永続的*です: 結果は保存され、メトリクスとサブスクリプションの使用量にカウントされ、UIでは **Manual** と表示されます。
{{% /notice %}}

詳しくは、[Set up a browser test](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/set-up-a-browser-test) と [Add synthetic transactions to your browser test](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/add-synthetic-transactions-to-your-browser-test) を参照してください。
