Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21781.1796912321096565368
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:18:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=DXMZld2o;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D609441F3;
	Thu, 10 Dec 2026 14:18:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912320;
	b=dneNa8pBwnkmpgr4PfWjdXI6z1V6PsWJTgUbAe9iYsmZc1ZKeuHIWI/8h1OTu+hlTgxV
	 RvB9Wo88TVg2IB06Su4q//l5LWC7NmC+csEymh3SP6xosweA/R3Xc5aM4SQWuaaJ39gNW
	 ld+MIOgfqLFkGDdP/li2GINdeaQ/sxEWC1YLXaHeFQpOJpZFafU4DGBCDUv4EjKRX8rN+
	 6jLi9b0u+FuDdQS2eBlDC3eemJMVqKe4me4n4acjr2i2XoD6RXjMqRzlKzM9eBV+fNnaH
	 +7Uwx7lv357wrycAzP9GLg4LzGnNAJn8gH39NHUb14XQ4Ii+rrzcE2x7dBvDI7p3y+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912320;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1p2r5/cvI0bTcFuCU2UG4bfjm2n/8/Z6uP/9wsiwaMo=;
	b=hNSai8OkufJq1NukI4BMyLXfePv6s0F3H9p3h2a7AJS9P7LWzalNMOxNZhvq3sS4AKD8
	 BiCLW1tm78Kcbt7x1wjVo6narIOaQiOMtLnlXK9+3haD+1j/6cXkTvfzWjyLBq1ZpibP1
	 AJFxYbQ2Kv5ZhllFsgQG9olNAmApSm/r9myD12mGuVHHXxR1CBy0UzBuITOqaG+1PqVtN
	 0GxBzqMkC89YsXtARZqq48csu8BPOK5nobcGbMsHVMdHsXHn4SY5p7Cd5Dvygca5c0OdE
	 k0nfUCVuaVr+KYgss18qafsNCsqFymhYlOsARGVAiAflmgS7dzWegFpVOxsXXwdFFcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1F501F0092B;
	Thu, 10 Dec 2026 14:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912320;
	bh=1p2r5/cvI0bTcFuCU2UG4bfjm2n/8/Z6uP/9wsiwaMo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DXMZld2omx/krSlzzgA8t4ow5bbP6JRhiYwzfASgGV7IWgjId66T2KMhkwenRrkVr
	 kpAew3WWRyzoqGH8SvWzejGGxZO1Veh4/AJfuMy0/7857tTxTSQIxBMypukLV8/AzD
	 nymKFXm827+KyoYL3vm8K0GLf05jJV8zzawOZ3+Du8NZSHJnr7p/hEL6ooNYoWWtV4
	 XO+6/RLq8dsowZ9+JvgR23KxZ+z2biH04NPOZtDevWf6UHWqOuVaI0OzV2WGkiiE7b
	 otzQODFbzgfCdCjAh03QoaaEYPXCkzugd9tfirsjoJ3sodSJqOcBuKECovGXaNMWsK
	 VWoTBCkDiX3yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63C71520BD;
	Thu, 10 Dec 2026 14:18:39 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Subject: [scarthgap][PATCH 0/7] busybox: fix 7 CVEs
Date: Thu, 10 Dec 2026 14:18:30 +0000
Message-Id: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALa0GmsC/yXMTQ5AMBBA4avIrDWhQcJVxKI/03YskA5CxN0Vy
 2/x3gWMkZChyy6IuBPTPCWUeQYmqMmjIJsMspBNKYtW6I1PPR/C7MhCVrZx1tbOaYSULBEdHd+
 uH37zpkc06/vo2ai4Bq+WAe77AQPr5Tt7AAAA
X-Change-ID: 20261209-busybox-cves-24d6fdd5ffbe
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912318; l=1318;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=bZ9pRaXpyNyd2Dv8i/5cn6lAfb4RBKpQZycslgNrMOw=;
 b=tSXG8RrCYEnsZ2yEbWB5iemVZxsGzD2wURZZfEuAKdNQKV/cqrR4oxQLaFDFalZ82LfLM0SIJ
 EaXZwBDJ32sCWcBN2/Y/YDf2O/AvYk6QQawQNrDsh5akJxOpPpE3PED
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:18:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252537

Backport CVE fixes for busybox to scarthgap:

  busybox: fix CVE-2026-88830
  busybox: fix CVE-2026-88832
  busybox: fix CVE-2026-88839
  busybox: fix CVE-2026-88831
  busybox: fix CVE-2026-108119
  busybox: fix CVE-2026-124742
  busybox: fix CVE-2026-88834

---
Daniel Turull (7):
      busybox: fix CVE-2026-88830
      busybox: fix CVE-2026-88832
      busybox: fix CVE-2026-88839
      busybox: fix CVE-2026-88831
      busybox: fix CVE-2026-108119
      busybox: fix CVE-2026-124742
      busybox: fix CVE-2026-88834

 .../busybox/busybox/CVE-2026-108119.patch          | 171 ++++++++++++++++++++
 .../busybox/busybox/CVE-2026-124742.patch          | 172 +++++++++++++++++++++
 .../busybox/busybox/CVE-2026-88830.patch           |  59 +++++++
 .../busybox/busybox/CVE-2026-88831.patch           | 138 +++++++++++++++++
 .../busybox/busybox/CVE-2026-88832.patch           |  52 +++++++
 .../busybox/busybox/CVE-2026-88834.patch           |  56 +++++++
 .../busybox/busybox/CVE-2026-88839.patch           |  34 ++++
 meta/recipes-core/busybox/busybox_1.36.1.bb        |   7 +
 8 files changed, 689 insertions(+)
---
base-commit: f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305
change-id: 20261209-busybox-cves-24d6fdd5ffbe

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


