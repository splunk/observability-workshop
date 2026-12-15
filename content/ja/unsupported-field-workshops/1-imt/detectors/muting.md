---
title: ミューティングルールを利用する
linkTitle: 4.1 ミューティングルールの作成
weight: 2
---

* ミューティングルールの設定方法を学ぶ
* 通知を再開する方法を学ぶ

---

## 1. ミューティングルールの設定

特定の通知をミュートしたい場合があります。たとえば、サーバーやサーバー群のメンテナンスのためにダウンタイムを設定したい場合や、新しいコードや設定をテストしている場合などです。このような場合には、Splunk Observability Cloudのミューティングルールを使用できます。それでは作成してみましょう！

サイドバーの **Alerts & Detectors** をクリックし、**Detectors** をクリックして、アクティブなディテクターの一覧を表示します。

![detectors list](../../images/detectors.png)

**ディテクターの作成** でディテクターを作成した場合は、そのディテクターの右端にある3つのドット **`...`** をクリックします。作成していない場合は、別のディテクターで同じ操作をします。

ドロップダウンから **Create Muting Rule...** をクリックします。

![Create Muting Rule](../../images/create-muting-rule.png)

**Muting Rule** ウィンドウで **Mute Indefinitely** にチェックを入れ、理由を入力します。

{{% notice title="Important" style="info" %}}
この操作をすると、ここに戻ってこのボックスのチェックを外すか、このディテクターの通知を再開するまで、通知が無期限にミュートされます。
{{% /notice %}}

![Mute Indefinitely](../../images/mute-indefinitely.png)

**Next** をクリックし、新しいモーダルウィンドウでミューティングルールの設定を確認します。

![Confirm Rule](../../images/confirm-rule.png)

{{% button style="blue" %}}Mute Indefinitely{{% /button %}} をクリックして確定します。

![List muted rule](../../images/alert-muted.png)

通知を再開するまで、ディテクターからのメール通知は届かなくなります。では、通知を再開する方法を見てみましょう！

---

## 2. 通知の再開

通知を再開するには、**Muting Rules** をクリックします。**Detector** の見出しの下に、通知をミュートしたディテクターの名前が表示されます。

右端にある3つのドット **`...`** をクリックし、**Resume Notifications** をクリックします。

![Resume](../../images/muting-list.png)

{{% button style="blue" %}}Resume{{% /button %}} をクリックして確定し、このディテクターの通知を再開します。

![Resume](../../images/resume.png)

**おめでとうございます！** アラート通知が再開されました！
