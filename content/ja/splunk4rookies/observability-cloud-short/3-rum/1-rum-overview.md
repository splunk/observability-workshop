---
title: RUMの概要
linkTitle: 1. RUMの概要
weight: 1
time: 5 minutes
---

{{% exercise title="自分のストアに絞り込む" %}}

- Splunk Observability Cloudのメインメニューで **Digital Experience** にカーソルを合わせ、下図のように **Real User Monitoring** セクションの **Overview** **(1)** をクリックします。

![RUM](../images/rum-de.webp)

- **Application Summary Dashboard** が開きます。このセクションには、監視対象の**すべての**アプリケーションの概要が表示されます。

- Splunk Observability CloudのReal User Monitoring（RUM）Overviewダッシュボードは、実際のユーザーがWebアプリケーションをどのように体験しているかを可視化します。実際のユーザーセッションで発生したブラウザ側のパフォーマンスメトリクス、JavaScriptエラー、ネットワークリクエストの失敗をキャプチャします。ダッシュボードには、ページ読み込みのパフォーマンスを測定するCore Web Vitals（LCP、INP、CLS）、時系列のエラー傾向、最近のアラートが表示されます。これにより、フロントエンドチームは、エンドユーザーエクスペリエンスに影響する問題を特定して解決するために必要なインサイトを得られます。

- 正しいデータを確認していることを確かめるために、次の設定 **(2)** を確認します。
  - **Time frame** が **-15m** に設定されていること。
  - **Environment** で **[NAME OF WORKSHOP]-workshop** が選択されていること。
  - **App** で **[NAME OF WORKSHOP]-store** が選択されていること。
  - **Source** が **Browser** に設定されていること。
- 次に、**Page Views / JavaScript Errors** チャートの上にある **[NAME OF WORKSHOP]-store** **(3)** をクリックします。

![main page](../images/rum-dashboard.webp)

{{% /exercise %}}
