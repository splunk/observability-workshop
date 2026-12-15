---
title: 6. まとめと持ち帰り演習
linkTitle: 6. 持ち帰り演習
weight: 9
time: 3 minutes
---

![Well done](../images/welldone.webp)

Config Builderを使って、ノイズの多いスパンのフィルタリング、機密属性の保護、ログの変換を行いました。続いて完成した設定を適用し、結果を検証しました。クラウドへのエクスポートを有効にした場合は、Splunk Observability Cloudでトレースとメトリクスも確認しました。

## 持ち帰り演習

{{% expand title="Splunk Platformにログを送信する" %}}

Splunk Observability Cloudの無料組織には、Splunk PlatformのHECエンドポイントは含まれていません。別途、本番ではないSplunk EnterpriseまたはSplunk Cloud Platformの環境を使用してください。

1. 本番ではないSplunk Platformインスタンスに合わせて、`SPLUNK_HEC_URL` と `SPLUNK_HEC_TOKEN` を設定します。設定には、[`splunk_hec` エクスポーター](https://help.splunk.com/en/splunk-observability-cloud/manage-data/splunk-distribution-of-the-opentelemetry-collector/get-started-with-the-splunk-distribution-of-the-opentelemetry-collector/collector-components/exporters/splunk-hec-exporter)がすでに定義されています。
2. デフォルトの `logs` パイプラインは、すでに `splunk_hec` と `splunk_hec/profiling` を使用しています。HECの環境変数を設定したら、OTLPまたはFluent Forwardでログを送信します。引用文の演習を再利用するには、既存の `file_log/quotes` レシーバーと `transform` プロセッサーをこのパイプラインに追加します。
3. 環境が要件を満たしている場合は、[Splunk Log Observer Connect](https://help.splunk.com/splunk-observability-cloud/manage-data/view-splunk-platform-logs/introduction-to-splunk-log-observer-connect) を設定し、メトリクスやトレースと並べてログを調査します。

この演習では、本番ではない認証情報とデータだけを使用してください。

{{% /expand %}}

{{% expand title="AlwaysOn Profilingを追加する" %}}

サポートされているアプリケーションを計装し、[Splunk APM AlwaysOn Profilingへのデータの取り込み](https://help.splunk.com/en/splunk-observability-cloud/monitor-application-performance/alwayson-profiling/get-data-into-splunk-apm-alwayson-profiling)の手順に従います。

{{% /expand %}}

{{% expand title="トレースのポリシーを強化する" %}}

- Amexのパターンを追加して、秘匿化のテストを繰り返します。[Redaction Processorのドキュメント](https://help.splunk.com/splunk-observability-cloud/manage-data/splunk-distribution-of-the-opentelemetry-collector/get-started-with-the-splunk-distribution-of-the-opentelemetry-collector/collector-components/processors/redaction-processor)を参照してください。
- ノイズの多いスパンを正確に指定する条件をもう1つ追加します。[Filter Processorのドキュメント](https://help.splunk.com/en/splunk-observability-cloud/manage-data/manage-sensitive-data/sanitize-data-with-opentelemetry-collector-processors/filter-processor)を参照してください。

{{% /expand %}}

{{% notice title="Config Builderの結果を保存しておく" style="note" %}}
最終的な `agent_config.yaml` は、シークレットを含めずに保存してください。ワークショップ以外で使用する前に、コンポーネントのサポート状況、認証情報、ネットワークアクセス、プロセッサーの順序、データ量を確認してください。
{{% /notice %}}
