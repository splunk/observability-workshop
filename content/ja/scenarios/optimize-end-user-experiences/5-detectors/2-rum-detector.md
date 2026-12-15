---
title: RUM ディテクター
linkTitle: 2. RUM ディテクター
weight: 2
hidden: false
---

サポートセンターからのチケットを待たずに、本番環境の問題を把握したいとしましょう。ここで [RUM でディテクターを作成する](https://docs.splunk.com/observability/en/rum/rum-alerts.html) ことが役立ちます。

1. アプリのRUM概要に移動します。LCPチャートまでスクロールし、チャートメニューアイコンをクリックして、Create Detectorをクリックします。
![RUM LCP chart with action menu flyout](../_img/rum-lcp.png)

1. ディテクターの名前に **チーム名** と **イニシャル** を含めるように変更し、ディテクターのスコープをAppに変更して、単一のURLやページに限定されないようにします。時間枠内に少なくとも1つのアラートイベントが表示されるまで、しきい値と感度を調整します。
![RUM alert details](../_img/rum-detector.png)

1. アラートの重大度を変更し、必要に応じて受信者を追加して、{{% button style="blue" %}}Activate{{% /button %}} をクリックしてディテクターを保存します。

{{% exercise %}}
ワークショップのインストラクターがウェブサイトに変更を加えます。問題をどのように発見し、どのように調査しますか？
{{% /exercise %}}

{{% notice title="ヒント" style="primary"  icon="lightbulb" %}}
数分待ってから、ブラウザでオンラインストアのホームページを確認してください。シークレットブラウザウィンドウでの体験はどうですか？ページを更新するとどのように変わりますか？
{{% /notice %}}
