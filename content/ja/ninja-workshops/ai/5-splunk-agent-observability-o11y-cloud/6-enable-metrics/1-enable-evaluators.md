---
title: エージェントストリームでエバリュエーターを有効にする
linkTitle: 1. エバリュエーターを有効にする
weight: 1
time: 5 minutes
---

エバリュエーターは **エージェントストリーム** に設定するため、新しいトレースが届くたびに自動的にスコアリングされます。ここでは、ヘルスケアアシスタントにとって重要な、すぐに使えるエバリュエーターをいくつか有効にします。

{{< exercise title="すぐに使えるエバリュエーターを有効にする" >}}

{{< step title="エージェントストリームの設定を開く" >}}

**1.** ブラウザでSplunk Observability Cloud（`https://app.us1.signalfx.com/`）にアクセスします。**`Observability Workshop AMER`** 組織が選択されていることを確認します。

**2.** 左側のメニューで `Agent Observability` -> `All projects` に移動します。

**3.** 前と同じプロジェクトとエージェントストリームを開きます。

`Configure Evaluators` ボタンをクリックして、エバリュエーターの設定を開きます。

![Agent stream evaluators configuration](../../images/sao-enable-evaluators.webp?width=750px)

{{< /step >}}

{{< step title="必要なエバリュエーターを有効にする" >}}

エージェントストリームで、次のすぐに使えるエバリュエーターを有効にします。

* **Context Adherence**: 回答が取得した医療コンテンツに基づいているか（「用量を2倍にする」ようなハルシネーションを検出します）
* **Correctness**: 回答が事実として正しいか

![Agent stream enable evaluators](../../images/sao-enable-two-evaluators.webp?width=750px)

設定を保存します。これ以降、このエージェントストリームの新しいトレースは自動的にスコアリングされます。

{{< /step >}}

{{< step title="変更を適用する" >}}

`Apply` をクリックして変更を適用します。すでにキャプチャされたトレースに対してエバリュエーターを実行することもできます。デフォルトの `Last 1 day` を選択します。

![Compute metrics](../../images/sao-compute-metrics.webp?width=350px)

`Compute` ボタンをクリックして、既存のトレースに対してエバリュエーターを実行します。

{{< /step >}}

{{< /exercise >}}

{{< checkpoint title="理解度チェック" >}}

トレースを1つずつスコアリングするのではなく、**エージェントストリーム** でエバリュエーターを有効にするのはなぜでしょうか。

{{< details summary="ここをクリックして回答を表示" >}}
エージェントストリームのエバリュエーターは **すべての新しいトレースに自動的に適用** されるため、手作業のスポットチェックではなく、継続的かつ大規模な評価ができるからです。Lunaの低コストなスコアリングと組み合わせることで、少数のサンプルではなくすべてのトラフィックを評価できます。
{{< /details >}}
