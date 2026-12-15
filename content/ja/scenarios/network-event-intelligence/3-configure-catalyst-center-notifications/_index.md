---
title: Catalyst Center 通知の設定
linkTitle: 3. Catalyst Center 通知の設定
weight: 3
time: 2 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

## Catalyst Center のアラートを ITSI に取り込む

Catalyst CenterのサービスとKPIがITSIで稼働を始めたので、次のステップではインバウンド通知を設定し、Catalyst Centerが生成するIssueとイベントがITSIのエピソードに直接取り込まれるようにします。これにより、ロケーションベースの監視をアクションにつなげるフィードバックループが生まれます。サイトのKPIヘルススコアが低下するとCatalyst CenterがIssueを発行し、そのIssueが影響を受けたサイトサービスに紐付いたNotable EventとしてITSIに表示されます。

データの取り込みは **Cisco Catalyst Add-on for Splunk** が担いますが、アラートを正規化するにはITSI内でインバウンド通知の接続を設定する必要があります。Content Pack for Cisco Enterprise Networksには、関連するフィールドを自動的にマッピングするCatalyst Center用の構築済みアラートデータインテグレーションテンプレートが含まれているため、セットアップは簡単です。

**注:** このセクションでは、ITSIでCatalyst Centerインバウンド通知接続のカスタムバージョンを設定し、Catalyst CenterのIssueがEpisode Reviewページに正規化されたNotable Eventとして表示されるようにします。

![Catalyst Center Notification Configuration](../images/cat-center-notification-config-1.png?width=60vw)

## このセクションで行うこと

このセクションを完了すると、以下のことが達成されます

- ITSIで **Cisco Catalyst Center** のアラート用のカスタムインバウンド通知接続を設定する
- イベントを正しいサイトサービスに関連付けるために必要なアラートフィールドをマッピングする
