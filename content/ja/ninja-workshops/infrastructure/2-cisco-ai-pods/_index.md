---
title: Cisco AI Pods のモニタリング
weight: 1
time: 60 minutes
authors: ["Derek Mitchell"]
description: Red Hat OpenShift に OpenTelemetry Collector をデプロイして Prometheus 経由で Cisco AI Pod のメトリクスをスクレイプし、LLM を呼び出す Python サービスをトレースします。
aliases:
  - /ninja-workshops/14-cisco-ai-pods/
product: "Observability Cloud"
---

**Cisco の AI 対応 PODs** は、ハードウェアとソフトウェアの最高の技術を組み合わせ、多様なニーズに合わせた堅牢でスケーラブルかつ効率的なAI対応インフラストラクチャを構築します。

**Splunk Observability Cloud** は、このインフラストラクチャ全体と、このスタック上で実行されるすべてのアプリケーションコンポーネントに対する包括的な可視性を提供します。

Cisco AI POD環境向けにSplunk Observability Cloudを構成する手順は[完全に文書化されています](https://github.com/signalfx/splunk-opentelemetry-examples/tree/main/collector/cisco-ai-ready-pods)。

ただし、インストール手順を練習するためにCisco AI POD環境にアクセスできるとは限りません。

このワークショップでは、実際のCisco AI PODにアクセスすることなく、Splunk Observability CloudでCisco AI PODsをモニタリングするために使用されるいくつかの技術をデプロイし、操作するハンズオン体験を提供します。以下の内容が含まれます。

* Red Hat OpenShiftクラスターへの **OpenTelemetry Collector** のデプロイを練習します。
* インフラストラクチャメトリクスを取り込むために、コレクターに **Prometheus** レシーバーを追加する練習をします。
* クラスターへの **Weaviate** ベクトルデータベースのデプロイを練習します。
* 大規模言語モデル（LLM）と連携するPythonサービスを **OpenTelemetry** で計装する練習をします。
* LLMと連携するアプリケーションのトレースでOpenTelemetryがキャプチャする詳細情報を理解します。

> [!NOTE]
> ワークショップセットアップセクションは、ワークショップ主催者のみが実行する必要があります
