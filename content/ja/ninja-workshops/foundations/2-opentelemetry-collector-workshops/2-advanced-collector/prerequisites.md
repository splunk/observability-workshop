---
title: 前提条件
weight: 2.1
type: chapter
time: 5 minutes
---

## 始める前に

1. 他の参加者とペアを組みます（任意）。

2. Splunk Observability Cloudを開きます。次のいずれかを選択します。

   - Splunk Showインスタンスとともに提供されるObservability Workshop組織にサインインします。
   - 無料のSplunk Observability Cloud組織に登録して、サインインします。

   **登録:** [Splunk Observability Cloud Freeに登録する](https://www.splunk.com/en_us/download/observability-cloud-free-edition.html)

3. サポートされている実行方法を1つ選択します。

   このワークショップには、`bash`、`curl`、`jq`、テキストエディタ、アウトバウンドのHTTPS通信、および空いているローカルポート `2222`、`4318`、`13133` が必要です。Splunk Showを使う場合は、ローカルのコンピューターに `ssh` も必要です。`scp` コマンドは任意で、ファイルを手動で転送する場合にのみ必要です。

   - **Splunk Showインスタンス:** コンピューターでターミナルを開き、提供されたSSHコマンドでSplunk Showインスタンスに接続します。新しいターミナルを開くたびに使うため、提供されたSSHコマンドとパスワードを手元に用意しておきます。たとえば、次のように入力します。

     ```bash
     ssh -p 2222 splunk@127.0.0.1
     ```

     プロンプトで、提供されたパスワードを入力します。
   - **LinuxラップトップまたはApple silicon Mac:** ローカルでターミナルを使用します。Linuxシステムでは、`x86_64`/`amd64` または `arm64`/`aarch64` のプロセッサーを使用できます。

{{% notice title="WindowsおよびIntelベースのMac" style="warning" %}}
このワークショップにリモートで参加するには、Splunk Showインスタンスに接続します。サポートが必要な場合は、ファシリテーターに問い合わせてください。
{{% /notice %}}

{{% exercise title="ワークショップをセットアップする" %}}

{{< step "フォルダーを作成する" "1" >}}

```bash
mkdir -p ~/advanced-otel-workshop
cd ~/advanced-otel-workshop
```

以降のページでは、このフォルダーを `[WORKSHOP]` と呼びます。

{{< /step >}}

{{< step "3つのワークショップファイルを取得する" "2" >}}

Collectorを実行するコンピューターに対応するタブを選択します。

{{% tabs %}}
{{% tab title="Splunk Showインスタンス" %}}

{{% notice title="SSHの接続情報を手元に用意する" style="info" %}}
Splunk ShowインスタンスのSSHコマンドとパスワードは、メールまたはワークショップのファシリテーターから提供されます。すぐに参照できる安全な場所に保管してください。新しいターミナルを開いてインスタンスに接続するたびに、SSHコマンドとパスワードを使う必要があります。
{{% /notice %}}

提供されたSSHコマンドでSplunk Showインスタンスに接続し、次のコマンドを実行します。

```bash
cd ~/advanced-otel-workshop
curl -fL https://github.com/signalfx/splunk-otel-collector/releases/download/v0.161.0/otelcol_linux_amd64 -o otelcol
curl -fL https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/loadgen/build/loadgen-linux-amd64 -o loadgen
curl -fL https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/setup-workshop.sh -o setup-workshop.sh
chmod +x setup-workshop.sh
```

新しいターミナルを開くたびに使えるよう、提供されたSSHの接続情報を手元に用意しておきます。ガイドに沿って進めるワークショップでは、`scp` は不要です。

{{% /tab %}}
{{% tab title="Linux x86_64" %}}

`x86_64` または `amd64` のLinuxラップトップでは、このタブを使用します。

```bash
curl -fL https://github.com/signalfx/splunk-otel-collector/releases/download/v0.161.0/otelcol_linux_amd64 -o otelcol
curl -fL https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/loadgen/build/loadgen-linux-amd64 -o loadgen
curl -fL https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/setup-workshop.sh -o setup-workshop.sh
chmod +x setup-workshop.sh
```

{{% /tab %}}
{{% tab title="Linux ARM64" %}}

`uname -m` が `arm64` または `aarch64` を返す場合は、このタブを使用します。

```bash
curl -fL https://github.com/signalfx/splunk-otel-collector/releases/download/v0.161.0/otelcol_linux_arm64 -o otelcol
curl -fL https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/loadgen/build/loadgen-linux-arm64 -o loadgen
curl -fL https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/setup-workshop.sh -o setup-workshop.sh
chmod +x setup-workshop.sh
```

{{% /tab %}}
{{% tab title="Apple silicon" %}}

```bash
curl -fL https://github.com/signalfx/splunk-otel-collector/releases/download/v0.161.0/otelcol_darwin_arm64 -o otelcol
curl -fL https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/loadgen/build/loadgen-darwin-arm64 -o loadgen
curl -fL https://github.com/splunk/observability-workshop/raw/refs/heads/main/workshop/ninja/advanced-otel/setup-workshop.sh -o setup-workshop.sh
chmod +x setup-workshop.sh
```

{{% /tab %}}
{{% /tabs %}}

{{< /step >}}

{{< step "セットアップを実行する" "3" >}}

```bash
./setup-workshop.sh
```

クラウドへのエクスポートを確認するプロンプトで **Enter** を押すと、メトリクスとトレースがSplunk Observability Cloudに送信されます。ワークショップのデータをすべてローカルに留める場合は、`n` を入力します。続いて、スクリプトがレルムとアクセストークンを尋ねます。Splunk Showインスタンスでは、提供されたレルムがデフォルト値として表示され、アクセストークンもすでに用意されています。提供された値を使う場合はそれぞれ **Enter** を押し、別の値を使う場合はSplunk Observability Cloud Free組織のレルムやアクセストークンなどを入力します。トークンの文字は、入力中は表示されません。

セットアップにより、Collectorの設定が1つ作成されます。

```text
[WORKSHOP]
├── 1-agent
│   └── agent_config.yaml
├── loadgen
├── otelcol
├── setup-workshop.sh
└── workshop-env.sh
```

`agent_config.yaml` のコンポーネントとパイプラインについては、ステップ1.6で学びます。

{{% expand title="（任意）自分の組織を使う場合にレルムとアクセストークンを確認する" %}}

Splunk Showインスタンスを使っている場合は、このセクションをスキップします。

自分のSplunk Observability Cloud組織を使う場合は、次のように確認します。

- 組織のURLからレルムを確認します。たとえば、`us1` を含むURLは `us1` レルムを使用しています。
- **Settings > Access Tokens** に移動します。トークンを作成するか、インジェスト権限を持つ既存のトークンを使用します。

{{% /expand %}}

{{< /step >}}

{{% /exercise %}}

{{< checkpoint "Collectorの設定が1つ準備できました。" >}}
