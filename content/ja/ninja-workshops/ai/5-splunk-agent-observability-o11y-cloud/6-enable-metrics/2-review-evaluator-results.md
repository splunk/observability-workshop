---
title: エバリュエーターの結果を確認する
linkTitle: 2. エバリュエーターの結果を確認する
weight: 2
time: 5 minutes
---

しばらくすると、既存のトレースが `Context Adherence` と `Correctness` のエバリュエーターで自動的にスコアリングされる様子を確認できます。
ハルシネーションによる誤った用量や間違ったツール呼び出しが、ここで見えるようになります。

{{< exercise title="エバリュエーターの結果を確認する" >}}

{{< step title="エバリュエーターの計算を待つ" >}}

トレースのリストを見ると、エバリュエーターが計算されている途中であることがわかります。

![Agent stream evaluator computing](../../images/sao-evaluators-computing.webp?width=750px)

{{< /step >}}

{{< step title="エージェントストリームでスコアを確認する" >}}

しばらくすると、各トレースにスパンと並んでエバリュエーターの結果が表示されます。

![Evaluator results on traces](../../images/sao-evaluator-scores.webp?width=750px)

トレースの1つが、`Context Adherence` と `Correctness` の両方で `False` と評価されていることがわかります。
これは、先ほど `Log Hallucination` ボタンを使って送信したトレースです。

このトレースをクリックして、詳しく見てみましょう。

{{< /step >}}

{{< step title="フラグが付いたトレースを掘り下げる" >}}

**LLM Response `gpt-6-luna`** スパンをクリックすると、画面右側に2つの新しいエバリュエーターカテゴリが表示されていることがわかります。`Correctness` エバリュエーターを含む `Output Quality` と、`Context Adherence` エバリュエーターを含む `RAG Quality` です。

`Context Adherence` エバリュエーターの横にある `false` にカーソルを合わせると、このスパンがこのスコアになった理由を確認できます。

この例では、アシスタントが1日100 mgという用量と、発疹、かゆみ、腫れという副作用を回答しており、これがコンテキストと真っ向から矛盾し、根拠のない情報を付け加えていると説明されています。

![Flagged trace detail](../../images/sao-evaluator-flagged-trace.webp?width=750px)

このような検出結果によって、「患者から苦情があった」という状況が、「問題のリクエスト、問題のスパン、それを検出したエバリュエーターはこれだ」と特定できる状況に変わります。

{{< /step >}}

{{< step title="Autotuneフィードバック" >}}

エバリュエーターが評価を間違えたらどうなるのか、と思うかもしれません。

`Add feedback` ボタンをクリックすると、どのエバリュエーターにもフィードバックを送れます。

![Add Feedback Button](../../images/sao-evaluator-flagged-trace.webp?width=750px)

`Corrected value` と `Rationale` を入力します。

![Autotune Feedback](../../images/sao-autotune-feedback.webp?width=750px)

こうした人間によるフィードバックによって、エバリュエーターは類似のケースを時間とともにより適切に評価できるようになり、最終的にはスコアリングが実際の基準に沿ったものになります。

{{< /step >}}

{{< /exercise >}}

{{% notice title="得られたもの" style="info" %}}

これで、すべてのトラフィックを対象にした自動の品質シグナルが手に入りました。しかし、エバリュエーターが検出できるのは、測定しようと考えた問題だけです。次は **Signals** を使って、探すべきだと *気づいていなかった* 障害パターンを浮かび上がらせます。

{{% /notice %}}

{{< checkpoint title="理解度チェック" >}}

ある薬の回答が **Context Adherence** で低いスコアになりましたが、検索のスパンを見ると正しい情報が取得されていました。これはどのような問題で、Careful Health Providerにとってなぜ重要なのでしょうか。

{{< details summary="ここをクリックして回答を表示" >}}
これは **ハルシネーション / グラウンディング** の問題です。正しいコンテキストは手元にあったのに、モデルの回答がそれに忠実ではありませんでした。ヘルスケアアシスタントにとって、これは重大なリスクです。「用量を2倍にしてください」という回答はまさにこうして生まれるため、後の章でこの問題に対するランタイムのガードレールを追加します。
{{< /details >}}
