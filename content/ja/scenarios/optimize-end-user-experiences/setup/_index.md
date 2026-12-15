---
title: ワークショップのセットアップとクリーンアップ
weight: 99
linkTitle: ワークショップの手順
hidden: true
---

Optimize End User Experiencesワークショップのセットアップ、ワークショップ中の「舞台裏」の手順、およびクリーンアップについて、以下の手順に従ってください。

## ワークショップの前

1. プロビジョニングについては、[**SWiPE**](../../workshop-setup/1-swipe.md) の使用手順を参照してください。
1. 参加者がダッシュボード、Detector、Syntheticテストに名前を付けるときに使用する、シンプルな**チーム名**を決めます。これは、後のクリーンアップで**あなた**の作業を助けるためのものです。たとえば、特定の犬種や花の名前などです。
   1. ワークショップを通じて、アセットの名前を付けるときにはチーム名と自分のイニシャルを含めるよう、参加者に繰り返し伝えてください。
1. まだ持っていない場合は、[**SynCreator アカウントを作成**](https://splunko11y.com/syncreator/auth/register)します。
   1. SynCreator画面の右上にある "Enable RUM" をクリックします。RealmとRUMトークンを入力し、フォームを保存します。
   1. SynCreator画面の左側にリンクされている **Syncreator browser site URL** にアクセスします。いくつか操作を行ってからブラウザセッションを閉じ、o11yの組織のRUMにデータが届き始めることを確認します。サイトの `<head>` のコードを確認し、RUMの計装が含まれていることを確かめます。
   1. SyncreatorではDefaultの条件を有効にした状態で開始します。
1. ダッシュボードグループをダウンロードし、ワークショップの組織にまだない場合はインポートします。参加者はセクション4でこのダッシュボードを複製して編集します。

{{% resources sort="asc" style="primary" title="ダッシュボードグループのJSONをダウンロード" /%}}

## ワークショップ中

1. **チーム名**と **SynCreator browser site URL** を参加者に伝えます。
1. 全員が [**RUM LCP の Detector**](../optimize_end_user_experiences/5-detectors/2-rum-detector.md) と [**Synthetic テストの Detector**](../optimize_end_user_experiences/5-detectors/1-test-detector.md) の両方を保存したら、**SynCreator の条件を Hero Image に変更します**。これはホームページで大きな画像が使用されている状況を再現し、LCPメトリクスを急上昇させます。[**RUM Detector の手順**](../optimize_end_user_experiences/5-detectors/2-rum-detector.md)の最後に、このための演習が組み込まれています。

## ワークショップの後

1. [**クリーンアップ**](../../workshop-setup/3-clean-up.md)の手順に従ってください。
1. ワークショップで作成された [**Detector**](https://swipe.splunk.show/Delete_Detectors) と [**Synthetic テスト**](https://swipe.splunk.show/Delete_Synthetic_Tests) も、SWiPEを使用して削除してください。手順どおりであれば、参加者はアセットの名前に「チーム名」と自分のイニシャルを含めているはずです。
