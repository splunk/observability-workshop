---
title: 環境の設定
linkTitle: 02. 環境の設定
weight: 2
time: 5 minutes

---
このステップでは、Splunk Observability Cloudの認証情報とワークショップの設定が `env` 変数に設定されていることを確認します。

## 検証チェックリスト

環境には `INSTANCE`、`CLUSTER`、`REALM`、`ACCESS_TOKEN`、`RUM_TOKEN` の値がすでに設定されているはずです。

追加で必要な `env` の値を設定します。

```bash
export DEPLOYMENT_ENV="workshop-${INSTANCE}"
export RUM_APP_NAME="workshop-${INSTANCE}"
```

プロジェクトルートから `env` コマンドを実行して確認します。

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
env
```

{{% /tab %}}
{{% tab title="出力例" %}}

``` text
INSTANCE=<your-instance>
CLUSTER_NAME=$INSTANCE-cluster
REALM=<splunk-realm>
ACCESS_TOKEN=<access-token>
RUM_TOKEN=<rum-token>
DEPLOYMENT_ENV=workshop-${INSTANCE}
RUM_APP_NAME=workshop-$INSTANCE
```

{{% /tab %}}
{{< /tabs >}}

{{% exercise title="オプション" %}}
**これらの値がインスタンスに存在しない場合は、以下のように設定できます**。

```bash
export REALM="us1"
export ACCESS_TOKEN="your-org-ingest-token"
export RUM_TOKEN="your-rum-access-token"
export DEPLOYMENT_ENV="workshop-${INSTANCE}"
export RUM_APP_NAME="workshop-${INSTANCE}"
export CLUSTER_NAME="workshop-cluster-${INSTANCE}"
```

{{% /exercise %}}

{{% notice title="注意" style="info" %}}
インストラクターが必要なログイン認証情報と環境の詳細をすべて提供します。
{{% /notice %}}
