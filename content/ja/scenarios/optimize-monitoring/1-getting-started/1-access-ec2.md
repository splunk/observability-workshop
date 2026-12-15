---
title: ワークショップ環境への接続方法
linkTitle: 1.1 AWS/EC2 インスタンスへのアクセス
weight: 2
authors: ["Tim Hard"]
time: 5 minutes
draft: false
---

1. 割り当てられたAWS/EC2インスタンスのIPアドレスを確認する方法
2. SSH、Putty[^1]、またはWebブラウザでインスタンスに接続する
3. AWS/EC2クラウドインスタンスへの接続を確認する
4. Puttyを使用する（オプション）
5. Multipassを使用する（オプション）

---

## 1. AWS/EC2 の IP アドレス

ワークショップに備えて、SplunkはAWS/EC2にUbuntu Linuxインスタンスを用意しています。

ワークショップで使用するインスタンスにアクセスするには、ワークショップリーダーから提供されたURLにアクセスしてGoogle Sheetを開いてください。

このワークショップの登録時に入力した氏名を探して、自分のAWS/EC2インスタンスを見つけます。

![attendee spreadsheet](../../images/spreadsheet-info.png)

割り当てられたIPアドレス、SSHコマンド（Mac OS、Linux、最新のWindows向け）、パスワードを確認します。これらを使ってワークショップのインスタンスに接続します。

SSHやPuttyで接続できない場合に使用できるBrowser Access URLも記載されています。[Web ブラウザによる EC2 へのアクセス](#5-web-browser-all) を参照してください。

{{% notice title="重要" style="info" %}}
可能であればSSHまたはPuttyを使用してEC2インスタンスにアクセスしてください。
また、IPアドレスはワークショップ中に必要になるので控えておいてください。
{{% /notice %}}

## 2. SSH（Mac OS/Linux）

ほとんどの参加者は、MacやLinuxのデバイス、またはWindows 10以降からSSHを使用してワークショップに接続できます。

SSHを使用するには、お使いのシステムでターミナルを開き、`ssh splunk@x.x.x.x` と入力します（x.x.x.xは手順1で確認したIPアドレスに置き換えます）。

![ssh login](../../images/ssh-1.png)

**`Are you sure you want to continue connecting (yes/no/[fingerprint])?`** と表示されたら、**`yes`** と入力します。

![ssh password](../../images/ssh-2.png)

手順1のGoogle Sheetに記載されているパスワードを入力します。

ログインに成功すると、SplunkのロゴとLinuxのプロンプトが表示されます。

![ssh connected](../../images/ssh-3.png)

## 3. SSH（Windows 10 以降）

Windows 10でも上記の手順は同じで、コマンドはWindowsのコマンドプロンプトとPowerShellのどちらでも実行できます。
ただし、WindowsではSSHクライアントは「オプション機能」として扱われており、有効化が必要な場合があります。

SSHが有効になっているかどうかは、`ssh` を実行するだけで確認できます。

SSHコマンドの使い方を説明するヘルプテキストが表示されれば（以下のスクリーンショットのように）、準備は完了です。

![Windows SSH enabled](../../images/windows-ssh-enabled-feedback.png)

コマンドの実行結果が以下のスクリーンショットのようになった場合は、「OpenSSH Client」機能を手動で有効化する必要があります。

![Windows SSH disabled](../../images/windows-ssh-disabled-feedback.png)

有効化するには、「Settings」メニューを開き、「Apps」をクリックします。「Apps & features」セクションで「Optional features」をクリックします。

![Windows Apps Settings](../../images/windows-gui-optionalfeatures.png)

インストール済みの機能の一覧が表示されます。上部にプラスアイコンの付いた「Add a feature」ボタンがあるので、クリックします。
検索欄に「OpenSSH」と入力し、「OpenSSH Client」または「OpenSSH Client (Beta)」という機能を見つけてクリックし、「Install」ボタンをクリックします。

![Windows Enable OpenSSH Client](../../images/windows-enable-openssh-client.png)

これで準備は完了です。OpenSSH機能を有効化しても提供されたインスタンスにアクセスできない場合は、遠慮なくチャットまたは直接、
講師に問い合わせてください。

ここまでで、[ワークショップを開始](../gdi/index.html) する準備ができました。

---

## 4. Putty（Windows 10 より前のバージョンの Windows 向け）

SSHがプリインストールされていない場合やWindowsシステムを使用している場合は、Puttyをインストールするのが最善の方法です。Puttyは [こちら](https://www.putty.org/) から入手できます。

{{% notice title="重要" style="info" %}}
Puttyを **インストールできない** 場合は、[Web ブラウザ（すべて）](#5-web-browser-all) に進んでください。
{{% /notice %}}

Puttyを開き、**Host Name (or IP address)** フィールドにGoogle Sheetに記載されているIPアドレスを入力します。

任意で、名前を入力して **Save** を押すと設定を保存できます。

![putty-2](../../images/putty-settings.png)

インスタンスにログインするには、上図のように **Open** ボタンをクリックします。

AWS/EC2のワークショップインスタンスに初めて接続する場合は、セキュリティダイアログが表示されるので、**Yes** をクリックします。

![putty-3](../../images/putty-security.png)

接続したら、**splunk** としてログインします。パスワードはGoogle Sheetに記載されているものです。

接続に成功すると、以下のような画面が表示されます。

![putty-4](../../images/putty-loggedin.png)

ここまでで、[ワークショップを開始](../gdi/index.html) する準備ができました。

---

## 5. Web ブラウザ（すべて） {#5-web-browser-all}

SSH（ポート22）の使用がブロックされている場合やPuttyをインストールできない場合は、Webブラウザを使用してワークショップインスタンスに接続できる可能性があります。

{{% notice title="注意" style="info" %}}
この方法は、ポート6501へのアクセスが会社のファイアウォールで制限されていないことを前提としています。
{{% /notice %}}

Webブラウザを開き、**[http://x.x.x.x:6501](http://x.x.x.x:6501)** と入力します（X.X.X.XはGoogle Sheetに記載されているIPアドレスです）。

![http-6501](../../images//shellinabox-url.png)

接続したら、**splunk** としてログインします。パスワードはGoogle Sheetに記載されているものです。

![http-connect](../../images//shellinabox-connect.png)

接続に成功すると、以下のような画面が表示されます。

![web login](../../images//shellinabox-login.png)

通常のSSHを使用する場合とは異なり、ブラウザセッションでは *コピー＆ペースト* にいくつか追加の手順が必要です。これはブラウザ間の制限によるものです。

ワークショップでターミナルに手順をコピーするよう指示された場合は、次のようにしてください。

*手順は通常どおりコピーし、Web ターミナルに貼り付ける際は、以下のように **Paste from the browser** を選択します。*

![web paste 1](../../images//shellinabox-paste-browser.png)

Webターミナルに貼り付けるテキストを入力するダイアログボックスが開きます。

![web paste 3](../../images//shellinabox-example-1.png)

図のようにテキストボックスにテキストを貼り付け、**OK** を押すとコピー＆ペーストが完了します。

{{% notice title="注意" style="info" %}}
通常のSSH接続とは異なり、Webブラウザには60秒のタイムアウトがあります。タイムアウトすると接続が切断され、Webターミナルの中央に **Connect** ボタンが表示されます。

**Connect** ボタンをクリックするだけで再接続され、作業を続行できます。
{{% /notice %}}

![web reconnect](../../images//shellinabox-reconnect.png)

ここまでで、[ワークショップを開始](../gdi/index.html) する準備ができました。

---

## 6. Multipass（すべて）

AWSにアクセスできないものの、ソフトウェアをローカルにインストールしたい場合は、[Multipass の使用](https://github.com/splunk/observability-workshop/blob/main/multipass/README.md) の手順に従ってください。

[^1]: [Putty をダウンロード](https://www.chiark.greenend.org.uk/~sgtatham/putty/)
