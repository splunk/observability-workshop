---
title: 2. 遅いリクエストをたどる
weight: 2
draft: true
---

お客様が感じている症状から始めます。レコメンデーションの表示に時間がかかりすぎることがあります。APMを使うと、その遅延の原因となっている依存先を特定できます。

{{% exercise title="遅いデータベース呼び出しを特定する" %}}

1. **APM Overview** を開き、環境を `[NAME OF WORKSHOP]-workshop` に設定します。
2. **Service Map** を開き、**recommendation** サービスを探します。
3. PostgreSQLデータベースへの接続を探します。例では **postgresql:astroshop** と表示されています。
4. その接続を選択し、レイテンシーとリクエスト/エラーのチャートを確認します。

![APM service map with the recommendation-to-PostgreSQL connection selected and its latency charts displayed](../images/service-map.webp)

例では、呼び出しに数秒かかっています。皆さんの環境の値は異なる場合があります。ほかのサービスでも障害が有効になっている場合がありますが、この調査ではrecommendationのデータベース依存先に焦点を絞ります。

{{< quiz question="データベース呼び出しは遅いものの、エラーは表示されていません。次に何をすべきでしょうか？" >}}
{{< quiz-option correct=true >}}クエリとその実行計画を調べる。呼び出しが成功していても、パフォーマンスが低下している可能性がある。{{< /quiz-option >}}
{{< quiz-option >}}リクエストは成功しているので、インシデントをクローズする。{{< /quiz-option >}}
{{< quiz-option >}}クエリを調べずに、データベースのCPUが不足していると判断する。{{< /quiz-option >}}
{{< quiz-feedback >}}
レスポンスが成功していても、処理が効率的だったとは言えません。サービスマップで遅い依存先を特定し、Database Monitoringでその背後にあるデータベースの処理を説明します。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
