---
title: アプリに Agent Control を追加する
linkTitle: 1. アプリに Agent Control を追加する
weight: 1
time: 8 minutes
---

まず、Agent Control SDKをアプリに組み込みます。設定の追加、パッケージのインストール、制御可能なステップの登録を行います。

{{< exercise title="Agent Controlの追加" >}}

{{< step title="環境のセットアップ" >}}

agent controlsフォルダーに移動します。

```bash
cd ~/workshop/healthcare-assistant/4-app-with-controls
```

{{< /step >}}

{{< step title="Agent Control Config Mapの作成" >}}

以下のコマンドを実行してKubernetes config mapを作成します。アプリケーションはこれを使用してAgent Controlsを設定します。

```bash
kubectl create configmap splunk-agent-control-config \
  --from-literal=SPLUNK_AO_API_URL="https://api.multitenant.sao.splunkcloud.com" \
  --from-literal=AGENT_CONTROL_URL="https://console.multitenant.sao.splunkcloud.com/api/agent-control" \
  --from-literal=AGENT_CONTROL_AGENT_NAME="agent-control-example" \
  --from-literal=AGENT_CONTROL_API_KEY_HEADER="Splunk-AO-API-Key" \
  --from-literal=AGENT_CONTROL_RUNTIME_AUTH_MODE="jwt" \
  --from-literal=AGENT_CONTROL_TARGET_TYPE="log_stream"
```

{{< /step >}}

{{< step title="Agent Controlパッケージの追加" >}}

`requirements.txt` にAgent Controlのパッケージが含まれていることを確認します。

```text
agent-control-sdk[splunk-ao]==8.15.0
agent-control-evaluators==8.15.0
agent-control-evaluator-galileo==8.15.0
agent-control-models==8.15.0
```

{{< /step >}}

{{< step title="インポートの追加とステップのデコレート" >}}

`agent.py` のインポートセクションの末尾に、Agent Controlのインポートを追加しています。

```python
from agent_control import ControlSteerError, ControlViolationError, control
```

controlsステージでは、これらを3箇所で使用しています（このフォルダーでは既に設定済み）。

* LLM呼び出しは `@control(step_name=LLM_STEP_NAME, step_type=LLM_STEP_TYPE)` でラップされています。ここで `LLM_STEP_NAME = "Healthcare Assistant"`、`LLM_STEP_TYPE = "trace"` とし、モデルの応答を評価、ブロック、またはステアリングできるようにします。
* 各ツールは制御可能なステップとして登録されています（`get_patient_info`、`delete_patient_record`、および検索ツール用の共有 `retrieval_step`）。これは `helpers/agent_control_helpers.py` のヘルパーを通じて行われます。
* エージェントはSplunk AO loggerでコントロールスパンを有効化し（`splunk_ao_logger.enable_agent_control()`）、`init_agent_control(...)` でステップを登録することで、コンソールがこのエージェントにどのステップが存在するかを認識できるようにします。

{{% notice title="ブロックとステアリングのコード上での処理方法" style="info" %}}

controlが発火すると、SDKは例外を発生させ、エージェントがそれをキャッチします。

* `ControlViolationError` → ステップが **ブロック** されます。ユーザーにはブロックされたことを伝えるメッセージが表示されます。
* `ControlSteerError` → ステップが **ステアリング** されます。エージェントはステアリングガイダンスを含めてプロンプトを再構築し、リトライします（最大 `MAX_STEER_RETRIES` 回）。それでもうまくいかない場合は、安全なメッセージにフォールバックします。

{{% /notice %}}

{{< /step >}}

{{< /exercise >}}

{{< checkpoint title="理解度チェック" >}}

アプリが `ControlViolationError` と `ControlSteerError` を処理する方法の違いは何ですか？

{{< details summary="回答を表示" >}}
`ControlViolationError` はステップを **ブロック** します。アクションは停止し、ユーザーにはブロックメッセージが表示されます。`ControlSteerError` はステップを **ステアリング** します。エージェントはステアリングガイダンスをプロンプトに追加してリトライし（数回まで）、修正された応答を生成しようとします。それでも準拠できない場合にのみ、安全なメッセージにフォールバックします。
{{< /details >}}
