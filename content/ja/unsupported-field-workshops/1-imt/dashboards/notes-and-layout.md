---
title: ノートの追加とダッシュボードのレイアウト
linkTitle: 3.6 ノートとレイアウト
weight: 6
---

## 1. ノートの追加

ダッシュボードには、ダッシュボードの利用者を支援するための短い「説明」ペインを配置すると便利なことがよくあります。{{% button %}}New Text Note{{% /button %}} ボタンをクリックして、ノートを追加してみましょう。

![three charts](../../images/M-Notes-0.png)

ノートエディターが開きます。

![Notes 1](../../images/M-Notes-1.png)

ノートに単なるテキスト以外のものも追加できるように、Splunkではこれらのノート/ペインでMarkdownを使用できます。
Markdownは、プレーンテキストを使って書式付きのテキストを作成するための軽量なマークアップ言語で、Webページでよく使われています。

たとえば、次のようなものが使えます（これらに限りません）。

* 見出し（さまざまなサイズ）
* 強調スタイル
* リストとテーブル
* リンク。外部のWebページ（ドキュメントなど）や、他のSplunk IMダッシュボードへ直接リンクできます

以下は、ノートで使用できる上記のMarkdownオプションの例です。

{{% tab title="Sample Markdown text" %}}

``` markdown
# h1 Big headings

###### h6 To small headings

##### Emphasis

**This is bold text**, *This is italic text* , ~~Strikethrough~~

##### Lists

Unordered

+ Create a list by starting a line with `+`, `-`, or `*`
- Sub-lists are made by indenting 2 spaces:
- Marker character change forces new list start:
    * Ac tristique libero volutpat at
    + Facilisis in pretium nisl aliquet
* Very easy!

Ordered

1. Lorem ipsum dolor sit amet
2. Consectetur adipiscing elit
3. Integer molestie lorem at massa

##### Tables

| Option | Description |
| ------ | ----------- |
| chart  | path to data files to supply the data that will be passed into templates. |
| engine | engine to be used for processing templates. Handlebars is the default. |
| ext    | extension to be used for dest files. |

#### Links

[link to webpage](https://www.splunk.com)

[link to dashboard with title](https://app.eu0.signalfx.com/#/dashboard/EaJHrbPAEAA?groupId=EaJHgrsAIAA&configId=EaJHsHzAEAA "Link to the Sample chart Dashboard!")
```

{{% /tab %}}

上記をコピーボタンでコピーして、*Edit* ボックスに貼り付けます。
プレビューで、どのように表示されるかを確認できます。

---

## 2. チャートの保存

ノートチャートに名前を付けます。この例では *Example text chart* としました。次に、{{% button %}}Save And Close{{% /button %}} ボタンを押します。

![saving note](../../images/M-Notes-2.png)

ダッシュボードに戻り、ノートが追加されています。

![three charts and note](../../images/M-Notes-3.png)

---

## 3. チャートの順序とサイズの変更

デフォルトのチャートの順序やサイズを変更したい場合は、ウィンドウをドラッグする操作で、チャートを好きな場所に移動したり、サイズを変更したりできます。

チャートの **上側** の枠をつかむと、マウスポインターがドラッグアイコンに変わります（下図参照）。

![dragging charts](../../images/M-Notes-4.png)

**Latency vs Load** チャートを、**Latency History** チャートと **Example text chart** の間にドラッグします。

![sizing](../../images/M-Notes-5.png)

左右の端や下端をドラッグして、ウィンドウのサイズを変更することもできます。

最後の練習として、ノートチャートの幅を他のチャートの3分の1程度に縮めます。チャートは自動的に、サポートしているサイズのいずれかにスナップします。他の3つのチャートの幅を、ダッシュボードの約3分の1に広げます。ノートを他のチャートの右側にドラッグし、他の3つのチャートに合わせてサイズを変更します。**Time** を **-1h** に設定すると、次のようなダッシュボードになります！

![TaDA!](../../images/M-Notes-6.png)

次はディテクターです！
