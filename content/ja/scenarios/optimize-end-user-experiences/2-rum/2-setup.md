---
title: ブラウザアプリでの RUM 計装
linkTitle:  2. RUM 計装
weight: 2
---

* ブラウザでOnline BoutiqueウェブページのHEADセクションを確認します
* RUMを計装するコードを見つけます

---

## 1. Online Boutique にアクセスする

ワークショップの講師が、RUMがインストールされたOnline BoutiqueのURLを提供します。次のステップを完了するために使用してください。

## 2. HTML ソースの確認

RUMに必要な変更は、ホストのWebページの `<head>` セクションに配置されます。右クリックしてページソースを表示するか、コードを検査してください。以下はRUMが設定された `<head>` セクションの例です。

![Online Boutique](../images/rum-inst.png)

このコードは、ユーザーワークフローのコンテキストでパフォーマンスをより深く理解するために、RUM Tracing、[Session Replay](https://docs.splunk.com/observability/en/rum/rum-session-replay.html)、および [Custom Events](https://docs.splunk.com/observability/en/rum/RUM-custom-events.html) を有効にします。

* 最初の部分は、Splunk OpenTelemetry Javascriptファイルのダウンロード元を指定します: `https://cdn.signalfx.com/o11y-gdi-rum/latest/splunk-otel-web.js`（必要に応じてローカルにホストすることも可能です）。
* 次のセクションでは、beacon urlでトレースの送信先を定義します: `{beaconUrl: "https://rum-ingest.eu0.signalfx.com/v1/rum"`
* RUM Access Token: `rumAuth: "<redacted>"`
* SPLUNK RUM UIで識別するための `app` と `environment` の識別タグ。例: `app: "online-boutique-us-store", environment: "online-boutique-us"}`（これらの値はワークショップによって異なります）

上記の21行目と23〜30行目が、ウェブサイトでRUMを有効にするために必要なすべてです！

22行目と31〜34行目は、Session Replayを計装する場合のオプションです。

36〜39行目の `var tracer=Provider.getTracer('appModuleLoader');` は、ページ遷移ごとにCustom Eventを追加し、ウェブサイトのコンバージョンと使用状況をより適切に追跡できるようにします。このワークショップでは計装されている場合とされていない場合があります。

{{% exercise %}}
ショッピングの時間です！ワークショップのストアURLをお好きなだけ多くのブラウザやデバイスで開き、商品を閲覧し、カートに追加し、チェックアウトしてください。終わったらショッピング用のブラウザを閉じてかまいません。これは軽量なデモショップサイトですので、カートの内容が選んだ商品と一致しなくても心配しないでください！
{{% /exercise %}}
