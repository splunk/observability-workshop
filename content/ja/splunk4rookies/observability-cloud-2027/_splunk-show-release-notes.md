---
title: Splunk Show リリースノート
build:
  list: never
  render: never
---

## Splunk Show リリースノート — Observability Cloud (2027)

インストラクター / Splunk Show専用です。このファイルは公開されない（`build.list` / `build.render` がnever）ため、ワークショップのヒーローページの下のページにはなりません。

以下のブロックをSlackにコピーしてください。

---

## Splunk Show ローンチ

モジュール形式の新しいrookiesワークショップです。ラボアプリはOnline BoutiqueではなくAstronomy Shop（OTel Demo）です。英語のみです。新しいShowセッションには、非推奨の1h/2hワークショップを使用しないでください。

*公開中のモジュール（Hugo で参加者に表示されるもの）*
• Observability Cloud入門 — 60分（ショップ、ログイン、RUM、APM、ログ、Synthetics）
• Beat social media to the issue（DEM: RUM & Synthetics）— 60分
• Application Security — 45分
• Digital Experience Analytics — 45〜60分

*未完成 — スケジュールしないでください*
AI、APMの詳細、Logs（"The silent revenue leak"）、Pathways（まだ非表示）。IMとDB-monは**ドラフト**です（`hugo server -D` でのみ表示）。IMにはFlagdによるK8sシナリオが4つあり、`k8s-scenario-controller` を含むAstronomy Shop **2.0.9+** とスクリーンショットの撮り直しがまだ必要です。

*Show オペレーター向け*
• Showインスタンスは約30分前に起動する（起動後にEC2のビルドがあるため）
• Featureフラグ: 現在の推奨は *入門* 向け — `/Feature` でpaymentFailure @ 50% 以外のデモをすべて無効化する
• 他のモジュールでは別のFeature設定が必要な場合がある — 各ワークショップの冒頭にあるPresenterノートを確認する
• IM（2.0.9+ でスケジュールする場合）: `S-*` フラグを**順番に**、シナリオごとに1つずつ有効化する。S-TEST-shelltesterはオフのままにする。クラスターのフィルターは `[NAME OF WORKSHOP]-k3d-cluster`

*Presenter モード（これらのノートを表示するのに必要）*
アンロック後、切り替える方法は3つあります。

1. URLの末尾に `?presenter=1` を一度付ける — このブラウザでPresenterコントロールがアンロックされ、Presenterモードがオンになる
2. ピルをクリックする — アンロック後、ノートのあるページで右下に浮かんでいる「Presenter」ボタンを使う
3. Pを素早く2回押す — アンロック後、マウスを使わずに同じ操作ができる

アンロックとモードは、そのブラウザプロファイルのlocalStorageに保存され、ページを移動しても維持されます。
