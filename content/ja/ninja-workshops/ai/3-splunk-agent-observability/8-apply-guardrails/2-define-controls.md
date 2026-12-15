---
title: コンソールでコントロールを定義する
linkTitle: 2. コンソールでコントロールを定義する
weight: 2
time: 7 minutes
---

アプリは制御可能なステップを *登録* しましたが、*ルールを定義* するのはSplunk Agent Observabilityコンソールです。どのステップを管理するか、どの条件でトリガーするか、一致した場合にブロックするかステアリングするかを設定します。

{{< exercise title="Splunk Agent Observabilityでコントロールを定義する" >}}

{{< step title="Controlsタブを開く" >}}

ブラウザで `https://console.multitenant.sao.splunkcloud.com` のSplunk Agent Observabilityコンソールにアクセスし、 **`workshop`** orgを選択します。

前回と同じプロジェクトとエージェントストリームを開きます。

続いて **Controls** タブをクリックします。

![Log Stream Controls](../../images/galileo-log-stream-controls.webp?width=750px)

{{< /step >}}

{{< step title="エージェントにコントロールを追加する" >}}

`Add control` ボタンをクリックして、エージェントストリームにコントロールを追加します。
エージェントストリームにクローンしてアタッチできるコントロールのリストと、新しいコントロールを作成するオプションが表示されます。

![Log Stream Add Controls](../../images/galileo-log-stream-add-controls.webp?width=750px)

{{< /step >}}

{{< step title="Block Harmful SQLコントロールを追加する" >}}

次に、既存のコントロール `Block-harmful-sql` をエージェントストリームに追加します。
`Block-harmful-sql` コントロールの横にある `Clone and attach` ボタンをクリックします。

![Create a blocking control](../../images/galileo-agent-control-block.webp?width=750px)

コントロール名をクリックして、コントロールの詳細を確認します。

![Block Control Details](../../images/galileo-block-control-details.webp?width=750px)

このコントロールは、すべての `DELETE` SQL操作を検出してブロックするために使用されます。関連するツール呼び出しの **前に** 実行され、エージェントが実行時に患者レコードを削除することを防ぎます。

`Discard Edits` をクリックして、エージェントストリームのコントロールリストに戻ります。

{{< /step >}}

{{< step title="LLMをステアリングするコントロールを作成する" >}}

次に、 **Healthcare Assistant** LLMステップを対象とする2つ目のコントロールを追加します。このコントロールはレスポンスを **ステアリング** し、例えば回答をヘルスケアの範囲内に保つか、免責事項を強制します。

`Add control` ボタンをクリックし、 `steer-output-pii-v2` コントロールの横にある `Clone and attach` をクリックします。

コントロール名をクリックして、コントロールの詳細を確認します。

![Steer Control Details](../../images/galileo-steer-control-details.webp?width=750px)

このコントロールはLLM呼び出しの **後に** 実行され、LLMレスポンスに電話番号や住所が検出された場合、エージェントは最終レスポンスからこれらのフィールドを削除するように「ステアリング」されます。

`Discard Edits` をクリックして、エージェントストリームのコントロールリストに戻ります。

{{< /step >}}

{{< /exercise >}}
