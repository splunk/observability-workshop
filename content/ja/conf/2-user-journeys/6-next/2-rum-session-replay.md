---
title: "2. RUMとSession Replayを設定する"
linkTitle: "2. RUMとSession Replayを設定する"
weight: 2
time: 10 minutes
---

このアクティビティでは、フロントエンド開発者が小さなアプリケーションを **Splunk Real User Monitoring（RUM）** で計装し、さらに **Session Replay** を追加する方法を紹介します。この例は意図的にフレームワークを使用していないため、どのアプリケーションでも設定箇所を見分けやすくなっています。

{{< rum-example-link >}} をダウンロードまたはコピーし、`realm`、`rumAccessToken`、RUMエージェントの `VERSION` のプレースホルダーを置き換えます。テスト環境で **HTTPS** を使ってファイルを配信します。ブラウザエージェントは、ページの `<head>` 内のできるだけ早い位置で同期的に読み込まれるようにします。

## ラボの準備

1. Splunk Observability Cloudで、**Digital Experience** > **Real User Monitoring** > **RUM Configuration** > **Create RUM Integration** > **Browser Instrumentation** を開きます。
2. **Select Token** で、**Ingest Token** 権限を持つ組織のアクセストークンを選択します。RUMトークンは、クライアント側のJavaScriptに含まれることを前提とした公開のインジェストキーです。ここでは管理者用やユーザー用のAPIトークンを絶対に使用しないでください。
3. Observability CloudのURLから組織のレルムを確認するか、インストラクターに確認します。たとえば、`app.us1.signalfx.com` は `us1` レルムを使用しています。
4. 選択したトークンとレルムをサンプルアプリで使用します。トークンはこのラボ専用とし、リポジトリにコミットしないでください。

<!-- TODO screenshot: Browser Instrumentation guided setup on the Select Token step with no token value exposed. -->
![Browser Instrumentation Select Token step](../images/rum-token-step.png)

## HTTPSでサンプルを配信する

ブラウザエージェントはHTTPSでテストする必要があります。ローカルで簡単に行う方法の1つは、`mkcert` で信頼された開発用証明書を作成し、Nodeベースの静的サーバーを使用することです。

```bash
mkcert -install
mkcert localhost 127.0.0.1 ::1
npx http-server static -S -C localhost+2.pem -K localhost+2-key.pem -p 8443
```

`https://localhost:8443/examples/rum-session-replay/index.html` を開きます。Chromeが証明書について警告する場合は、`mkcert -install` が正常に完了したことを確認し、ブラウザを再起動します。ワークショップでは、インストラクターが用意したHTTPSホストを使用してもかまいません。

### HTTPのみの簡易オプション（安全ではありません）

localhostですばやくスモークテストを行う場合は、証明書を省略してHTTPでファイルを配信できます。

```bash
npx http-server static -p 8080
```

`http://localhost:8080/examples/rum-session-replay/index.html` を開きます。これは使い捨てのローカルラボでのみ許容される方法です。ページやページに入力された値は保護されず、ブラウザのセキュリティポリシーやSession Replayの要件により動作しない場合があります。RUMやリプレイのデータが表示されない場合は上記のHTTPSオプションを使用し、実際のユーザーや本番データにはこの方法を絶対に使用しないでください。

## 基本的なRUM

基本的なRUMには、ブラウザエージェントと `SplunkRum.init` の呼び出しが必要です。これにより、ページの読み込み、リソースやネットワークのリクエスト、インタラクション、エラー、Web Vitalsなどのフロントエンドのテレメトリーがキャプチャされます。

```html
<script src="https://cdn.observability.splunkcloud.com/o11y-gdi-rum/VERSION/splunk-otel-web.js" crossorigin="anonymous"></script>
<script>
  SplunkRum.init({
    realm: "us0",
    rumAccessToken: "<RUM_ACCESS_TOKEN>",
    applicationName: "northstar-coffee",
    version: "1.0.0",
    deploymentEnvironment: "workshop"
  });
</script>
```

`applicationName`、`version`、`deploymentEnvironment` の値によって、RUMでこのアプリケーションとそのリリースを区別します。実際のアクセストークンをソース管理にコミットしないでください。デプロイ時に注入するか、ローカルのテスト用コピーでのみプレースホルダーを置き換えます。

<!-- TODO screenshot: RUM Overview showing the application summary dashboard, filters, errors, and web vitals. -->
![Splunk RUM application overview](../images/rum-overview.png)

## Session Replayを追加する

Session Replayは追加のレコーダーです。まず両方のスクリプトを読み込み、その後RUM、レコーダーの順に初期化します。

```html
<script src="https://cdn.observability.splunkcloud.com/o11y-gdi-rum/VERSION/splunk-otel-web.js" crossorigin="anonymous"></script>
<script src="https://cdn.observability.splunkcloud.com/o11y-gdi-rum/VERSION/splunk-otel-web-session-recorder.js" crossorigin="anonymous"></script>
<script>
  SplunkRum.init({
    realm: "us0",
    rumAccessToken: "<RUM_ACCESS_TOKEN>",
    applicationName: "northstar-coffee",
    version: "1.0.0",
    deploymentEnvironment: "workshop"
  });

  SplunkSessionRecorder.init({
    realm: "us0",
    rumAccessToken: "<RUM_ACCESS_TOKEN>",
    recorder: "splunk"
  });
</script>
```

RUMは **何が** 起きたか、それにどれだけ時間がかかったかを示します。リプレイはDOMの変化とインタラクションの視覚的な流れを加え、**ユーザーが何を体験したか** を説明する助けになります。Session Replayには、Enterpriseサブスクリプションと、RUMブラウザエージェントのバージョン2.1.0以降が必要です。本番環境で使用する前に、リリース済みのエージェントバージョンを固定してテストしてください。

セッションを生成したら、**Digital Experience** > **Real User Monitoring** > **Session Search** を開きます。**Session Replay** 列のチェックマークは、そのセッションでリプレイデータが利用できることを示します。

<!-- TODO screenshot: RUM Session Search showing sessions, the Session Replay column, issues, and browser context. -->
![RUM Session Search with replay availability](../images/rum-session-search.png)

## Session ReplayでPIIを保護する

リプレイはユーザーデータとして扱います。レコーダーはデフォルトで保守的な設定になっており、入力値とテキストはマスクされます。フィールドを表示する理由が文書化されていない限り、これらのデフォルトを維持してください。

サンプルアプリでは、商品名を表示してよいものとしてマークし、顧客のメールアドレスをマスクし、支払いフォームを完全に除外しています。

```html
<script>
  SplunkSessionRecorder.init({
    realm: "us0",
    rumAccessToken: "<RUM_ACCESS_TOKEN>",
    recorder: "splunk",
    maskAllInputs: true,
    maskAllText: true,
    sensitivityRules: [
      { rule: "unmask", selector: ".product-name" },
      { rule: "mask", selector: ".customer-email" },
      { rule: "exclude", selector: "#payment-form" }
    ]
  });
</script>
```

ルールは順番に評価されるため、一般的なルールを先に、より具体的な上書きルールを後に記述します。使用できるアクションは次のとおりです。

* `mask` は、コンテンツを黒いバーに置き換えます。
* `unmask` は、以前にマスクされた要素を表示します。
* `exclude` は、インタラクションを含めて要素を記録から除外します。`exclude` は上書きできません。

データの分類には、壊れやすいセレクターではなく、安定したCSSクラスまたはIDを使用してください。たとえば、商品名はマスクを解除してもかまいませんが、メールアドレス、アカウント領域、パスワードフィールド、支払いフォームはマスクまたは除外したままにします。実際のユーザーに対して有効にする前に、設定だけでなく、レンダリングされたリプレイを検証してください。

<!-- TODO screenshot: RUM session detail showing Session Events, the Session Replay player, and the session timeline. -->
![RUM session detail with Session Replay](../images/rum-session-replay.png)

### RUMのSpanデータは別に考慮する

リプレイのマスキングは、RUMですでに収集された属性をサニタイズしません。アプリケーションがURLやカスタム属性にシークレットを含める場合は、`exporter.onAttributesSerializing` を使用してエクスポート前に秘匿化します。

```js
SplunkRum.init({
  // ... realm, token, and application settings ...
  exporter: {
    onAttributesSerializing: (attributes) => ({
      ...attributes,
      "http.url": typeof attributes["http.url"] === "string"
        ? attributes["http.url"].replace(/([?&]token=)[^&]+(&|$)/g, "$1<redacted>$2")
        : attributes["http.url"]
    })
  }
});
```

最も安全な設計は、そもそもURL、DOMの識別子、カスタム属性、ユーザーメタデータにPIIを含めないことです。RUMはユーザーを自動的に識別しません。ユーザー識別子は、運用上の明確な必要性があり、その値の収集が承認されている場合にのみ追加してください。

{{% exercise %}}

1. サンプルの `index.html` を開き、**基本的なRUM** を有効にします。ブラウザの開発者ツールを使用して、エージェントがアプリケーションのスクリプトより前に読み込まれることを確認します。
2. HTTPSでサンプルを配信し、プライベートブラウザウィンドウで開いて、商品やチェックアウトフォームを操作します。
3. Session Replayのスクリプトと初期化を有効にし、同じ操作を繰り返して、Splunk RUMでそのセッションを開きます。
4. 商品名が表示され、メールアドレスがマスクされ、支払いフォームがリプレイから除外されていることを確認します。
5. サンプルの `?token=do-not-ship-this` クエリパラメータを追加し、RUM属性のサニタイザーがエクスポート前にそれを秘匿化することを確認します。

{{% /exercise %}}

レコーダーオプションの完全な一覧については、[Splunk RUMブラウザセッションの設定例](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/real-user-monitoring/replay-user-sessions/record-browser-sessions/browser-session-configuration-examples)と[Splunk RUMにおける機密データの制御](https://help.splunk.com/en/splunk-observability-cloud/manage-data/manage-sensitive-data/use-controls-for-sensitive-data-in-splunk-rum)を参照してください。
