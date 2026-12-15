---
title: アプリに Agent Control を追加する
linkTitle: 1. アプリに Agent Control を追加する
weight: 1
time: 8 minutes
---

まず、Agent Control SDKをアプリに組み込みます。設定を追加し、パッケージをインストールし、制御可能なステップを登録します。

{{< exercise title="Agent Controlを追加する" >}}

{{< step title="環境をセットアップする" >}}

agent controlsのフォルダーに移動します。

```bash
cd ~/workshop/healthcare-assistant/4-app-with-controls
```

{{< /step >}}

{{< step title="Agent ControlのConfigMapを作成する" >}}

次のコマンドを実行して、KubernetesのConfigMapを作成します。アプリケーションはこれを使ってAgent Controlsを設定します。

```bash
kubectl create configmap splunk-agent-control-config \
  --from-literal=AGENT_CONTROL_URL="https://app.$REALM.observability.splunkcloud.com/ao/agent-control" \
  --from-literal=AGENT_CONTROL_AGENT_NAME="agent-control-example" \
  --from-literal=AGENT_CONTROL_API_KEY_HEADER="X-SF-Token" \
  --from-literal=AGENT_CONTROL_RUNTIME_TOKEN_HEADER="X-Agent-Control-Runtime-Token" \
  --from-literal=AGENT_CONTROL_RUNTIME_AUTH_MODE="jwt" \
  --from-literal=AGENT_CONTROL_TARGET_TYPE="log_stream"
```

{{< /step >}}

{{< step title="Agent Controlのパッケージを追加する" >}}

`requirements.txt` にAgent Controlのパッケージが含まれていることを確認します。

```text
agent-control-sdk[splunk-ao]==8.15.0
agent-control-evaluators==8.15.0
agent-control-evaluator-galileo==8.15.0
agent-control-models==8.15.0
```

{{< /step >}}

{{< step title="インポートを追加してステップをデコレートする" >}}

`agent.py` では、インポートセクションの末尾にAgent Controlのインポートを追加してあります。

```python
from agent_control import ControlSteerError, ControlViolationError, control
```

コントロールの段階では、これらを3か所で使います（このフォルダーではすでに組み込み済みです）。

* LLM呼び出しは `@control(step_name=LLM_STEP_NAME, step_type=LLM_STEP_TYPE)` でラップされています。ここで `LLM_STEP_NAME = "Healthcare Assistant"`、`LLM_STEP_TYPE = "llm"` としているため、モデルの応答を評価、ブロック、ステアリングできます。
* 各ツール（`get_patient_info`、`delete_patient_record`、検索ツール用の共有の `retrieval_step`）は、`helpers/agent_control_helpers.py` のヘルパーを通じて制御可能なステップとして登録されています。
* エージェントはSplunk AOのロガーでコントロールスパンを有効にし（`splunk_ao_logger.enable_agent_control()`）、`init_agent_control(...)` でステップを登録します。これにより、このエージェントにどのステップがあるかをコンソールが把握できます。

{{% notice title="コードでのブロックとステアリングの扱い" style="info" %}}

コントロールが発動すると、SDKが例外を送出し、エージェントがそれをキャッチします。

* `ControlViolationError` → ステップが **ブロック** されます。ユーザーには、ブロックされたことを伝えるわかりやすいメッセージが返されます。
* `ControlSteerError` → ステップが **ステアリング** されます。エージェントはステアリングのガイダンスを使ってプロンプトを組み立て直し、（最大 `MAX_STEER_RETRIES` 回まで）リトライします。それでも対応できなければ、安全なメッセージにフォールバックします。

{{% /notice %}}

{{< /step >}}

{{< /exercise >}}

{{< checkpoint title="理解度チェック" >}}

アプリでの `ControlViolationError` と `ControlSteerError` の扱いには、どのような違いがあるでしょうか。

{{< details summary="ここをクリックして回答を表示" >}}
`ControlViolationError` はステップを **ブロック** します。アクションは止められ、ユーザーにはブロックされたことを伝えるわかりやすいメッセージが返されます。`ControlSteerError` はステップを **ステアリング** します。エージェントはステアリングのガイダンスをプロンプトに追加して（数回まで）リトライし、修正した応答を生成しようとします。それでも従えない場合にだけ、安全なメッセージにフォールバックします。
{{< /details >}}
