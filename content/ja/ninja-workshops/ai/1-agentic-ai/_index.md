---
title: エージェント型 AI アプリケーションの監視
linkTitle: エージェント型 AI アプリケーションの監視
weight: 1
layout: chapter
time: 45 minutes
authors: ["Derek Mitchell"]
description: LangChain ベースのエージェント型 AI アプリケーションを OpenTelemetry で計装し、Splunk Observability Cloud を使用して品質の問題や AI のセキュリティリスクを可視化します。
aliases:
  - /ninja-workshops/18-agentic-ai/
product: "Observability Cloud"
draft: false
hidden: true
---

**Splunk Observability for AI** は、AIアプリケーションスタックのパフォーマンス、品質、セキュリティ、
コストを監視します。以下の機能が含まれます。

* **AI Agent Monitoring** - LLMおよびエージェント型アプリケーションのパフォーマンス、品質、セキュリティ、コストを監視します。
* **AI Infrastructure Monitoring** - AIインフラストラクチャの健全性、可用性、消費量（使用量）を監視します。

このワークショップでは、Splunk Observability Cloudでこれらの機能をデプロイし、活用するためのハンズオン体験を提供します。以下の内容が含まれます。

* **Azure** アカウントを **Splunk Observability Cloud** に接続して、AIインフラストラクチャ関連のメトリクスを取得する方法を理解します。
* AIインフラストラクチャに関連するすぐに使える**ダッシュボード**と**ナビゲーター**を探索します。
* **LangChain** と **LangGraph** で構築されたエージェント型AIアプリケーションの**アーキテクチャ**を確認します。
* エージェント型AIアプリケーションをデプロイし、**OpenTelemetry** で**計装**する練習をします。
* Splunk Observability Cloudで**メトリクス、トレース、ログ**を使用してエージェントのパフォーマンスを理解する方法を探索します。
* エージェント型AIアプリケーションを変更して**ツールコール**と**エージェント**を使用する練習をします。
* アプリケーションに**品質の問題**を追加し、**セマンティック品質評価**を使用してSplunk Observability Cloudで検出する練習をします。
* アプリケーションに **AI Defense の計装**と**セキュリティリスク**を追加し、Splunk Observability Cloudで検出する練習をします。
