---
title: EC2インスタンスへの接続
linkTitle: 1. EC2インスタンスへの接続
weight: 1
time: 5 minutes
---

## Cisco.comアカウントの作成

このワークショップを完了するにはCisco.comアカウントが必要です。まだアカウントをお持ちでない場合は、<https://id.cisco.com/> にアクセスしてフォームに入力し、アカウントを作成してください。

![Cisco Registration](../../images/ciscoregistration.webp)

cisco.comからのメールが届いていることを確認してください。メールが見つからない場合は、迷惑メールフォルダを確認してください。

メール内のリンクをクリックして、メールアドレスを確認します。

## Splunk Showイベントへのアクセス

ワークショップインストラクターから提供されたリンクをクリックして **Splunk Show** イベントにアクセスします。Cisco.comアカウントでサインインする必要があります。

![Enroll in Splunk Show Event](../../images/enrollsplunkshowevent.webp)

## EC2インスタンスに接続する

各参加者用にAWS/EC2にUbuntu Linuxインスタンスを用意しています。EC2インスタンスに接続するには、以下の手順に従います。

* Splunk Showのインスタンス情報から `Web SSH` のURLをコピーします。
* ブラウザにURLを貼り付けます。
* プロンプトが表示されたら、ユーザー名に `splunk` を入力します。
* パスワードには、Splunk Showの `SSH Password` の値をコピーして入力します。
