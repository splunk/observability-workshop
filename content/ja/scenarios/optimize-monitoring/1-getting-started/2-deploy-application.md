---
title: OpenTelemetry Demo Applciation のデプロイ
linkTitle: 1.2 OpenTelemetry Demo Application のデプロイ
weight: 3
authors: ["Tim Hard"]
time: 10 minutes
draft: false
---

## はじめに

このワークショップでは、Kubernetes上で動作する **OpenTelemetry Demo Application** を使用します。このアプリケーションはオンライン小売業者向けのもので、さまざまな言語で書かれた十数を超えるサービスで構成されています。このアプリケーションからはメトリクス、トレース、ログが収集されていますが、このワークショップでは主に、**Splunk Observability Cloud** を使ってインフラストラクチャをより効率的に監視する方法に焦点を当てます。

## 前提条件

* セクション [1.1 AWS/EC2 インスタンスへのアクセス](./1-access-ec2) で提供されたEC2インスタンスにアクセスできること

## 初期手順

初期セットアップは、EC2インスタンスのコマンドラインで次の手順を実行して完了できます。

``` bash
cd ~/workshop/optimize-cloud-monitoring && \
./deploy-application.sh
```

好きな都市を入力するよう求められます。これはOpenTelemetry Collectorの設定で **カスタムタグ** として使用され、オブザーバビリティデータにコンテキストを簡単に追加できることを示します。

{{% notice title="注意" style="info" %}}
カスタムタグについては、このワークショップの [データ収集の標準化](../standardize_data_collection/) セクションで詳しく説明します。
{{% /notice %}}

![Enter Favorite City](../../images/favorite-city.png?width=40vw)

**これでアプリケーションが実行され、Splunk Observability Cloud にデータを送信しているはずです。次のセクションでデータを詳しく見ていきます。**
