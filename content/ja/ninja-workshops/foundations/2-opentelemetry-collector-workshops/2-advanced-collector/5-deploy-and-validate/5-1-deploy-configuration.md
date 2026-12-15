---
title: 5.1 設定のデプロイ
linkTitle: 5.1 設定のデプロイ
weight: 1
time: 3 minutes
---

{{% exercise title="完成した設定で起動する" %}}

第2章から第4章までの作業中、1つのConfig Builderプロジェクトを開いたままにしていました。ここでデプロイすると、フィルター、機密データの保護、ログの変換がまとめて適用されます。再起動も1回で済むため、変更前と変更後の検証も追いやすくなります。

{{< step "完成したYAMLを確認する" "1" >}}

**Collector YAML** で、次の点を確認します。

- `filter/health`、`attributes`、`redaction` が `traces` に接続されていること。
- `transform` が `resource_detection` の後で `logs/workshop` に接続されていること。
- インポートした8つのパイプライン（`traces`、`metrics`、`metrics/internal`、`logs/signalfx`、`logs`、`logs/entities`、`metrics/workshop`、`logs/workshop`）がすべて存在すること。
- `metrics/internal`、`logs/signalfx`、`logs/entities` が変更されていないこと。
- デフォルトの `logs` パイプラインが、引き続き `splunk_hec` と `splunk_hec/profiling` を使用していること。HECの認証情報はYAMLに貼り付けないでください。エクスポーターは引き続き環境変数を参照します。

{{< tabs id="completed-config-source" >}}
{{% tab title="同じコンピューター" %}}

**Download YAML** を選択し、ファイルを `agent_config.yaml` として保存します。

{{% /tab %}}
{{% tab title="Splunk Showインスタンス" %}}

YAMLをダウンロードしたり転送したりする必要はありません。ファイル転送やコピー＆ペーストでの問題を避けるため、ステップ2では、Splunk Showインスタンス上にすでに用意されている完成済みの設定を使用します。

{{% /tab %}}
{{< /tabs >}}

{{% notice title="認証情報をYAMLに含めない" style="warning" %}}
YAMLには、トークンの値ではなく、環境変数への参照を含める必要があります。
{{% /notice %}}

{{< /step >}}

{{< step "実行中の設定を置き換える" "2" >}}

**Collector terminal** で `Ctrl-C` を押してCollectorを停止します。次に、実行方法に応じたタブを選択します。

{{< tabs id="config-transfer" >}}
{{% tab title="同じコンピューター" %}}

```bash
cp ~/Downloads/agent_config.yaml [WORKSHOP]/1-agent/agent_config.yaml
```

`[WORKSHOP]` はワークショップのフルパスに置き換えます。

{{% /tab %}}
{{% tab title="Splunk Showインスタンス" %}}

Splunk Showインスタンスの **Command terminal** で、完成済みの設定をCollectorのフォルダーにコピーします。

```bash
cp ~/workshop/ninja/advanced-otel/agent_config.solution.yaml \
  ~/advanced-otel-workshop/1-agent/agent_config.yaml
```

このようにローカルでコピーすれば `scp` を使わずに済み、完成したYAMLをSSHセッションに貼り付ける必要もありません。

{{% /tab %}}
{{< /tabs >}}

{{% notice title="復旧用のコピー" style="info" %}}
完成した設定のコピーをもう一度入手する必要がある場合、Splunk Showの参加者は `~/workshop/ninja/advanced-otel/agent_config.solution.yaml` を再度コピーできます。ブラウザと同じコンピューターでCollectorを実行している参加者は、[agent_config.solution.yaml](https://github.com/splunk/observability-workshop/blob/main/workshop/ninja/advanced-otel/agent_config.solution.yaml) をダウンロードし、`[WORKSHOP]/1-agent/agent_config.yaml` にコピーできます。
{{% /notice %}}

File Log Receiverが新しいJSONのテストデータだけを読み取るよう、以前のプレーンテキストのログを移動します。

```bash
test ! -f quotes.log || mv quotes.log quotes.log.before-config-builder
```

{{< /step >}}

{{< step "Collectorを再起動する" "3" >}}

{{% notice title="先に以前のCollectorを停止する" style="warning" %}}
ワークショップのポートで待ち受けられるCollectorは1つだけです。`Ctrl-C` を押した後に、以前のCollectorが停止したことを確認してください。**Command terminal** で `ps aux | grep '[o]telcol'` を実行します。ワークショップのCollectorが表示された場合は、そのターミナルに戻って `Ctrl-C` を押してから先に進みます。
{{% /notice %}}

```bash
source ../workshop-env.sh
../otelcol --config=agent_config.yaml
```

**Command terminal** で、Collectorの準備ができていることを確認します。

```bash
curl -fsS http://127.0.0.1:13133/ && echo "Collector is ready"
```

ステップ5.2のために、Collectorは実行したままにしておきます。

{{% expand title="Collectorが起動しない場合" %}}

1. 起動時に最初に出力されたエラーを読みます。Collectorのエラーには通常、失敗の原因となったコンポーネント、設定フィールド、またはネットワークアドレスが示されています。
2. エラーに `address already in use` が含まれている場合は、`ps aux | grep '[o]telcol'` を実行します。以前のワークショップのCollectorを `Ctrl-C` で停止してから、Collectorをもう一度起動します。
3. Collectorの診断情報をさらに確認するには、デバッグログを有効にして再起動します。

   ```bash
   source ../workshop-env.sh
   SPLUNK_COLLECTOR_LOG_LEVEL=debug ../otelcol --config=agent_config.yaml
   ```

4. エラーに `agent_config.yaml` 内のコンポーネントやフィールドが示されている場合は、**復旧用のコピー** の注記で説明している完成済みの設定と比較します。エラーを解決できない場合は、ファイルをその復旧用のコピーで置き換えます。
5. `workshop-env.sh` が見つからない場合は、`[WORKSHOP]/setup-workshop.sh` を再実行します。

{{% /expand %}}

{{< /step >}}

{{% /exercise %}}

{{< checkpoint "更新した単一のCollector設定が実行されています。" >}}
