---
title: Lambda と Kinesis での分散トレースの構築
linkTitle: Lambda トレーシングと Kinesis
description: AWS Lambda 上で動作する小規模なサーバーレスアプリケーションに対して、AWS Kinesis を介したメッセージの送受信で分散トレースを構築する方法を学びます。
weight: 6
authors: ["Katie Hymers"]
time: 45 minutes
hidden: true
---

このワークショップでは、AWS Lambda上で動作し、AWS Kinesisを介してメッセージを送受信する小規模なサーバーレスアプリケーションで、分散トレースがどのように構築されるかを学びます。

自動計装と手動の手順を組み合わせ、Kinesisストリームに格納するRecordを介してProducer関数のコンテキストをConsumer関数に強制的に送信する方法を確認します。

このワークショップのために、Splunkは設定済みのUbuntu LinuxインスタンスをAWS/EC2上に用意しています。

ワークショップで使用するインスタンスにアクセスするには、ワークショップリーダーから提供されたURLにアクセスしてください。
