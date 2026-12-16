---
title: まとめ
linkTitle: 7. まとめ
weight: 7
time: 1 minute
---

## 達成したこと

1. **RUM を使って対象を選びました** — Core Web Vitals、ページごとの比較、フロントエンドの健全性から、24時間監視する価値のあるジャーニーを1つ選びました
2. そのジャーニーをカバーする、名前付きのステップと2つのSyntheticトランザクションを含む **Synthetics ブラウザテストを作成しました**
3. **テストを検証してオンデマンドで実行し**、アップタイム、可用性、トランザクションレベルの結果を読みました
4. アップタイムのメトリクスに対して**ディテクターを有効化し**、チェックアウトの失敗で発火するのを確認しました
5. **アップタイムテストを追加し**、SSL証明書のテストを含むその他のテストタイプを知りました
6. ラボでの測定と実際の顧客体験を組み合わせた**統合ダッシュボードを確認しました**

## 身につけておきたい習慣

チェックアウトのテストは、ボタンがクリック可能だったことではなく、注文が確定したことをアサートしています。この1つの設計上の選択こそが、監視の仕組みを飾りから役に立つものへと変えます。このページのそれ以外のことは、すべて操作の手順にすぎません。

## シグナルをビジネスの成果に結び付ける

| シグナル | ビジネスでの呼び方 |
| --- | --- |
| 売上につながるジャーニーの Synthetic のアップタイム | ダウンタイム1分あたりの失注数 |
| Synthetic トランザクションの所要時間 | コンバージョン率とカート放棄 |
| Core Web Vitals | 検索ランキング、直帰率、顧客満足度 |
| 障害からアラートまでの時間 | 平均検出時間（MTTD）、そして自分たちと顧客のどちらが先に気づくか |

{{< checkpoint "おめでとうございます。**SNS より先に問題に気づく** を完了しました。RUMで重要なジャーニーを見つけ、自分でSyntheticsテストを作成してアラートを設定し、両方のシグナルを1つのビューにまとめられるようになりました。" >}}

## 次のステップ

- **トランザクションレベルのディテクターを追加する。** `transaction` ディメンションでスコープして、`Checkout` トランザクションに独自の所要時間のSLAを適用し、*壊れている*ときだけでなく*遅い*ときにもアラートを出せるようにします。
- **比較テストを試す。** テストを複製して変数を1つだけ変更し（重いリソースを除外する、別のデバイスを設定する、ヘッダーを追加するなど）、両方のバージョンをチャートで並べて表示します。こうすることで、パフォーマンスの変更について、意見ではなく根拠を積み上げられます。[Using comparative testing to drive app performance](https://lantern.splunk.com/Observability_Use_Cases/Understand_Journeys/Using_comparative_testing_to_drive_app_performance) を参照してください。
- **手作業で作らずに記録する。** 長いジャーニーの場合は、[Google Chrome DevTools Recorder](https://developer.chrome.com/docs/devtools/recorder/) でフローを記録して [JSON をインポート](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/add-synthetic-transactions-to-your-browser-test#import-a-json-file-generated-from-google-chrome-recorder-0)し、ステップの名前を変更してトランザクションにグループ化します。
- **証明書をカバーする。** すべての公開ホスト名に対して、30日前に期限切れを検知するディテクター付きのSSLテストを設定するのが、最も安価な障害防止策です。
- **自分たちのものをテストする。** [Splunk Observability Cloud の Free Edition](https://www.splunk.com/en_us/download/observability-cloud-free-edition.html) に登録し、チームが所有するURLにアップタイムテストを向けて、そのまま実行し続けましょう。

## ドキュメント

- [Introduction to Splunk Synthetic Monitoring](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring)
- [Set up a browser test](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/set-up-a-browser-test)
- [Detectors and alerts](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/advanced-test-configurations/detectors-and-alerts)
- [Splunk RUM metrics reference](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/real-user-monitoring/splunk-rum-metrics-reference)
- Splunk Lanternの [Running Synthetic browser tests](https://lantern.splunk.com/Observability_Use_Cases/Understand_Journeys/Running_Synthetic_browser_tests)

{{< pager prev="/splunk4rookies/observability-cloud-2027/modules/" prevLabel="レッスン一覧に戻る" >}}
