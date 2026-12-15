---
title: Splunk Observability Cloud によるエージェント型 AI アプリケーションの監視
linkTitle: Splunk Observability Cloud によるエージェント型 AI アプリケーションの監視
weight: 1
layout: chapter
time: 45 minutes
authors: ["Derek Mitchell"]
description: このハンズオンワークショップでは、Splunk Observability Cloud を使用してエージェント型 AI アプリケーションを監視する方法を紹介します。OpenTelemetry Collector のデプロイ、LangChain を使用した Python アプリケーションの計装、品質の問題やセキュリティリスクを特定するための LLM インタラクションの評価設定について学びます。
aliases:
  - /ninja-workshops/18-agentic-ai/
product: "Observability Cloud"
draft: false
hidden: true
---

**Splunk Observability for AI** は、AI アプリケーションスタックのパフォーマンス、品質、セキュリティ、
コストを監視します。以下の機能が含まれます

* **AI Agent Monitoring** - LLM およびエージェント型アプリケーションのパフォーマンス、品質、セキュリティ、コストを監視します。
* **AI Infrastructure Monitoring** - AI インフラストラクチャの健全性、可用性、消費量（使用量）を監視します。

このワークショップでは、Splunk Observability Cloud でこれらの機能をデプロイし、活用するためのハンズオン体験を提供します。以下の内容が含まれます

* **Azure** アカウントを **Splunk Observability Cloud** に接続して、AI インフラストラクチャ関連のメトリクスを取得する方法を理解します。
* AI インフラストラクチャに関連するすぐに使える**ダッシュボード**と**ナビゲーター**を探索します。
* **LangChain** と **LangGraph** で構築されたエージェント型 AI アプリケーションの**アーキテクチャ**を確認します。
* エージェント型 AI アプリケーションをデプロイし、**OpenTelemetry** で**計装**する練習をします。
* Splunk Observability Cloud で**メトリクス、トレース、ログ**を使用してエージェントのパフォーマンスを理解する方法を探索します。
* エージェント型 AI アプリケーションを変更して**ツールコール**と**エージェント**を使用する練習をします。
* アプリケーションに**品質の問題**を追加し、**セマンティック品質評価**を使用して Splunk Observability Cloud で検出する練習をします。
* アプリケーションに **AI Defense の計装**と**セキュリティリスク**を追加し、Splunk Observability Cloud で検出する練習をします。

{{% notice title="Tip" style="primary"  icon="lightbulb" %}}
このワークショップを最も簡単にナビゲートする方法は以下のとおりです

* このページの右上にある左右の矢印（**<** | **>**）を使用する
* キーボードの左（◀️）と右（▶️）カーソルキーを使用する
  {{% /notice %}}
