---
title: Catalyst Center サービスを ITSI にインポートする
linkTitle: 2. Catalyst Center サービスを ITSI にインポートする
weight: 2
time: 2 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

## デバイスヘルスからロケーションベースのネットワーク可視化へ

従来のネットワーク監視ツールは、個々のデバイスについて報告します（ルーターが稼働しているか停止しているか、スイッチに到達可能かどうか）。このレベルの可視性では、*何が*障害を起こしたかはわかりますが、*どこで影響が出ているか*や*ビジネスにどの程度の影響があるか*はわかりません。ブランチオフィスのディストリビューションスイッチが劣化し始めた場合、運用チームがサイト全体に影響が出ていることを把握するために、複数のツールにまたがるアラートを手動で相関させる必要があってはなりません。

このセクションでは、そのギャップに対処します。**Content Pack for Cisco Enterprise Networks** を使用してCisco Catalyst CenterのトポロジデータをITSIにインポートすることで、デバイスのヘルスをサイトレベルに集約する**ロケーション対応サービスモデル**を作成します。50個の個別デバイスアラートを監視する代わりに、サイトごとに単一のサービスヘルススコアが表示され、チームは「*今どのサイトに問題が発生しているか？*」という質問に即座に回答を得ることができます。

## Content Pack が重要な理由

**Content Pack for Cisco Enterprise Networks**（**Splunk App for Content Packs** から入手可能）がここでの主要なイネーブラーです。サービスやKPIをゼロから手動で構築するのではなく、Content Packは **Cisco Catalyst Add-on for Splunk** によって既に収集されているトポロジデータを使用して、Catalyst CenterのサイトをITSIサービスとして自動的に検出しインポートします。各サイトがサービスになり、各サービスにはそのサイト内のすべてのネットワークレイヤーのヘルスを反映する事前構築済みのKPIセットが付与されます。

インポートワークフローはCisco Catalyst Centerのサイト階層を読み取り、サイトごとに1つのITSIサービスを作成します。その後、ITSIがエンティティディスカバリーサーチを実行し、適切なデバイス（エンティティ）を各サービスに自動的に関連付けます。手動マッピングは不要です！

![Import Catalyst Center Services](../images/review-services.png?width=40vw)

## Catalyst Center Site サービステンプレート

この統合の中核にあるのが **Catalyst Center Site** サービステンプレートです。サービスがインポートされると、このテンプレートが各サイトに適用され、そのロケーションのネットワークスタックの異なるレイヤーをそれぞれ追跡する6つのすぐに使えるKPIが提供されます

| KPI | 測定内容 |
|---|---|
| **Access Layer** | Access Layer デバイスの平均 HealthScore |
| **Access Points** | Access Point デバイスの平均 HealthScore |
| **Core Layer** | Core Layer デバイスの平均 HealthScore |
| **Distribution Layer** | Distribution Layer デバイスの平均 HealthScore |
| **Router Health** | Router の平均 HealthScore |
| **Wireless Controller Health** | Wireless Controller の平均 HealthScore |

これらのKPIはCisco Catalyst Center HealthScoreから直接取得されます。HealthScoreは、オンボーディング、接続性、および無線周波数のヘルスに基づいてCatalyst Centerが各デバイスに割り当てる1〜10のスコアです。これらのスコアをネットワークレイヤーごとに平均化することで、ITSIはサイトの全体的なヘルスを低下させている*スタックのどの部分*かを正確に特定できます。その結果、「サイトXが劣化している」から「サイトXのAccess Layerに問題がある」への判断が数秒で行えるようになります。

## このセクションで行うこと

このセクションを完了すると、以下のことが達成されます

- **Content Pack for Cisco Enterprise Networks** をインストールし、Catalyst CenterのサイトをITSIサービスとしてインポートする
- Catalyst Center SiteのKPIが実際のネットワークヘルスデータで正しく表示されていることを検証する
