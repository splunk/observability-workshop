---
title: Splunk Agent Observability in O11y Cloud
linkTitle: Splunk Agent Observability in O11y Cloud
weight: 5
layout: chapter
time: 2 hours
authors: ["Denis Abrantes", "Derek Mitchell", "Sam Goldfield", "Tim Hard"]
description: エージェント型 AI アプリケーションの内部を可視化します。Splunk Agent Observability（powered by Galileo）を使って、アプリケーションを計装し、エージェントの動作をトレース・評価し、新たな問題を浮かび上がらせ、ランタイムでガードレールを適用します。
draft: false
hidden: true
product: "Observability Cloud"
---

エージェント型AIアプリケーションは、自ら考え、計画し、行動します。その自律性こそが強力さの源であり、同時に信頼を難しくしている要因でもあります。エージェントが推論の末に誤った答えにたどり着いたり、間違ったツールを呼び出したり、ハルシネーションを起こしたり、機密データを漏らしたりしたとき、*そもそもどこを見ればよいのでしょうか？*

Galileoを基盤とする **Splunk Agent Observability** が、このギャップを埋めます。開発から本番までエージェントのライフサイクル全体にわたるオブザーバビリティを提供し、エージェントが実際に何をしたかを確認し、その出来を測定し、ユーザーより先に障害を捉え、ランタイムで安全な動作を強制できるようにします。

> [!splunk] **シナリオ**
> **Careful Health Provider** は、薬に関する患者の質問に答え、患者レコードを検索するエージェント型 AI ヘルスケアアシスタントをリリースしようとしています。インフラストラクチャとアプリケーションパフォーマンスについてはすでに強力なオブザーバビリティを備えていますが、エージェント型システムは新しい種類のリスクをもたらします。予測できない推論、ハルシネーション、コストの急増、機密データの露出です。患者に処方量の *2倍* を服用するよう伝えるような誤った回答が1つあるだけで、ニュースの見出しになりかねません。このワークショップでは、*皆さん自身* が Careful Health Provider を手助けし、このリスクに先手を打ちます。

このハンズオンワークショップでは、**Streamlit**、**LangGraph**、**PostgreSQL/pgvector** で構築された動作するヘルスケアアシスタントを使い、段階的にオブザーバビリティ、測定可能性、安全性を備えたものにしていきます。

{{< objectives title="学習内容" >}}

* アプリケーションを **計装** してトレースをキャプチャし、各エージェントリクエストで何が起きたかを正確に確認します。
* エージェントの動作を **トレースして調査** し、複雑なマルチステップのワークフローでエラーの根本原因を特定します。
* **すぐに使える品質メトリクスを有効に** してエージェントのインタラクションを評価し、ハルシネーションやツール選択エラーなどの異常をすばやく見つけます。
* **Signals で新たな問題を浮かび上がらせ**、評価や手作業の調査では見つけにくいエージェントの障害パターンを自動的に検出します。
* **ランタイムでガードレールを適用** し、ポリシー違反、機密データの露出、安全でないプロンプトや応答を検出して対処します。ブロック *または* ステアリングで対処できます。

{{< /objectives >}}

{{% notice title="Splunk Agent Observability, powered by Galileo" style="info" %}}

Splunk Agent Observabilityは、開発から本番まで、エージェントのライフサイクルにオブザーバビリティをもたらします。

* **正確な評価**: 高精度な評価と、すぐに使えるメトリクスとカスタムメトリクスの両方を使って、エージェント、出力、RAGの品質を評価します。
* **即座の可視化**: 複雑なマルチステップのエージェントワークフロー全体にわたって、エラーの根本原因を確認できます。
* **ランタイムガードレール**: ハルシネーション、プロンプトインジェクション、安全性の違反を、ユーザーに届く前にブロックします。

{{% /notice %}}

{{% notice style="info" title="主なリファレンス" %}}

* [Galileo ドキュメント](https://docs.galileo.ai/)
* [Galileo クイックスタート](https://docs.galileo.ai/getting-started/quickstart)
* [Galileo LangChain インテグレーション](https://docs.galileo.ai/sdk-api/third-party-integrations/langchain/langchain)

{{% /notice %}}
