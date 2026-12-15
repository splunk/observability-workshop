---
title: ワークショップ環境への接続方法
linkTitle: 1. AWS/EC2 インスタンスへのアクセス
weight: 1
time: 5 minutes
---

1. 自分に割り当てられたAWS/EC2インスタンスのIPアドレスを確認する方法を説明します。
2. SSH、Putty[^1]、またはWebブラウザを使用してインスタンスに接続します。
3. AWS/EC2クラウドインスタンスへの接続を確認します。
4. Puttyを使用する（オプション）
5. Multipassを使用する（オプション）

---

## 1. AWS/EC2 の IP アドレス

ワークショップの準備として、SplunkはAWS/EC2上にUbuntu Linuxインスタンスを用意しています。

ワークショップで使用するインスタンスにアクセスするには、ワークショップの講師が提供するGoogle SheetのURLにアクセスしてください。

このワークショップの登録時に入力した氏名を探して、自分のAWS/EC2インスタンスを見つけます。

![attendee spreadsheet](../images/spreadsheet-info.png)

ワークショップインスタンスに接続するための、割り当てられたIPアドレス、SSHコマンド（Mac OS、Linux、最新のWindows用）、パスワードを確認します。

sshやPuttyで接続できない場合に使用できるブラウザアクセスURLも記載されています。[Web ブラウザ経由での EC2 へのアクセス](#5-web-browser-all) を参照してください。

{{% notice title="Important" style="info" %}}
可能であれば、SSHまたはPuttyを使用してEC2インスタンスにアクセスしてください。
ワークショップ中に必要になるので、IPアドレスをメモしておいてください。
{{% /notice %}}

## 2. SSH (Mac OS/Linux)

ほとんどの参加者は、MacやLinuxの端末、またはWindows 10以降からSSHを使用してワークショップに接続できます。

SSHを使用するには、お使いのシステムでターミナルを開き、`ssh splunk@x.x.x.x` と入力します（x.x.x.xはステップ1で確認したIPアドレスに置き換えてください）。

![ssh login](../images/ssh-1.png)

**`Are you sure you want to continue connecting (yes/no/[fingerprint])?`** と表示されたら、**`yes`** と入力してください。

![ssh password](../images/ssh-2.png)

ステップ1のGoogle Sheetに記載されているパスワードを入力します。

ログインに成功すると、SplunkのロゴとLinuxのプロンプトが表示されます。

![ssh connected](../images/ssh-3.png)

## 3. SSH (Windows 10 以降)

上記の手順はWindows 10でも同じで、コマンドはWindowsのコマンドプロンプトとPowerShellのどちらでも実行できます。
ただし、WindowsではSSHクライアントが「オプション機能」として扱われているため、有効化が必要な場合があります。

SSHが有効になっているかどうかは、`ssh` を実行するだけで確認できます。

sshコマンドの使い方を説明するヘルプテキストが表示されれば（下のスクリーンショットのように）、準備は完了です。

![Windows SSH enabled](../images/windows-ssh-enabled-feedback.png)

コマンドの実行結果が下のスクリーンショットのようになる場合は、「OpenSSHクライアント」機能を手動で有効にする必要があります。

![Windows SSH disabled](../images/windows-ssh-disabled-feedback.png)

そのためには、「設定」メニューを開き、「アプリ」をクリックします。「アプリと機能」セクションで「オプション機能」をクリックします。

![Windows Apps Settings](../images/windows-gui-optionalfeatures.png)

インストール済みの機能の一覧が表示されます。上部にある、プラスアイコンの付いた「機能の追加」ボタンをクリックします。
検索欄に「OpenSSH」と入力して「OpenSSHクライアント」（または「OpenSSHクライアント (Beta)」）という機能を探し、クリックしてから「インストール」ボタンをクリックします。

![Windows Enable OpenSSH Client](../images/windows-enable-openssh-client.png)

これで準備は完了です！OpenSSH機能を有効にしても提供されたインスタンスにアクセスできない場合は、遠慮なくチャットまたは直接、講師に連絡してください。

ここまで完了したら、[ワークショップを開始](../gdi/index.html)する準備が整いました。

---

## 4. Putty (Windows 10 より前のバージョンの場合)

SSHがプリインストールされていない場合やWindowsシステムを使用している場合は、Puttyをインストールするのが最善の選択肢です。Puttyは[こちら](https://www.putty.org/)から入手できます。

{{% notice title="Important" style="info" %}}
Puttyをインストール**できない**場合は、[Web ブラウザ（すべての環境）](#5-web-browser-all) に進んでください。
{{% /notice %}}
  
Puttyを開き、**Host Name (or IP address)** フィールドにGoogle Sheetに記載されているIPアドレスを入力します。

必要に応じて、名前を入力して **Save** を押すと設定を保存できます。

![putty-2](../images//putty-settings.png)

インスタンスにログインするには、上の画像にある **Open** ボタンをクリックします。

AWS/EC2のワークショップインスタンスに初めて接続する場合は、セキュリティダイアログが表示されるので、**Yes** をクリックしてください。

![putty-3](../images//putty-security.png)

接続したら、**splunk** としてログインします。パスワードはGoogle Sheetに記載されているものです。

接続に成功すると、以下のような画面が表示されます。

![putty-4](../images//putty-loggedin.png)

ここまで完了したら、[ワークショップを開始](../gdi/index.html)する準備が整いました。

---

## 5. Web ブラウザ（すべての環境） {#5-web-browser-all}

SSH（ポート22）の使用がブロックされている場合やPuttyをインストールできない場合は、Webブラウザを使用してワークショップインスタンスに接続できることがあります。

{{% notice title="Note" style="info" %}}
これは、6501番ポートへのアクセスが会社のファイアウォールで制限されていないことを前提としています。
{{% /notice %}}

Webブラウザを開き、**[http://x.x.x.x:6501](http://x.x.x.x:6501)** と入力します（X.X.X.XはGoogle Sheetに記載されたIPアドレスです）。

![http-6501](../images//shellinabox-url.png)

接続したら、**splunk** としてログインします。パスワードはGoogle Sheetに記載されているものです。

![http-connect](../images//shellinabox-connect.png)

接続に成功すると、以下のような画面が表示されます。

![web login](../images//shellinabox-login.png)

通常のSSHを使用する場合とは異なり、ブラウザセッションでは *コピー＆ペースト* にいくつか追加の手順が必要です。これはクロスブラウザの制限によるものです。

ワークショップで手順をターミナルにコピーするよう指示されたら、以下のようにしてください。

*通常どおり手順をコピーし、Web ターミナルに貼り付ける段階になったら、以下のように **Paste from browser** を選択します。*

![web paste 1](../images//shellinabox-paste-browser.png)

Webターミナルに貼り付けるテキストを入力するダイアログボックスが表示されます。

![web paste 3](../images//shellinabox-example-1.png)

図のようにテキストボックスにテキストを貼り付け、**OK** を押すとコピー＆ペーストが完了します。

{{% notice title="Note" style="info" %}}
通常のSSH接続とは異なり、Webブラウザには60秒のタイムアウトがあります。タイムアウトすると接続が切断され、Webターミナルの中央に **Connect** ボタンが表示されます。

**Connect** ボタンをクリックするだけで再接続され、作業を続けられます。
{{% /notice %}}

![web reconnect](../images//shellinabox-reconnect.png)

ここまで完了したら、[ワークショップを開始](../gdi/index.html)する準備が整いました。

---

## 6. Multipass（すべての環境）

AWSにアクセスできないものの、ローカルにソフトウェアをインストールしたい場合は、[Multipass の使用](https://github.com/splunk/observability-workshop/blob/main/multipass/README.md)の手順に従ってください。

[^1]: [Putty のダウンロード](https://www.chiark.greenend.org.uk/~sgtatham/putty/)
