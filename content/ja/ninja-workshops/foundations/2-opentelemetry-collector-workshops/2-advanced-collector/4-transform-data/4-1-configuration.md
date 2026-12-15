---
title: 4.1 構造化ログの変換
linkTitle: 4.1 変換の設定
weight: 1
time: 6 minutes
---

{{% exercise title="Config BuilderでTransform Processorを追加する" %}}

{{< step "Transform Processorを作成する" "1" >}}

**Component Inventory** で **Add component** を選択します。コンポーネントタイプに `processor`、コンポーネントに `transform` を選択し、**Next** を選択します。

ワークショップのログに不正な行が1行あっても `logs/workshop` パイプラインが止まらないよう、`error_mode` を `ignore` に設定します。

`log_statements` の下にある **+** を選択してステートメントグループを追加し、そのコンテキストを `resource` に設定します。そのグループの `statements` の下にある **+** を選択し、次のように入力します。

```ottl
keep_keys(resource.attributes, ["com.splunk.sourcetype", "host.name", "otelcol.service.mode"])
```

これにより、演習で使用するリソースのメタデータは残り、`com.splunk.source`、`service.name`、`os.type` などのフィールドはエクスポートされるログのリソースから削除されます。

リソース属性は、ログレコードのまとまりを生成したソースを表すもので、個々のログレコードの属性とは異なります。`resource` コンテキストを使用することで、`keep_keys` が変更するのは、この共有されたソースのメタデータだけになります。また、残すキーを明示的に列挙する許可リストにすると、不要なキーを1つずつ削除するよりも、意図した出力を確認しやすくなります。

`log_statements` の下にある **+** をもう一度選択して2つ目のステートメントグループを追加し、そのコンテキストを `log` に設定します。`statements` リストは、ここでは空のままにします。式が長すぎてOptionsのフィールドには入らないため、完全なOTTLステートメントはCollector YAMLエディターで追加します。

`log` コンテキストでは、ステートメントから個々のレコードの本文、属性、重大度にアクセスできます。リソースに対する操作とログに対する操作を別々のコンテキストグループに分けることで、ステートメントが誤ってOpenTelemetryデータモデルの別の部分を対象にしてしまうことを防げます。

![The Transform Processor Options form with resource and log context groups](../../images/config-builder-transform-options-contexts.webp)

`log` コンテキストの下に空のステートメント行が追加された場合は、そのゴミ箱アイコンを使って削除します。`log` コンテキストは、その下にステートメントがない状態で残します。

![The Transform Processor Options form with an empty log statements list](../../images/config-builder-transform-empty-log-statements.webp)

**Preview** を選択します。プレビューに、`transform` プロセッサーが1つ、`keep_keys` ステートメントを含む `resource` コンテキスト、空の `log` コンテキストが含まれていることを確認します。**Save** をクリックします。

![Previewing the Transform Processor shell before adding it](../../images/config-builder-transform-preview.webp)

{{< /step >}}

{{< step "Collector YAMLでログのステートメントを完成させる" "2" >}}

**Collector YAML** を開き、**Edit YAML** を選択します。

`processors`、`transform`、空の `- context: log` エントリの順にたどります。`- context: log` のすぐ下の行にカーソルを置きます。以下のインデントされたブロック全体を、表示されているとおりにコピーして貼り付けます。

```yaml
        statements:
          - set(log.cache, ParseJSON(log.body)) where IsMatch(log.body,
            "^\\{")
          - flatten(log.cache, "")
          - merge_maps(log.attributes, log.cache, "upsert")
          - set(log.severity_text, log.attributes["level"])
          - set(log.severity_number, 1) where log.severity_text ==
            "TRACE"
          - set(log.severity_number, 5) where log.severity_text ==
            "DEBUG"
          - set(log.severity_number, 9) where log.severity_text == "INFO"
          - set(log.severity_number, 13) where log.severity_text ==
            "WARN"
          - set(log.severity_number, 17) where log.severity_text ==
            "ERROR"
          - set(log.severity_number, 21) where log.severity_text ==
            "FATAL"
```

インデントはYAMLの一部です。`statements:` は既存の `- context: log` エントリの下にネストし、各 `- set(...)` や関数呼び出しは `statements:` の下にネストする必要があります。2つ目の `- context: log` エントリは追加しないでください。

エディターのヘッダーに **VALID** と表示されるまで待ってから、**Save changes** を選択します。

`ParseJSON` は一時的なキャッシュにマップを作成し、`flatten` はネストされたフィールドを平坦化し、`merge_maps(..., "upsert")` はログ属性に新しいキーを挿入するか、既存のキーを置き換えます。残りのステートメントは、埋め込まれたレベルを `severity_text` にコピーし、OpenTelemetryの重大度の番号にマッピングします。

`where IsMatch(log.body, "^\\{")` 句により、JSONのパースは本文が開き波括弧で始まる場合にだけ試みられます。これにより、通常のプレーンテキストのレコードをJSONとしてパースしようとすることを防げます。`error_mode: ignore` は2つ目の安全策です。不正なレコードがあっても、Collectorはエラーを報告し、バッチの残りの処理を続けます。

Load Generatorは `DEBUG`、`INFO`、`WARN`、`ERROR` を生成します。`TRACE` と `FATAL` のステートメントは、マッピングで追加の入力にも対応できることを示しています。

これで、保存した設定には、両方のステートメントグループを持つ `transform` プロセッサーが1つ定義されています。

{{% notice title="カーディナリティに関する注意" style="warning" %}}
すべてのJSONフィールドをトップレベルの属性に昇格させる方法はこの演習には便利ですが、本番環境ではカーディナリティの高いデータを生み出す可能性があります。実際のワークロードでは、対象フィールドを明示的に列挙した許可リストを使用してください。
{{% /notice %}}

{{< /step >}}

{{< step "ワークショップのログパイプラインにプロセッサーを追加する" "3" >}}

**Pipelines** を選択し、`logs/workshop` の鉛筆の形をした **Edit** アイコンを選択します。**processors** の横にある **+** を選択し、`transform` を追加します。既存のレシーバー、プロセッサー、エクスポーターはすべて残します。ドラッグハンドルを使って `transform` を `resource_detection` の後に配置してから、**Edit** を選択します。

**Collector YAML** を開き、次の点を確認します。

- `transform` に、resourceコンテキストとlogコンテキストが1つずつ含まれていること。
- `service.pipelines.logs/workshop` の下のプロセッサーのリストに、`transform` が1回だけ表示されていること。
- `transform` が `resource_detection` の後にあること。これにより、リソースの許可リストが適用される前に `host.name` が検出されます。
- `filter/health`、`attributes`、`redaction` が `traces` に接続されたままであること。

`resource_detection` の後に配置しているのは意図的です。`transform` が先に実行されると、`host.name` がまだ存在しない可能性があり、その場合はリソースの許可リストで残すことができません。`resource/add_mode` はその後に実行されて `otelcol.service.mode=agent` を追加するため、最終的なログのリソースには、検出されたホストの識別情報と、後の検証で使用するCollectorのモードの両方が含まれます。

完成したワークショップのログパイプラインは次の内容と同等です。

```yaml
service:
  pipelines:
    logs/workshop:
      receivers:
        - otlp
        - file_log/quotes
      processors:
        - memory_limiter
        - resource_detection
        - transform
        - resource/add_mode
      exporters:
        - debug
        - file/logs
```

**Collector YAML** を確認し、表示されたエラーがあれば解決します。`transform` が `resource_detection` の後にない場合は、Pipelineエディターに戻り、ドラッグハンドルを使って移動します。リソースの許可リストは、ホストのメタデータが検出された後に実行する必要があります。

第5章に備えて、プロジェクトは開いたままにしておきます。

{{< /step >}}

{{% /exercise %}}

{{< checkpoint "完成した設定をダウンロード、デプロイ、検証する準備ができました。" >}}
