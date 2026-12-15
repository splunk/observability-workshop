---
title: ベクトルデータベースのデプロイ
linkTitle: 8. ベクトルデータベースのデプロイ
weight: 8
time: 10 minutes
---

このステップでは、OpenShiftクラスターにベクトルデータベースをデプロイし、ワークショップ参加者が使用するテストデータを投入します。

## ベクトルデータベースのデプロイ

このワークショップでは、オープンソースのベクトルデータベースである [Weaviate](https://weaviate.io/) をデプロイします。

まず、WeaviateのHelmチャートを含むWeaviate Helmリポジトリを追加します。

``` bash
helm repo add weaviate https://weaviate.github.io/weaviate-helm
helm repo update
```

`weaviate/weaviate-values.yaml` ファイルには、Weaviateベクトルデータベースのデプロイに使用する設定が含まれています。

WeaviateがPrometheusレシーバーでスクレイピングできるメトリクスを公開するように、以下の環境変数を `TRUE` に設定しています。

````
  PROMETHEUS_MONITORING_ENABLED: true
  PROMETHEUS_MONITORING_GROUP: true
````

追加のカスタマイズオプションについては、[Weaviate のドキュメント](https://docs.weaviate.io/deploy/installation-guides/k8s-installation)を参照してください。

新しいNamespaceを作成します。

``` bash
oc create namespace weaviate
```

以下のコマンドを実行して、Weaviateが特権コンテナを実行できるようにします。

> 注意: この方法は本番環境では推奨されません。

``` bash
oc adm policy add-scc-to-user privileged -z default -n weaviate
```

Docker Hubでは、匿名でのイメージpullがIPアドレスごとに6時間あたり100回に制限されており、クラスター内のすべてのノードは1つのアドレスを共有しています。
すでにいくつかのコンポーネントをデプロイしている場合、この制限に達して `toomanyrequests` メッセージを伴う `ImagePullBackOff` エラーが発生することがあります。
これを回避するには、無料のDocker Hubアカウントとアクセストークン（Docker HubのAccount Settings > Personal access tokensで作成）を使用してpullシークレットを作成し、デフォルトのサービスアカウントにリンクします。

> [!NOTE]
> pull シークレットは、イメージ名で指定されたレジストリに適用されます。そのため、この values ファイルでは Weaviate を `docker.io` から pull しています。

``` bash
oc create secret docker-registry dockerhub-creds \
  --docker-server=docker.io \
  --docker-username=<your Docker Hub username> \
  --docker-password=<your Docker Hub access token> \
  -n weaviate

oc secrets link default dockerhub-creds --for=pull -n weaviate
```

次に、Weaviateをデプロイします。

``` bash
helm upgrade --install \
  "weaviate" \
  weaviate/weaviate \
  --namespace "weaviate" \
  --values ./weaviate/weaviate-values.yaml
```

## ベクトルデータベースへのデータ投入

Weaviateが起動したので、ワークショップでカスタムアプリケーションと共に使用するデータを追加します。

この作業に使用するアプリケーションは、[LangChain Playbook for NeMo Retriever Text Embedding NIM](https://docs.nvidia.com/nim/nemo-retriever/text-embedding/latest/playbook.html#generate-embeddings-with-text-embedding-nim) に基づいています。

`./load-embeddings/k8s-job.yaml` の設定に従い、[NVIDIA H200 Tensor Core GPU のデータシート](https://nvdam.widen.net/content/udc6mzrk7a/original/hpc-datasheet-sc23-h200-datasheet-3002446.pdf)をベクトルデータベースにロードします。

このドキュメントには、大規模言語モデルが学習していないNVIDIA H200 GPUに関する情報が含まれています。ワークショップの次のパートでは、ベクトルデータベースにロードされたこのドキュメントのコンテキストを使用して、LLMが質問に回答するアプリケーションを構築します。

OpenShiftクラスターにKubernetes Jobをデプロイしてエンベディングをロードします。
このプロセスが1回だけ実行されるようにするために、PodではなくKubernetes Jobを使用します。

``` bash
oc create namespace llm-app
```

load-embeddingsイメージもDocker Hubからpullされるため、先ほどpullシークレットを作成した場合は、`llm-app` Namespaceでも同様に作成してリンクします。

``` bash
oc create secret docker-registry dockerhub-creds \
  --docker-server=docker.io \
  --docker-username=<your Docker Hub username> \
  --docker-password=<your Docker Hub access token> \
  -n llm-app

oc secrets link default dockerhub-creds --for=pull -n llm-app
```

``` bash
oc apply -f ./load-embeddings/k8s-job.yaml
```

> 注意: エンベディングを Weaviate にロードする Python アプリケーションの Docker イメージをビルドするために、以下のコマンドを実行しました。
>
>
> ``` bash
> cd workshop/cisco-ai-pods/load-embeddings
> docker build --platform linux/amd64 -t ghcr.io/splunk/load-embeddings:1.0 .
> docker push ghcr.io/splunk/load-embeddings:1.0
> ```
