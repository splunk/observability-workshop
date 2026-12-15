---
title: コードプロファイリング - Payment サービス
linkTitle: 5. コードプロファイリング
weight: 5
---

## 1. Payment サービスの AlwaysOn Profiling

**AlwaysOn Profiling** はSplunk Distribution of OpenTelemetry Collectorの機能で、コードを変更することなく、サービスのCPUとメモリのプロファイリングデータを収集できます。サービスのパフォーマンス問題のトラブルシューティングに役立ちます。AlwaysOn Profilingには次のようなメリットがあります。

* アプリケーションを継続的にプロファイリングできます。一度有効にすると、プロファイラーは常に動作し続けます。
* コードのパフォーマンスに関するコンテキストを収集し、トレースデータと関連付けられます。
* アプリケーションのメモリ使用量とガベージコレクションを調べられます。
* サービスのパフォーマンスに影響するコードのボトルネックを分析できます。
* クラウドリソースのスケールアップが必要になる原因となる非効率な部分を特定できます。

`opentelemetry-demo-paymentservice` を選択した状態で **AlwaysOn Profiling** をクリックし、このサービスのコードプロファイリングデータを表示します。

![AlwaysOn Profiling](../images/alwayson-profiling.png)

ここでは、`paymentservice` サービスのCPUとメモリのプロファイリングデータを確認できます。**Service** ドロップダウンから `opentelemetry-demofrontend` サービスを選択すると、`frontend` サービスのCPUとメモリのプロファイリングデータも確認できます。

![Profiling Service](../images/profiling-service.png)
