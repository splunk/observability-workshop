---
title: Tag Spotlight ビューで RUM タグを分析する
linkTitle: 6. Tag Spotlight の使用
weight: 6
---
* さまざまなエンドポイントのMetricsビューを確認し、送信されたタグをTag Spotlightで使用してさらに詳しく分析します

---

## 1. Cart エンドポイントの URL を見つける

RUM Overviewページで、**Cart** エンドポイントのURLを選択し、このエンドポイントで得られる情報をさらに詳しく調べます。

![RUM-Cart2](../images/rum-url-cart.png)

青いURLを選択してクリックすると、**Tag Spotlight** の概要が表示されます。

![RUM-Tag](../images/rum-tag-spotlight.png)

ここには、RUMトレースの一部としてSplunk RUMに送信されたすべてのタグが表示されます。表示されるタグは、選択した概要に関連するものです。これには、トレースの送信時に自動的に作成される汎用的なタグと、Webサイトの設定の一部としてトレースに追加したタグがあります。

{{% notice title="追加のタグ" style="info" %}}
すでに2つの追加タグを送信しています。このワークショップの最初のセクションで、Webサイトに追加された *Beacon url* の中で `app: "[nodename]-store", environment: "[nodename]-workshop"` として定義されているのを確認しました！同様の方法でさらにタグを追加できます。
{{% /notice %}}

この例では、次のように **Page Load** ビューを選択しています。

![RUM-Header](../images/RUM-Selection.png)

以下のいずれかのタグビューを選択できます。それぞれが特定のメトリクスに焦点を当てています。

![RUM-views](../images/RUM-Tag-views.png)

---

## 2. Tag Spotlight ビューの情報を確認する

Tag Spotlightは、外れ値をすばやく見つけられるチャートビューや、タグを通じて問題を特定できるように設計されています。

**Page Load** ビューで **Browser**、**Browser Version**、**OS Name** のタグビューを見ると、さまざまなブラウザの種類とバージョン、および基盤となるOSを確認できます。

特定のブラウザやOSのバージョンに関連する問題があれば強調表示されるため、簡単に特定できます。

![RUM-Tag2](../images/RUMBrowserTags.png)

上の例では、Firefoxの応答が最も遅いこと、ブラウザのバージョン（Chrome）によって応答時間が異なること、Androidデバイスの応答が遅いことがわかります。

別の例として、ISPや場所などに関連する問題の特定に使用できる地域のタグがあります。ここでは、Online Boutiqueへのアクセスに使用した場所が見つかるはずです。以下のように（アムステルダム市）、Online Boutiqueにアクセスしている都市または国の名前をクリックして選択し、ドリルダウンします。

![RUM-click](../images/RUM-Region.png)

以下のように、選択した都市に関連するセッションだけが選択されます。

![RUM-Adam](../images/RUM-Adam.png)

さまざまなタグを選択するとフィルターが組み立てられます。現在の選択内容は以下で確認できます。

![RUM-Adam](../images/RUM-Filter.png)

フィルターをクリアしてすべてのトレースを表示するには、ページ右上の **Clear All** をクリックします。

概要ページが空の場合や ![RUM-Adam](../images/RUM-NoTime.png?classes=inline&height=25px) と表示される場合は、選択した時間枠にトレースを受信していません。
左上で時間枠を広げる必要があります。たとえば、*Last 12 hours* から始めるとよいでしょう。

その後、下の画面のようにマウスで目的の時間枠を選択し、小さな虫眼鏡アイコンをクリックしてその時間フィルターを有効にします。

![RUM-time](../images/RUM-TimeSelect.png)
