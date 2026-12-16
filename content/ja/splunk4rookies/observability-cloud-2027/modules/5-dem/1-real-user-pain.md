---
title: どのジャーニーをテストすべきか？
linkTitle: 1. どのジャーニーをテストすべきか？
weight: 1
time: 8 minutes
---

Syntheticsでテストを作成し始める前に、実際のユーザーが何をしているかを確認して、テストの対象に優先順位を付けましょう。RUMは、実際のエンドユーザーがどのページを操作しているか、それらのページの使い心地はどうか、そしてどこで体験が損なわれているかを教えてくれます。

{{% exercise title="自分たちのストアを開いてWeb Vitalsを確認する" %}}

* メインメニューから **Digital Experience** を選択し、**Real User Monitoring** の下にある **Overview** を選択します。
* フィルターを自分たちのストアに設定します。
  * **Time frame**: **-1h**
  * **Environment**: **[NAME OF WORKSHOP]-workshop**
  * **App**: **[NAME OF WORKSHOP]-store**
  * **Source**: **Browser**
* **Page Views / JavaScript Errors** チャートの上にある **[NAME OF WORKSHOP]-store** リンクを選択して、アプリケーションビューを開きます。
* **UX Metrics** タブで、3つの **Core Web Vitals** チャートを見つけます。

![Core Web Vitals in the RUM application view](../images/rum-web-vitals.webp)

{{% /exercise %}}

## Core Web Vitals の読み方

Core Web Vitalsは、フロントエンドの体験を測るGoogleの主要な指標であり、Googleは検索ランキングにも使用しています。

| Web Vital | 測定するもの | 良好 | 改善が必要 | 不良 |
| --------- | ---------------- | ---- | ----------------- | ---- |
| **LCP** — Largest Contentful Paint | メインコンテンツが表示されるまでの速さ | ≤ 2.5 s | 2.5 s – 4 s | > 4 s |
| **INP** — Interaction to Next Paint | クリックやタップに対するページの反応の速さ | ≤ 200 ms | 200 ms – 500 ms | > 500 ms |
| **CLS** — Cumulative Layout Shift | 読み込み中にレイアウトがどれだけずれるか | ≤ 0.1 | 0.1 – 0.25 | > 0.25 |

{{< notice tip >}}
LCPとINPは *「速く、反応が良いか？」* に答えます。CLSは *「安定しているか？」* に答えます。CLSが高いのは、ユーザーがクリックしようとしたまさにその場所に広告が遅れて読み込まれるようなページで、混乱、注意散漫、フラストレーション、不信感を引き起こします。
{{< /notice >}}

完全な定義と現在のしきい値については、[Core Web Vitals](https://web.dev/vitals/) を参照してください。

{{% exercise title="ページに順位を付けてから、フロントエンドの健全性を確認する" %}}

* **Pages** タブを選択します。ストア全体を1つの塊として扱うのではなく、ページまたはURLグループごとにアプリケーションを分解して表示します。
* **Page Views** でソートして、顧客が実際にどこで時間を過ごしているかを確認します。Astronomy Shopでは、トラフィックはホームページ、`/product/...` の詳細ページ、`/cart` に集中しています。
* 次に、それらの同じ行について **パフォーマンスと Web Vitals の列**を比較します。誰も訪れない遅いページの優先度は低いですが、売上につながる経路上の遅いページはそうではありません。
* **Front-end Health** タブを選択して、次を確認します。
  * **JavaScript errors** — 壊れたコードパス。エラーメッセージと頻度でグループ化されています。
  * **Long tasks** — メインスレッドを長時間占有し、ページが入力に反応しなくなるJavaScriptの単一のブロック。顧客が「サイトが固まった」と言うとき、その原因はたいていLong tasksです。

![RUM Pages tab comparing traffic and performance per page](../images/rum-pages-tab.webp)

{{< quiz question="トラフィック、パフォーマンス、ビジネス価値を合わせて考えると、24時間365日のSyntheticテストにはどのジャーニーを1つ選びますか？" >}}
{{< quiz-option correct=true >}}ホームページから注文完了までのチェックアウトのジャーニー。{{< /quiz-option >}}
{{< quiz-option >}}トラフィックが最も多いので、ホームページだけ。{{< /quiz-option >}}
{{< quiz-option >}}ほとんど誰も訪れないとしても、最も遅い商品ページ。{{< /quiz-option >}}
{{< quiz-feedback >}}
**チェックアウトのジャーニー**はトラフィックが多く、売上を生む唯一のジャーニーであり、すでにエラーが出ているジャーニーでもあります。ホームページだけのテストでは、`payment` サービスのインシデントの間もずっと緑のままだったでしょう。ホームページは一度も壊れていなかったからです。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

## RUM では埋められないギャップ

RUMは正直ですが、受け身です。今見たチャートはどれも、誰かが買い物をしていたからこそ存在します。

* 誰も買い物をしていない午前3時には、監視する対象もアラートを出す対象もありません。
* まだサービスを開始していない地域では、CDNのエッジが壊れていてもRUMのデータはまったく生成されません。
* デプロイ直後、トラフィックが来る前は、チャートは最後に正常だった状態とまったく同じに見えます。

いずれの場合も、何かがおかしいという最初のシグナルはエンドユーザーから届きます。このギャップを埋めるのが **Synthetic Monitoring** です。実際のエンドユーザーがオンラインかどうかにかかわらず、スクリプト化されたユーザーが、選択したロケーションから数分ごとにチェックアウトのジャーニーを完了します。
