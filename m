Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21569.1796912075022794284
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:14:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Z/CHiQD+;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6784E42E2C;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912074;
	b=zaUxopxM6e+jCUHR26eup3JbFCq1TF3YoOC0jqwEY4Nzw6XoTVpO+riSlmmpONRkaHCr
	 TX9Y69ljaMc0p1vIfBWNmkmxbrZ+RU1kawhqFSepBKCNbkkno6uviSMGcsfEHTzRtmLHl
	 0guK/4xQZ8k55BdAf4jjtz20AL/yFRN2GECRoBnS79sEDA3tUHo5m3eqFeSwRjfN6JZ5t
	 M5jVQh9JJEs1CabHUPwFZWjyOFLu0+evhNs8WyVrlJQT08FFCOKa4oFXQYc4TueNPrl0q
	 hMfmcQY7+8+qYVJsrwfq69aH211Tot8Z3HfACZkZMZPVV206iU/9bKcVljmnrN7VYVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912074;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5g1HBNEbHwkV2l6n0zZbkLWOqe6eX97rEkeFzWG2QOk=;
	b=rqOQ6KLoU7MUUskCGEf0tiEQ0cIN/j6aUkpdtnaKQOdDVXeiCJWAh80rram+GWqv7WeS
	 XMU2uBryRchDIGtaZJsUGiLaAYFWZqCBzv7A5O+53H+uftzX0iuMmYak0cv3uaDeFrH39
	 cWGx/IsPLZ2fICPEfMpQDiUwBl29Q0phMrTMb2v81tN6UxAgMk9BCPuUl7fomZ8p8k/aH
	 bG0O8ovYXh9hLNsczY8JYdOTF2AlOcA1vE1D/8fttrBf3s7RKzLkOjOEqK3AUddgDuLsW
	 T5deV5vQk7Rxgx27RAt/9dzAy2u/D3fQBWfhAvzwkCyF9GosJn5xtE92rvNgLUKO/Tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B7C31F0092B;
	Thu, 10 Dec 2026 14:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912074;
	bh=5g1HBNEbHwkV2l6n0zZbkLWOqe6eX97rEkeFzWG2QOk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z/CHiQD+C6vtU6WXv9W/e8fatv9PGA+Yigb5Gp44QZZNu/T1h0qTmBWfADqtUrOFq
	 X8OmkiqB8d8MwZ5m/ZPEjJlPSvLKpo3sONxrZd3rL05b2a2qWDHtslQvoGvNcogyM/
	 ssQP1vFI9AOKIYxtLzZ3ip34RnOmhiAusiZ1/JMSqf9KdOQMBlWVgtdHDqn71ssIEu
	 408EoF8AB0D7uDUXkh67KOqcGpHF4ofPfq/ozN1nuisxlIRViLDER7uv2UoL87mltM
	 7J3gDNyzrMLh00AD1Z8RZKregx5uSL/DkybK0F6GoMzq2PfzZLXWaXzpbyK0rwkG0O
	 uFtlRumAyNGQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26E3452093;
	Thu, 10 Dec 2026 14:14:33 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:14:20 +0000
Subject: [blacksail][PATCH 1/8] busybox: fix CVE-2026-88830
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-1-ad6613d300d8@ericsson.com>
References: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912071; l=3679;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=LzLFLdlPvTBYn33hrujHX0czoHT1sbHeuuWt4g/7ZBA=;
 b=51NqhrIEZEWDgPPaE9fAZcyxF3WGGREdEI6Tk3MrVW3vKiPEdy9IPzM1I/pBInMqEEw61IAIK
 E+71eMVkVwbAmtZn7+J3EGadQdP3Qo2sRVPesmyvwzYms4M4lR/kbSH
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:14:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252520

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88830.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88830

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/89ac82774

Tested with ptest:
Before: PASSED: 700, FAILED: 0, SKIPPED: 94, ABORTED: 0
After: PASSED: 700, FAILED: 0, SKIPPED: 94, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88830.patch           | 59 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |  1 +
 2 files changed, 60 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch
new file mode 100644
index 0000000000..b59fb850a7
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch
@@ -0,0 +1,59 @@
+From da821482beb28531c91e7728e2b06395eb99c9aa Mon Sep 17 00:00:00 2001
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
+index e63e590db..36882425a 100644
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
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index 7a23054288..bcd7701034 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -61,6 +61,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2024-58251.patch \
            file://CVE-2026-38754.patch \
            file://CVE-2026-136411.patch \
+           file://CVE-2026-88830.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


