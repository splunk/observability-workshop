---
title: Syntheticsでプロアクティブにテストする
linkTitle: 5. プロアクティブなテスト
type: chapter
weight: 5
time: 15 minutes
description: このセクションでは、Splunk Syntheticsを使用してアプリケーションのパフォーマンスと可用性をモニタリングする方法を学びます。
---

{{% notice icon="user" style="orange" title="ペルソナ" %}}

再び **SRE** の立場に戻り、Astronomy Shopのモニタリングを設定するよう依頼されました。アプリケーションが24時間365日、利用可能で良好なパフォーマンスを発揮していることを確認する必要があります。

{{% /notice %}}

> [!IMPORTANT]
> アプリケーションを24時間365日モニタリングし、問題が発生したときにアラートを受け取れたら素晴らしいと思いませんか？ここでSyntheticsの出番です。5分ごとに実行され、Astronomy Shopにおける典型的なユーザージャーニーのパフォーマンスと可用性をチェックするシンプルなテストを紹介します。

{{< webex chat="Bill Grant" date="Today • 28/01/2026" seenby="BG" >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:42" color="#ef950d" >}}
Billさん、`payment` サービスの問題が解決したので、今後の問題を顧客に影響が出る前に検知できるよう、モニタリングを設定したほうがよいと思います。
{{< /webex-msg >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:43" color="#ef950d">}}
Syntheticsを使って、5分ごとに実行され、Astronomy Shopにおける典型的なユーザージャーニーのパフォーマンスと可用性をチェックするテストを設定しましょう。そうすれば、問題が発生したときにすぐにアラートを受け取れます。
{{< /webex-msg >}}
{{< /webex >}}
