---
title: 3. Cloud ControlとAI Canvas
weight: 3
---

これまでの調査の各ステップは、すべてSplunk Observability Cloudの中で完結していました。しかし、実際のインシデントが製品の境界に収まることはほとんどありません。チェックアウトの遅さは、アプリケーションが原因の場合もあれば、ユーザーとデータセンター間のネットワーク経路、ファイアウォールポリシー、基盤となるインフラストラクチャが原因の場合もあります。それぞれ担当するチームが異なり、各チームが異なるツールを使っています。

**Cisco Cloud Control** と **AI Canvas** は、このギャップを埋めるために設計されています。

## Cisco Cloud Control

**Cisco Cloud Control** は、Splunk、ThousandEyes、Meraki、Intersight、セキュリティなどのCiscoのドメインを1つのエクスペリエンスにまとめる統合運用プラットフォームです。このワークショップの冒頭ですでに目にしているかもしれません。Cloud Control経由でObservability Cloudにアクセスすると、暗いヘッダーではなく明るいヘッダーが表示されます。

Splunk Observability Cloudのユーザー向けに、Cloud Controlは次の機能を提供します。

* Cloud ControlとObservability Cloudの間のシングルサインオンによる **統合ナビゲーション**。
* **Splunk APM** のサービスデータと **ThousandEyes** のネットワーク測定を組み合わせたアプリケーションである **Network App Impact**。アプリケーションの健全性とネットワークの健全性を並べて確認できます。
* アラートの **AIを活用した根本原因分析**。**Actions** タブでサポートされているアラートを選択すると、インシデントの期間が以前の正常な期間と比較されます。分析では、証拠が **ネットワークの問題**、**アプリケーションの問題**、**判断不能** のどれに最も合致するかが報告されます。

Astronomy Shopを思い出してください。ユーザーからチェックアウトが遅いという報告がありました。皆さんはRUM、APM、Logsを調べて、それが `v350.10` の無効なAPIトークンというアプリケーションの問題であることを突き止めました。

Cloud Controlでは、ネットワークエンジニアが逆の方向から同じ結論に到達できます。ネットワークの証拠（DNS、接続時間、TLSハンドシェイク、レイテンシー、パケットロス、ジッター）は正常なベースラインから変化していない一方で、アプリケーションのエラーとレイテンシーは増加しています。これはアプリケーションが原因であることを示しているため、ネットワークチームはインシデントをアプリケーションチームに引き継げます。

## AI Canvas

**AI Canvas** は、Cloud Control内で人とAIエージェントが一緒に調査するためのワークスペースです。1人がツールを切り替えながら調べるのではなく、キャンバスに各ドメインの関連データを集め、1つの共有されたライブビューにまとめます。

![Cisco Cloud Control AI Canvas with the Assistant conversation on the left and generated widgets from multiple domains on the canvas](../images/ai-canvas.webp)

AI Canvasでの調査は、通常次のように進みます。

1. **質問またはアラートから始めます。** 平易な英語で質問します。たとえば、*「ロンドンのユーザーにとってチェックアウトが遅いのはなぜか？ネットワーク、セキュリティスタック、サービスのどれが原因か？」* のように質問します。アラートやエピソードからキャンバスを開くこともでき、その場合はコンテキストがすでに読み込まれています。
2. **計画を確認します。** 推論モードでは、Canvasエージェントが、目的、アプローチ、確認するドメインを含むトラブルシューティング計画を提案します。エージェントが実行される前に、計画を **revise** または **approve** します。
3. **エージェントが並行して調査します。** ネットワーク、アプリケーション、セキュリティなど、ドメインごとの専門エージェントが同時に証拠を収集します。エージェントは、Splunkデータの検索や結果の説明など、Splunkのデータとスキルを利用できます。
4. **結果がウィジェットとして表示されます。** チャート、トポロジーマップ、テーブル、サマリーがキャンバスに追加されます。それぞれを掘り下げたり、配置を変更したり、エクスポートしたりできます。
5. **共同作業と引き継ぎを行います。** チームメイトが同じキャンバスに参加し、エージェントやほかのメンバーが行ったことを確認できます。検出結果、決定事項、承認されたアクションが調査とともに残るため、エスカレーションやシフト交代の後に最初からやり直す必要はありません。

![AI Canvas plan review, with Revise and Approve Plan options before the agents run](../images/ai-canvas-plan.webp)

## 今後の方向性

AI Canvasは、調査のあり方を変えます。

| 従来の調査 | AI Canvasを使った調査 |
| :--- | :--- |
| 各チームが自分のツールで調査する | ドメインをまたいだ1つの共有ワークスペース |
| チャットのスレッドや引き継ぎでコンテキストが失われる | 検出結果と決定事項が調査とともに残る |
| 人が証拠を集める | エージェントが並行して証拠を集め、人が確認して判断する |
| 大勢が集まる作戦室 | 少人数のチームと専門のAIエージェント |

{{% notice title="未来は明るい" style="info" icon="seedling" %}}
Cisco Cloud ControlとAI Canvasは新しい機能で、急速に進化しています。

最新情報については、[Splunk Observability CloudとCisco Cloud Controlのドキュメント](https://help.splunk.com/en/splunk-observability-cloud/splunk-observability-in-cisco-cloud-control/use-splunk-observability-cloud-with-cisco-cloud-control)を確認してください。
{{% /notice %}}

{{< quiz question="Astronomy Shopのシナリオでは、Cloud ControlのAIを活用した根本原因分析は、どのような結論を出す可能性が最も高いですか？" >}}
{{< quiz-option correct=true >}}アプリケーションの問題。ネットワークの測定値はベースラインのままで、支払いエラーが増加しているためです。{{< /quiz-option >}}
{{< quiz-option >}}ネットワークの問題。チェックアウトが遅かったためです。{{< /quiz-option >}}
{{< quiz-option >}}結論は出ない。Cloud ControlはSplunk APMのデータを使用できないためです。{{< /quiz-option >}}
{{< quiz-feedback >}}
遅さだけでは、問題がどこにあるかはわかりません。ネットワークとアプリケーションの証拠を正常なベースラインと比較すると、ネットワーク経路は正常で、失敗はpaymentサービスで発生していたことがわかります。
{{< /quiz-feedback >}}
{{< /quiz >}}
