---
title: カスタムサービスヘルスダッシュボード 🏥
linkTitle: 6. サービスヘルスダッシュボード
weight: 6
type: chapter
time: 15 minutes
description: このセクションでは、サービスの健全性を監視するためのカスタムサービスヘルスダッシュボードを構築する方法を学びます。
---

{{% notice icon="user" style="orange" title="ペルソナ" %}}

**SRE** の役割が板についてきたので、引き続きSREとして、**wire-transfer-service** のカスタムサービスヘルスダッシュボードの構築を依頼されました。要件は、REDメトリクス、ログ、Syntheticテストの実行時間の結果を表示することです。

{{% /notice %}}

開発チームやSREチームが、アプリケーションやサービスの健全性の概要を必要とするのはよくあることです。多くの場合、それらは壁掛けのTVに表示されます。Splunk Observability Cloudでは、カスタムダッシュボードを作成することで、これを最適な形で実現できます。

このセクションでは、チームのモニターやTVに表示できる **Service Health Dashboard** を構築します。
