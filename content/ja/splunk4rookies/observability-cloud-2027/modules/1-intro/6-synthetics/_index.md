---
title: Digital Experience (Synthetics)
linkTitle: 6. Digital Experience (Synthetics)
type: chapter
weight: 6
time: 10 minutes
description: このセクションでは、Splunk Syntheticsを使用してアプリケーションのパフォーマンスと可用性を監視する方法を学びます。
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/1-intro/6-synthetics/
---

{{< persona role="SRE" >}}
{{< persona-situation >}}Astronomy Shopに構成されているSynthetic監視の確認を依頼されました。{{< /persona-situation >}}
{{< persona-goal >}}事前に構成されたテストで、可用性とパフォーマンスの問題を検出できることを確認します。{{< /persona-goal >}}
{{< /persona >}}

この入門では、事前に構成されたテストを使用します。独自のテストの作成方法は、後のレッスンで学べます。

> [!IMPORTANT]
> **Synthetic Monitoring** は、実際の顧客がアプリケーションを利用していないときでも、ユーザージャーニーを *シミュレート* するテストをスケジュールに従って実行します。ここでは、毎分実行され、*Astronomy Shop* における典型的なジャーニーの可用性とパフォーマンスをチェックする *構築済み* のテストを確認します。

{{< webex chat="Bill Grant" date="Today • 02/01/2027" seenby="BG" >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:42" color="#ef950d" >}}
Billさん、`payment` サービスの問題が解決したので、今後の問題を顧客に影響が出る前に検知できるよう、*Synthetic監視* を見直しましょう。
{{< /webex-msg >}}

{{< /webex >}}
