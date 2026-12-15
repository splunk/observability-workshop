---
title: 認証リクエスト
linkTitle: 2.3 認証リクエスト
weight: 3
---

{{< button >}}+ Add requests{{< /button >}} をクリックし、リクエストのステップ名を入力します（例: **Authenticate with Spotify API**）。

![placeholder](../../_img/add-request.png)

Requestセクションを展開し、ドロップダウンからリクエストメソッドを **POST** に変更して、以下のURLを入力します。

``` text
https://accounts.spotify.com/api/token
```

**Payload body** セクションに以下を入力します。

``` text
grant_type=client_credentials
```

次に、{{< button >}}+ Request headers{{< /button >}} で以下のキー/値のペアを2つ追加します。

- **CONTENT-TYPE: application/x-www-form-urlencoded**
- **AUTHORIZATION: Basic {{env.encoded_auth}}**

**Validation** セクションを展開し、以下の抽出を追加します。

- **Extract** from **Response body** **JSON** **$.access_token** as **access_token**

これにより、Spotify APIから受け取ったJSONペイロードを解析し、アクセストークンを抽出してカスタム変数として保存します。

![Add request payload token](../../_img/api-payload-token.png)
