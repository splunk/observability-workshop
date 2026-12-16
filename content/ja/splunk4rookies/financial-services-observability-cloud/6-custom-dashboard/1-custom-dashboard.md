---
title: ダッシュボードの拡張
linkTitle: 1. ダッシュボードの拡張
weight: 1
---

Log Observerの演習で便利なログチャートをすでにダッシュボードに保存しているので、そのダッシュボードを拡張していきます。

 ![Wall mounted](../images/wall-mount.webp)

{{% exercise %}}

* 2つのログチャートがあるダッシュボードに戻るには、メインメニューから **Dashboards** をクリックします。Team Dashboardビューに移動します。**Dashboards** の下の **Search dashboards** をクリックし、自分のService Health Dashboardグループを検索します。
* 名前をクリックすると、先ほど保存したダッシュボードが表示されます。
  ![log list](../images/log-observer-custom-dashboard.webp)
* ログの情報は役に立ちますが、チームにとって意味のあるものにするにはもっと情報が必要です。情報を少し追加しましょう。
* まず、ダッシュボードに説明用のチャートを追加します。{{% button style="grey" %}}New text note{{% /button %}} をクリックし、ノートのテキストを次のテキストに置き換えてから {{% button style="blue" %}}Save and close{{% /button %}} ボタンをクリックし、チャートに **Instructions** という名前を付けます。
{{% notice title="テキストノートに使用する情報" style="grey" %}}

```text

This is a Custom Health Dashboard for the **wire-transfer-service**,  
Please pay attention to any errors in the logs.
For more detail visit [link](https://https://www.splunk.com/en_us/products/observability.html)

```

{{% /notice %}}

* チャートの並び順が整っていないので、役立つように並べ替えましょう。
* **Instructions** チャートの上端にマウスを移動すると、マウスポインターが **☩** に変わります。この状態でダッシュボード内のチャートをドラッグできます。**Instructions** チャートを左上にドラッグし、右端をドラッグしてページの1/3の幅にリサイズします。
* **Log Timeline view** チャートを **Instruction** チャートの横にドラッグして追加し、ページの残りの2/3を埋めるようにリサイズして、2つのチャートの横にエラー率チャートを配置し、ページ全体を埋めるようにリサイズします。
* 次に、**Log lines** チャートをページの幅いっぱいにリサイズし、高さを少なくとも2倍にします。
* 次のようなダッシュボードになっているはずです。
  ![Initial Dashboard](../images/initial-dashboard.webp)

{{% /exercise %}}

いい感じです。続けて、より意味のあるチャートを追加しましょう。
