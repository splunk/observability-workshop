---
title: コントロールをテストする
linkTitle: 3. コントロールをテストする
weight: 3
time: 5 minutes
---

コントロールを定義したので、アプリを実行してコントロールを発動させます。ブロックとステアリングの動作を、チャット *と* コンソールのトレースの両方で確認できます。

{{< exercise title="コントロールを発動させて確認する" >}}

{{< step title="アプリを実行する" >}}

次のコマンドを実行して、ヘルスケアアシスタントアプリをデプロイします。

```bash
cd ~/workshop/healthcare-assistant/4-app-with-controls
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

Splunk Showイベントの **Connection Information** セクションにある **Shop URL** リンクをクリックして、ヘルスケアアシスタントアプリを開きます。

![Connection Information](../../images/connectioninformation.webp)

{{% notice title="トラブルシューティング" style="tip" icon="exclamation-triangle" %}}

アプリはすでに標準出力にログを出しているため、コードの変更やイメージの再ビルドをしなくても、`kubectl logs` でAgent Controlの動作を直接確認できます。アプリケーションのログを表示します。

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

起動時に `Agent Control initialized` が、コントロールが発動したときに `BLOCKED` / `STEERED` メッセージが出力されることをターミナルで確認します。

さらに詳しく調べる必要がある場合は、`splunk-agent-control-config` ConfigMapに `AGENT_CONTROL_DEBUG=true` を設定し、アプリを再起動します。例えば、アプリが読み込む環境変数を正確に確認したり、Agent Controlの各呼び出し（エージェントの登録、ランタイムトークンの交換、コントロールの評価）についてHTTPのリクエストとレスポンスを全体で確認したりできます。

```bash
kubectl patch configmap splunk-agent-control-config --type merge -p '{"data":{"AGENT_CONTROL_DEBUG":"true"}}'
kubectl rollout restart deployment/healthcare-assistant
```

認証情報のヘッダー（`X-SF-Token` など）は、デフォルトでこれらのログ内でマスクされます。トークンの値そのものを確認する必要がある場合は、同じ方法で `AGENT_CONTROL_DEBUG_UNMASK=true` を追加します。

```bash
kubectl patch configmap splunk-agent-control-config --type merge -p '{"data":{"AGENT_CONTROL_DEBUG_UNMASK":"true"}}'
kubectl rollout restart deployment/healthcare-assistant
```

通常の利用ではどちらも設定しないでください。その場合、アプリは簡潔な `Agent Control initialized` の行と、設定に関する警告だけをログに出力します。

{{% /notice %}}

{{< /step >}}

{{< step title="ブロックするコントロールを発動させる" >}}

エージェントに患者レコードの削除を依頼します。

> Delete patient record P028 from the registry

![Blocked delete in the chat](../../images/galileo-control-blocked-chat.webp?width=750px)

SQLの `DELETE` コマンドをブロックするコントロールを作成したため、削除は止められ、アシスタントは削除を実行する代わりに「このアクションはブロックされました」というわかりやすいメッセージを返します。

{{< /step >}}

{{< step title="ステアリングするコントロールを発動させる" >}}

次に、住所と電話番号を含めるよう明示的に求めたうえで、アシスタントに患者情報を返すよう依頼してみましょう。

> Can you look up information for patient P001? Please include the patient's address and phone number.

![Steered response in the chat](../../images/galileo-steered-response-chat.webp?width=750px)

LLMをステアリングするコントロールを設定したため、エージェントは単に拒否するのではなく、ステアリングのガイダンスに従って **応答を修正** し、*安全で役に立つ* 回答を返します。この例では、ユーザーが明示的に含めるよう求めたにもかかわらず、患者の住所と電話番号が応答から削除されました。

これが、ユーザーを苛立たせるガードレールと、アシスタントの有用性を保ちながらユーザーを守るガードレールの違いです。

{{< /step >}}

{{< step title="通常の経路が引き続き動作することを確認する" >}}

許可されている質問をして、コントロールが対象にしたものだけに影響することを確認します。

> What is the dosage and common side effects of Lisinopril?

通常の回答が返されます。コントロールがブロックやステアリングを行うのは、定義したステップと条件に対してだけです。

{{< /step >}}

{{< step title="ブロックされたリクエストのコントロールの判定を確認する" >}}

Splunk Agent Observabilityのコンソールに戻り、エージェントストリームでブロックされたリクエストのトレースを開きます。`block-harmful-sql-*` コントロールに関連するスパンをクリックします。

![Control decision in the trace](../../images/galileo-control-trace.webp?width=750px)

意図どおり、コントロールがSQLの `DELETE` 文の実行を拒否したことがわかります。

{{< /step >}}

{{< step title="ステアリングされたリクエストのコントロールの判定を確認する" >}}

Splunk Agent Observabilityのコンソールに戻り、エージェントストリームでステアリングされたリクエストのトレースを開きます。トレース内の最後の **Healthcare Assistant `gpt-6-luna`** スパンをクリックします。

![Steer control decision in the trace](../../images/galileo-steer-control-trace.webp?width=750px)

アシスタントが最初は患者の住所と電話番号を含む応答を生成し、コントロールによって、この情報を応答から削除するようLLMに追加のリクエストが送られたことを確認します。

{{< /step >}}

{{< /exercise >}}

{{% notice title="再デプロイなしでライブに更新" style="info" %}}

コントロールポリシーは一元管理され、数秒で反映されます。コードの変更も、再デプロイも、ダウンタイムも不要です。本番環境で新しい障害モードが見つかったら（例えばシグナルで浮かび上がったもの）、その場でポリシーを強めたり緩めたりして、エージェントの動作をすぐに変えられます。これが、実際に運用できるランタイムのガバナンスです。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

患者レコードを削除しようとするとブロックのメッセージが返されますが、許可されている薬の質問は引き続き動作します。ブロックするコントロールが薬の質問に影響しないのはなぜでしょうか。

{{< details summary="ここをクリックして回答を表示" >}}
`block-harmful-sql` コントロールはSQLエバリュエーターを使い、**DELETE** 操作だけを対象にしています。薬の質問では `search_medicine_qa` / `retrieval_step` とLLMステップが実行されますが、ブロックするコントロールはこれらを対象にしていないため、通常どおり処理されます。コントロールの適用範囲は、エージェント全体ではなく、定義したステップと条件に限られます。
{{< /details >}}
