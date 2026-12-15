---
title: Splunk IT Service Intelligence によるネットワークイベントインテリジェンス
linkTitle: ネットワークイベントインテリジェンス
weight: 10
type: chapter
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
description: Cisco Catalyst Center と SolarWinds のイベントを Splunk ITSI で相関させ、アラートノイズを削減し、ネットワーク障害のビジネス影響を可視化します。
time: 30 minutes
---

## ようこそ

このハンズオンワークショップは、Network Event IntelligenceのユースケースにおけるIT Service Intelligence (ITSI) の力を効果的にデモし、ポジショニングしたいすべての方を対象に設計されています。参加者は、見込み顧客の共感を得られる実際のシナリオとユースケースに焦点を当てながら、これらのプラットフォームを統合する実践的な経験を積みます。このワークショップでは、Cisco Networkingポートフォリオとサードパーティの監視ソリューションにまたがる複数のソースの相関に重点を置いています。これにより、ソリューションアーキテクトは、効果的なネットワークイベント相関という重要な顧客課題にSplunkがどのように対処できるかを自信を持って紹介できるようになります。

## はじめに・概要

今日の複雑なIT環境では、アプリケーションとサービスのパフォーマンスと可用性を確保することが最も重要です。このワークショップでは、Cisco Catalyst Center、Solarwinds、Splunk Enterprise、Splunk IT Service Intelligence (ITSI) を組み合わせた強力なツール群を紹介します。これらのツールは連携して、包括的な監視とアラートの機能を提供します。

### 最新のネットワークオブザーバビリティの課題

最新のエンタープライズネットワークは、Cisco Catalyst Center、Meraki、ThousandEyesといったCiscoのソリューションから、SolarWinds、HPE Aruba Networking、Palo Alto Networksといったサードパーティのツールまで、増え続けるさまざまなベンダーとプラットフォームで構成されています。それぞれが独自の形式でアラートを生成し、独自のコンソールで通知します。ネットワークイベントが発生すると、運用チームは何が起きたのか、どこから始まったのか、どのサービスやユーザーが影響を受けているのかを把握するために、分断されたツールをまたいで手作業で調べることになります。共通の相関レイヤーがなければ、アラートのノイズは多く、調査は遅く、ネットワークインシデントのビジネスへの影響は顧客から連絡が来るまで見えないままです。

### ソリューション: Network Event Intelligence

包括的なNetwork Intelligence戦略には、さまざまなソースからデータを統合し、相関させてアクションにつながるインサイトを得ることが必要です。このワークショップでは、Splunk PlatformとITSIが連携してこれを実現する方法を紹介します。

* **Cisco Enterprise Networks:** Catalyst Center、Meraki、ThousandEyesなど、Cisco Data Fabricの主要なデータソースを提供します。

* **Splunk:** ログ分析と、あらゆるソースからのデータの収集・相関を担う中央プラットフォームとして機能し、強力なサーチ、可視化、相関の機能を実現します。SplunkはIT環境の全体像を提供します。

* **Splunk IT Service Intelligence (ITSI):** 他のすべてのプラットフォームのデータを相関させることで、サービスインテリジェンスを提供します。ITSIでは、サービスを定義し、依存関係をマッピングし、それらのサービスの全体的なヘルスとパフォーマンスを反映する主要業績評価指標（KPI）を監視できます。ITSIは、ITの問題が*ビジネスに与える影響*を把握するために不可欠です。

## ワークショップの目標

このワークショップを終えると、以下が設定された状態になります。

* Cisco Catalyst Centerのデータを使用して、複数のロケーションのネットワークヘルスを監視するITSI
* アラートを相関させるための、Catalyst CenterとSolarwindsの両方からのインバウンド通知
* Catalyst CenterとSolarwindsの両方の通知を使用した、相関されたエピソード
* 劣化したサービスのヘルスが正常に戻ったときに自動的に解決されるエピソード
