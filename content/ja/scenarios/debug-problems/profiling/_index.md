---
title: プロファイリングワークショップ
linkTitle: プロファイリングワークショップ
weight: 3
type: chapter
time: 2 minutes
authors: ["Derek Mitchell"]
description: Database Query Performance と AlwaysOn Profiling を使用して、マイクロサービスの問題をデバッグするために必要な時間を短縮する方法を学びます。
---

**Service Maps** と **Traces** は、問題がどのサービスで発生しているかを特定するうえで非常に役立ちます。また、関連するログデータは、そのサービスで問題が発生している理由の詳細を把握するのに役立ちます。

しかし、エンジニアは自分のサービスで発生している問題をデバッグするために、さらに深く掘り下げる必要がある場合があります。

そこで役立つのが、Splunkの **AlwaysOn Profiling** や **Database Query Performance** といった機能です。

**AlwaysOn Profiling** はスタックトレースを継続的に収集するため、コードのどの行がCPUとメモリを最も消費しているかを特定できます。

また、**Database Query Performance** を使用すると、実行時間の長いクエリ、最適化されていないクエリ、負荷の高いクエリをすばやく特定し、それらが引き起こしている可能性のある問題を軽減できます。

このワークショップでは、以下について学びます

* 複数のパフォーマンス問題を抱えるアプリケーションをデバッグする方法
* **Database Query Performance** を使用して、アプリケーションのパフォーマンスに影響を与える低速なクエリを見つける方法
* **AlwaysOn Profiling** を有効にし、CPUとメモリを最も消費しているコードを見つける方法
* **Splunk Observability Cloud** での調査結果に基づいて修正を適用し、結果を検証する方法

このワークショップでは、Kubernetes上でホストされている `The Door Game` というJavaベースのアプリケーションを使用します。さっそく始めましょう！
