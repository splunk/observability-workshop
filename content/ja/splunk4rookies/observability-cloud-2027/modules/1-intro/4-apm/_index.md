---
title: Application Performance Monitoring (APM)
linkTitle: 4. APM
weight: 4
type: chapter
time: 20 minutes
description: このセクションでは、APMを使用して掘り下げ、問題がどこにあるかを特定します。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/1-intro/4-apm/
---

{{< persona role="バックエンド開発者" >}}
{{< persona-situation >}}SREがAstronomy Shopでユーザーエクスペリエンスの低下を発見し、調査を依頼してきました。{{< /persona-situation >}}
{{< persona-goal >}}バックエンドのどこに問題があるかを特定します。{{< /persona-goal >}}
{{< /persona >}}

> [!IMPORTANT]
> RUMはクライアント側からの視点であり、APMはサーバー側からの視点です。RUMトレースから対応するAPMトレースをたどることは、エンドツーエンドの可視性の実践そのものです。これを使って、バックエンドの問題まで掘り下げていきます。

{{< webex chat="Pieter Hagen" date="Today • 02/01/2027" seenby="RC" >}}
{{< webex-msg from="PH" name="Pieter Hagen" time="09:42" color="#571bc0" >}}
Robertさん、Astronomy Shopのウェブサイトの顧客満足度の問題をトリアージしました。
RUMではページの読み込み時間が長くなっています。Related Contentを使ってユーザーセッションをバックエンドまでたどったところ、レイテンシーは **payment** サービスから発生しています。
{{< /webex-msg >}}

{{< webex-msg from="PH" name="Pieter Hagen" time="09:43" color="#571bc0" >}}
バックエンドを調べて、根本原因を見つけてもらえますか？トレースへのリンクを送ります。
{{< /webex-msg >}}

{{< webex-msg me=true time="09:43" >}}
了解です。APMとサービスマップを確認します。👍
{{< /webex-msg >}}
{{< /webex >}}
