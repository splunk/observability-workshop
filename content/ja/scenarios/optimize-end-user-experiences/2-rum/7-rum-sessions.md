---
title: RUM セッションの分析
linkTitle: 7. RUM セッションの分析
weight: 7
---
* RUM UIでRUMセッションの情報を詳しく調べます
* ユーザー操作のスパンでJavaScriptエラーを特定します

---

## 1. セッションをドリルダウンする

情報を分析し、Tag Spotlightでトレースのサブセットにドリルダウンしたら、エンドユーザーのブラウザで実行された実際のセッションを表示できます。

そのためには、以下のように **User Sessions** リンクをクリックします。

![RUM-Header](../images/rum-sessions-link.png)

時間フィルターとTag Profileで選択したサブセットの両方に一致するセッションの一覧が表示されます。

セッションIDをクリックして1つ選択します。最も長い時間がかかっているもの（できれば700 ms以上）を選択するとよいでしょう。

![RUM-Header](../images/rum-session-list.png)

セッションを選択すると、セッションの詳細ページが表示されます。セッションの一部である特定のアクションを選択しているため、おそらくセッションの途中、つまりその操作が行われた時点に移動します。

先ほど選択したURLが、ウォーターフォールで注目している箇所であることがわかります。

![RUM-Session-Tag](../images/rum-session.png)

以下のように操作の終わりが見えるところまで、ページを少し下にスクロールします。

![RUM-Session-info](../images/Session-Tag-2.png)

エンドユーザーには検出されていない、または見えていない可能性のあるJavaScript Consoleエラーをいくつか受信していることがわかります。これらを詳しく調べるには、***Cannot read properties of undefined (reading 'Prcie')** と表示されている真ん中のエラーをクリックします。

![RUM-Session-info](../images/Session-Tag-3.png)

ページが展開され、この操作のスパンの詳細が表示されます。ここには、問題を解決するために開発者に渡せる詳細な *error.stack* が含まれています。Online Boutiqueで買い物をしたときに、最終的な合計金額が常に $0.00になっていたことに気付いたかもしれません。

![RUM-Session-info](../images/Session-Tag-4.png)
