---
title: Uptime テスト
linkTitle: 1. Uptime テスト
weight: 1
time: 5 minutes
---

## はじめに

エンドポイントの可用性を監視する最も簡単な方法は、[Uptime テスト](https://docs.splunk.com/observability/en/synthetics/uptime-test/uptime-test.html)です。この軽量なテストは、内部からでも世界各地の外部からでも、最短で毎分実行できます。最も簡単に（そして最も安価に！）セットアップできるテストであり、最も重要なエンドポイントやポートの可用性の監視に最適なので、ここから始めましょう。

## 前提条件

- テスト対象となる、パブリックにアクセス可能なHTTP(S) エンドポイント
- Splunk Observability Cloudへのアクセス
