---
title: エージェントストリームでエバリュエーターを有効にする
linkTitle: 1. エバリュエーターの有効化
weight: 1
time: 5 minutes
---

エバリュエーターは **エージェントストリーム** に設定されるため、新しいトレースが到着するたびに自動的にスコアリングされます。ここでは、ヘルスケアアシスタントに重要な組み込みエバリュエーターのセットを有効にします。

{{< exercise title="組み込みエバリュエーターを有効にする" >}}

{{< step title="エージェントストリームの設定を開く" >}}

ブラウザで `https://console.multitenant.sao.splunkcloud.com` のSplunk Agent Observabilityコンソールにアクセスし、 **`workshop`** orgを選択します。

前回と同じプロジェクトとエージェントストリームを開きます。

`Configure Evaluators` ボタンをクリックして、エバリュエーターの設定を開きます。

![Agent stream evaluators configuration](../../images/sao-enable-evaluators.webp?width=750px)

{{< /step >}}

{{< step title="必要なエバリュエーターを有効にする" >}}

エージェントストリームで以下の組み込みエバリュエーターを有効にします。

* **Context Adherence**: 回答が取得された医療コンテンツに基づいているか確認します（「用量を2倍にする」タイプのハルシネーションを検出します）
* **Correctness**: 回答が事実として正しいか確認します

![Agent stream enable evaluators](../../images/sao-enable-two-evaluators.webp?width=750px)

設定を保存します。これ以降、このエージェントストリームの新しいトレースは自動的にスコアリングされます。

{{< /step >}}

{{< step title="変更を適用する" >}}

`Apply` をクリックして変更を適用します。すでにキャプチャされたトレースに対してエバリュエーターを実行するオプションがあります。デフォルトオプションの `Last 1 day` を選択します。

![Compute metrics](../../images/sao-compute-metrics.webp?width=350px)

`Compute` ボタンをクリックして、既存のトレースに対してエバリュエーターを実行します。

{{< /step >}}

{{< /exercise >}}

{{< checkpoint title="理解度チェック" >}}

トレースを1つずつスコアリングするのではなく、**エージェントストリーム** でエバリュエーターを有効にするのはなぜですか？

{{< details summary="ここをクリックして回答を表示" >}}
エージェントストリームのエバリュエーターは **すべての新しいトレースに自動的に適用** されるため、手動のスポットチェックではなく、継続的かつスケーラブルな評価が可能になります。Lunaの低コストなスコアリングと組み合わせることで、少数のサンプルではなくすべてのトラフィックを評価できます。
{{< /details >}}
