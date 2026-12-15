---
title: 2.2 耐障害性テスト用の環境のセットアップ
linkTitle: 2.2 環境のセットアップ
weight: 2
---

次に、**File Storage** の設定をテストできるように環境を構成します。

{{% exercise %}}

**Gateway の起動**: **Gateway terminal** ウィンドウで以下を実行します。

```bash { title="Start the Gateway" }
../otelcol --config=gateway.yaml
```

**Agent の起動**: **Agent terminal** ウィンドウで以下を実行します。

```bash { title="Start the Agent" }
../otelcol --config=agent.yaml
```

**5 つのテストスパンの送信**: **Loadgen terminal** ウィンドウで以下を実行します。

```bash { title="Start Load Generator" }
../loadgen -count 5
```

**Agent** と **Gateway** の両方にデバッグログが表示され、**Gateway** は `./gateway-traces.out` ファイルを作成するはずです。

すべて正しく動作していれば、システムの耐障害性のテストに進みます。
{{% /exercise %}}
