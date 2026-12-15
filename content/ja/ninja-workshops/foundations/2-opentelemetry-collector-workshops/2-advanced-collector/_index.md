---
title: Advanced OpenTelemetry Collector
description: ホストにインストールしたOpenTelemetry Collectorの設定を確認し、変更する練習をします。
weight: 2
type: chapter
authors: ["Robert Castley", "Charity Anderson", "Pieter Hagen", "Geoff Higginbottom", "Kyle Wang", "Antoine Toulme"]
time: 55 minutes
aliases:
  - /conf/3-obs1184/
---

このワークショップでは、LinuxホストまたはApple silicon Macで、Splunk Distribution of the OpenTelemetry Collectorを1つ **エージェントモード** で実行します。Collectorはサンプルのトレースを受信し、サンプルのログを読み取り、ホストメトリクスを収集します。次に、OTel Collector Config Builderを使って、データがCollectorから送信される前にデータを改善します。

## ワークショップの概要

このワークショップでは、次のことを行います。

- バージョン `0.161.0` のCollectorを、1つのCollectorプロセスとして実行します。
- トレースとログを生成し、ホストメトリクスを収集します。
- 3つのシグナルすべてをローカルで確認し、利用できる場合はSplunk Observability Cloudでも確認します。
- `agent_config.yaml` をアップロードし、OTel Collector Config Builderで確認します。
- ノイズとなるスパンをフィルタリングし、機密性の高い属性を保護し、ログを変換します。
- 完成した設定をダウンロードしてCollectorに適用し、結果を確認します。

第6章では、ワークショップの後も学習を続けるための方法をさらに紹介しています。
