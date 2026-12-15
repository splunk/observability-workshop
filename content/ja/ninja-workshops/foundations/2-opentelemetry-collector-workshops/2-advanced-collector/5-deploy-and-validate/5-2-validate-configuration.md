---
title: 5.2 設定の検証
linkTitle: 5.2 設定の検証
weight: 2
time: 7 minutes
---

更新したCollectorは **Collector terminal** で実行したままにします。以下の各コマンドは、すでに `[WORKSHOP]/1-agent` にいる **Command terminal** で実行します。

## ローカルでの検証1: ヘルスチェックスパンのドロップ

まず、Load Generatorが作成するアプリケーションスパンとヘルスチェックスパンを1つずつ、そのままの形でプレビューします。

```bash
../loadgen -preview -health -count 1
```

プレビューモードでは、元のOTLPペイロードが **Command terminal** に出力され、送信はされません。出力の中から、両方のスパン名を見つけます。

```json
"name": "/movie-validator"
"name": "/_healthz"
```

次に、それぞれのスパンを5つずつCollectorに送信します。

```bash
../loadgen -health -count 5
```

**Collector terminal** では、debugエクスポーターが5つの `/movie-validator` スパンを出力します。処理されたスパンは、次の抜粋のようになります。

```text { title="Expected Collector debug output" }
InstrumentationScope cinema.library 1.0.0
Span #0
    Name           : /movie-validator
    Kind           : Server
    Status code    : Ok
```

`filter/health` がすべてのトレースエクスポーターより前でドロップするため、デバッグ出力に `/_healthz` スパンは含まれません。

fileエクスポーターが書き込んだスパンを一覧表示します。

```bash
jq -s -r '
  [.[].resourceSpans[].scopeSpans[].spans[]]
  | to_entries[]
  | "Span \(.key + 1) found with name \(.value.name)"
' ./agent-traces.out
```

期待される出力は次のとおりです。

```text
Span 1 found with name /movie-validator
Span 2 found with name /movie-validator
Span 3 found with name /movie-validator
Span 4 found with name /movie-validator
Span 5 found with name /movie-validator
```

フィルターの結果を明示的にチェックします。

```bash
jq -e -s '
  [.[].resourceSpans[].scopeSpans[].spans[]]
  | length == 5 and all(.name != "/_healthz")
' ./agent-traces.out
```

結果は `true` になります。結果が `false` の場合は、`filter/health` の設定を確認し、このセクションをやり直します。

{{% notice title="フィルターは正確に" style="primary" icon="lightbulb" %}}
テレメトリに合う、できるだけ具体的なフィルター条件を使用してください。有用なスパンを誤ってドロップしないよう、広く適用する前に代表的なデータでテストしてください。
{{% /notice %}}

## ローカルでの検証2: 機密性の高いスパン属性の保護

元の `/movie-validator` スパンを1つプレビューします。

```bash
../loadgen -preview -count 1
```

**Command terminal** に表示される元のOTLPペイロードには、次のサンプル値が含まれています。

```text { title="Original span attributes" }
user.phone_number = +1555-867-5309
user.email        = george@deathstar.email
user.password     = LOTR>StarWars1-2-3
user.visa         = 4111 1111 1111 1111
user.mastercard   = 5555 5555 5555 4444
user.amex         = 3782 822463 10005
```

新しいスパンをCollectorに送信します。

```bash
../loadgen -count 1
```

**Collector terminal** には、`attributes` プロセッサーと `redaction` プロセッサーを通過した後のスパンが表示されます。支払い金額は毎回異なる場合があります。

```text { title="Expected Collector debug output" }
Attributes:
     -> user.name: Str(George Lucas)
     -> user.phone_number: Str(UNKNOWN NUMBER)
     -> user.email: Str(62d5e03d8fd5808e77aee5ebbd90cf7627a470ae0be9ffd10e8025a4ad0e1287)
     -> payment.amount: Double(<random value>)
     -> user.visa: Str(****)
     -> user.amex: Str(3782 822463 10005)
     -> user.mastercard: Str(****)
     -> redaction.masked.keys: Str(user.mastercard,user.visa)
     -> redaction.masked.count: Int(2)
```

`user.password` は含まれていません。`agent-traces.out` に書き込まれた最新のアプリケーションスパンを調べます。

```bash
jq -s '
  [.[].resourceSpans[].scopeSpans[].spans[]
   | select(.name == "/movie-validator")][-1]
  | reduce .attributes[] as $attribute
      ({};
       .[$attribute.key] =
         ($attribute.value.stringValue
          // $attribute.value.intValue
          // $attribute.value.doubleValue))
  | {
      phone: .["user.phone_number"],
      email: .["user.email"],
      password_present: has("user.password"),
      visa: .["user.visa"],
      mastercard: .["user.mastercard"],
      amex: .["user.amex"]
    }
' ./agent-traces.out
```

期待される出力は次のとおりです。

```json
{
  "phone": "UNKNOWN NUMBER",
  "email": "62d5e03d8fd5808e77aee5ebbd90cf7627a470ae0be9ffd10e8025a4ad0e1287",
  "password_present": false,
  "visa": "****",
  "mastercard": "****",
  "amex": "3782 822463 10005"
}
```

ワークショップのポリシーでは意図的にAmexのパターンを省いているため、Amexの値は表示されたままです。これは、秘匿化のポリシーが不完全な場合の結果を示しています。

## ローカルでの検証3: JSONログの変換

元のJSONログを5行、`quotes.log` に書き込みます。

```bash
../loadgen -logs -json -count 5
```

**Command terminal** で、5つのソースレコードを読みます。

```bash
jq . ./quotes.log
```

元の各行は、次のようなレコードです。生成されるレベル、メッセージ、映画、タイムスタンプは毎回異なります。

```json { title="Original quotes.log record" }
{
  "level": "WARN",
  "message": "Your focus determines your reality.",
  "movie": "SW",
  "timestamp": "2026-08-06 20:26:58"
}
```

File Log Receiverはこれらのレコードを自動的に読み取ります。**Collector terminal** で、Transform ProcessorがOpenTelemetryの重大度を設定し、JSONのフィールドを属性に昇格させ、選択したリソース属性だけを残していることを確認します。

```text { title="Expected Collector debug output" }
Resource attributes:
     -> com.splunk.sourcetype: Str(quotes)
     -> host.name: Str(<detected-host-name>)
     -> otelcol.service.mode: Str(agent)
LogRecord #0
SeverityText: WARN
SeverityNumber: Warn(13)
Body: Str({"level":"WARN","message":"Your focus determines your reality.","movie":"SW","timestamp":"<generated timestamp>"})
Attributes:
     -> log.file.name: Str(quotes.log)
     -> log.file.path: Str(quotes.log)
     -> level: Str(WARN)
     -> message: Str(Your focus determines your reality.)
     -> movie: Str(SW)
     -> timestamp: Str(<generated timestamp>)
```

`agent-logs.out` に書き込まれた変換後のレコードを調べます。

```bash
jq -s '[
  .[].resourceLogs[].scopeLogs[].logRecords[]
  | {
      severityText,
      severityNumber,
      body: .body.stringValue,
      attributes:
        ([.attributes[] | {key, value: .value.stringValue}]
         | from_entries)
    }
]' ./agent-logs.out
```

変換後のレコードは次のようになります。

```json
{
  "severityText": "WARN",
  "severityNumber": 13,
  "body": "{\"level\":\"WARN\",\"message\":\"Your focus determines your reality.\",\"movie\":\"SW\",\"timestamp\":\"<generated timestamp>\"}",
  "attributes": {
    "log.file.name": "quotes.log",
    "log.file.path": "quotes.log",
    "level": "WARN",
    "message": "Your focus determines your reality.",
    "movie": "SW",
    "timestamp": "<generated timestamp>"
  }
}
```

ランダムな5つのレコードに、すべてのレベルが含まれるとは限りません。設定されているマッピングは、該当するレベルがあれば `DEBUG` → `5`、`INFO` → `9`、`WARN` → `13`、`ERROR` → `17` です。

## オプション: Splunk Observability Cloudでのデータの検証

セットアップ時にクラウドへのエクスポートが有効になっていたことを確認します。

```bash
source ../workshop-env.sh
echo "${CONF2026_CLOUD_ENABLED}"
```

結果が `true` であれば先に進みます。テレメトリが検索できるようになるまで、数分かかることがあります。

### フィルタリングと保護が適用されたトレースの確認

1. **APM > Trace Analyzer** を開き、**All traces** を選択して、ローカルでのテストより前から始まる時間範囲を選択します。
2. サービス `cinema-service` とオペレーション `/movie-validator` で絞り込みます。
3. 最近のトレースを開き、処理された `user.*` 属性がローカルでの結果と一致していることを確認します。電話番号は置き換えられ、メールアドレスはハッシュ化され、パスワードは含まれず、設定したカード番号のパターンはマスクされています。
4. 同じテスト期間でオペレーション `/_healthz` を検索し、ワークショップのヘルスチェックスパンがエクスポートされていないことを確認します。

{{< checkpoint "ローカルの出力から、フィルタリング、属性の変更、秘匿化、ログの変換が機能していることを確認できました。クラウドに接続している参加者は、処理済みのトレースをSplunk Observability Cloudでも確認できます。" >}}
