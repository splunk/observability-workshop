---
title: AWS Lambda関数の分散トレーシング
linkTitle: Lambdaトレーシング
description: AWS Kinesis ストリームで接続された AWS Lambda のプロデューサーとコンシューマーにまたがる分散トレースを構築します。
weight: 2
authors: ["Kate Hymers", "Guy-Francis Kono", "Updates: Bill Grant"]
time: 45 minutes
aliases:
  - /ninja-workshops/6-lambda-kinesis/
---

このワークショップでは、AWS Kinesisを介してメッセージを生成・消費する、AWS Lambda上の小規模なサーバーレスアプリケーションに対して分散トレースを構築する方法を学びます。

まず、OpenTelemetryの自動計装がどのようにトレースをキャプチャし、選択した宛先にエクスポートするかを確認します。

次に、手動計装によってコンテキスト伝播を有効にする方法を見ていきます。

このワークショップのために、SplunkはAWS/EC2上のUbuntu Linuxインスタンスを事前に構成しています。このインスタンスにアクセスするには、ワークショップインストラクターが提供するURLにアクセスしてください。
