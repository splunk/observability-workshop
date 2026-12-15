---
title: 3.1 機密性の高いスパン属性の保護
linkTitle: 3.1 保護の設定
weight: 1
time: 6 minutes
---

{{% exercise title="Attributes ProcessorとRedaction Processorを追加する" %}}

{{< step "Attributes Processorを作成する" "1" >}}

**Component Inventory** で **Add component** を選択します。コンポーネントタイプに `processor`、コンポーネントに `attributes` を選択し、**Next** を選択します。

**Options** で、次のアクションを順に追加します。

1. `user.phone_number` を `UNKNOWN NUMBER` に更新します。
2. `user.email` をハッシュ化します。
3. `user.password` を削除します。

**Preview** を確認してから、**Save** をクリックします。生成されるコンポーネントは次の内容と同等です。

```yaml
processors:
  attributes:
    actions:
      - key: user.phone_number
        action: update
        value: UNKNOWN NUMBER
      - key: user.email
        action: hash
      - key: user.password
        action: delete
```

これらのアクションは、既知の機密フィールドを扱う3つの方法を示しています。

- `update` は、電話番号のキーを残したまま、その値を安全なプレースホルダーに置き換えます。ダウンストリームの検索でキーが存在することを前提としている場合に便利です。
- `hash` は、メールアドレスを、毎回同じ結果になる平文ではない値に置き換えます。元のアドレスをエクスポートせずに、同じ値どうしを関連付けられます。
- `delete` は、パスワードのキーと値の両方を削除します。このシナリオでは、このフィールドにオブザーバビリティ上の正当な用途がないためです。

Attributes Processorは、属性のキーが正確にわかっていて、それぞれに特定のアクションを適用したい場合に適しています。

{{% notice title="パスワードのキーを正確に指定する" style="info" %}}
Load Generatorは `user.password` を出力します。プロセッサーのキーはこれと完全に一致している必要があります。一致していないと、エクスポートされたスパンにパスワード属性が残ります。
{{% /notice %}}

{{< /step >}}

{{< step "Redaction Processorを作成する" "2" >}}

もう一度 **Add component** を選択します。コンポーネントタイプに `processor`、コンポーネントに `redaction` を選択し、**Next** を選択します。

**Options** で、`allow_all_keys` を **True** に設定します。`blocked_values` の横にある **+** を2回選択して2つのエントリを作成し、それぞれに正規表現を1つずつ貼り付けます。

```text
\b4[0-9]{3}[\s-]?[0-9]{4}[\s-]?[0-9]{4}[\s-]?[0-9]{4}\b
\b5[1-5][0-9]{2}[\s-]?[0-9]{4}[\s-]?[0-9]{4}[\s-]?[0-9]{4}\b
```

1つ目のパターンはサンプルのVisaの値に、2つ目はMastercardの値に一致します。不完全なポリシーをテストで示せるよう、Amexの値には意図的に一致させていません。

![Configuring allow_all_keys and two blocked value patterns for the Redaction Processor](../../images/config-builder-redaction-options.webp)

残りのオプションをスクロールして、`summary` を `debug` に設定します。データベースのサニタイザーのオプションや、その他の任意のフィールドはすべて未設定のままにします。

{{% notice title="すべてのキーを許可する理由" style="info" %}}
`allow_all_keys` を `true` に設定すると、ブロック対象のパターンに一致しない値を持つ属性は保持されます。一致した2つのクレジットカードの値はマスクされます。一致しないAmexの値は表示されたままになるため、検証の際に秘匿化のポリシーが不完全であることに気づけます。
{{% /notice %}}

Redaction ProcessorはAttributes Processorを補完します。既知のキーを対象にするのではなく、属性の値をスキャンして、設定したパターンを探します。同じ種類の機密値が異なるキーに現れる可能性がある場合に役立ちます。本番環境では、パターンを定期的に見直し、アプリケーションが出力しうるすべての形式に対してテストしてください。

**Preview** を確認してから、**Save** をクリックします。生成されるコンポーネントは次の内容と同等です。

```yaml
processors:
  redaction:
    allow_all_keys: true
    blocked_values:
      - '\b4[0-9]{3}[\s-]?[0-9]{4}[\s-]?[0-9]{4}[\s-]?[0-9]{4}\b'
      - '\b5[1-5][0-9]{2}[\s-]?[0-9]{4}[\s-]?[0-9]{4}[\s-]?[0-9]{4}\b'
    summary: debug
```

{{< /step >}}

{{< step "両方のプロセッサーをtracesパイプラインに追加する" "3" >}}

**Pipelines** を選択し、`traces` の鉛筆の形をした **Edit** アイコンを選択します。**processors** の横にある **+** を選択して `attributes` を追加し、同じ操作を繰り返して `redaction` を追加します。既存のレシーバー、プロセッサー、エクスポーターはすべて残します。ドラッグハンドルを使って、新しい2つのプロセッサーを `filter/health` の後、`resource_detection` の前に配置してから、**Edit** を選択します。

この順序では、まず保持しないスパンを削除し、次に残ったスパンの機密値を保護します。リソース検出とバッチ処理はその後に実行されるため、ローカルとクラウドのどのエクスポーターにも保護済みのデータが届きます。

![Adding the attributes and redaction processors to the traces pipeline](../../images/config-builder-traces-attributes-redaction.webp)

スクリーンショットは、追加ボタンとドラッグハンドルの位置を確認するためのUIの参考として使用してください。このワークショップの設定では、以下のプロセッサーの順序に従います。

**Collector YAML** を開き、次の点を確認します。

- 両方のプロセッサーの定義が存在すること。
- `service.pipelines.traces.processors` に、`attributes` と `redaction` がそれぞれ1回だけ表示されていること。
- 既存のトレースのレシーバーとエクスポーターがすべて接続されたままであること。

完成したtracesパイプラインは次の内容と同等です。

```yaml
service:
  pipelines:
    traces:
      receivers:
        - jaeger
        - otlp
        - zipkin
      processors:
        - memory_limiter
        - filter/health
        - attributes
        - redaction
        - resource_detection
        - resource/add_mode
        - batch
      exporters:
        - debug
        - file/traces
```

この演習では、`attributes` と `redaction` の順序を入れ替えても結果は変わりません。両方が1回だけ表示されていること、既存のレシーバーとエクスポーターがすべて接続されたままであることを確認します。クラウドへのエクスポートを有効にした設定には、`otlp_http` も含まれます。

プロジェクトは開いたままにして、第4章に進みます。

{{< /step >}}

{{% /exercise %}}

{{< checkpoint "tracesパイプラインで、ヘルスチェックのフィルタリングと、選択した機密属性の保護が行われるようになりました。" >}}
