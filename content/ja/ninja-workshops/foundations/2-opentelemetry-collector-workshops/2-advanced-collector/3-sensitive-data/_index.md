---
title: 3. 機密データの保護
linkTitle: 3. 機密データの保護
time: 6 minutes
weight: 6
---

テレメトリには、個人情報、認証情報、支払い情報が含まれることがあります。この章では、こうしたデータを保護するために2つのプロセッサーを設定します。

- [**Attributes Processor**](https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/main/processor/attributesprocessor/README.md): 既知のスパン属性を更新、ハッシュ化、または削除します。
- [**Redaction Processor**](https://github.com/open-telemetry/opentelemetry-collector-contrib/blob/main/processor/redactionprocessor/README.md): クレジットカード番号などのパターンに一致する値をマスクします。

元の `/movie-validator` スパンには、次の属性が含まれています。

```text
Attributes:
     -> user.name: Str(George Lucas)
     -> user.phone_number: Str(+1555-867-5309)
     -> user.email: Str(george@deathstar.email)
     -> user.password: Str(LOTR>StarWars1-2-3)
     -> user.visa: Str(4111 1111 1111 1111)
     -> user.amex: Str(3782 822463 10005)
     -> user.mastercard: Str(5555 5555 5555 4444)
```

電話番号を置き換え、メールアドレスをハッシュ化し、パスワードを削除し、VisaとMastercardの値をマスクします。秘匿化のポリシーが不完全な場合にどうなるかを確認できるよう、Amexの値はそのまま残します。

第2章と同じConfig Builderプロジェクトで引き続き編集します。どちらのプロセッサーも、Collector内ですべてのトレースエクスポーターより前に実行されます。
