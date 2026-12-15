---
title: 軽量な計装
linkTitle: 0. 軽量な計装
weight: 0
time: 5 minutes
---

収集するデータや、そこから得られる優れたインサイトについて説明する前に、まずSplunk Agent Observabilityがこのデータをどのように収集するのかを理解しましょう。

計装だけで1つのワークショップになるほどの内容なので、ここではごく簡単なコード例を使って、その仕組みを手短に見ていきます。

簡単に言えば、計装は次の方法で行えます。

* 最小限のコーディングで済む、すぐに使えるSplunk Agent Observability SDKを利用する
* 再利用性を最大化するために、OpenTelemetryを使用する
* Splunk Agent Observability APIと直接統合し、計装を完全に制御して、あらゆる開発言語をサポートする

> 必要なオブザーバビリティデータを収集するには、どの程度の労力が必要でしょうか？

それほど多くはありません。Splunk Agent ObservabilityのUIにログインすれば、ご自身で確認できます。
アクセスできるプロジェクト（E-Commerce Workshop）には空のエージェントストリームがあり、エージェントを計装する方法が記載されています。

![Project and agent stream selection](../_images/6/0_01_instrumentation.png)

このコード例で元のコードに加えた変更は、`openai` モジュールをOpenAIパッケージからではなく、Splunk Agent Observabilityパッケージからインポートするようにしたことだけです。追加されたコード行は、ターミナルにデバッグ情報を出力しているだけです。

このスクリプトからデータを収集するために必要なのは、この1行のコード変更だけです。サーバーアドレスや認証情報などの追加設定は、環境変数で管理します。

なお、テクノロジーごとに統合方法は異なります。Splunk Agent Observabilityは、主要なエージェント開発フレームワークとの簡単な統合を提供しています。

* A2A Protocol
* CrewAI
* Google ADK
* LangChain/LangGraph
* OpenAI
* OpenAI Agents SDK
* Microsoft Agent Framework
* Strands Agents
* *その他*

OpenTelemetryとOpenInferenceも包括的にサポートしています。

{{< checkpoint title="理解度チェック" >}}

OpenAIの `openai` モジュールではなく、Splunkの `openai` モジュールをインポートしたのはなぜでしょうか？

{{< details summary="ここをクリックして回答を表示" >}}
Splunk Agent Observability SDKパッケージには、必要な計装コードをすべて含む `openai` モジュールがあります。これにより、OpenAIパッケージが提供する機能に影響を与えることなく、計装のプロセスを大幅に簡素化できます。
{{< /details >}}
