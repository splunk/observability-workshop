---
title: 9. AI を活用した破壊的変更の評価
weight: 9
---

## 本番展開前に変更を検証する

本番環境の依存関係を変更またはアップグレードする前に、推奨される修正を適用するリスクと、本番のワークロードがその変更の影響を受けないようにするために欠かせない検証手順を把握しておくことが重要です。

この演習ではAI Assistantを使います。

{{% exercise title="AI Assistantを使う" %}}

1. **Libraries** ビューのまま、**Assistant** アイコンをクリックします。Realmによっては星のアイコンで表示されます。
2. **`create new chat`** アイコンをクリックして、以前のセッションをクリアします。
3. 'use page context` トグルがONになっていることを確認します。
![Ai Assistant Select tab](../images/09-aia-sel.webp)

4. 次のプロンプトを入力し、Send messageをクリックします。
`What are the three most useful validation checks for this service, given CVE-2017-5638 and struts2-core:2.3.12?`
![Ai Assistant Select tab](../images/09-aia-prompt.webp)

5. AI Assistantから、適切な検証手順を実施するためのガイドラインとして、いくつかの推奨手順が提示されました。
![Ai Assistant Select tab](../images/09-aia-response.webp)

6. ウィンドウ上部の `x` をクリックして、AI Assistantを閉じます。
{{% /exercise %}}

> [!NOTE]
>
> - 破壊的変更の評価は、モデルの知識から AI が生成したものです。
> - 最新のリリースノート、変更履歴、パッケージレジストリ、ソースコードに基づいたものではないため、適切なプロセスやドキュメントの代わりにはなりません。
