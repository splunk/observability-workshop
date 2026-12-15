---
title: 1.3 JSON のインポート
weight: 3
---

テストの設定を開始するには、Chrome DevTools RecorderからエクスポートしたJSONファイルをインポートする必要があります。Splunk Synthetic MonitoringはRecorderのネイティブなJSONフォーマットを直接理解するため、変換の手順は不要です。インポーターは記録された各ステップを読み取り、セレクター、ビューポート、アサートされたナビゲーションイベントを保持したまま、対応するSyntheticテストのステップを作成します。

{{% button %}}**Import**{{% /button %}} ボタンを有効にするには、まずテストに名前を付ける必要があります。記録と同じ命名規則で、イニシャルに続けてジャーニー名を付けます（例: **`<your initials>` - Online Boutique**）。イニシャルを接頭辞にしておくと、共有の組織内でトレーナーやチームメイトがお互いの作業を見つけやすくなります。

![Import](../../img/import.png)

{{% button %}}**Import**{{% /button %}} ボタンが有効になったら、クリックしてChrome DevTools RecorderからエクスポートしたJSONファイルをドロップするか、ファイルを参照して選択します。

![Import JSON](../../img/import-json.png)

JSONが解析されると、インポートされたステップ数を示す緑色の確認メッセージが表示されます。ここで想定より少ない数が表示された場合、通常は記録された操作のいずれかがSyntheticsのインポーターが認識できない形式だったことを意味します。その操作だけを記録し直すと、たいていは解決します。

{{% button style="blue" %}}Continue to edit steps{{% /button %}} をクリックします。

![Import Complete](../../img/import-complete.png)

**Edit steps** ビューには、インポートされた各ステップが順に、アクションの種類、対象のセレクター、待機条件とともに表示されます。ここでステップの並べ替え、追加、削除ができますが、これは後のセクションで扱います。

![Edit Steps](../../img/edit-steps.png)

ステップ自体を編集する前に、まずテストの実行時の設定（どこから、どのくらいの頻度で、どのデバイスで実行するか）を構成します。{{% button style="blue" %}}< Return to test{{% /button %}} をクリックします。
