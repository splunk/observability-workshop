---
title: Signalsの確認
linkTitle: 1. Signalsの確認
weight: 1
time: 5 minutes
---

{{% notice style="warning" title="注意" %}}
**Signalsの生成にはLLMへの複数回のプロンプトが必要であり、ワークショップの参加者全員が個別に実行すると多額の利用料金が発生する可能性があります。そのため、このセクションの手順はご自身では実行せず、ワークショップの講師が実施するのを観察してください。**
{{% /notice %}}

エージェントストリームのSignalsを生成し、プラットフォームに問題のトレンドを表示させます。

{{< exercise title="Signalsの確認" >}}

{{< step title="Signalsの生成" >}}

ブラウザで `https://console.multitenant.sao.splunkcloud.com` のSplunk Agent Observabilityコンソールにアクセスし、 **`workshop`** orgを選択します。

前回と同じプロジェクトとエージェントストリームを開きます。

**Signals** タブをクリックします。

![Signals Page](../../images/sao-generate-signals.webp?width=250px)

**Set default model** ボタンをクリックし、推論モデルとして `mistral-large-4-latest (custom)` を選択します。 **Save configuration** ボタンをクリックして変更を保存します。

![Signals Set Model](../../images/sao-set-signals-model.webp?width=250px)

**Back to signals** ボタンをクリックし、続いて **Scan now** ボタンをクリックします。

![Signals Scan Now](../../images/sao-signals-scan-now.webp?width=250px)

デフォルト設定のまま **Start scan** ボタンをクリックして、Signalsを生成します。

![Signals Start Scan](../../images/sao-signals-start-scan.webp?width=150px)

このエージェントストリーム内のトレースを分析してSignalsを生成するまで、少し時間がかかります。

{{< /step >}}

{{< step title="Signalsの確認" >}}

エージェントストリームに対していくつかのSignalsが生成されたことが確認できます（具体的なSignalsはエージェントストリームごとに異なります）。

![Signals overview](../../images/sao-signals-overview.webp?width=750px)

{{< /step >}}

{{< step title="Signalを開いてコンテキストを確認する" >}}

Signalを選択し、そのアクション可能なコンテキストを確認します。パターンの内容、発生理由、推奨される次のステップが表示されます。

例えば、`PII in tool outputs` というSignalをクリックします。

![Signal detail](../../images/sao-signal-detail.webp?width=250px)

このSignalは、ユーザーへのアシスタントの応答では限られたフィールド（name、patient_type、prescription）しか公開していないにもかかわらず、`get_patient_info` ツールの応答に患者のPII（住所と電話番号）がすべて含まれ、データベースやSQLのメタデータも含まれていることを説明しています。機密データがツールの出力に含まれ、その結果オブザーバビリティのログやモデルのコンテキストにも含まれるため、プライバシーとコンプライアンスのリスクは依然として存在します。

問題を修正するための推奨アクションとして、機密データの露出を防ぐために、`get_patient_info` ツールの出力（およびログ）に含まれるPIIを最小化または秘匿化することが提案されています。

{{< /step >}}

{{< step title="関連するトレースに移動する" >}}

Signalから、パターンを構成する特定のトレースに移動できます。

![Signal to traces](../../images/sao-signal-traces.webp?width=750px)

これにより、「繰り返し発生する問題がある」から「その背後にある正確なリクエストはこれだ」まで、数クリックで到達できます。これはまさにSignalsが実現するように設計されたターゲットを絞った修正です。

{{< /step >}}

{{< /exercise >}}

{{% notice title="これが重要な理由" style="info" %}}

Signalsがなければ、この種の分析はエンジニアがインシデント後にトレースを手動で調査することを意味し、数週間かかることもあります。Signalsはそれを数分に短縮し、インシデントになる前に問題を検出します。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

Signalsは前の章で有効にしたエバリュエーターをどのように補完しますか？

{{< details summary="ここをクリックして回答を表示" >}}

エバリュエーターは、測定対象として選択した **既知の** 品質次元（例: Context Adherence）をスコアリングします。Signalsは、エバリュエーターを作成していない **未知の** 繰り返し発生する障害パターン（計画ループ、ツールエラー、ルーティング障害）を自動的に検出します。両方を組み合わせることで、予想していた問題と予想していなかった問題の両方をカバーできます。

特定のSignalから新しいエバリュエーターを作成するオプションもあり、将来同じ問題が再発した際に追跡して適切なアクションを取ることができます。

{{< /details >}}
