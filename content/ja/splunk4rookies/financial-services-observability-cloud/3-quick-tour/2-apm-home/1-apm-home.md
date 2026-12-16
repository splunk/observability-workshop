---
title: Application Performance Monitoring ホームページ
linkTitle: 2.1 APM ホームページ
weight: 2
---

メインメニューの **APM** をクリックします。APMホームページは3つのセクションで構成されています。

![APM page](../images/apm-main.webp)

1. **オンボーディングペイン:** Splunk APMを使い始めるためのトレーニング動画とドキュメントへのリンクです。
2. **APM Overview ペイン:** 上位のサービス（Top Services）と上位のビジネスワークフロー（Top Business Workflows）のリアルタイムメトリクスです。
3. **Functions ペイン:** サービス、タグ、トレース、データベースクエリのパフォーマンス、コードプロファイリングを詳しく分析するためのリンクです。

**APM Overview** ペインでは、アプリケーションの健全性を大まかに把握できます。アプリケーション内のサービス、レイテンシー、エラーの概要が含まれています。また、エラー率の高い上位のサービスと、エラー率の高い上位のビジネスワークフローの一覧も含まれています（ビジネスワークフローとは、特定のアクティビティやトランザクションに関連するトレースの集まりを開始から終了までたどったもので、エンドツーエンドのKPIの監視や、根本原因とボトルネックの特定に役立ちます）。

{{% notice title="環境について" style="info" %}}

複数のアプリケーションを簡単に区別できるように、Splunkは **environment**（環境）を使用します。ワークショップのenvironmentの命名規則は **[NAME OF WORKSHOP]-workshop** です。選択すべきenvironmentはインストラクターが案内します。

{{% /notice %}}

{{% exercise %}}

* 作業対象の時間ウィンドウが過去15分（**-15m**）に設定されていることを確認します。
* ドロップダウンボックスからワークショップのenvironment名を選択してenvironmentを切り替え、それだけが選択されていることを確認します。
{{< quiz question="Top Services by Error Rateチャートから何がわかりますか？" >}}
{{< quiz-option correct=true >}}wire-transfer-serviceのエラー率が高い。{{< /quiz-option >}}
{{< quiz-option >}}すべてのサービスのエラー率が同じ。{{< /quiz-option >}}
{{< quiz-option >}}wire-transfer-serviceにはエラーがない。{{< /quiz-option >}}
{{< quiz-feedback >}}
***wire-transfer-service* のエラー率が高い**
{{< /quiz-feedback >}}
{{< /quiz >}}
<!--
* Click on the Explore Tile in the Function Pane. This will bring us to the automatically generated map of our services. This map shows how the services interact together based on the trace data being sent to Splunk Observability Cloud.
-->
{{% /exercise %}}

Overviewページを下にスクロールすると、一部のサービスの横に **Inferred Service** と表示されていることがわかります。

リモートサービスを呼び出すスパンに必要な情報が含まれていれば、Splunk APMはそのリモートサービス、つまり推測されたサービス（inferred service）の存在を推測できます。推測されたサービスの例としては、データベース、HTTPエンドポイント、メッセージキューなどがあります。推測されたサービスは計装されていませんが、サービスマップとサービス一覧に表示されます。

次に、**Splunk Log Observer (LO)** を確認しましょう。
