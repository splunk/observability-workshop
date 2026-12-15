---
title: まとめ
linkTitle: 9. まとめ
weight: 9
type: chapter
time: 5 minutes
description: Splunk Agent Observabilityワークショップを完了しました。おめでとうございます。
---

おめでとうございます、**Splunk Agent Observability** ワークショップを完了しました！

Careful Health Providerのエージェント型ヘルスケアアシスタントを、患者に薬の倍量服用を静かに指示してしまうブラックボックスから、可視化、測定、ガバナンスが可能なシステムへと変革しました。

## 達成したこと

* すべてのエージェントインタラクションをトレースするためにアプリケーションを **計装** しました。
* エラーの根本原因を迅速に特定するためにエージェントの動作を **トレースおよび調査** しました。
* ハルシネーションやツール選択エラーを自動的に検出するために **エバリュエーターを有効化** しました。
* 測定しようと思わなかった繰り返し発生する障害パターン、つまり未知の未知を表面化するために **Signals を使用** しました。
* 危険なアクションをブロックし、安全でない回答を実行時に安全な方向へ導くために **ガードレールを追加** しました。

## なぜSplunk Agent Observabilityなのか

Splunk Agent Observabilityは、従来のインフラストラクチャおよびAPMモニタリングでは見えないAIの信頼性ギャップを埋めます。

* **正確で低コストな評価**: 専用のLuna SLMがハルシネーション、バイアスなどを検出し、*すべての* トラフィックをスコアリングできる手頃なコストで実現します。
* **AIスタック全体のエンドツーエンドの可視性**: エージェント、モデル、ベクターデータベース、プロキシなどを一箇所で観測できます。
* **組み込みのランタイムセキュリティとプライバシーのガードレール**: 不正確で有害な動作を顧客に届く前にブロックします。

また、Splunk Observabilityの一部であるため、エージェントのテレメトリはインフラストラクチャ、APM、ログデータと同じ場所に存在します。スタック全体を1つのプラットフォームで管理できます。

## 次のステップ

* 独自の障害モードに合わせたカスタム **エバリュエーター** と **Signals** を追加します。
* 推測をエビデンスに置き換え、リリース前のリグレッションを防止するために **Experiments** を実行します。
* 自動リリースゲートとしてexperimentsをCI/CDに組み込みます。
* プロンプトインジェクション、PII漏洩、スコープ制御など、より多くのステップにガードレールを拡大します。
* よりクリーンな分離のために、異なるワークロードを専用のエージェントストリームにルーティングします。

## 参考資料

* [Splunk Agent Observabilityドキュメント](https://agent-observability-docs.splunk.com/what-is-splunk-agent-observability)
* [Splunk Agent Observabilityクイックスタート](https://agent-observability-docs.splunk.com/getting-started/quickstart)
* [Splunk Agent Observability LangChain統合](https://agent-observability-docs.splunk.com/sdk-api/third-party-integrations/langchain/langchain)

![Congratulations on completing the workshop](../images/Splunk-dancing-buttercup-GIF-103.gif?width=30vw)

{{< checkpoint title="ワークショップ完了 -- **お疲れ様でした！**" >}}
