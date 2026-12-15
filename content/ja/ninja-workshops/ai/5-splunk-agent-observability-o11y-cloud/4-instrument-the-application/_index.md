---
title: アプリケーションの計装
linkTitle: 4. アプリケーションの計装
weight: 4
time: 10 minutes
---

キャプチャしていないものは観測できません。この章では、アシスタントに **Splunk Agent Observability** のトレーシングを追加し、すべてのユーザーターンがトレースになり、LLMとツールの呼び出しごとにネストされたスパンが記録されるようにします。しかも、エージェントを書き換える必要はありません。

{{% notice title="ペルソナ" style="orange" icon="user" %}}

Careful Health Providerの **AIエンジニア** として、最小限のコード変更とメンテナンスで、エージェントの意思決定をエンドツーエンドで可視化したいと考えています。すべてのステップを手作業で計装する代わりに、グラフレベルで1つのLangChainコールバックをアタッチし、Splunk Agent Observabilityにツリー全体を自動的にキャプチャさせます。

{{% /notice %}}

> [!splunk] 計装は驚くほど軽量です。Splunk Agent Observabilityのコールバックは、LangChainの標準的なコールバックハンドラーです。
> LangGraphの実行にアタッチするだけで、プロンプト、レスポンス、モデル名、トークン使用量、タイミング、スパンのネストを自動的にキャプチャします。

{{% notice title="作業場所" style="info" %}}

この章では `~/workshop/healthcare-assistant/2-app-with-instrumentation` フォルダーで作業します。

{{% /notice %}}

サブセクションに進み、SDKの追加、コールバックのアタッチ、トラフィックの生成を行います。
