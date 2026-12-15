---
title: 検索リクエスト
linkTitle: 1.4 検索リクエスト
weight: 4
hidden: false
---

## 検索リクエストの追加

有効なアクセストークンが手に入ったので、それを使います。{{< button >}}+ Add Request{{< /button >}} をクリックして次のステップを追加します。ステップ名を **Search for tracks named "Up around the bend"** とします。

これは [Spotify Search エンドポイント](https://developer.spotify.com/documentation/web-api/reference/search) です。クエリ文字列のパラメータは、「Up around the bend」というフレーズに一致するトラック（`type=track`）を最初の結果から（`offset=0`）検索し、最大5件（`limit=5`）を返すことを指定しています。SpotifyはクエリのフレーズをURLエンコードするため、スペースは `%20` になります。

**Request** セクションを展開し、リクエストメソッドを **GET** に変更して、以下のURLを入力します。

``` text
https://api.spotify.com/v1/search?q=Up%20around%20the%20bend&type=track&offset=0&limit=5
```

次に、以下のキー/値のペアで2つのリクエストヘッダーを追加します。

- **CONTENT-TYPE: application/json** — リクエストボディの形式を宣言します。厳密には、GETリクエストはボディを持たないため、ここでは情報としての意味しかありませんが、送っておくのが丁寧で、Spotifyも拒否しません。
- **AUTHORIZATION: Bearer {{custom.access_token}}** — ここが肝心な部分です。`{{custom.access_token}}` は実行時に前のステップで抽出したトークンに展開されるため、これで「認証 → トークンを使用」という連鎖がつながります。

これがマルチステップのパターンの核心です。ステップNで抽出した値は、ステップN+1、N+2…で名前で参照できます。1つのステップで必要なだけ値を抽出でき、連鎖はいくらでも深くできます。認証、ユーザーの検索、リソースの取得、状態変化のアサート、後片付け、といった具合です。

![Search request step with URL and headers configured](../../img/add-search-request.png)

## トラック ID の抽出

検索のレスポンスは `tracks.items` 配列を持つJSONドキュメントで、各エントリにはトラックID、名前、アーティスト、アルバムなどが含まれます。最初に一致したトラックのIDを抽出します。

**Validation** セクションを展開し、以下の抽出を追加します。

- **Extract** from **Response body** **JSON** **$.tracks.items[0].id** **as** **track.id**.

JSONPath `$.tracks.items[0].id` は、レスポンスを次のようにたどります。ルート（`$`）から始めて `tracks` オブジェクトに入り、次に `items` 配列に入り、最初の要素（`[0]`）を取り出して、その `id` フィールドを読み取ります。JSONPathの配列構文は、負のインデックス（最後の要素を表す `[-1]`）、スライス（`[0:5]`）、フィルター式もサポートしており、最初の項目だけでなく特定の項目のプロパティをアサートしたい場合に便利です。

このワークショップではIDを抽出するだけで、再び使うことはありません。本番のチェックであれば、通常は `GET /v1/tracks/{{custom.track.id}}` を呼び出し、レスポンスボディに想定どおりのアーティストとアルバムが含まれることをアサートする3つ目のステップを追加します。これにより、Spotifyのカタログが変わったり、検索のランキングが劣化したりするリグレッションを検出できます。

![Validation panel with JSONPath extraction for $.tracks.items[0].id configured](../../img/add-search-payload.png)

{{< button style="blue" >}}< Return to test{{< /button >}} をクリックしてテスト設定ページに戻り、{{< button style="blue" >}}Save{{< /button >}} をクリックしてAPIテストを保存します。
