---
title: Monitoring as Code
linkTitle: 5. Monitoring as Code
weight: 5
time: 10 minutes
---

* Terraform[^1] を使用してObservability Cloudのダッシュボードとディテクターを管理します
* TerraformのSplunk Provider[^2] を初期化します。
* Terraformを実行し、Splunk Terraform Providerを使用してコードからディテクターとダッシュボードを作成します。
* Terraformでディテクターとダッシュボードを削除する方法も確認します。

---

## 1. 初期設定

Monitoring as Codeは、Infrastructure as Codeと同じアプローチを採用しています。アプリケーション、サーバー、その他のインフラストラクチャコンポーネントと同じ方法でモニタリングを管理できます。

Monitoring as Codeを使用すると、可視化、監視対象、アラートを出すタイミングなどを構築できます。つまり、モニタリングの設定、プロセス、ルールをバージョン管理し、共有し、再利用できます。

Splunk Terraform Providerの完全なドキュメントは[**こちら**](https://registry.terraform.io/providers/splunk-terraform/signalfx/latest/docs)にあります。

引き続きAWS/EC2インスタンス上で、`o11y-cloud-jumpstart` ディレクトリに移動します。

{{% tab title="Change directory" %}}

``` bash
cd ~/observability-content-contrib/integration-examples/terraform-jumpstart
```

{{% /tab %}}

Terraformを初期化し、Splunk Terraform Providerを最新バージョンにアップグレードします。

{{% notice title="Note: SignalFx Terraform Providerのアップグレード" style="info" %}}
Splunk Terraform Providerの新しいバージョンがリリースされるたびに、以下のコマンドを実行する必要があります。リリース情報は [GitHub](https://github.com/splunk-terraform/terraform-provider-signalfx/releases) で確認できます。
{{% /notice %}}

{{< tabs >}}
{{% tab title="Initialise Terraform" %}}

``` bash
terraform init -upgrade
```

{{% /tab %}}
{{% tab title="Initialise Output" %}}

``` text
    Upgrading modules...
    - aws in modules/aws
    - azure in modules/azure
    - docker in modules/docker
    - gcp in modules/gcp
    - host in modules/host
    - kafka in modules/kafka
    - kubernetes in modules/kubernetes
    - parent_child_dashboard in modules/dashboards/parent
    - pivotal in modules/pivotal
    - rum_and_synthetics_dashboard in modules/dashboards/rum_and_synthetics
    - usage_dashboard in modules/dashboards/usage

    Initializing the backend...

    Initializing provider plugins...
    - Finding latest version of splunk-terraform/signalfx...
    - Installing splunk-terraform/signalfx v6.20.0...
    - Installed splunk-terraform/signalfx v6.20.0 (self-signed, key ID CE97B6074989F138)

    Partner and community providers are signed by their developers.
    If you'd like to know more about provider signing, you can read about it here:
    https://www.terraform.io/docs/cli/plugins/signing.html

    Terraform has created a lock file .terraform.lock.hcl to record the provider
    selections it made above. Include this file in your version control repository
    so that Terraform can guarantee to make the same selections by default when
    you run "terraform init" in the future.

    Terraform has been successfully initialized!

    You may now begin working with Terraform. Try running "terraform plan" to see
    any changes that are required for your infrastructure. All Terraform commands
    should now work.

    If you ever set or change modules or backend configuration for Terraform,
    rerun this command to reinitialize your working directory. If you forget, other
    commands will detect it and remind you to do so if necessary.
```

{{% /tab %}}
{{< /tabs >}}

## 2. 実行プランの作成

`terraform plan` コマンドは実行プランを作成します。デフォルトでは、プランの作成は以下の処理で構成されます。

* 既存のリモートオブジェクトの現在の状態を読み込み、Terraformの状態が最新であることを確認します。
* 現在の設定を以前の状態と比較し、相違点を記録します。
* 適用された場合にリモートオブジェクトを設定と一致させるための、一連の変更アクションを提案します。

planコマンドだけでは、提案された変更は実際には実行されません。そのため、このコマンドを使用して、変更を適用する前に提案された変更が想定どおりかどうかを確認できます。

{{< tabs >}}
{{% tab title="Execution Plan" %}}

```bash
terraform plan -var="api_token=$API_TOKEN" -var="realm=$REALM" -var="o11y_prefix=[$INSTANCE]"
```

{{% /tab %}}
{{% tab title="Execution Plan Output" %}}

``` text
Plan: 146 to add, 0 to change, 0 to destroy.
```

{{% /tab %}}
{{< /tabs >}}

プランが正常に実行されたら、そのまま適用に進めます。

---

## 3. 実行プランの適用

`terraform apply` コマンドは、上記のTerraformプランで提案されたアクションを実行します。

`terraform apply` の最も簡単な使い方は、引数を一切付けずに実行することです。この場合、新しい実行プランが自動的に作成され（terraform planを実行した場合と同様です）、指示されたアクションを実行する前に、API TokenとRealm（プレフィックスのデフォルトは `Splunk`）の入力と、プランの承認を求められます。

このワークショップではプレフィックスを一意にする必要があるため、以下の `terraform apply` を実行してください。

{{< tabs >}}
{{% tab title="Apply Plan" %}}

``` bash
terraform apply -var="api_token=$API_TOKEN" -var="realm=$REALM" -var="o11y_prefix=[$INSTANCE]"
```

{{% /tab %}}
{{% tab title="Apply Plan Output" %}}

``` text
Apply complete! Resources: 146 added, 0 changed, 0 destroyed.
```

{{% /tab %}}
{{< /tabs >}}

適用が完了したら、**Alerts & Detectors** で **Detectors** タブをクリックし、ディテクターが作成されたことを確認します。ディテクター名にはインスタンス名のプレフィックスが付いています。プレフィックスの値を確認するには、以下を実行します。

``` bash
echo $INSTANCE
```

 新しいディテクターの一覧が表示されるので、上で出力されたプレフィックスで検索できます。

![Detectors](../images/detectors.png)

## 3. 苦労して作ったものをすべて削除する

`terraform destroy` コマンドは、Terraformの設定で管理されているすべてのリモートオブジェクトを簡単に削除する方法です。

本番環境では通常、長期間使用するオブジェクトを削除することはありません。しかしTerraformは開発目的で一時的なインフラストラクチャの管理に使用されることもあり、その場合は作業の完了後に `terraform destroy` を使用して、一時的なオブジェクトをすべて簡単にクリーンアップできます。

それでは、先ほど適用したディテクターとダッシュボードをすべて削除しましょう！

{{< tabs >}}
{{% tab title="Destroy" %}}

``` bash
terraform destroy -var="api_token=$API_TOKEN" -var="realm=$REALM"
```

{{% /tab %}}
{{% tab title="Destroy Output" %}}

``` text
Destroy complete! Resources: 146 destroyed.
```

{{% /tab %}}
{{< /tabs >}}

_**Alerts → Detectors**_ に移動して、すべてのディテクターが削除されたことを確認します。

![Destroyed](../images/destroy.png)

[^1]: Terraformは、インフラストラクチャを安全かつ効率的に構築、変更、バージョン管理するためのツールです。Terraformは、既存の一般的なサービスプロバイダーだけでなく、独自の社内ソリューションも管理できます。

[^2]: プロバイダーは、APIとのやり取りを理解し、リソースを公開する役割を担います。プロバイダーは一般に、IaaS（例: Alibaba Cloud、AWS、GCP、Microsoft Azure、OpenStack）、PaaS（例: Heroku）、またはSaaSサービス（例: Splunk、Terraform Cloud、DNSimple、Cloudflare）です。
