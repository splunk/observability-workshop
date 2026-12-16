---
title: 1つのビュー、複数の視点
linkTitle: 6. 1つのビュー、複数の視点
weight: 6
time: 5 minutes
---

Syntheticsはユーザー体験の**ラボ**の視点を、RUMは**フィールド**の視点を提供します。ラボは制御されており、ユーザーのトラフィックに関係なく動作しますが、フィールドはエンドユーザーの現実を反映します — アクティビティ、デバイスのバージョン、ネットワーク、地理的な位置など、制御できないあらゆる変数を含みます。

{{% exercise title="統合ダッシュボードを読む" %}}

* メインメニューから **Dashboards** を選択し、このワークショップの **Digital Experience — Astronomy Shop** ダッシュボードグループを開きます。
* ダッシュボードを上から順に見ていき、次の3つの問いに順番に答えます。
  1. **利用可能か？** Syntheticのアップタイムと失敗した実行の数を確認します。
  2. **エンドユーザーに何が起きているか？** 実際のユーザーのエラーとチェックアウトの所要時間が同時に変化しているかどうかを確認します。
  3. **何が壊れているか？** Syntheticトランザクションの所要時間を確認し、悪化したのが閲覧なのかチェックアウトなのかを確認します。

<!--  
![Combined RUM and Synthetics dashboard](../images/dem-dashboard.png)
-->
{{% /exercise %}}

<!--
## ダッシュボードに載せるもの

ダッシュボードは2行で構成されます。上の行は Synthetic テストで、常時稼働し、常に比較可能です。下の行は実際のユーザーで、実態を示します。

### 行 1: Synthetic（自分たちのテスト）

これらはカスタムプロパティ `workshop:[NAME OF WORKSHOP]` でフィルタリングし、チャートを編集しなくても全員のテストが反映されるようにします。

| チャート | メトリクス | 備考 |
| --- | --- | --- |
| Uptime | `synthetics.run.uptime.percent` | シングルバリューチャート。ディテクターをリンクする |
| Failed runs | `synthetics.run.count` | `failed:true` でフィルタリング |
| Run duration | `synthetics.run.duration.time.ms` | 平均で集計、表示単位はミリ秒 |
| Transaction duration | `synthetics.duration.time.ms` | `transaction` ディメンションで分割し、`Browse` と `Checkout` を別々にプロットする |
| Synthetic LCP | `synthetics.webvitals_lcp.time.ms` | ラボでの測定 |
| Lighthouse score | `synthetics.lighthouse.score` | テストでインタラクティブメトリクスを有効にする必要がある |

### 行 2: 実際のユーザー（RUM）

1ページ目で RUM Overview をフィルタリングしたのと同じ方法で、これらを自分たちの環境とアプリケーションでフィルタリングします。

| チャート | メトリクス | 備考 |
| --- | --- | --- |
| Page views | `rum.page_view.count` | トラフィックのコンテキスト。他のメトリクスと並べて初めて意味を持つ |
| JavaScript errors | `rum.client_error.count` | RUM のエラーにはすべて `sf_error=true` ディメンションが付く |
| Checkout duration P75 | `rum.workflow.time.ns.p75` | `PlaceOrder` ワークフローにスコープする |
| Real user LCP | `rum.webvitals_lcp.time.ns.p75` | 体験の測定 |
| Real user CLS | `rum.webvitals_cls.score.p75` | 時間ではなくスコア。単位の設定は不要 |
| Time to first byte | `rum.resource_request.ttfb.time.ns.p75` | フロントエンドの遅さがバックエンドの問題に変わる地点 |

左上に**テキストノート**パネルを追加して、ダッシュボードの目的と担当者を説明し、アップタイムのディテクターをアップタイムのチャートにリンクして、アラートの状態がダッシュボード上で色付きの枠線とベルのアイコンとして表示されるようにします。
-->
## 組み合わせて効果を発揮する

SyntheticのメトリクスをRUMと比較すると、何がわかるでしょうか？　いくつか例を挙げます。

| 組み合わせ | Synthetic が示すもの | RUM が示すもの | 組み合わせてわかること |
| --- | --- | --- | --- |
| Synthetic の LCP と実際のユーザーの LCP | 制御された条件下でのページの動作 | 実際のデバイスとネットワークで顧客が得た体験 | 遅延の原因がアプリケーションなのか、顧客の環境なのか。ラボでは速いのに現実では遅い場合、問題はユーザーのネットワーク、デバイス、またはテストの範囲外のシナリオに関係している可能性があります。 |
| `Checkout` の Synthetic トランザクションの所要時間と、実際のユーザーのチェックアウトワークフローの所要時間 | スクリプト化されたワークフローにかかる時間 | 実際のワークフローにかかる時間 | 実際のユーザーは、さまざまな理由でワークフローの完了に時間がかかります。Synthetic トランザクションが速いままなら、ユーザーに最良の出発点を提供できています。Synthetic トランザクションが遅くなった場合は、自分たちの側で何かに対処する必要があります。 |
| Synthetic のアップタイムと RUM の Page Views | ワークフローが健全かどうか | ユーザーがワークフローを試みているかどうか | RUM のトラフィックがなくても、重要なユーザージャーニーの問題を捉えられないわけではありません。 |

{{< quiz question="この2つの視点を理解することが重要なのはなぜですか？" >}}
{{< quiz-option >}}Syntheticsのテストだけが失敗していて、RUMのデータが問題なさそうなら、問題はない。{{< /quiz-option >}}
{{< quiz-option >}}Syntheticsがすべて緑なのにRUMで問題が表示されている場合、原因は常にエンドユーザー、またはネットワークにある。{{< /quiz-option >}}
{{< quiz-option correct=true >}}Syntheticsは問題の根本原因が自分たちで制御できる範囲内にあるかどうかを理解するのに役立ち、RUMはエンドユーザーへの影響に基づいて問題に優先順位を付けるのに役立つ。{{< /quiz-option >}}
{{< quiz-feedback >}}
SyntheticsとRUMの両方で表面化する問題には、さまざまな原因があり得ます。ラボとフィールドの両方でパフォーマンスと体験のベースラインを把握し、両者の比較がアプリケーションの健全性にとって何を意味するのかを理解することが重要です。Syntheticsは制御をもたらし、RUMは混沌を捉えます。
{{< /quiz-feedback >}}
{{< /quiz >}}

詳しくは、[Splunk RUM custom dashboards](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/real-user-monitoring/splunk-rum-dashboards/splunk-rum-custom-dashboards) と [Browser test metrics](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/browser-test-metrics) を参照してください。
