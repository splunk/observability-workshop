---
title: コンソールでコントロールを定義する
linkTitle: 2. コンソールでコントロールを定義する
weight: 2
time: 7 minutes
---

アプリは制御可能なステップを *登録* するようになりましたが、*ルールを定義* するのはSplunk Agent Observabilityのコンソールです。どのステップを管理対象にするか、どの条件で発動するか、一致したときにブロックするかステアリングするかを、ここで決めます。

{{< exercise title="Splunk Agent Observabilityでコントロールを定義する" >}}

{{< step title="Controlsタブを開く" >}}

**1.** ブラウザでSplunk Observability Cloud（`https://app.us1.signalfx.com/`）にアクセスします。**`Observability Workshop AMER`** 組織が選択されていることを確認します。

**2.** 左側のメニューで `Agent Observability` -> `All projects` に移動します。

**3.** 前と同じプロジェクトとエージェントストリームを開きます。

続けて **Controls** タブをクリックします。

![Log Stream Controls](../../images/galileo-log-stream-controls.webp?width=750px)

{{< /step >}}

{{< step title="コントロールを参照してエージェントに追加する" >}}

`Add control` ボタンをクリックして、エージェントストリームにコントロールを追加します。
エージェントストリームにクローンしてアタッチできるコントロールの一覧と、新しいコントロールを作成するオプションが表示されます。

![Log Stream Add Controls](../../images/galileo-log-stream-add-controls.webp?width=750px)

{{< /step >}}

{{< step title="Block Harmful SQLコントロールを追加する" >}}

次に、`block-harmful-sql` という既存のコントロールをエージェントストリームに追加しましょう。
`block-harmful-sql` コントロールの横にある `Clone and attach` ボタンをクリックします。

![Create a blocking control](../../images/galileo-agent-control-block.webp?width=750px)

コントロール名をクリックして、コントロールの詳細を確認します。

![Block Control Details](../../images/galileo-block-control-details.webp?width=750px)

このコントロールは、SQLの `DELETE` 操作を検出してブロックするためのものです。関連するツール呼び出しの **前に** 実行され、エージェントが実行時に患者レコードを削除するのを防ぎます。

`Discard Edits` をクリックして、エージェントストリームのコントロール一覧に戻ります。

{{< /step >}}

{{< step title="LLMをステアリングするコントロールを作成する" >}}

続けて、**Healthcare Assistant** のLLMステップを対象に、応答を **ステアリング** する2つ目のコントロールを追加しましょう。例えば、回答をヘルスケアの範囲内に収めたり、免責事項を必ず含めたりするためのものです。

`Add control` ボタンをクリックし、`steer-output-pii` コントロールの横にある `Clone and attach` をクリックします。

このコントロールはLLM呼び出しの **後に** 実行されます。LLMの応答に電話番号や住所が検出されると、エージェントは最終的な応答からこれらの項目を削除するように「ステアリング」されます。

{{< /step >}}

{{< /exercise >}}
