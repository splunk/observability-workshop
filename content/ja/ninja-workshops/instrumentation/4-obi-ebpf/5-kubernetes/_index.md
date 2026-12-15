---
title: "Phase 3: Kubernetes"
linkTitle: 5. Kubernetes
weight: 5
type: chapter
time: 25 minutes
description: 同じ3つのサービスを Kubernetes にデプロイし、OBI DaemonSet を追加して完全な分散トレーシングを実現します。コード変更不要という点は同じまま、エンタープライズグレードのオーケストレーションで実行します。
---

このフェーズでは、Phase 2とまったく同じ「素の」アプリケーションコードを使用し、[Splunk OTel Collector Helm chart](https://github.com/signalfx/splunk-otel-collector-chart) を使ってKubernetesにデプロイします。

CollectorはHelmを通じてデプロイされ、OBIは `obi.enabled=true` という単一のフラグで有効化されます。これにより、すべてのノードのすべてのPodを計装するOBI DaemonSetがデプロイされます。
