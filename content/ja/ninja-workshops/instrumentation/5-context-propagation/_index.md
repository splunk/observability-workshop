---
draft: false
title: Context Propagation
linkTitle: Context Propagation
weight: 5
layout: chapter
time: 90 minutes
authors: ["Diana Omuoyo"]
description: プロキシやメッセージバスがW3C Trace Contextを落とすと、分散トレーシングは気づかないうちに途切れます。このワークショップでは、よくあるコンテキストと相関の断絶をいくつか含むサンプルのeコマースアプリケーションを使用します
aliases:
  - /ninja-workshops/20-context-propagation/
---

## 概要

このワークショップでは、天体観測機器のオンラインストアである **Cosmic Observatory Shop** をデプロイし、Splunk RUMとSplunk APMで計装します。

必要なW3Cヘッダーが次の **3つ** の層で取り除かれると、Service Mapとトレースが分断されることを確認します。

1. **エッジNGINXゲートウェイ** - W3Cトレースヘッダーを落とす（frontend-api → order API）
2. **Payment gatewayプロキシ** - 計装済みのNode.jsプロキシがヘッダーを落とす（frontend-api → payment API）
3. **RabbitMQメッセージバス** - payment → fulfillmentの非同期処理で、AMQPヘッダーにトレースコンテキストが含まれない

その後、これらの問題を修正し、すべてのサービス層とインフラストラクチャ層でエンドツーエンドのコンテキスト伝播を復元します。

## アーキテクチャ | 期待される結果

目標は、3つの層でのコンテキスト伝播の問題を解決し、断絶した状態

![servicemap1](./images/servicemap-b4.png)

から、完全に統合され相関の取れた状態にすることです。以下はプレースホルダー画像です。

![servicemap2](./images/servicemap-aft.png)
