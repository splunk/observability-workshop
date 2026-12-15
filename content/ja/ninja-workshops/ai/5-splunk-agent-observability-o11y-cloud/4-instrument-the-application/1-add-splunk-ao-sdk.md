---
title: Splunk Agent Observability SDKと設定の追加
linkTitle: 1. Splunk Agent Observability SDKの追加
weight: 1
time: 3 minutes
---


まず、PythonアプリケーションにSplunk Agent Observability SDKを追加します。次に、SDKがトレースを *どこに* 送信するかを把握できるように設定を追加します。

{{< exercise title="SDKと設定の追加" >}}

{{< step title="Splunk Agent Observabilityパッケージを追加する" >}}

`~/workshop/healthcare-assistant/2-app-with-instrumentation/requirements.txt` ファイルを開くと、このパッケージがすでに追加されていることがわかります。

````
splunk-ao
````

{{< /step >}}

{{< step title="Kubernetes Secretを作成する" >}}

以下のコマンドを実行して、Kubernetes Secretを作成します。このSecretには、Splunk Agent ObservabilityがトレースをO11y Cloudに送信するために使用するアクセストークンを格納します。

```bash
kubectl create secret generic splunk-ao-secret \
--from-literal=SPLUNK_AO_O11Y_TOKEN="$ACCESS_TOKEN"
```

{{< /step >}}

{{< step title="Config Mapを作成する" >}}

以下のコマンドを実行して、Kubernetes Config Mapを作成します。アプリケーションはこれを使用して、Splunk Agent Observabilityへのトレースの送信方法を決定します。

```bash
kubectl create configmap splunk-ao-config \
--from-literal=SPLUNK_AO_REALM="$REALM" \
--from-literal=SPLUNK_AO_PROJECT="$SPLUNK_AO_PROJECT" \
--from-literal=SPLUNK_AO_AGENT_STREAM="$INSTANCE"
```

{{% notice title="プロジェクトとエージェントストリーム" style="info" %}}

`SPLUNK_AO_PROJECT` と `SPLUNK_AO_AGENT_STREAM` は、Splunk Agent Observabilityのコンソールでトレースが表示される場所を決定します。空のままにすると、SDKはどちらも `default` という名前のプロジェクトとエージェントストリームにフォールバックします。

{{% /notice %}}

{{< /step >}}

{{< /exercise >}}

{{< checkpoint title="理解度チェック" >}}

`splunk-ao-config` Config Mapから `SPLUNK_AO_PROJECT` と `SPLUNK_AO_AGENT_STREAM` を削除した場合、トレースはどこに表示されますか？

{{< details summary="ここをクリックして回答を表示" >}}
`default` という名前のプロジェクトと、`default` という名前のエージェントストリームに表示されます。これらのキーが空の場合、`setup_env.py` は空の `SPLUNK_AO_PROJECT` / `SPLUNK_AO_AGENT_STREAM` の値をエクスポートし、Splunk AO SDKは組み込みの `default` プロジェクトと `default` エージェントストリームにフォールバックします。
{{< /details >}}
