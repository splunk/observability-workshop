---
title: Digital Experience (RUM)
linkTitle: 3. Digital Experience (RUM)
weight: 3
type: chapter
time: 15 minutes
description: このセクションでは、Splunk RUMを使用して、エンドユーザーの視点からアプリケーションのパフォーマンスを監視する方法を学びます。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/1-intro/3-rum/
---

{{< persona role="フロントエンドエンジニア" >}}
{{< persona-situation >}}Astronomy Shopの顧客満足度に関する問題について、最初のトリアージを行うよう依頼されました。{{< /persona-situation >}}
{{< persona-goal >}}パフォーマンスの悪かったブラウザ、モバイル、またはタブレットのセッションを見つけ、トラブルシューティングを開始します。{{< /persona-goal >}}
{{< /persona >}}

>[!IMPORTANT]
> 皆さんとほかの参加者がAstronomy Shopを利用した際に生成された *Real User Monitoring*（**RUM**）データを確認します。目標は、パフォーマンスの悪かったブラウザ、モバイル、またはタブレットのセッションを見つけて、トラブルシューティングプロセスを開始することです。

{{< webex chat="Bill Grant" date="Today • 02/01/2027" seenby="PH" >}}
{{< webex-msg from="BG" name="Bill Grant" time="09:42" >}}
お疲れさまです！Astronomy Shopアプリケーションで、顧客満足度に問題がある可能性があるという報告が来ています。最初のトリアージをして、何が起きているか確認してもらえますか？
{{< /webex-msg >}}

{{< webex-msg me=true time="09:43" >}}
了解です。まずSplunk ObservabilityでRUMを確認して、ユーザーが何を体験しているか見てみます 👍
{{< /webex-msg >}}
{{< /webex >}}
