---
title: Splunk Agent Observability SDKと設定の追加
linkTitle: 1. Splunk Agent Observability SDKの追加
weight: 1
time: 3 minutes
---


まず、PythonアプリケーションにSplunk Agent Observability SDKを追加します。次に、SDKがトレースの *送信先* を知るための設定を追加します。

{{< exercise title="SDKと設定の追加" >}}

{{< step title="Splunk Agent Observabilityパッケージの追加" >}}

`~/workshop/healthcare-assistant/2-app-with-instrumentation/requirements.txt` ファイルを開くと、このパッケージがすでに追加されていることがわかります。

````
splunk-ao
````

{{< /step >}}

{{< step title="Kubernetes Secretの作成" >}}

以下のコマンドを実行して、Splunk Agent Observability APIキーを格納するKubernetes Secretを作成します。

```bash
kubectl create secret generic splunk-ao-secret \
  --from-literal=SPLUNK_AO_API_KEY="$SPLUNK_AO_API_KEY"
```

{{< /step >}}

{{< step title="Config Mapの作成" >}}

以下のコマンドを実行して、Kubernetes Config Mapを作成します。アプリケーションはこれを使用してSplunk Agent Observabilityへのトレース送信方法を決定します。

```bash
kubectl create configmap splunk-ao-config \
  --from-literal=SPLUNK_AO_CONSOLE_URL="$SPLUNK_AO_CONSOLE_URL" \
  --from-literal=SPLUNK_AO_PROJECT="$SPLUNK_AO_PROJECT" \
  --from-literal=SPLUNK_AO_AGENT_STREAM="$INSTANCE"
```

{{% notice title="プロジェクトとエージェントストリーム" style="info" %}}

`SPLUNK_AO_PROJECT` と `SPLUNK_AO_AGENT_STREAM` は、Splunk Agent Observabilityコンソールでトレースが表示される場所を決定します。空のままにすると、SDKはプロジェクトとエージェントストリームの両方が `default` という名前にフォールバックします。

{{% /notice %}}

{{< /step >}}

{{< /exercise >}}

{{< checkpoint title="理解度チェック" >}}

`splunk-ao-config` Config Mapから `SPLUNK_AO_PROJECT` と `SPLUNK_AO_AGENT_STREAM` を削除した場合、トレースはどこに表示されますか？

{{< details summary="回答を表示" >}}
`default` という名前のプロジェクトと `default` という名前のエージェントストリームに表示されます。これらのキーが空の場合、`setup_env.py` は空の `SPLUNK_AO_PROJECT` / `SPLUNK_AO_AGENT_STREAM` 値をエクスポートし、Splunk AO SDKは組み込みの `default` プロジェクトと `default` エージェントストリームにフォールバックします。
{{< /details >}}
