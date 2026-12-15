---
title: Synthetic Scripting
description: ユーザーフロー、ビジネストランザクション、API 全体のパフォーマンス問題をプロアクティブに検出・修正し、より優れたデジタルエクスペリエンスを提供します。
weight: 1
authors: ["Robert Castley"]
time: 45 minutes
aliases:
  - /ninja-workshops/4-synthetics-scripting/
---

問題がユーザーに影響を与える前に、Webアプリケーションのパフォーマンスをプロアクティブにモニタリングします。**Splunk Synthetic Monitoring** を使用すると、技術チームとビジネスチームは詳細なテストを作成し、開発サイクルのあらゆる段階でWebサイト、Webアプリケーション、リソースの速度と信頼性を継続的にモニタリングできます。

**Splunk Synthetic Monitoring** は、唯一の完全なオブザーバビリティスイートであるSplunk Observability Cloudの一部として、稼働時間とWebパフォーマンス最適化のための最も包括的で詳細な機能を提供します。

API、サービスエンドポイント、エンドユーザーエクスペリエンスのモニタリングを簡単にセットアップできます。**Splunk Synthetic Monitoring** を使用すると、基本的な稼働時間とパフォーマンスモニタリングを超えて、問題のプロアクティブな検出と修正、Webパフォーマンスの最適化、顧客への最高のユーザーエクスペリエンス提供に集中できます。

**Splunk Synthetic Monitoring** では以下のことが可能です。

- 重要なユーザーフロー、ビジネストランザクション、APIエンドポイント全体で問題を迅速に検出・解決
- インテリジェントなWeb最適化エンジンにより、Webパフォーマンスの問題が顧客に影響を与える前に防止
- すべてのページリソースとサードパーティ依存関係のパフォーマンスを改善

## このワークショップで構築するもの

このワークショップは、チームが本番環境で実際にSplunk Synthetic Monitoringを導入する流れに沿った、互いに補完し合う2つのパートで構成されています。

- **パート1 — Real Browser Test**: [**Chrome DevTools Recorder**](https://developer.chrome.com/docs/devtools/recorder/) を使用して、デモ用のOnline Boutiqueストアフロントでの実際のユーザージャーニー（商品の閲覧、カートへの追加、注文）を記録します。そのジャーニーをJSONとしてエクスポートしてSplunk Synthetic Monitoringにインポートし、世界の複数のロケーションから実行するようスケジュールして、得られたパフォーマンスデータの読み方を学びます。
- **パート2 — API Test**: Spotify Web APIに対するマルチステップのAPIチェックを構築します。OAuth 2のクライアントクレデンシャルで認証し、得られたBearerトークンを検索リクエストに引き継いで、レスポンスを検証します。これは、自社のバックエンドのSLOをエンドツーエンドでモニタリングする際にも使うのと同じパターンです。

45分が終わる頃には、両方のチェックタイプの作成、設定、結果の解釈に慣れ、どちらをいつ使うべきかが分かるようになっているはずです。

## 前提条件

- ローカルにGoogle Chromeがインストールされていること（Recorderのパートで使用）
- **Synthetics** タブが有効になっているSplunk Observability Cloudの組織にアクセスできること
- 約45分の時間。テストはワークショップ終了後もバックグラウンドで実行され続けるため、傾向の蓄積を見たい場合はそのまま残しておいてください

> Synthetic Monitoringには、ポートとHTTPの可用性を軽量にチェックする3つ目のチェックタイプ **Uptime Tests** もあります。このワークショップでは構築しませんが、UI上で目にすることがあります。続けて読むなら [Uptime testのドキュメント](https://docs.splunk.com/Observability/synthetics/uptime-test/uptime-test.html) がおすすめです。
