---
title: Logs
linkTitle: 5. Logs
weight: 5
type: chapter
time: 5 minutes
description: APMトレースからRelated Contentをたどり、Logsを使って支払い失敗の原因を明らかにします。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/1-intro/5-logs/
---

{{< persona role="バックエンド開発者" >}}
{{< persona-situation >}}Astronomy Shopの問題の調査を続けています。次の手がかりはログにあります。{{< /persona-situation >}}
{{< persona-goal >}}支払いリクエストが拒否された理由を説明します。{{< /persona-goal >}}
{{< /persona >}}

> [!IMPORTANT]
> **APM** トレースに関連するコンテンツ（ログ）を使用して、**Logs** でさらに掘り下げ、問題が正確に何であるかを理解します。Related Contentは、あるコンポーネントから別のコンポーネントにジャンプできる強力な機能で、**メトリクス**、**トレース**、**ログ** で利用できます。

{{< webex chat="Robert Castley" date="Today • 02/01/2027" seenby="PH" >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:42" color="#ef950d" >}}
APMを確認したところ、paymentサービスのバージョンv350.10が401エラーを返していることがわかりました。失敗しているスパンでは「Invalid request」と報告されています。

{{< /webex-msg >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:43" color="#ef950d">}}
Related Contentを使ってトレースのログを開き、リクエストが拒否された理由についてさらに詳しく調べます。
{{< /webex-msg >}}
{{< /webex >}}
