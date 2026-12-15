---
title: 1.1 Collectorの起動と確認
linkTitle: 1.1 Collectorの起動
weight: 1
time: 3 minutes
---

Collectorはフォアグラウンドで実行され、`agent_config.yaml` を使用します。

{{% exercise title="Collectorを起動してヘルスを確認する" %}}

{{< step "Collectorを起動する" "1" >}}

前提条件で使ったターミナルを **Collector terminal** として再利用します。Splunk Showインスタンスを使っていて、そのターミナルを閉じてしまった場合は、メールまたはファシリテーターから提供されたSSHコマンドとパスワードで再接続します。

**Collector terminal** で次のコマンドを実行します。

```bash
cd 1-agent
source ../workshop-env.sh
../otelcol --config=agent_config.yaml
```

Collectorはフォアグラウンドで実行したままにします。このターミナルには、Collectorの起動メッセージとdebugエクスポーターの出力が表示されます。

{{< /step >}}

{{< step "コマンド用のターミナルを1つ開く" "2" >}}

負荷の生成、ヘルスチェック、`jq` による検証のために、ターミナルをもう1つ開きます。これが、ワークショップ全体を通して使う **Command terminal** です。

Splunk Showインスタンスを使っている場合は、同じSSHコマンドとパスワードでもう一度接続します。その後、次のコマンドを実行します。

```bash
cd 1-agent
```

必要なターミナルは、再利用した **Collector terminal** と **Command terminal** の2つだけです。

{{< /step >}}

{{< step "Collectorのヘルスを確認する" "3" >}}

**Command terminal** で、Collectorのヘルスチェックエンドポイントを確認します。

```bash
curl -fsS http://127.0.0.1:13133/ && echo "Collector is ready"
```

`Collector is ready` と表示されるまで待ちます。**Collector terminal** で、Collectorが設定エラーを出さずに実行を続けていることを確認します。

{{< /step >}}

{{% /exercise %}}

{{< checkpoint "Collectorが1つのagent_config.yamlファイルで実行されています。" >}}
