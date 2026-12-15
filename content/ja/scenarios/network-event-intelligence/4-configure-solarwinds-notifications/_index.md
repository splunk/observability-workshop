---
title: Solarwinds Notifications の設定
linkTitle: 4. Solarwinds Notifications の設定
weight: 4
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---


## 2 つ目のアラートソースの追加

このワークショップの主な目的は、クロスベンダーのアラート相関を実演することです。Cisco Catalyst CenterはCiscoインフラストラクチャをカバーしますが、多くのエンタープライズネットワークでは、非Ciscoデバイス、WANリンク、およびより広範なネットワークヘルスメトリクスを追跡するために、Solarwindsのようなサードパーティ監視ツールにも依存しています。両方のソースが同じサイトまたは時間帯についてアラートを発生させた場合、ITSIはそれぞれに対して個別のノイズを生成するのではなく、1つのエピソードにグループ化できる必要があります。

**Solarwinds Add-on for Splunk** は詳細なアセットコンテキストを提供できますが、このユースケースではSolarwindsアラートはSplunk HTTP Event Collectorに直接配信されます。ITSIにはSolarwinds用の組み込み統合テンプレートが含まれており、これらのアラートを正規化して、Catalyst Centerアラートなどの他のイベントソースと同じ方法でITSIに認識されるようにします。

このセクションでは、**Solarwinds Inbound Notification** 接続を設定し、次のセクションの **Notable Event Aggregation Policy** が相関させる2ソースアラートパイプラインを完成させます。

## このセクションで行うこと

このセクションを完了すると、以下が達成されます

- **Solarwinds Inbound Notification** 接続を設定し、これらのアラートに対してITSIでNotable Eventsを作成できるようにします
- Solarwindsアラートが正規化されたNotable EventsとしてITSIに流入していることを確認します
