---
title: はじめに
linkTitle: 1. はじめに
weight: 1
authors: ["Tim Hard"]
time: 3 minutes
draft: false
---

この _**技術的な**_ Optimize Cloud Monitoring Workshopでは、[軽量な](https://k3s.io/) Kubernetes[^1] クラスターをベースにした環境を構築します。

ワークショップのモジュールを簡単に進められるよう、事前に設定済みのAWS/EC2インスタンスを用意しています。

このインスタンスには、Splunk OpenTelemetry Connector[^2] と、マイクロサービスベースのOpenTelemetry Demo Application[^3] をKubernetesにデプロイするために必要なソフトウェアがすべて事前に設定されています。このアプリケーションはOpenTelemetryで計装されており、メトリクス、トレース、スパン、ログを送信します。

このワークショップでは、データ収集を標準化するメリット、チーム間でコンテンツを再利用する方法、メトリクスとログの相関、アラートを発報するディテクターの作成について紹介します。これらの技術ワークショップを終えるころには、Splunk Observability Cloudの主要な機能をよく理解できているはずです。

事前に設定済みの [AWS/EC2 インスタンス](./1-access-ec2/) へのアクセス方法は次のとおりです。

![Splunk Architecture](../images/architecture.png)

[^1]: [**Kubernetes**](https://kubernetes.io/docs/concepts/overview/what-is-kubernetes/) は、コンテナ化されたワークロードとサービスを管理するための、ポータブルで拡張性のあるオープンソースのプラットフォームです。宣言的な構成と自動化の両方を容易にします。
[^2]: [**OpenTelemetry Collector**](https://opentelemetry.io/) は、テレメトリデータを受信、処理、エクスポートするためのベンダーに依存しない実装を提供します。また、オープンソースのテレメトリデータ形式（Jaeger、Prometheusなど）をサポートし、複数のオープンソースまたは商用のバックエンドに送信するために、複数のエージェントやコレクターを実行、運用、保守する必要がなくなります。
[^3]: [**OpenTelemetry Demo Application**](https://opentelemetry.io/docs/demo/) は、実環境に近い環境でOpenTelemetryの実装を示すことを目的とした、マイクロサービスベースの分散システムです。
