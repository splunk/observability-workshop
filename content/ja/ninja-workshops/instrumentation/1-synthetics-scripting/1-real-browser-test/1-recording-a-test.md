---
title: 1.1 テストの記録
weight: 1
---

このステップでは、Chrome DevTools Recorderを使用して、デモ用のOnline Boutiqueストアフロントでの一連のユーザージャーニーを記録します。Recorderは操作を監視し、クリック、キー入力、ページ遷移をそれぞれ構造化されたステップとして記録します。操作した要素ごとに **複数のセレクター方式**（CSS、XPathなど）を記録するため、できあがるテストはフロントエンドのほとんどの変更に耐えられます。あるセレクターが壊れても、次のセレクターが順に試されます。記録はJSONファイルに保存し、次のステップでSplunk Synthetic Monitoringにインポートします。

## 開始 URL を開く

ワークショップの開始URLをChromeで開きます。以下の適切なリンクをクリックして、新しいタブでサイトを開きます。

{{% notice note %}}
ワークショップの開始URLは **EMEA** と **AMER/APAC** で異なります。お住まいの地域に応じて正しいURLを使用してください。

{{% tabs %}}
{{% tab title="EMEA Workshop URL" %}}

[https://online-boutique-eu.splunko11y.com/](https://online-boutique-eu.splunko11y.com/)

{{% /tab %}}
{{% tab title="AMER/APAC Workshop URL" %}}

[https://online-boutique-us.splunko11y.com/](https://online-boutique-us.splunko11y.com/)

{{% /tab %}}
{{% /tabs %}}
{{% /notice %}}

## Chrome DevTools Recorder を開く

次に、（上記で開いた新しいタブで）Developer Toolsを開きます。Windowsでは `Ctrl + Shift + I`、Macでは `Cmd + Option + I` を押し、トップレベルメニューまたは **More tools** フライアウトメニューから **Recorder** を選択します。

![Open Recorder](../../img/open-recorder.png)

{{% notice title="注意" style="info" %}}
サイトの要素はビューポートの幅によって変わる場合があります。記録する前に、作成するテストの種類（デスクトップ、タブレット、モバイル）に応じてブラウザウィンドウを適切な幅に設定してください。レスポンシブなサイトでは、ブレークポイントより狭い幅になるとメニュー項目がハンバーガーアイコンの中に隠れることがよくあります。広いウィンドウで「カートのリンクをクリック」を記録しても、テストがモバイルのビューポートで実行されると正しく再生されません。必要に応じて、DevToolsの「dock side」を別ウィンドウとしてポップアウトさせると便利です。
{{% /notice %}}

## 新しい記録を作成

DevToolsウィンドウでRecorderパネルを開いた状態で、{{% button style="blue" %}}Create a new recording{{% /button %}} ボタンをクリックして開始します。

![Recorder](../../img/recorder.png)

**Recording Name** には、イニシャルを接頭辞として使用します（例: **`<your initials>` - Online Boutique**）。**Start Recording** をクリックして、アクションの記録を開始します。

![Recording Name](../../img/recording-name.png)

記録が開始されたら、サイトで以下のアクションを実行します。

- **Vintage Camera Lens** をクリック
- **Add to Cart** をクリック
- **Place Order** をクリック
- Recorderパネルの **End recording** をクリック

![End Recording](../../img/end-recording.png)

## 記録のエクスポート

**Export** ボタンをクリックします。

![Export button](../../img/export-button.png)

フォーマットとして **JSON** を選択し、**Save** をクリックします。

![Export JSON](../../img/export-json.png)

![Save JSON](../../img/save-json.png)

**おめでとうございます！** Chrome DevTools Recorderを使用した記録の作成に成功しました。次に、この記録を使用してSplunk Synthetic MonitoringでReal Browser Testを作成します。

### JSON には実際に何が含まれているか

記録の中身を確認したい場合は、下の展開セクションを開いてください。注目すべき点がいくつかあります。

- 各操作は、`type`（`navigate`、`click` など）と `selectors` のリストを持つオブジェクトです。これが冒頭で触れた複数方式のフォールバックです。Recorderはセレクターを優先順に並べ、テストランナーはいずれかが一致するまで順に試します。
- 最初のステップは `setViewport` で、ウィンドウのサイズを固定します。これにより、どのロケーションで実行しても、テストは常に同じサイズで再生されます。
- ほとんどのクリックステップには、`navigation` のURLとページの `title` を含む `assertedEvents` があります。これはRecorderが期待される結果を固定するための仕組みです。クリックによって `/cart` に遷移する *はず* なのに遷移しなかった場合、そのステップは失敗します。実行結果には、あいまいなタイムアウトではなく、明確なアサーションの失敗として表示されます。

---

{{% expand "JSONファイルを表示するにはここをクリック" %}}

```json
{
    "title": "RWC - Online Boutique",
    "steps": [
        {
            "type": "setViewport",
            "width": 1430,
            "height": 1016,
            "deviceScaleFactor": 1,
            "isMobile": false,
            "hasTouch": false,
            "isLandscape": false
        },
        {
            "type": "navigate",
            "url": "https://online-boutique-eu.splunko11y.com/",
            "assertedEvents": [
                {
                    "type": "navigation",
                    "url": "https://online-boutique-eu.splunko11y.com/",
                    "title": "Online Boutique"
                }
            ]
        },
        {
            "type": "click",
            "target": "main",
            "selectors": [
                [
                    "div:nth-of-type(2) > div:nth-of-type(2) a > div"
                ],
                [
                    "xpath//html/body/main/div/div/div[2]/div[2]/div/a/div"
                ],
                [
                    "pierce/div:nth-of-type(2) > div:nth-of-type(2) a > div"
                ]
            ],
            "offsetY": 170,
            "offsetX": 180,
            "assertedEvents": [
                {
                    "type": "navigation",
                    "url": "https://online-boutique-eu.splunko11y.com/product/66VCHSJNUP",
                    "title": ""
                }
            ]
        },
        {
            "type": "click",
            "target": "main",
            "selectors": [
                [
                    "aria/ADD TO CART"
                ],
                [
                    "button"
                ],
                [
                    "xpath//html/body/main/div[1]/div/div[2]/div/form/div/button"
                ],
                [
                    "pierce/button"
                ],
                [
                    "text/Add to Cart"
                ]
            ],
            "offsetY": 35.0078125,
            "offsetX": 46.4140625,
            "assertedEvents": [
                {
                    "type": "navigation",
                    "url": "https://online-boutique-eu.splunko11y.com/cart",
                    "title": ""
                }
            ]
        },
        {
            "type": "click",
            "target": "main",
            "selectors": [
                [
                    "aria/PLACE ORDER"
                ],
                [
                    "div > div > div.py-3 button"
                ],
                [
                    "xpath//html/body/main/div/div/div[4]/div/form/div[4]/button"
                ],
                [
                    "pierce/div > div > div.py-3 button"
                ],
                [
                    "text/Place order"
                ]
            ],
            "offsetY": 29.8125,
            "offsetX": 66.8203125,
            "assertedEvents": [
                {
                    "type": "navigation",
                    "url": "https://online-boutique-eu.splunko11y.com/cart/checkout",
                    "title": ""
                }
            ]
        }
    ]
}
```

{{% /expand %}}
