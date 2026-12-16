---
title: ツイートより先に気づく
linkTitle: 4. ツイートより先に気づく
weight: 4
time: 6 minutes
---

問題を見つけても誰にも知らせないテストは、障害をきれいに記録しただけのものにすぎません。SNSより先に問題に気づくために実際に役立つのは**ディテクター**です。

入門モジュールでは、実行時間に対するディテクターをプレビューし、保存せずに閉じました。今回は実際に有効化します。

![Social media post about the shop being down](../../1-intro/6-synthetics/images/social-media-post.webp)

## 所要時間ではなくアップタイムでアラートを出す

実行時間は*遅さ*を示す良いシグナルです。*壊れている*ことを検出するには **Uptime** を使います。アップタイムのメトリクスは、失敗した実行では `0`、成功した実行では `100` になるからです。そのため、どの種類の失敗（タイムアウト、アサーションの失敗、証明書の問題、サイトの完全な消失）が起こるかを予測しなくても、すべての失敗を捉えられる唯一のメトリクスになります。

{{% exercise title="アップタイムのディテクターを作成して有効化する" %}}

* テストのページで {{% button style="blue" %}}Create Detector{{% /button %}} を選択します。
* ゴールがわかる名前を付けます。たとえば次のように入力します。

  ```text
  [NAME OF WORKSHOP]-[YOUR INITIALS] checkout journey failing
  ```

* **metric** を **Uptime** に設定します。
* **Alert details** で、次のように設定します。

  | 設定 | 値 | 理由 |
  | --- | --- | --- |
  | **Trigger threshold** | `100` | 完璧な実行を下回るものはすべて、購入できなかった顧客を意味する |
  | **Orientation** | Below | アップタイムが*下がった*ときにアラートを出す |
  | **Violates threshold** | `1` | ワークショップ中に確認できるよう、最初の失敗で発火させる |
  | **Split by location** | No | 実行しているロケーションは1つか2つだけ |
  | **Auto-clear alerts** | On | 実行の報告が止まったら自動的に解決する |

* **severity** を **Warning** に設定します。
* **Recipients** は空のままにします。
* {{% button style="blue" %}}Activate{{% /button %}} を選択します。

![Synthetics detector configured on the Uptime metric](../images/synth-uptime-detector.webp)

{{% /exercise %}}

{{% notice title="受信者を設定しないのはなぜ？" style="warning" %}}
全員が、チェックアウトの半分が失敗するショップに対してディテクターを作成しています。受信者を設定すると、全員に大量のメールが届きます。受信者がいなくてもアラートは発火し、すべて確認できます — 受信トレイではなくUIで読むだけです。

通知そのものを確認したい場合は、**自分のメールアドレスだけ**を追加し、複数のメッセージが届くことを想定しておいてください。
{{% /notice %}}

## 発火を確認する

{{% exercise title="自分のアラートを見つける" %}}

* テストに戻り、失敗した実行が得られるまで {{% button style="grey" %}}Run test now{{% /button %}} を何回か選択します。
* メインメニューから **Alerts & Detectors** を開きます。
* 名前で自分のディテクターを見つけ、アクティブなアラートを開きます。
* アラートが伝えている内容を読みます: どのテストが、どのロケーションから、いつ、どのしきい値に対して失敗したか。

{{% /exercise %}}

{{< notice tip >}}
Syntheticsのディテクターからのアラートは**アラートエンリッチメント**に対応しているため、通知そのものに、メトリクス名と数値だけでなく、どのステップが失敗したかや実行へのリンクといったテストのコンテキストを含められます。これにより調査にかかる時間を短縮できます。
{{< /notice >}}

## ディテクターの4つのスコープ

現在のディテクターは、チェックアウトのテスト全体のアップタイムを監視しています。ディテクターを作成するときは、何が最も有用で、対応につながり、理解しやすいかを考え、それに応じてスコープを変更します。

| ディテクターのスコープ | アラートの対象 | 典型的な用途 |
| --- | --- | --- |
| **Test-level** | 実行全体のメトリクス: アップタイム、実行回数、実行時間 | 「チェックアウトがダウンしている」 — 今作成したもの |
| **Page-level** | `page_position` でスコープした1つのページのメトリクス | 「商品ページの LCP が 2.5 s の予算を超えた」 |
| **Transaction-level** | 1つの Synthetic トランザクションの所要時間、リクエスト数、サイズ | 「Checkout トランザクションが 8 s の SLA を超えた」 |
| **CA certificate-level** | SSL テストでの SSL 証明書の有効性と有効期限 | 「ストアフロントの証明書が30日後に期限切れになる」 |

トランザクションに名前を付けているので、`transaction:Checkout` でスコープした **Duration** でアラートを出し、ジャーニーの他の部分のノイズに影響されずに、チェックアウトのフローに独自のSLAを適用できます。

{{< quiz question="ユーザージャーニーのチェックアウト部分にかかる時間に注目したい場合、どのスコープを使いますか？" >}}
{{< quiz-option >}}テストレベルのアップタイム。すでにすべてのステップをカバーしている。{{< /quiz-option >}}
{{< quiz-option >}}カートページにスコープしたページレベル。{{< /quiz-option >}}
{{< quiz-option correct=true >}}transaction:CheckoutにスコープしたDurationでのトランザクションレベル。{{< /quiz-option >}}
{{< quiz-feedback >}}
アップタイムは、ジャーニーが壊れていることを示します。CheckoutトランザクションにスコープしたDurationは、それが遅いことを示し、閲覧だけが遅くなった場合には静かなままです。このスコープが使えるのは、トランザクションに名前を付けたからです。
{{< /quiz-feedback >}}
{{< /quiz >}}

![Synthetics detector configured on the transaction duration metric](../images/synth-transaction-detector.webp)

{{% notice title="実際の運用ではノイズを減らす" style="info" %}}
1回の失敗で発火させるのはワークショップでは便利ですが、実際の運用では良い考えではありません。推定されるアラート数を参考に、しきい値、違反回数、ロケーション別の分割を微調整して、ノイズを管理できるレベルに抑えます。
{{% /notice %}}

{{< presenter >}}
セッションの後は、参加者のディテクターをテストと一緒に削除または無効化してください。**Alerts & Detectors** でワークショップ名を検索します。
{{< /presenter >}}

詳しくは、[Detectors and alerts](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/advanced-test-configurations/detectors-and-alerts) を参照してください。
