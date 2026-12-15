---
title: 3. Splunk APM で確認する
weight: 3
---

## Splunk APM を確認する

{{% exercise %}}

1. Splunk Observability Cloudで **APM** に移動します。
2. サービス名 `warmup-app` でフィルタリングします。
3. `/hello` エンドポイントのトレースが表示されるはずです。
**注意: 最初のトレースが取り込まれるまで数分かかる場合があります**

{{% /exercise %}}

## 何が起きたのか？

1. Flaskアプリは「素のまま」で、オブザーバビリティのコードは一切含まれていません。helloを返すこととheartbeatメトリクスを送信することしかできません。
2. OBIはカーネルのネットワークスタックにeBPFプローブをアタッチし、アプリのプロセスを流れるHTTPトラフィックを観測しました。
3. OBIはOpenTelemetry互換のトレーススパンを生成し、Splunkに直接送信しました。

**SDK なし、コード変更なし、再起動なしで、カーネルから実行中のプロセスに分散トレーシングを追加しました。**

これはPhase 1とPhase 2で使用するのと同じ技術ですが、ベアプロセスではなくDockerコンテナ内で使用します。

## Phase 0 のクリーンアップ

次に進む前に、PythonアプリとOBIを停止します

``` bash
kill %1 2>/dev/null
sudo pkill -f ./obi 2>/dev/null
deactivate
```
