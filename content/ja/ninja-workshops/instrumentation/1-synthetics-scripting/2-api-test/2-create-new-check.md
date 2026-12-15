---
title: 新しい API テストの作成
linkTitle: 1.2 新しい API テストの作成
weight: 2
---

{{< step "新しいAPIテストを作成する" "1" >}}

**Synthetics** のランディングページで {{< button style="blue" >}}Add new test{{< /button >}} をクリックし、ドロップダウンから **API test** を選択します。

テスト名には **イニシャル** に続けて **Spotify API** と入力します（例: **RWC - Spotify API**）。パート1と同じ命名規則です。共有の組織内でテストを見つけやすいようにイニシャルを接頭辞にし、アラートメッセージだけで内容が分かるようにテスト対象のシステム名を名前に含めます。

![Add new API test dialog with the test name field filled in](../../img/new-api-check.png)

{{< button style="blue" >}}Submit{{< /button >}} をクリックすると、**API Test content** ページに移動します。ここで、Syntheticのビジネストランザクションを構成する2つのリクエストを追加します。

1. **Authenticate with Spotify API** — OAuthトークンエンドポイントへの `POST` で、クライアントクレデンシャルをアクセストークンと交換します。トークンは抽出してカスタム変数に保存します。
2. **Search for tracks** — 検索エンドポイントへの `GET` で、ステップ1のトークンをBearer資格情報として送信し、JSONレスポンスから項目を抽出します。

次の2つの章で、1つずつ構築していきます。

{{</ step >}}
