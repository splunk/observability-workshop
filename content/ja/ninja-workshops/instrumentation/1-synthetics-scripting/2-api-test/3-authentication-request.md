---
title: 認証リクエスト
linkTitle: 1.3 認証リクエスト
weight: 3
---

## これから行うことの概要

操作を始める前に、ここでモデル化するOAuth 2のフローを説明します。

1. Spotifyは（最近のほとんどのAPIと同様に）認証が必要なすべてのリクエストに、有効期間の短いBearerトークンを要求します。
2. そのトークンを取得するには、OAuthトークンエンドポイントに `POST` を1回送信します。HTTP Basic認証ヘッダーには（Base64エンコードした）`client_id:client_secret` を、ボディには `grant_type=client_credentials` を指定します。これが **Client Credentials grant** です。OAuth 2のマシン間（machine-to-machine）向けのバリエーションで、ログインしたユーザーの代理ではなく、自分自身としてAPIを呼び出す必要があるバックエンドサービス向けに設計されています。
3. Spotifyは `access_token` を含むJSONを返します。これを抽出してSynthetic Monitoringの **カスタム変数** に保存し、後続のすべてのリクエストで `Authorization: Bearer …` ヘッダーとして使用します。

最近のほとんどのAPIは、これと同じパターンでサービス間のトラフィックを認証します。そのため、ここで構築するものは、OAuthで保護されたあらゆるバックエンドをモニタリングするためのテンプレートになります。

## 認証リクエストの追加

{{< button >}}+ Add requests{{< /button >}} をクリックし、リクエストステップ名に **Authenticate with Spotify API** と入力します。RBTのときと同じ理由で、ここでも意味のある名前が重要です。ステップが失敗すると、アラートメッセージにはこの名前がそのまま使われます。

![New API request with the step name field filled in](../../img/add-request.png)

**Request** セクションを展開し、ドロップダウンからリクエストメソッドを **POST** に変更して、以下のURLを入力します。

``` text
https://accounts.spotify.com/api/token
```

**Payload body** セクションに以下を入力します。

``` text
grant_type=client_credentials
```

`grant_type=client_credentials` という値で、どのOAuthフローを使いたいかをSpotifyに伝えます。ボディは `application/x-www-form-urlencoded`（従来のフォームPOSTのエンコーディング）で、これはOAuthトークンエンドポイントの標準です（APIのボディでJSONが広く使われるようになる以前からのものです）。

次に、以下のキー/値のペアで2つのリクエストヘッダーを追加します。

- **CONTENT-TYPE: application/x-www-form-urlencoded** — 先ほど指定したボディの解析方法をSpotifyに伝えます。
- **AUTHORIZATION: Basic {{env.encoded_auth}}** — 前の章で確認した、ワークショップで事前設定されたグローバル変数です。テストランナーがその場で展開します。ランナーが送信するのはBase64の文字列そのもので、変数名がネットワーク上に流れることはありません。

## アクセストークンの抽出

トークンリクエストが成功したときのSpotifyのレスポンスは、次のようになります。

``` json
{
  "access_token": "BQDxx...long-opaque-string...",
  "token_type": "Bearer",
  "expires_in": 3600
}
```

次のステップでは `access_token` の値が必要です。リクエストの **Validation** セクションを展開し、以下の抽出を追加します。

- **Extract** from **Response body** **JSON** **$.access_token** **as** **access_token**.

`$.access_token` は [**JSONPath**](https://goessner.net/articles/JsonPath/) 式で、XPathのJSON版にあたります。`$` はドキュメントのルートで、`.access_token` はトップレベルのフィールドを選択します。JSONPathは配列のインデックス、ワイルドカード、フィルターもサポートしており、次の章では配列の形式を使います。

抽出した値は、後続のすべてのステップで `{{custom.access_token}}` として使えるようになります。`custom.` 名前空間はこの実行 *中* に生成される変数のためのもので、組織レベルの静的な値のための `env.` 名前空間とは対照的です。

![Validation panel with JSONPath extraction for $.access_token configured](../../img/add-payload-token.png)
