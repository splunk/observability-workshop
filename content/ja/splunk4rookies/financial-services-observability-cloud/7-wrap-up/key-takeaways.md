---
title: 主なポイント
linkTitle: 1. 主なポイント
weight: 1
---

このワークショップでは、Splunk Observability CloudとOpenTelemetryのシグナル（**メトリクス**、**トレース**、**ログ**）を組み合わせることで、平均検出時間（**MTTD**）と平均解決時間（**MTTR**）をどのように短縮できるかを見てきました。

* メインのユーザーインターフェイスとそのコンポーネント（*Landing、Infrastructure、APM、Log Observer、Dashboard* の各ページ）について理解を深め、*Settings* ページも少し確認しました。
* 時間に応じて *Infrastructure* の演習を行い、Kubernetes Navigatorで使用される *Metrics* を確認し、Kubernetesクラスター上で見つかった関連サービスを確認しました。

![Kubernetes](../images/infra-k8s.webp)

* ユーザーが何を体験しているかを把握し、APMを使用して、特に長い読み込み時間とエラーのトラブルシューティングを行いました。そのトレースをフロントエンドからバックエンドまでたどり、ログエントリまで到達しました。
APMの *Dependency map* とBreakdownなどのツールを使用して、問題の原因を突き止めました。

![apm](../images/apm.webp)

* APMの *Tag Spotlight* を使用して、パフォーマンスの問題とエラーの影響範囲を把握し、傾向とコンテキストを検出しました。APMの *Trace waterfall* で *Span* を掘り下げ、サービス間のやり取りを確認してエラーを見つけました。

![tag and waterfall](../images/tag-spotlight-waterfall.webp)

* *Related content* 機能を使用して、*Trace* から、その *Trace* に関連する *Logs* へのリンクを直接たどり、フィルターを使って問題の正確な原因まで掘り下げました。

![logs](../images/log.webp)

* 最後の演習では、開発者とSREのためにTV画面に表示し続けるヘルスダッシュボードを作成しました。

![synth and TV](../images/synth-tv.webp)
