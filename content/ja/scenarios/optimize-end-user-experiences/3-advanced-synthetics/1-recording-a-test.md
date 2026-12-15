---
title: テストの記録
linkTitle: 1. テストの記録
weight: 1
---

テストしたい短いユーザージャーニーを書き出します。小さく切り分けたほうが扱いやすいことを忘れないでください。つまり、まずは少ないステップから始めます。そうすることで、テストの作成と保守が容易になるだけでなく、結果を理解して対処するのも容易になります。サポートのお問い合わせフォーム、ログインウィジェット、日付選択（date picker）など、ユーザーにとって不可欠な機能をテストします。

{{% notice note %}}
テストは、実行するときと同じ種類のビューポートで記録します。たとえば、モバイルのビューポートでテストを実行する場合は、記録を開始する前にブラウザの幅をモバイルの幅まで狭めてページを再読み込みします。こうすることで、レスポンシブなスタイルルールによって変わる可能性のある要素を正しく記録できます。
{{% /notice %}}

開始URLをChromeのシークレットウィンドウ（Incognito）で開きます。SyntheticテストではデフォルトでCookieを設定しないため、記録にCookieを持ち込まないようにすることが重要です。ワークショップの講師からカスタムURLが提供されていない場合は、[https://online-boutique-eu.splunko11y.com](https://online-boutique-eu.splunko11y.com) または [https://online-boutique-us.splunko11y.com](https://online-boutique-us.splunko11y.com) を使用してかまいません。以下の例でもこれらのURLを使用しています。

## Chrome DevTools Recorder を開く

次に、（上記で開いた新しいタブで）Developer Toolsを開きます。Windowsでは `Ctrl + Shift + I`、Macでは `Cmd + Option + I` を押し、トップレベルメニューまたは **More tools** フライアウトメニューから **Recorder** を選択します。

![Open Recorder](../../images/open-recorder.png)

{{% notice title="注意" style="info" %}}
サイトの要素はビューポートの幅によって変わる場合があります。記録する前に、作成するテストの種類（デスクトップ、タブレット、モバイル）に応じてブラウザウィンドウを適切な幅に設定してください。必要に応じて、DevToolsの「dock side」を変更して別ウィンドウとしてポップアウトさせると便利です。
{{% /notice %}}

## 新しい記録を作成

DevToolsウィンドウでRecorderパネルを開いた状態で、{{% button style="blue" %}}Create a new recording{{% /button %}} ボタンをクリックして開始します。

![Recorder](../../images/recorder.png)

**Recording Name** には、イニシャルを接頭辞として使用します（例: **`<your initials>` - `<website name>`**）。**Start Recording** をクリックして、アクションの記録を開始します。

![Recording Name](../../images/recording-name.png)

記録が開始されたら、サイトでいくつかのアクションを実行します。デモサイトでの例は次のとおりです。

- **Vintage Camera Lens** をクリック
- **Add to Cart** をクリック
- **Place Order** をクリック
- Recorderパネルの **End recording** をクリック

![End Recording](../../images/end-recording.png)

## 記録のエクスポート

**Export** ボタンをクリックします。

![Export button](../../images/export-button.png)

フォーマットとして **JSON** を選択し、**Save** をクリックします。

![Export JSON](../../images/export-json.png)

![Save JSON](../../images/save-json.png)

**おめでとうございます！** Chrome DevTools Recorderを使用した記録の作成に成功しました。次に、この記録を使用してSplunk Synthetic MonitoringでReal Browser Testを作成します。

---

{{% expand "このブラウザテストの記録のJSONファイル例を表示" %}}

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
