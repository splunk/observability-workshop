---
title: 1. アプリのインストールと実行
weight: 1
---

## Python 環境のセットアップ

Phase 0ディレクトリに移動し、仮想環境を作成します

{{< tabs >}}
{{% tab title="スクリプト" %}}

``` bash
cd ~/workshop/obi/01-obi-python
python3 -m venv .venv
source .venv/bin/activate
pip3 install -r requirements.txt
```

{{% /tab %}}
{{% tab title="出力例" %}}

``` text
Collecting flask>=3.0,<4.0
  Downloading ...
Successfully installed flask-3.x.x ...
```

{{% /tab %}}
{{< /tabs >}}

## Splunk 認証情報の設定

認証情報を環境変数としてエクスポートします。各プレースホルダーを実際の値に置き換えてください

{{% exercise %}}
`env` と入力すると、環境には `ACCESS_TOKEN`、`REALM`、`INSTANCE` の値が設定されているはずです

**存在しない場合は、以下のようにエクスポートしてください**

``` bash
export ACCESS_TOKEN="<YOUR_TOKEN>"
export REALM="<YOUR_REALM>"
export INSTANCE="<YOUR_IDENTIFIER>"
```

{{% /exercise %}}

## アプリの実行

Flaskアプリをバックグラウンドで起動します

``` bash
python3 app.py &
```

起動時に、アプリは単一の `app.heartbeat` メトリクスを直接Splunk Ingest APIに送信します。以下のように表示されるはずです

``` text
Heartbeat sent to Splunk (200)
 * Running on http://0.0.0.0:5150
```

まずEnterキーを押してプロンプトに戻ります。
次に、エンドポイントにアクセスして、動作していることを確認します

``` bash
curl -s http://localhost:5150/hello | jq
```

以下のレスポンスが返ってくるはずです

``` json
127.0.0.1 - - [04/May/2026 13:10:16] "GET /hello HTTP/1.1" 200 -
{
  "host": "<YOUR_INSTANCE>",
  "message": "Hello from the OBI Workshop warm-up!"
}
```

## Splunk での確認

1. [Splunk Observability Cloud UI](http://app.us1.signalfx.com) を開き（URLはワークショップの場所によって異なります）、Metric Finderで `app.heartbeat` を検索します（または[チャートを作成](https://app.us1.signalfx.com/#/chart/new?template=default&filters=sf_metric%3Aapp.heartbeat)します）
2. 設定した値と一致する `host.name` 属性を持つメトリクスが表示されるはずです。

![app.heartbeat](./images/heartbeat.png)

{{% notice title="注記" style="info" %}}
この時点で、アプリが動作しており、Splunkがデータを受信できることが確認できました。しかし、**トレースはゼロ**でAPMは空です。アプリには計装コードがまったくありません。
{{% /notice %}}
