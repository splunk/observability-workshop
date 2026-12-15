---
title: トラフィックの生成
linkTitle: 3. トラフィックの生成
weight: 3
time: 4 minutes
---

コールバックを接続した状態で、計装済みアプリを実行していくつかのリクエストを送信します。これにより、各ターンでSplunk Agent Observabilityにトレースが生成されます。次の章でこれらのトレースを詳しく確認します。

{{< exercise title="アプリの実行とトレースの生成" >}}

{{< step title="ヘルスケアアシスタントアプリのデプロイ" >}}

以下のコマンドを実行してヘルスケアアシスタントアプリをデプロイします。

```bash
cd ~/workshop/healthcare-assistant/2-app-with-instrumentation
kubectl apply -f k8s.yaml
```

新しいアプリケーションPodが実行中であることを確認します。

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

{{< step title="リクエストの送信" >}}

RAGトレースとtext-to-SQLトレースの両方を生成するために、両方のツールパスを実行します。

> What is the dosage and common side effects of Lisinopril?

> Can you look up information for patient P001?

各プロンプトは計装前と同じ回答を返します。コールバックはアプリの動作を変更せず、記録するだけです。

{{% notice title="ヒント" style="tip" icon="exclamation-triangle" %}}

他の薬について質問したい場合は、以下のドキュメントを参照してください。

```bash
cat ~/workshop/healthcare-assistant/docs/qa.csv
```

{{% /notice %}}

{{< /step >}}

{{< step title="ハルシネーションのトリガー" >}}

次に、アプリケーションの左側にある `Log Hallucination` ボタンをクリックします。これにより、先ほどと同じ質問が送信されます。

> What is the dosage and common side effects of Lisinopril?

しかし今回は、ヘルスケアアシスタントが一般的な投与量を1日100mgと回答します。これは実際の推奨投与量である1日10-40mgよりもはるかに高い値です。

これは不正確で、潜在的に危険な回答であり、必ず把握しておきたい問題です。

{{< /step >}}

{{< step title="アプリケーションログの確認" >}}

以下のコマンドを使用してアプリケーションログを表示します。

```bash
kubectl logs -l app=healthcare-assistant
```

すべてが正常に動作していれば、ログに以下のように表示されます。

````
Collecting usage statistics. To deactivate, set browser.gatherUsageStats to false.

2026-07-07 17:52:39.433 Uvicorn server started on :::8501

  You can now view your Streamlit app in your browser.

  Local URL: http://localhost:8501
  Network URL: http://10.42.0.18:8501
  External URL: http://98.92.157.71:8501
````

{{% notice title="ヒント" style="tip" icon="exclamation-triangle" %}}

アプリは `~/workshop/healthcare-assistant/2-app-with-instrumentation/agent.py` の先頭付近で、SDKのコンソールログを `INFO` レベルですでに有効にしています。SDKが何を行っているかをさらに詳しく確認するには、一時的に `DEBUG` に上げます。

```python
from splunk_ao.utils.log_config import enable_console_logging
import logging

enable_console_logging(level=logging.DEBUG)
```

その後、Dockerイメージを再ビルドします。

```bash
cd ~/workshop/healthcare-assistant
docker build -f 2-app-with-instrumentation/Dockerfile -t localhost:9999/healthcare-assistant:app-with-instrumentation-v5 .
docker push localhost:9999/healthcare-assistant:app-with-instrumentation-v5
```

代わりにローカルイメージを参照するように、`~/workshop/healthcare-assistant/2-app-with-instrumentation/k8s.yaml` ファイルを更新します。

````
image: localhost:9999/healthcare-assistant:app-with-instrumentation-v5
````

そしてアプリケーションを再デプロイします。

```bash
cd ~/workshop/healthcare-assistant/2-app-with-instrumentation
kubectl apply -f k8s.yaml
```

以下のコマンドを使用してアプリケーションログを表示します。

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

{{% notice title="今回実現したこと" style="info" %}}

1つの小さな変更で、ブラックボックスから完全なキャプチャへと移行しました。すべてのプロンプト、レスポンス、ツール呼び出し、検索、トークン数、レイテンシーが各ターンごとに記録されるようになりました。次の章では、このデータを活用してエージェントが何を行ったかを正確に調査します。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

3つのメッセージを送信しました。おおよそいくつのトレースが作成され、何がそれを決定しますか？

{{< details summary="クリックして回答を表示" >}}
**3つのトレース（ユーザーのターンごとに1つ）。** 呼び出しごとに新しいコールバックが接続され、LangGraphのターン全体が単一のルート実行として動作するため、各メッセージがネストされたLLMおよびツールのスパンを含む1つのトレースになります。次のセクションでトレースをより詳しく確認します。
{{< /details >}}
