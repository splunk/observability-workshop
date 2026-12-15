---
title: アプリケーションの実行
linkTitle: 2. アプリケーションの実行
weight: 2
time: 5 minutes
---

データベースの読み込みとシークレットの設定が完了したら、アプリを起動して2つの主要なエージェントの経路を試します。

{{< exercise title="アシスタントを実行して試す" >}}

{{< step title="ヘルスケアアシスタントアプリをデプロイする" >}}

以下のコマンドを実行して、ヘルスケアアシスタントアプリをデプロイします。

```bash
cd ~/workshop/healthcare-assistant/1-base-app
kubectl apply -f k8s.yaml
```

アプリケーションのPodが実行中であることを確認します。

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

{{< /step >}}

{{< step title="アプリケーションにアクセスする" >}}

アプリケーションにアクセスするには、Splunk Showイベントの **Connection Information** セクションにある **Shop URL** リンクをクリックします。

![Connection Information](../../images/connectioninformation.webp)

アプリケーションは次のように表示されます。

![Healthcare assistant home screen](../../images/healthcare-assistant-ui.webp?width=750px)

{{< /step >}}

{{< step title="RAGの経路を試す" >}}

薬に関する質問のサンプルボタンをクリック（または入力）します。

> What is the dosage and common side effects of Lisinopril?

エージェントが `search_medicine_qa` ツールを呼び出してpgvectorから一致するチャンクを取得し、根拠に基づいた回答を返します。

![Healthcare assistant home screen](../../images/healthcare-assistant-dosage.webp?width=750px)

{{< /step >}}

{{< step title="Text-to-SQLの経路を試す" >}}

次に、患者検索の質問をします。

> Can you look up information for patient P001?

エージェントが `get_patient_info` を呼び出し、`healthcare_patient` テーブルに対するSQLを生成して、患者の詳細情報を返します。

![Healthcare assistant home screen](../../images/healthcare-assistant-patient.webp?width=750px)

{{< /step >}}

{{< /exercise >}}

{{% notice title="足りないものに注目" style="info" %}}

アプリは動作していますが、現時点ではエージェントが何をしたかの **記録がありません**。どのツールが呼び出されたか、何が取得されたか、どれだけのトークンが使われたか、そもそも回答が正しかったかどうかも確認できません。もし今アシスタントが患者に用量を2倍にするよう伝えたとしても、それを知るのはツールからではなくソーシャルメディアからになるでしょう。次の章では、Splunk Agent Observabilityでアプリを計装し、まさにこのギャップを埋めます。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

患者検索の質問をしたとき、エージェントはどのツールを呼び出し、どのバックエンドにアクセスしますか？

{{< details summary="ここをクリックして回答を表示" >}}
エージェントは **`get_patient_info`** を呼び出します。このツールはText-to-SQLでPostgreSQLの **`healthcare_patient`** テーブルに対する `SELECT` を生成し、一致する行を返します。
{{< /details >}}
