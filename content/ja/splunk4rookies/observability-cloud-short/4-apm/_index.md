---
title: Application Performance Monitoring (APM)
linkTitle: 4. APM
weight: 4
type: chapter
time: 20 minutes
description: このセクションでは、APMを使用して掘り下げ、問題がどこにあるかを特定します
---

{{% notice icon="user" style="orange" title="ペルソナ" %}}

皆さんは**バックエンド開発者**で、SREが発見した問題の調査を手伝うよう依頼されました。SREはユーザーエクスペリエンスの低下を特定し、その問題の調査を依頼してきました。

{{% /notice %}}

> [!IMPORTANT]
> RUMはクライアント側の視点で、APMはサーバー側の視点です。RUMトレースから対応するAPMトレースをたどることこそがエンドツーエンドの可視性の実践であり、これによってバックエンドの問題を掘り下げていきます。

{{< webex chat="Pieter Hagen" date="Today • 02/01/2027" seenby="RC" >}}
{{< webex-msg from="PH" name="Pieter Hagen" time="09:42" color="#571bc0" >}}
Robertさん、オンラインブティックの顧客満足度の問題をトリアージしました。RUMではページの読み込み時間が悪化しています。Related Contentを使ってユーザーセッションをバックエンドまでたどったところ、レイテンシーは **paymentservice** から発生しています。
{{< /webex-msg >}}

{{< webex-msg from="PH" name="Pieter Hagen" time="09:43" color="#571bc0" >}}
バックエンドを詳しく調べて、根本原因を見つけてもらえますか？トレースへのリンクを送ります。
{{< /webex-msg >}}

{{< webex-msg me=true time="09:43" >}}
了解です。APMとサービスマップを確認します。👍
{{< /webex-msg >}}
{{< /webex >}}
