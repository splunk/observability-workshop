---
title: OBI と eBPF によるゼロコード APM
linkTitle: OBI によるゼロコード APM
weight: 4
time: 90 minutes
authors: ["Jeremy Hicks"]
description: OpenTelemetry eBPF Instrumentation (OBI) がコードを一切変更せずにアプリケーションへ完全な分散トレーシングを追加し、Splunk Observability Cloud にテレメトリを送信する方法を体験するハンズオンワークショップです。
aliases:
  - /ninja-workshops/16-obi-ebpf/
---

このワークショップでは、**OpenTelemetry eBPF Instrumentation (OBI)** のパワーを体験します。OBIは、Linuxカーネルから直接サービスを計装する、コード変更不要のアプリケーションパフォーマンスモニタリング手法です。

3つのフェーズを順に進めていきます。各フェーズは前のフェーズを基に構築されています

- **Phase 0 -- Python ウォームアップ**: ホスト上で素のPythonアプリを実行します。OBIバイナリを使用してカーネルからAPMトレーシングを追加します -- SDKもコード変更も不要です。
- **Phase 1 -- Docker (OBI 導入前)**: 3つのポリグロットマイクロサービス (Node.js + Go + Go) をDocker Composeでデプロイします。APMが空であることを確認します。
- **Phase 2 -- Docker (マジック)**: OBIコンテナを1つ追加します。3つのサービスすべてにわたる完全な分散トレースがSplunk APMに表示されます。コード変更はゼロです。
- **Phase 3 -- Kubernetes**: 同じサービスをK8sにデプロイし、Splunk OTel Collector Helm chartを使用します。1つのフラグでOBIを有効化します。同じコード変更不要のトレーシングを、エンタープライズグレードのオーケストレーションで実現します。

```text
Phase 0:  Python (:5150) ──── instrumented by OBI binary on host

Phase 1:  Frontend (Node.js :3000) → Order-Processor (Go :8080) → Payment-Service (Go :8081)
          ↑ infrastructure metrics only, APM is empty

Phase 2:  Same three services + one OBI container
          ↑ full distributed traces, zero code changes

Phase 3:  Same services on Kubernetes + Splunk OTel Collector Helm chart + obi.enabled=true
          ↑ same tracing, scales to any cluster
```
