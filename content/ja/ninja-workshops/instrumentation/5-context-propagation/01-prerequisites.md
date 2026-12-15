---
title: 前提条件
linkTitle: 01. 前提条件
weight: 1
time: 5 minutes

---

このワークショップを始める前に、以下のツールがインストールされていること、およびSplunk Observability Cloudアカウントが準備できていることを確認してください。

## 必要な知識

このワークショップでは、以下に関する基本的な知識があることを前提としています。

- 基本的なKubernetesの概念（Pod、Deployment、Service）
- HTTPリクエスト/レスポンスの流れ
- 分散トレーシングの概念（Span、トレースなど）

OpenTelemetryの経験が必要です。コンテキスト伝播の課題については、ワークショップの中で説明します。

## 必要なソフトウェア

以下のツールはインスタンスにすでにインストールされています。

| ツール | 最小バージョン | 確認方法 |
|------|-----------------|--------|
| [Docker](https://docs.docker.com/get-docker/) | 24.x | `docker --version` |
| [kubectl](https://kubernetes.io/docs/tasks/tools/) | 1.28+ | `kubectl version --client` |
| [k3d](https://k3d.io/) | 5.6+ | `k3d version` |
| [Git](https://git-scm.com/) | 2.x | `git --version` |
| [Helm](https://helm.sh/docs/intro/install/) | 3.12+ | `helm version` |
| [Node.js](https://nodejs.org/)（オプション） | 20.x | `node --version` |

## Splunk Observabilityへのアクセス

以下の権限を持つSplunk Observability Cloud組織へのアクセスが必要です。

1. **APMトレースの表示** - APM → Service Map & APM → Traces
2. **RUMセッションの表示** - Digital Experience → Session Search
3. **[オプション] RealmとTokenの詳細の取得** - 注意: これらの値はインスタンスに設定されており、詳細は次のステップで提供されます。

{{% notice title="注意" style="info" %}}
このワークショップでは、Splunk4Ninjas - Observabilityテンプレートを使用します。
インストラクターが必要なログイン認証情報と環境の詳細をすべて提供します。
{{% /notice %}}

## 検証チェックリスト

続行する前に、割り当てられたインスタンスから以下のコマンドを実行してください。各セクションには期待される出力が含まれているため、準備ができていることを確認できます。

#### 1. 必要なツールの確認

**期待される出力は以下のとおりです（バージョンは異なる場合があります）。**

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
docker --version
kubectl version --client
k3d version
helm version --short
git --version
```

{{% /tab %}}
{{% tab title="出力例" %}}

``` text
Docker version 29.1.3, build 29.1.3-0ubuntu3~22.04.2
Client Version: v1.34.1
Kustomize Version: v5.7.1
k3d version v5.9.0
k3s version v1.35.5-k3s1 (default)
v3.21.3+g1ad6e68
git version 2.34.1
```

{{% /tab %}}
{{< /tabs >}}

#### 2. 必要なポートが空いていることの確認

{{< tabs >}}
{{% tab title="スクリプト" %}}

```bash
lsof -i :30080 -i :5111 -i :15672 2>/dev/null || echo "Ports 30080, 5111, and 15672 are available"
```

{{% /tab %}}
{{% tab title="出力例" %}}

``` text
Ports 30080, 5111, and 15672 are available
```

**ポートが使用中の場合:** 出力に表示されるプロセス名を確認して停止するか、`scripts/setup-k3d.sh` を編集して別のポートを使用してください。

{{% /tab %}}
{{< /tabs >}}
