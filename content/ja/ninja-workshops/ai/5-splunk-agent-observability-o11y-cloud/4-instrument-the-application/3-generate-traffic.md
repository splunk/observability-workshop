---
title: トラフィックの生成
linkTitle: 3. トラフィックの生成
weight: 3
time: 4 minutes
---

コールバックをアタッチしたら、計装済みのアプリを実行していくつかリクエストを送信します。これで、すべてのターンがSplunk Agent Observabilityにトレースを生成するようになります。トレースの詳細は次の章で確認します。

{{< exercise title="アプリを実行してトレースを生成する" >}}

{{< step title="ヘルスケアアシスタントアプリをデプロイする" >}}

以下のコマンドを実行して、ヘルスケアアシスタントアプリをデプロイします。

```bash
cd ~/workshop/healthcare-assistant/2-app-with-instrumentation
kubectl apply -f k8s-o11y.yaml
```

新しいアプリケーションのPodが実行中であることを確認します。

{{< tabs id="healthcare-app-monitor" >}}
{{% tab title="スクリプト" %}}

```bash
kubectl get pods -l app=healthcare-assistant
```

{{% /tab %}}
{{% tab title="出力例" %}}

````
NAME                                   READY   STATUS    RESTARTS   AGE
healthcare-assistant-d764fc757-l9fxt   1/1     Running   0          20s
````

{{% /tab %}}
{{< /tabs >}}

アプリケーションにアクセスするには、Splunk Showイベントの **Connection Information** セクションにある **Shop URL** リンクをクリックします。

![Connection Information](../../images/connectioninformation.webp)

{{< /step >}}

{{< step title="いくつかリクエストを送信する" >}}

両方のツールの経路を実行して、RAGのトレースとText-to-SQLのトレースを生成します。

> What is the dosage and common side effects of Lisinopril?

> Can you look up information for patient P001?

どちらのプロンプトも、計装前と同じ回答を返すことに注目してください。コールバックはアプリの動作を変えず、記録するだけです。

{{% notice title="ヒント" style="tip" icon="exclamation-triangle" %}}

質問できる他の薬を調べたい場合は、以下のドキュメントを参照してください。

```bash
cat ~/workshop/healthcare-assistant/docs/qa.csv
```

{{% /notice %}}

{{< /step >}}

{{< step title="ハルシネーションを発生させる" >}}

次に、アプリケーションの左側にある `Log Hallucination` ボタンをクリックします。先ほどと同じ質問が送信されます。

> What is the dosage and common side effects of Lisinopril?

しかし今回は、ヘルスケアアシスタントが一般的な用量は1日100mgだと回答します。これは、実際の推奨用量である1日10〜40mgよりはるかに多い量です。

これは不正確で、危険にもなりうる回答です。こうした回答は必ず把握しておきたいところです。

{{< /step >}}

{{< step title="アプリケーションのログを確認する" >}}

以下のコマンドでアプリケーションのログを表示します。

```bash
kubectl logs -l app=healthcare-assistant
```

すべてが想定どおりに動作していれば、ログに以下が表示されます。

````
Collecting usage statistics. To deactivate, set browser.gatherUsageStats to false.

2026-07-07 17:52:39.433 Uvicorn server started on :::8501

  You can now view your Streamlit app in your browser.

  Local URL: http://localhost:8501
  Network URL: http://10.42.0.18:8501
  External URL: http://98.92.157.71:8501
````

{{% notice title="ヒント" style="tip" icon="exclamation-triangle" %}}

このアプリでは、`~/workshop/healthcare-assistant/2-app-with-instrumentation/agent.py` の先頭付近で、SDKのコンソールログが `INFO` レベルですでに有効になっています。SDKの動作をさらに詳しく確認したい場合は、一時的に `DEBUG` に上げます。

```python
from splunk_ao.utils.log_config import enable_console_logging
import logging

enable_console_logging(level=logging.DEBUG)
```

次に、Dockerイメージを再ビルドします。

```bash
cd ~/workshop/healthcare-assistant
docker build -f 2-app-with-instrumentation/Dockerfile -t localhost:9999/healthcare-assistant:app-with-instrumentation-v5 .
docker push localhost:9999/healthcare-assistant:app-with-instrumentation-v5
```

`~/workshop/healthcare-assistant/2-app-with-instrumentation/k8s-o11y.yaml` ファイルを更新し、代わりにローカルのイメージを参照するようにします。

````
image: localhost:9999/healthcare-assistant:app-with-instrumentation-v5
````

そして、アプリケーションを再デプロイします。

```bash
cd ~/workshop/healthcare-assistant/2-app-with-instrumentation
kubectl apply -f k8s-o11y.yaml
```

以下のコマンドでアプリケーションのログを表示します。

{{< tabs id="healthcare-app-logs" >}}
{{% tab title="スクリプト" %}}

```bash
kubectl logs -l app=healthcare-assistant
```

{{% /tab %}}
{{% tab title="出力例" %}}

````
  You can now view your Streamlit app in your browser.

  Local URL: http://localhost:8501
  Network URL: http://10.42.2.14:8501
  External URL: http://35.175.237.123:8501

INFO - splunk_ao.logger - Ingest service healthy at https://api.multitenant.galileocloud.io, using IngestTraces client
INFO - splunk_ao.logger - Searching for session with external ID: ca0f30ed-9b69-401a-8258-b9c043bdc73a ...
INFO - splunk_ao.logger - Starting a new session...
INFO - splunk_ao.logger - Session started with ID: ec03c538-cf9e-4bed-b97e-4b3c2e46ffbc
````

{{% /tab %}}
{{< /tabs >}}

{{% /notice %}}

{{< /step >}}

{{< /exercise >}}

{{% notice title="ここまでで得られたもの" style="info" %}}

小さな変更1つで、ブラックボックスの状態から完全なキャプチャへと進みました。すべてのターンについて、プロンプト、レスポンス、ツール呼び出し、検索、トークン数、レイテンシがすべて記録されるようになりました。次の章では、これを活用して、エージェントが何をしたかを詳しく調査します。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

メッセージを3つ送信しました。おおよそいくつのトレースが作成されたでしょうか。また、それは何によって決まりますか？

{{< details summary="ここをクリックして回答を表示" >}}
**ユーザーターンごとに1つ、合計3つのトレースです。** 呼び出しごとに新しいコールバックがアタッチされ、LangGraphのターン全体が1つのルート実行として動作するため、各メッセージは、ネストされたLLMスパンとツールスパンを含む1つのトレースになります。トレースの詳細は次のセクションで確認します。
{{< /details >}}
