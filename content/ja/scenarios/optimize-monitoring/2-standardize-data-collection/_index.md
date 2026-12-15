---
title: データ収集の標準化
linkTitle: 2. データ収集の標準化
weight: 1
authors: ["Tim Hard"]
time: 2 minutes
draft: false
---

## 標準化が重要な理由

クラウドの導入が進むにつれて、多様な環境の中で新しいテクノロジーへの対応を求められることが多くなり、コンテンツをタイムリーに提供することが難しくなっています。たとえば、AWS上で5つのワークロードをコンテナ化しているチームが、EKSの可視化を必要としているとします。通常は、インテグレーションのセットアップ支援、メタデータの設定、ダッシュボードとアラートの作成が必要になります。このプロセスは時間がかかるうえに、管理のオーバーヘッドと技術的負債も増やします。

**Splunk Observability Cloud** は、モノリシックからマイクロサービスアーキテクチャまで、自社開発のアプリケーションからSoftware-as-a-Serviceまで、多様な技術要件や技術スタックを持つお客様に対応できるように設計されています。

SplunkはOpenTelemetryをネイティブにサポートしているため、Splunkにデータを取り込む方法としてはOTelが推奨されます。
SplunkのインテグレーションとOpenTelemetryコミュニティのインテグレーションを合わせると、多様なインフラストラクチャやアプリケーションから簡単にデータを収集できるインテグレーションが数多く用意されています。これにはVMWareのようなオンプレミスのシステムと、クラウドベンダー向けのガイド付きインテグレーションの両方が含まれており、こうしたハイブリッド環境を一元化できます。

![Splunk Observability Cloud Integrations](../images/integrations.png?width=50vw)

Splunk管理者のような立場の方であれば、OpenTelemetry Collectorを [Technical Add-on](https://splunkbase.splunk.com/app/7125) としてSplunk Universal Forwarderにデプロイすることもできます。これにより、Splunk Deployment Serverを使った迅速なロールアウトと設定の一元管理が可能になります。
Kubernetesを導入する先ほどのチームが、B2Bのお客様ごとにクラスターをデプロイすると仮定しましょう。ここでは、OpenTelemetry Collectorに簡単な変更を加えてcustomerIDを追加する方法を紹介します。そのうえでミラーダッシュボードを使い、どのSREチームでも担当するお客様の状況を簡単に確認できるようにします。
