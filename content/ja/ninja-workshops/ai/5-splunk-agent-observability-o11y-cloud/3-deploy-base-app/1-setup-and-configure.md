---
title: セットアップと設定
linkTitle: 1. セットアップと設定
weight: 1
time: 10 minutes
---

この章では `1-base-app` フォルダーで作業します。以下の手順で、Python環境の作成、シークレットの設定、データベースの起動、エージェントが必要とするサンプルデータの読み込みを行います。

{{< exercise title="ベースアプリケーションのセットアップ" >}}

{{< step title="ラボインスタンスにログインする" >}}

ワークショップのEC2インスタンスに接続します（接続情報はインストラクターから提供されます）。ヘルスケアアシスタントは `~/workshop/healthcare-assistant/` にプリロードされており、`OPENAI_API_KEY` は環境変数に設定済みです。

{{< /step >}}

{{< step title="Kubernetes Secretを作成する" >}}

以下のコマンドを実行して、Kubernetes Secretを作成します。アプリケーションはこのSecretを使ってOpenAIモデルに接続します。

```bash
kubectl create secret generic openai-api \
  --from-literal=openai-api-key="$OPENAI_API_KEY" \
  --from-literal=openai-api-endpoint="$OPENAI_BASE_URL"
```

{{< /step >}}

{{< step title="Kubernetes Config Mapを作成する" >}}

以下のコマンドを実行して、アプリケーションが使用する追加の設定パラメータを格納するKubernetes Config Mapを作成します。

```bash
cd ~/workshop/healthcare-assistant/1-base-app
kubectl apply -f healthcare-assistant-config.yaml
```

{{< /step >}}

{{< step title="PostgreSQLデータベースを起動する" >}}

ヘルスケアアシスタントは、薬のFAQの埋め込みと患者記録を、`pgvector` 拡張を有効にしたPostgreSQLに保存します。以下のコマンドで、KubernetesでPostgreSQLを起動します。

```bash
cd ~/workshop/healthcare-assistant/1-base-app
kubectl apply -f postgres.yaml
```

PostgreSQLが実行中であることを確認します。

{{< tabs id="postgres-check" >}}
{{% tab title="スクリプト" %}}

```bash
kubectl get pods -l app=postgres
```

{{% /tab %}}
{{% tab title="出力例" %}}

```bash
NAME                        READY   STATUS    RESTARTS   AGE
postgres-66ffcf4b8c-8s5lp   1/1     Running   0          16s
```

{{% /tab %}}
{{< /tabs >}}

{{< /step >}}

{{< step title="ベクトルデータとリレーショナルテーブルを読み込む" >}}

薬のFAQをpgvectorに埋め込み、患者レジストリをPostgreSQLに読み込みます。ヘルパースクリプトがその両方を行います。

```bash
cd ~/workshop/healthcare-assistant/1-base-app
kubectl apply -f setup-job.yaml 
```

これにより `python helpers/setup_vectordb.py local` が実行され、`docs/qa.csv` から `healthcare_local_index` pgvectorコレクションが、`docs/relational_patient.csv` から `healthcare_patient` テーブルが作成されます。

以下のコマンドでジョブを監視します（ジョブが開始されるまで30〜60秒かかる場合があります）。

{{< tabs id="vectordb-monitor" >}}
{{% tab title="スクリプト" %}}

```bash
kubectl logs -f job/vectordb-setup
```

{{% /tab %}}
{{% tab title="出力例" %}}

````
Setting up vector database for healthcare in hosted environment
🔧 Environment setup complete
Using chunk_size: 1000, chunk_overlap: 200
Using embedding model: text-embedding-3-large
Creating PostgreSQL/pgvector collection: healthcare_hosted_index
Adding documents to vector store...
Loading relational tables for healthcare...
✓ Loaded relational table healthcare_patient (30 rows) from relational_patient.csv
✅ Successfully created vector database for healthcare
📊 Total documents embedded: 15
🔗 PostgreSQL collection: healthcare_hosted_index
````

{{% /tab %}}
{{< /tabs >}}

{{< /step >}}

{{< /exercise >}}
