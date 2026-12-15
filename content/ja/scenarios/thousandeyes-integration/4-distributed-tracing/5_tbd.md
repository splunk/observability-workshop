---
title: Kubernetes サービステストと相関
linkTitle: 4.5. Kubernetes テスト
weight: 4.5
time: 20 minutes
description: シンセティックモニタリングとトレース相関の両方に役立つ、内部 Kubernetes および外部依存関係のテストを作成します。
draft: true
---

このセクションはレビューが必要です

## AppDynamics テスト推奨機能の再現

AppDynamicsには「Test Recommendations」と呼ばれる機能があり、アプリケーションエンドポイントに対するシンセティックテストを自動的に提案します。ThousandEyesをKubernetesクラスター内にデプロイすることで、KubernetesサービスディスカバリーとSplunk Observability Cloudの統合ビューを活用して、この機能を再現できます。

ThousandEyes Enterprise Agentはクラスターの**内部**で動作するため、サービス名をホスト名として使用して内部Kubernetesサービスを直接テストできます。これにより、外部に公開されていないバックエンドサービスを監視する強力な方法が提供されます。

## 仕組み

1. **サービスディスカバリー**: `kubectl get svc` を使用してクラスター内のサービスを列挙します
2. **ホスト名の構築**: Kubernetes DNS命名規則を使用してテストURLを構築します: `<service-name>.<namespace>.svc.cluster.local`
3. **テストの作成**: 内部サービスに対して可用性テストとトレース対応のトランザクションテストの両方を作成します
4. **Splunk での相関**: シンセティックテスト結果をAPMトレースやインフラストラクチャメトリクスと並べて表示します

## クラスター内テストの利点

- **内部サービスモニタリング**: インターネットに公開されていないバックエンドサービスをテストできます
- **サービスメッシュ対応**: Istio、Linkerd、その他のサービスメッシュの背後にあるサービスを監視できます
- **DNS 解決テスト**: Kubernetes DNSとサービスディスカバリーを検証できます
- **ネットワークポリシーの検証**: ネットワークポリシーが適切な通信を許可していることを確認できます
- **レイテンシーベースライン**: クラスター内部のネットワークパフォーマンスを測定できます
- **本番前テスト**: Ingress/LoadBalancerで公開する前にサービスをテストできます

## ワークショップターゲット: Spring PetClinic

このリポジトリには、ThousandEyesガイドの既知のKubernetesターゲットとして使用できるSpring PetClinicマイクロサービスアプリケーションがすでに含まれています。デプロイメントマニフェストは `workshop/petclinic/deployment.yaml` にあり、ワークショップVMでは `~/workshop/petclinic/deployment.yaml` で利用できます。

このマニフェストは、PetClinicフロントエンド/APIゲートウェイ、バックエンドサービス、MySQLデータベース、およびロードジェネレーターをデプロイします。また、以下も作成されます

- ポート `82` の `ClusterIP` サービスとしての `api-gateway`
- ポート `81` の `LoadBalancer` サービスとしての `api-gateway-external`
- 内部バックエンドサービスとしての `customers-service`、`vets-service`、`visits-service`

{{% notice title="トレーシングのセットアップ" style="info" %}}
Splunk OpenTelemetry Operatorをすでにインストールしており、PetClinicをトレース相関に使用する予定の場合は、このマニフェストを適用する前にDistributed TracingセクションでPetClinicのインストルメンテーションセットアップを完了してください。PetClinicマニフェストには一部のサービスにJavaインジェクションアノテーションが含まれており、オペレーター Webhookがアクティブな場合、それらのアノテーションには対応する `Instrumentation` リソースが必要です。
{{% /notice %}}

選択したnamespaceにPetClinicをデプロイします

```bash
PETCLINIC_NAMESPACE=default

kubectl create namespace $PETCLINIC_NAMESPACE --dry-run=client -o yaml | kubectl apply -f -

kubectl create secret generic workshop-secret \
  -n $PETCLINIC_NAMESPACE \
  --from-literal=app=${INSTANCE:-thousandeyes}-petclinic-service \
  --from-literal=env=${INSTANCE:-thousandeyes}-petclinic \
  --from-literal=realm=${REALM:-us1} \
  --from-literal=rum_token=${RUM_TOKEN:-not-used} \
  --from-literal=url=http://api-gateway:82 \
  --dry-run=client -o yaml | kubectl apply -f -

kubectl apply -n $PETCLINIC_NAMESPACE -f ~/workshop/petclinic/deployment.yaml
```

以下の例では、PetClinicが `default` namespaceにデプロイされていることを前提としています。別のnamespaceにデプロイする場合は、サービスDNS名の `default` をご自身のnamespaceに置き換えてください。

アプリケーションリソースを確認します

```bash
kubectl get pods -n $PETCLINIC_NAMESPACE
kubectl get svc -n $PETCLINIC_NAMESPACE api-gateway api-gateway-external customers-service vets-service visits-service
```

ThousandEyesエージェントが実行されているnamespaceからクラスター内部の到達性を検証します

```bash
kubectl run te-petclinic-curl \
  -n te-demo \
  --rm -it \
  --restart=Never \
  --image=curlimages/curl \
  --command -- curl -sS http://api-gateway.$PETCLINIC_NAMESPACE.svc.cluster.local:82/api/customer/owners
```

ThousandEyesテストに使用するPetClinic URL:

```text
Availability test:
http://api-gateway.default.svc.cluster.local:82/

Trace-enabled API test:
http://api-gateway.default.svc.cluster.local:82/api/customer/owners

Additional API test targets:
http://api-gateway.default.svc.cluster.local:82/api/vet/vets
http://api-gateway.default.svc.cluster.local:82/api/visit/owners/1/pets/1/visits
```

{{% notice title="Namespaceに関する注意" style="info" %}}
ThousandEyes Enterprise Agentは `te-demo` で実行し、PetClinicは `default` で実行できます。エージェントとターゲットアプリケーションが異なるnamespaceにある場合は、`api-gateway.default.svc.cluster.local` のような完全なKubernetes DNS名を使用してください。
{{% /notice %}}

## PetClinic 用の ThousandEyes テストの設定

少なくとも2つのPetClinicテストを作成します: フロントエンド用のシンプルな可用性テストと、APM相関用のトレース対応APIテストです。両方のテストで同じKubernetes Enterprise Agentを使用して、クラスター内部から測定が行われるようにします。

エンドポイントを検証する際に、ターゲットURLのシェル変数を設定します

```bash
kubectl run te-petclinic-curl \
  --rm -it \
  --restart=Never \
  --image=curlimages/curl \
  --command -- curl -sS "http://api-gateway.default.svc.cluster.local:82/api/customer/owners"
```

### テスト 1: PetClinic フロントエンドの可用性

このテストを使用して、ThousandEyes Enterprise Agentからアプリケーションフロントエンドに到達可能であることを証明します。

1. ThousandEyesで、**Cloud & Enterprise Agents > Test Settings** に移動します。
2. **Add New Test** をクリックし、**HTTP Server** を選択します。
3. テストを設定します
   - **Test Name**: `[PetClinic] Frontend Availability`
   - **URL**: `http://api-gateway.default.svc.cluster.local:82/`
   - **Interval**: `2 minutes`
   - **Agents**: このガイドで先にデプロイしたKubernetes Enterprise Agentを選択します
   - **HTTP Response Code**: `200`
   - **Verify Content**: オプション。返されたページコンテンツを検証したい場合は `PetClinic` を使用します
4. テストを保存します。

### テスト 2: 分散トレーシング付き PetClinic Owners API

このテストは、ThousandEyesとSplunk APMのドリルダウンワークフローに使用します。APIゲートウェイをターゲットとし、`customers-service` にルーティングされるため、浅いヘルスチェックよりも有用なトレースが得られます。

1. ThousandEyesで、**Cloud & Enterprise Agents > Test Settings** に移動します。
2. **Add New Test** をクリックし、**HTTP Server** または **API** を選択します。
3. テストを設定します
   - **Test Name**: `[Trace] PetClinic Owners API`
   - **URL**: `http://api-gateway.default.svc.cluster.local:82/api/customer/owners`
   - **Method**: `GET`
   - **Interval**: `2 minutes`
   - **Agents**: 同じKubernetes Enterprise Agentを選択します
   - **HTTP Response Code**: `200`
   - **Advanced Settings > Distributed Tracing**: Enabled

**Basic Settings** のハイライトされたフィールドは、PetClinic APIターゲットとクラスター内のEnterprise Agentに一致する必要があります

![PetClinic ThousandEyes HTTP Server basic settings](../images/te-petclinic-basic-settings.png)

**HTTP Communication and Performance** で、分散トレーシングを有効にし、APIリクエストをデフォルトの `2xx` または `3xx` レスポンス検証で `GET` のままにします

![PetClinic ThousandEyes HTTP Server tracing settings](../images/te-petclinic-http-settings.png)

1. テストを保存し、数回のインターバルで実行させます。

{{% notice title="トレーステストの要件" style="warning" %}}
分散トレーシング演習には **HTTP Server** または **API** テストを使用してください。ブラウザスタイルのページロードおよびトランザクションテストはエンドユーザーモニタリングに役立ちますが、ThousandEyesとSplunk APMのワークフローに必要なトレースヘッダーを注入するための適切なテストタイプではありません。
{{% /notice %}}

### オプションの PetClinic API テスト

最初の2つのテストが動作したら、他のPetClinicサービスをカバーするAPIテストを追加します

```text
[Trace] PetClinic Vets API
http://api-gateway.default.svc.cluster.local:82/api/vet/vets

[Trace] PetClinic Owner Visits API
http://api-gateway.default.svc.cluster.local:82/api/visit/owners/1/pets/1/visits
```

同じベースライン設定を使用します

- **Test Type**: HTTP Server or API
- **Method**: `GET`
- **Interval**: `2 minutes`
- **Agent**: Kubernetes Enterprise Agent
- **Expected Response Code**: `200`
- **Distributed Tracing**: Splunk APM相関が必要な場合はEnabled

PetClinicを `default` namespace以外にデプロイした場合は、各URLの `default` をご自身のPetClinic namespaceに置き換えてください。
