---
title: タグをアラートで使用する
linkTitle: 2. アラートでの使用
weight: 2
time: 3 minutes
---

### アラート

クレジットスコア別にクレジットチェックサービスのレスポンスタイムを監視するダッシュボードができたのは素晴らしいことですが、一日中ダッシュボードを眺めているわけにはいきません。

`exceptional` のクレジットスコアを持つ顧客のリクエストが遅くなった場合に、事前に通知を受けられるようアラートを作成しましょう。

このアラートを作成するには、チャートの右上隅にある小さなベルのアイコンをクリックし、**New detector from chart** を選択します

![New Detector From Chart](../../images/new_detector_from_chart.png)

ディテクターの名前は `Latency by Credit Score Category` とします。環境を自分の環境名（例: `tagging-workshop-yourname`）に設定し、サービスとして `creditcheckservice` を選択します。`exceptional` のクレジットスコアを持つ顧客のパフォーマンスだけを確認したいので、`credit_score_category` ディメンションを使用したフィルターを追加し、`exceptional` を選択します

![Create New Detector](../../images/create_new_detector.png)

例をよりわかりやすくするため、アラート条件には "**Static threshold**" ではなく "**Sudden Change**" を選択します。

![Alert Condition: Sudden Change](../../images/alert_condition_suddenchange.png)

残りのアラートの詳細は、通常どおり設定できます。ここで覚えておくべき重要な点は、クレジットスコアカテゴリのタグをキャプチャしてインデックス化していなければ、このような細かい粒度でアラートを設定することはできず、ビジネス上の重要度に関係なく、すべての顧客をひとまとめにして扱わざるを得なかったということです。

通知を受け取りたい場合を除き、このウィザードを最後まで進める必要はありません。ウィザードのポップアップの右上隅にある **X** をクリックして、ウィザードを閉じてかまいません。
