---
title: グローバル変数
linkTitle: 1.1 グローバル変数
weight: 1
---

## グローバル変数とは

Splunk Synthetic Monitoringの [**グローバル変数**](https://docs.splunk.com/Observability/synthetics/test-config/global-variables.html) は、組織レベルをスコープとする再利用可能な値です。値を一度定義すれば、どのテストからでも名前で参照できます。グローバル変数を使う最も一般的な理由は2つあります。

- **重複を避ける。** APIキー、テナントID、ベースURL、テスト用のユーザー名など、複数のテストに登場するものはグローバル変数にしておけば、変更時に1か所で更新できます。
- **シークレットを隠す。** 変数は **concealed** としてマークできます。これは、値がUI上で伏せられ、テストの定義を読む人には決して見えないことを意味します。concealedの変数もテストからは参照できます（テストランナーはアクセスできます）が、設定から値を読み戻すことはできません。APIキー、OAuthのクライアントシークレット、HTTP Basic認証の資格情報は、この方法で保存するのが適切です。

次の2つの章で扱うカスタム変数はこれとは異なります。カスタム変数は、テスト実行 *中* にあるレスポンスから値を抽出して設定され、後続のステップで使われます。グローバル変数は静的、カスタム変数は動的であり、両者を組み合わせれば、必要になるデータ受け渡しのパターンのほとんどをカバーできます。

## ワークショップで事前設定されたグローバル変数を確認する

このワークショップでは、`env.encoded_auth` という名前のグローバル変数が1つ事前に設定されています。これにはSpotify APIクライアントの `client_id:client_secret` をBase64エンコードしたものが格納されており、Spotifyの [Client Credentials OAuthフロー](https://developer.spotify.com/documentation/web-api/tutorials/client-credentials-flow) がトークンリクエストの `Authorization: Basic …` ヘッダーに求めるものそのものです。

Syntheticsページ右上の歯車アイコンをクリックし、**Global Variables** を選択して一覧を表示します。そこに `env.encoded_auth` があるはずです。

![Global Variables list with env.encoded_auth shown](../../img/global-variables.png)

変数名に `env.` という接頭辞が付いていることに注目してください。グローバル変数は `env.` 名前空間に属し、テストからは `{{env.encoded_auth}}` として参照されます。カスタム変数（テスト実行中に作成します）は `custom.` に属し、`{{custom.access_token}}` として参照されます。

ここで編集する必要はありません。次の2つの章で、認証リクエストからこの変数を参照します。
