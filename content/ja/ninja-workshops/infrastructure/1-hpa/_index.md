---
title: Kubernetes における Horizontal Pod Autoscaling の監視
linkTitle: Horizontal Pod Autoscaling
description: Splunk OpenTelemetry Collector で Kubernetes の HPA を監視し、スケールアップとスケールダウンのイベントをリアルタイムで確認します。
weight: 1
authors: ["Robert Castley"]
time: 45 minutes
aliases:
  - /ninja-workshops/2-hpa/
product: "Observability Cloud"
---

このハンズオンワークショップでは、Splunk OpenTelemetry Collectorを使用してKubernetes Horizontal Pod Autoscaling (HPA) を監視する方法を学びます。Apacheアプリケーションとロードジェネレーターをデプロイしてオートスケーリングイベントをトリガーし、スケーリングのライフサイクル全体を観察します。

実践的な演習を通じて、OpenTelemetryレシーバー、Kubernetes Namespaces、ReplicaSets、HPAのメカニズムを探求しながら、すべてをSplunk Observability Cloudで監視します。Kubernetes Navigatorの使い方をマスターし、カスタムダッシュボードを構築し、メトリクスとイベントを分析し、スケーリングアクティビティに対するアラートを設定するディテクターを構成します。

このワークショップでは、Splunkが事前設定済みのAWS/EC2上のUbuntu Linuxインスタンスを用意しています。

ワークショップで使用するインスタンスにアクセスするには、ワークショップリーダーから提供されるURLにアクセスしてください。
