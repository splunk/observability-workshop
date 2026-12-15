---
title: 2. 耐障害性の組み込み
linkTitle: 2. 耐障害性の強化
time: 10 minutes
weight: 4
---

OpenTelemetry Collectorの [**FileStorage Extension**](https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/19bc7d6ee854c0c1b5c97d8d348e5b9d1199e8aa/extension/storage/filestorage/README.md) は、より耐障害性の高いテレメトリパイプラインを構築するための重要なコンポーネントです。Collectorは転送中のデータを確実にチェックポイントし、リトライを効率的に管理し、貴重なテレメトリを失うことなく一時的な障害に適切に対処できるようになります。

FileStorageを有効にすると、Collectorは中間状態をディスクに永続化できます。これにより、ネットワークの切断、バックエンドの停止、Collectorの再起動が発生しても、トレース、メトリクス、ログは失われません。つまり、ネットワーク接続が切れたりバックエンドが一時的に利用できなくなったりしても、Collectorはテレメトリの受信とバッファリングを続け、接続が回復すると途切れることなく送信を再開します。

FileStorage Extensionをパイプラインに組み込むことで、接続が不安定になりうる環境でも、オブザーバビリティスタックの耐久性を高め、質の高いテレメトリの取り込みを維持できます。
{{% notice note %}}

この仕組みがメトリクスに有効なのは、接続の停止が最大15分程度の短時間で済む場合です。停止がこれを超えると、データポイントの順序が乱れないようにSplunk Observability Cloudがデータをドロップすることがあります。

ログについては、今後のSplunk OpenTelemetry Collectorのリリースで、エンタープライズ向けの完全なソリューションを実装する計画があります。

{{% /notice %}}
