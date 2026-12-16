---
title: Digital Experience (Synthetics)
linkTitle: 6. Digital Experience (Synthetics)
type: chapter
weight: 6
time: 15 minutes
description: このセクションでは、Splunk Syntheticsを使用してアプリケーションのパフォーマンスと可用性を監視する方法を学びます。
---

{{% notice icon="user" style="orange" title="ペルソナ" %}}

再び **SRE** の立場で、オンラインブティックの監視を設定するよう依頼されました。アプリケーションが24時間365日、利用可能で良好なパフォーマンスを発揮していることを確認する必要があります。

{{% /notice %}}

> [!IMPORTANT]
> アプリケーションを24時間365日監視し、問題が発生したときにアラートを受け取れたら素晴らしいと思いませんか？ここでSyntheticsの出番です。1分ごとに実行され、オンラインブティックにおける典型的なユーザージャーニーのパフォーマンスと可用性をチェックするシンプルなテストを紹介します。

{{< webex chat="Bill Grant" date="Today • 02/01/2027" seenby="BG" >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:42" color="#ef950d" >}}
Billさん、`paymentservice` の問題が解決したので、今後の問題を顧客に影響が出る前に検知できるよう、監視を設定したほうがよいと思います。
{{< /webex-msg >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:43" color="#ef950d">}}
Syntheticsを使って、1分ごとに実行され、オンラインブティックにおける典型的なユーザージャーニーのパフォーマンスと可用性をチェックするテストを設定しましょう。そうすれば、問題が発生したときにすぐにアラートを受け取れます。
{{< /webex-msg >}}
{{< /webex >}}
