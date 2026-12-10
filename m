Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21730.1796912152901064004
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:15:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=G6D8NqyW;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 98EA840B8E;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912152;
	b=vfHYALGKrn4PK+bDtqMGa0SgOWHvB5F3axCvnpc6bDIL8AVQ6oSPajWqLmNv77ntdxDA
	 7Op1j45N5mEBPaNVTLmyO2BpKPekzSOGtc8919/8JBT0neLBc7sQHC7OS3OyufYDrNR2B
	 iSU6qwudweneesXhpVFjkwNZWudhq1mDLngCxKVqVwL7KgmD1WI8QcLK4kEly++ux4Usr
	 zwNYzhTFlfAcllrW3K1SbpzrEqlOpoDaHlJj8Il3ZIhlYuhE3MXopqO/nEJdBGBFUxPZk
	 Qwga1p3q4fY9QranfD+fo7mdzXFakj+O0zG6P4fBdtJSBnB5Yh5JyeJdVyCmy/oRKzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912152;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gtoM3O2xWfDKxwom67JUtGnRKgnCXZNq6w5KQTQprlo=;
	b=QmaFlizXGgI6n0fFMkTbESUD+1S97BGrpGaRKdZurT7DACo6CioypA2rOKN9V/LBl8Ib
	 sTz/I+zGrSl0fYFFTLVA2Bc9qtpGQy+XJNJax24htcjllBjDeE0BvxaST+b2gogeZDmW9
	 sJ1laQIgEJiraZPJ7aUExKSZov7RX7qjhO9r0wPa3Xoj4SKHRH+iIlPj9wfXZk9PR7cBL
	 YC6VT8d2QQ/+9nbT2ZE06kQP9ZUbJU2yomfEm3cnIZRdrmPjAGlqsmbcUN3scSmN4nQ9o
	 AyTsZhJnaPUrorLgxPpUBmnMEsRhZktWZLXLqki7f74JhsJSZHjIqpGE1h3mBFnFJRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF2FE1F00A04;
	Thu, 10 Dec 2026 14:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912152;
	bh=gtoM3O2xWfDKxwom67JUtGnRKgnCXZNq6w5KQTQprlo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G6D8NqyW38Jwu41UEmebiglI8tlXBU2NZr6fkz4YUzvEuU+FheGcMmnoryYO8t52j
	 DSNWt2TYiDQJxN5w8SirdBRyLFsx+nvNQwN/DGJxHUDTWG59/3iWhgIVmAFEEK+5oV
	 e5jYgTj5kHFuG7tTKgY3HGbud55tgCk2r5tpR92oIzCiIbUtoLnoXwsJtHGyCJAp2o
	 TonHFrKWyZ98zeZd4yvLE/gR64oI9Q1s836DhwNgln3qvBMmhisHHZKJVkqY4nmQjx
	 KRySgeVuOL/yqzyhXhSaXt6Kbl88SNhM/y+C52WPke4anRDV4b6NLMq7uULUNBJZtP
	 eciNa/JGexPjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 614F6520B5;
	Thu, 10 Dec 2026 14:15:51 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:15:37 +0000
Subject: [wrynose][PATCH 1/7] busybox: fix CVE-2026-88830
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-1-131ccc42f758@ericsson.com>
References: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912150; l=3684;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=cdaNF8QCTjH9Cy/oruwNb+ifLUM8vqymAEfCfg6zywA=;
 b=UE0uefUJPdqdUJdH8hGWlAeOufrU+r9SzM0LsC/5TE66eRmI+MQDdn/hEonHjRyuapM+Fm5cC
 DsjF0R1S7CwDxvQWtzHI6E2VFxzBddY3XAP2c1Y/RU2LH7wdj8Mz7yY
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:15:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252529

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88830.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88830

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/89ac82774

Tested with ptest:
Before: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0
After: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88830.patch           | 59 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb        |  1 +
 2 files changed, 60 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch
new file mode 100644
index 0000000000..f700c91205
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch
@@ -0,0 +1,59 @@
+From a0fbfdaa2577b63135ab171107ddbec8b3493409 Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Mon, 21 Sep 2026 03:19:28 +0200
+Subject: [PATCH] tls: fix undersized buffer calculation
+
+All callers of pstm_montgomery_reduce() are currently in pstm_exptmod()
+and they all pass a preallocated temporary buffer, so the incorrect code
+is unreachable. But fix it anyway.
+
+function                                             old     new   delta
+pstm_montgomery_reduce                               431     430      -1
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-88830
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/89ac82774]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ networking/tls_pstm_montgomery_reduce.c | 10 +++++++---
+ 1 file changed, 7 insertions(+), 3 deletions(-)
+
+diff --git a/networking/tls_pstm_montgomery_reduce.c b/networking/tls_pstm_montgomery_reduce.c
+index 4181a0590..b58b3a4ee 100644
+--- a/networking/tls_pstm_montgomery_reduce.c
++++ b/networking/tls_pstm_montgomery_reduce.c
+@@ -370,6 +370,7 @@ int32 FAST_FUNC pstm_montgomery_reduce(psPool_t *pool, pstm_int *a, pstm_int *m,
+ 	pstm_digit	*c, *_c, *tmpm, mu;
+ 	int32		oldused, x, y;
+ 	int		pa; //bbox: was int16
++	uint32          cSize;
+ 
+ 	pa = m->used;
+ 	if (pa > a->alloc) {
+@@ -377,11 +378,13 @@ int32 FAST_FUNC pstm_montgomery_reduce(psPool_t *pool, pstm_int *a, pstm_int *m,
+ 		return PS_LIMIT_FAIL;
+ 	}
+ 
+-	if (paD && paDlen >= (uint32)2*pa+1) {
++	cSize = (2 * pa + 1) * sizeof(pstm_digit);
++	if (paD && paDlen >= cSize) {
+ 		c = paD;
+ 		memset(c, 0x0, paDlen);
+ 	} else {
+-		c = xzalloc(2*pa+1);//bbox
++		//bbox: dead code, all callers always pass paD:
++		c = xzalloc(cSize); //bbox
+ 	}
+ 	/* copy the input */
+ 	oldused = a->used;
+@@ -441,7 +444,8 @@ int32 FAST_FUNC pstm_montgomery_reduce(psPool_t *pool, pstm_int *a, pstm_int *m,
+ 			x = PS_MEM_FAIL;
+ 		}
+ 	}
+-	if (paDlen < (uint32)2*pa+1) {
++	//bbox: dead code, all callers always pass paD:
++	if (c != paD) {
+ 		psFree(c, pool);
+ 	}
+ 	return x;
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index b020c923be..62a1abd7c0 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -67,6 +67,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-29004-01.patch \
            file://CVE-2026-29004-02.patch \
            file://CVE-2026-38754.patch \
+           file://CVE-2026-88830.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


