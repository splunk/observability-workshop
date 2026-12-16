---
title: 4. ユーザーセッション
weight: 4
---
{{% exercise title="APMへのジャンプ地点を見つける" %}}

- 右上隅の**X**をクリックして、RUMセッションリプレイを閉じます。
- スパンの長さに注目してください。これは注文を完了するのにかかった時間で、良くありません！
- ページを下にスクロールすると、読み込まれたページオブジェクト（HTML、CSS、画像、JavaScriptなど）を示すウォーターフォールが表示されます。
- ページを下にスクロールし続けて、青い**APM**リンク（URLの末尾に `/cart/checkout` があるもの）まで移動し、その上にカーソルを置きます。

{{% /exercise %}}

![RUM Session](../images/rum-waterfall.webp)

これによりAPMパフォーマンスサマリーが表示されます。このエンドツーエンド（RUMからAPM）のビューは、問題のトラブルシューティングを行う際に非常に便利です。

{{% exercise title="RUMからAPMにジャンプする" %}}

- 上のスクリーンショットのように、**paymentservice**と**checkoutservice**がエラー状態にあることがわかります。
- **Business Operation**の下にある `front-end:/cart` をクリックすると、**APM Service Map**が表示されます。

{{% /exercise %}}

![RUM to APM](../images/rum-to-apm.webp)
