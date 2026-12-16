---
title: ダッシュボードの強化
linkTitle: 1. ダッシュボードの強化
weight: 1
---

Log Observer演習ですでにいくつかの便利なログチャートをダッシュボードに保存したので、そのダッシュボードを拡張していきます。

![Wall mounted](../images/wall-mount.webp)

{{% exercise title="カスタムダッシュボードを開く" %}}

- 2つのログチャートがあるダッシュボードに戻るには、メインメニューから**Dashboards**をクリックすると、チームダッシュボードビューに移動します。**Dashboards**の下にある**Search dashboards**をクリックして、サービスヘルスダッシュボードグループを検索します。
- 名前をクリックすると、以前に保存したダッシュボードが表示されます。
  ![log list](../../7-log-observer/images/log-observer-custom-dashboard.webp)
- ログ情報は便利ですが、チームにとって意味のあるものにするにはさらに情報が必要なので、もう少し情報を追加しましょう。
- 最初のステップは、ダッシュボードに説明チャートを追加することです。{{% button style="grey" %}}New text note{{% /button %}}をクリックし、ノート内のテキストを次のテキストに置き換えてから、{{% button style="blue" %}}Save and close{{% /button %}}ボタンをクリックし、チャートに**Instructions**と名前をつけます。
{{% notice title="テキストノートで使用する情報" style="grey" %}}

```text

This is a Custom Health Dashboard for the **Payment service**,  
Please pay attention to any errors in the logs.
For more detail visit [link](https://https://www.splunk.com/en_us/products/observability.html)

```

{{% /notice %}}

- チャートが適切な順序になっていません。チャートを役立つように並べ替えましょう。
- **Instructions**チャートの上端にマウスを移動すると、マウスポインタが **☩** に変わります。これにより、ダッシュボード内でチャートをドラッグできるようになります。**Instructions**チャートを左上の位置にドラッグし、右端をドラッグしてページの1/3のサイズにリサイズします。
- **Log Timeline view**チャートを**Instructions**チャートの横にドラッグして追加し、ページの残りの2/3を埋めるようにリサイズして、2つのチャートの横にエラー率チャートを配置し、ページ全体を埋めるようにリサイズします。
- 次に、**Log lines**チャートをページの幅にリサイズし、少なくとも2倍の長さになるようにリサイズします。
- 以下のダッシュボードに似た形になっているはずです
  ![Initial Dashboard](../images/initial-dashboard.webp)

{{% /exercise %}}

これは素晴らしいですね。引き続き、より意味のあるチャートを追加していきましょう。
