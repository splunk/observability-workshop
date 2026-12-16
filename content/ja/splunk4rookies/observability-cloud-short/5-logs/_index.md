---
title: ログ
linkTitle: 5. ログ
weight: 5
type: chapter
time: 20 minutes
description: このセクションでは、Log Observerを使用して掘り下げ、問題が何かを特定します。
---

{{% notice icon="user" style="orange" title="ペルソナ" %}}

**バックエンド開発者**の役割を継続して、アプリケーションのログを調査し、問題の根本原因を特定する必要があります。

{{% /notice %}}

> [!IMPORTANT]
> **APM** トレースに関連するコンテンツ（ログ）を使用して、**Logs** でさらに掘り下げ、問題が正確に何であるかを理解します。Related Contentは、あるコンポーネントから別のコンポーネントにジャンプできる強力な機能で、**メトリクス**、**トレース**、**ログ**で利用できます。

{{< webex chat="Robert Castley" date="Today • 02/01/2027" seenby="PH" >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:42" color="#ef950d" >}}
APMを確認して、問題がpaymentserviceにあることを確かめました。トレースに大きなレイテンシーのスパイクがあります
{{< /webex-msg >}}
{{< webex-msg from="RC" name="Robert Castley" time="09:43" color="#ef950d">}}
Related Contentを使ってログに移動し、レイテンシーのスパイクを説明できるエラーや異常がないか調べてみます。
{{< /webex-msg >}}
{{< /webex >}}
