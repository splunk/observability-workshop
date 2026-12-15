---
title: Signals を確認する
linkTitle: 1. Signals を確認する
weight: 1
time: 5 minutes
---

{{% notice style="warning" title="注意" %}}
**Signals の生成では LLM に何度もプロンプトを送るため、ワークショップの参加者全員がそれぞれ実行すると、かなりの利用料金が発生する可能性があります。そのため、このセクションの手順はご自身では実行せず、ワークショップの講師が実施する様子を見てください。**
{{% /notice %}}

エージェントストリームのSignalsを生成し、どんな問題が増えているかをプラットフォームに示してもらいます。

{{< exercise title="Signalsを確認する" >}}

{{< step title="Signalsを生成する" >}}

**1.** ブラウザでSplunk Observability Cloud（`https://app.us1.signalfx.com/`）にアクセスします。**`Observability Workshop AMER`** 組織が選択されていることを確認します。

**2.** 左側のメニューで `Agent Observability` -> `All projects` に移動します。

**3.** 前と同じプロジェクトとエージェントストリームを開きます。

**Signals** タブをクリックします。

![Signals Page](../../images/sao-signals-page.webp?width=750px)

**Set default model** ボタンをクリックし、推論モデルとして `mistral-large-4-latest (custom)` を選択します。**Save configuration** ボタンをクリックして変更を保存します。

![Signals Set Model](../../images/sao-set-signals-model.webp?width=250px)

**Back to signals** ボタンをクリックし、続けて **Scan now** ボタンをクリックします。

![Signals Scan Now](../../images/sao-signals-scan-now.webp?width=250px)

デフォルトの設定のまま **Start scan** ボタンをクリックして、シグナルを生成します。

![Signals Start Scan](../../images/sao-signals-start-scan.webp?width=150px)

このエージェントストリームのトレースを分析してシグナルを生成するまで、しばらくかかります。

{{< /step >}}

{{< step title="Signalsを確認する" >}}

エージェントストリームに対して、いくつかのシグナルが生成されたことがわかります（具体的なシグナルはエージェントストリームごとに異なります）。

![Signals overview](../../images/sao-signals-overview.webp?width=750px)

{{< /step >}}

{{< step title="シグナルを開いてコンテキストを確認する" >}}

シグナルを選択し、対処につながるコンテキストを読みます。パターンの内容、それが起きている理由、推奨される次のステップが示されています。

例として、`Unrestricted Patient Data Exposure` という名前のシグナルをクリックしてみましょう。

![Signal detail](../../images/sao-signal-detail.webp?width=250px)

このシグナルは、アシスタントが患者の完全なレコードにアクセスし、目に見える認可チェックなしに、本人を特定できる情報と処方情報を開示したことを説明しています。

問題を修正するための推奨アクションも示されています。この例では、患者の検索前に認可を必須にし、取得するフィールドとユーザーへの開示内容の両方を最小限にすることが推奨されています。

{{< /step >}}

{{< step title="元のトレースに移動する" >}}

シグナルから、そのパターンを構成している特定のトレースに移動できます。

![Signal to traces](../../images/sao-signal-traces.webp?width=750px)

これにより、「繰り返し起きている問題がある」という段階から「その原因になっているリクエストはこれだ」という段階まで、数回のクリックで到達できます。これこそSignalsが可能にするように設計された、的を絞った修正です。

{{< /step >}}

{{< /exercise >}}

{{% notice title="これが重要な理由" style="info" %}}

Signalsがなければ、この種の分析では、インシデントの後にエンジニアが手作業でトレースをくまなく調べることになり、数週間かかることも珍しくありません。Signalsはそれを数分に短縮し、そもそもインシデントになる前に問題を捉えます。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

Signalsは、前の章で有効にしたエバリュエーターをどのように補完するでしょうか。

{{< details summary="ここをクリックして回答を表示" >}}

エバリュエーターは、測定対象として選んだ **既知の** 品質の観点（例: Context Adherence）をスコアリングします。Signalsは、エバリュエーターを用意していない **未知の** 繰り返し発生する障害パターン（計画ループ、ツールエラー、ルーティングの失敗）を自動的に浮かび上がらせます。両方を組み合わせることで、予想していた問題と予想していなかった問題の両方をカバーできます。

特定のシグナルから新しいエバリュエーターを作成することもできます。これにより、元になった問題が今後再び起きたときに追跡し、適切な対応を取れます。

{{< /details >}}
