---
title: 5. シナリオ 4 — APM から Kubernetes へ
weight: 5
draft: true
---

{{< presenter >}}
`/Feature` で **S-imagePullBackoff** を **off** にしてから、**S-Resource-management** を **on** にします。最初のメモリのノコギリ波が見えるまで待ちます（通常は**2分**ほど）。ダミーの **`email-oom`** は16Miから **100Mi** の制限に向かってリークし（30秒ごとに +20Mi）、80Mi付近でプローブに失敗し、その後OOMKillされて再起動します。

APMの `service.name` は **`email`** です。Pod名は **`email-oom`** で始まります。ライブの `email` にはパッチを当て**ません**。参加者にクラスターのYAMLを編集させないでください。ストーリー上の修正は「コンテナのメモリ制限を引き上げる」です。
{{< /presenter >}}

ログインした時点では、emailは問題なさそうに見えます。KubernetesがすでにPodを再起動しているからです。疑わしいのは直近のリクエストではなく、インフラストラクチャです。APMから始めて、該当するPodにたどり着きましょう。

{{% exercise title="APMからクラッシュしているPodに移動する" %}}

* メインメニューから **APM** を選択し、**Overview** を選択します。
* **`email`** サービスを選択します。**Environment** を、入門モジュールでインストラクターから伝えられたワークショップ名に設定し、時間範囲を **Last 15 minutes**（より広い範囲が必要な場合は **Last 1 hour**）に設定します。
* **Instances** を開きます。Pod名が **`email-oom`** で始まるインスタンスに注目します。これが再起動を繰り返しているインスタンスです。
* Podをクリックして、Kubernetesの **new experience** で開きます（ノード、Namespace、クラスターも一緒に表示されます）。

このダミーは `service.name=email` としてトレースを送信するため、APMからPodにリンクできます。チェックアウトで使われるライブのemailのDeploymentでは**ありません**。

![APM email Instances highlighting the email-oom pod](images/apm-email-instances.webp)

{{% /exercise %}}

{{% exercise title="ノコギリ波とOOMのサイクルを確認する" %}}

* Podで **memory** チャートを開きます。**Last 15 minutes** のままにします（または **1 hour** に広げます）。**ノコギリ波**が見えるはずです: メモリが **100Mi** のコンテナ制限に向かって増加し、Podが終了し、kubeletがPodを再作成し、再び増加するという繰り返しです。
* **Events** タブを開きます。liveness/readinessプローブの失敗（**Unhealthy**）と、その後の **OOMKilled** / コンテナの再作成が表示されるはずです。

ワークショップの時間内にパターンが収まるよう、リークは意図的に速くしています。本番環境では同じ形になるまでに数時間かかることもよくありますが、調査の方法は同じです: 再起動のサイクルが見えるまで時間範囲を広げます。

<!-- TODO screenshot: email-oom memory sawtooth and Events showing Unhealthy then OOMKilled -->

{{< quiz question="email-oomの再起動サイクルの根本原因は何ですか？" >}}
{{< quiz-option correct=true >}}コンテナのメモリ制限（100Mi）がワーキングセットに対して低すぎるため、kubeletがコンテナをOOMKillしている。{{< /quiz-option >}}
{{< quiz-option >}}イメージタグのつづりが間違っているため、Podが起動しない。{{< /quiz-option >}}
{{< quiz-option >}}requiredのanti-affinityによって、Podのスケジューリングが妨げられている。{{< /quiz-option >}}
{{< quiz-feedback >}}
**コンテナのメモリ制限（100Mi）がワーキングセットに対して低すぎるため、kubelet がコンテナを OOMKill している。**
メモリが制限まで増加し、プローブが失敗し、コンテナがOOMKillされて再作成されます。これがノコギリ波です。このストーリーでの修正は、コンテナのメモリ制限を引き上げることです。クラスター内のライブのショップのYAMLは変更しないでください。
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

{{% notice title="情報" style="info" %}}
**APM と Kubernetes の相関。** OpenTelemetryがAPMのサービスインスタンスとPodを結び付けるため、自分でマッピングを追加する必要はありません。そのうえで、Kubernetesのnew experienceがノード、Namespace、クラスター、メモリ、イベントを1つのページにまとめて表示します。

**過去のパターンの検出**が重要です: 再起動の直後は、デフォルトの短い時間範囲では健全に見えることがあります。ノコギリ波がはっきりわかるまで時間範囲を広げてから、イベントでOOMKillを確認します。
{{% /notice %}}
