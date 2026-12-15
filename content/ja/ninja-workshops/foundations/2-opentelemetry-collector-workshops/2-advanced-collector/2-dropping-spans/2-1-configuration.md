---
title: 2.1 Config Builderでフィルターを作成する
linkTitle: 2.1 フィルターの設定
weight: 1
time: 5 minutes
---

{{% exercise title="Config BuilderでFilter Processorを追加する" %}}

{{< step "Filter Processorを作成する" "1" >}}

**Data Management > OTel Collector Config Builder** を開き、**Component Inventory** を選択して、**Add component** を選択します。

**Component type** で `processor` を選択します。

![Selecting processor as the component type](../../images/config-builder-component-type.webp)

**Component** で `filter` を選択し、**Next** を選択します。

![Selecting the filter processor](../../images/config-builder-filter-component.webp)

インスタンス名には `health` を使用し、CollectorのコンポーネントIDが `filter/health` になるようにします。

**Options** で、トップレベルの `error_mode` を `ignore` に設定します。`trace_conditions` の横にある **+** を選択して、条件グループを追加します。そのグループ内の `conditions` の横にある **+** を選択し、次のように入力します。

```ottl
span.name == "/_healthz"
```

このOpenTelemetry Transformation Language（OTTL）の式は、現在のスパンの `name` フィールドを、大文字と小文字を区別して `/_healthz` という値と完全一致で比較します。式が `true` と評価されると、Filter Processorはそのスパンをドロップします。それ以外の名前のスパンはすべて、そのままパイプラインを流れます。このワークショップでは、`/_healthz` は頻繁に送られるヘルスプローブのリクエストを表します。サービスの可用性を確認するものですが、アプリケーションのパフォーマンス分析にはほとんど役立ちません。

条件グループの `context` フィールドと `error_mode` フィールドは空のままにします。Collectorは `span.name` から `span` コンテキストを推測し、グループはトップレベルの `error_mode` を引き継ぎます。

{{% notice title="これらの設定にする理由" style="info" %}}
`trace_conditions` はこのルールの対象をトレースデータに限定し、`span.name` はスパンを1つずつ評価するようCollectorに指示します。`error_mode` を `ignore` に設定すると、評価エラーが発生した場合はログに記録され、プロセッサーは残りのテレメトリの処理を続けます。一致したスパンが無視されるという意味ではありません。一致したスパンは意図的に削除されます。
{{% /notice %}}

{{% notice title="trace_conditionsを使用する" style="note" %}}
従来の `traces.span` によるフィルター設定は非推奨です。このワークショップでは `trace_conditions` を使用します。Config Builderでは、この条件は `conditions` リストを含むグループとして表されます。
{{% /notice %}}

![Adding a span-name condition under trace_conditions](../../images/config-builder-filter-trace-conditions.webp)

**Preview** を選択し、生成されたYAMLで `processors.filter/health` が定義されていることを確認してから、**Save** をクリックします。

![Previewing and adding the filter health component](../../images/config-builder-filter-health-preview.webp)

{{< /step >}}

{{< step "tracesパイプラインにプロセッサーを追加する" "2" >}}

**Pipelines** を選択し、`traces` を見つけて、鉛筆の形をした **Edit** アイコンを選択します。

**Edit pipeline** ダイアログで、**processors** の横にある **+** を選択し、`filter/health` を追加します。`memory_limiter` の直後に配置してから、**Edit** を選択します。

プロセッサーの順序は重要です。`memory_limiter` は、メモリが逼迫したときにCollectorを保護できるよう、先頭のままにします。次にフィルターが実行され、リソース情報の付加、バッチ処理、ローカルファイルへの出力、クラウドへのエクスポートの前に、不要なヘルスチェックスパンを削除します。これにより、保持しないと決めたテレメトリに余計な処理を費やさずに済みます。

{{% notice title="既存のパイプラインコンポーネントを残す" style="warning" %}}
現在選択されているレシーバー、プロセッサー、エクスポーターはすべてそのまま残します。追加するのは `filter/health` プロセッサーだけです。
{{% /notice %}}

{{< /step >}}

{{< step "生成されたYAMLを確認する" "3" >}}

**Collector YAML** を選択し、生成された設定に次の内容が含まれていることを確認します。

```yaml
processors:
  filter/health:
    error_mode: ignore
    trace_conditions:
      - conditions:
          - 'span.name == "/_healthz"'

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
        - resource_detection
        - resource/add_mode
        - batch
      exporters:
        - debug
        - file/traces
```

クラウドへのエクスポートが有効な場合は、`exporters` の下に `otlp_http` も表示されます。`filter/health` が1回だけ表示されていること、既存のコンポーネントがすべて接続されたままであることを確認します。

このConfig Builderプロジェクトは開いたままにしておきます。完成した設定は第5章でダウンロードします。

{{< /step >}}

{{% /exercise %}}

{{< checkpoint "Filter Processorがtracesパイプラインに接続されました。機密データのシナリオに進みます。" >}}
