Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49351.1797858606754272694
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:10:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=opqpBPDw;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1ED6640284;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797858606;
	b=3twGS8UxYoVTqYiYQ1CRl/SPq4r+k76FkMbCu/pZmvqT4zQluDtt4LwL5dvx3nL+662B
	 RFAPMnKWlvENzRzK7fzm5mAV2OQJ2nI391882mQC2GvVmgeMPuN/fJs5lIQf0Ad/g9/v9
	 wwZ5Q5Hzby2paMgYmlYxvSxFViTqyXXmvv7lXee/ysS/QEZMB+SVnwoUQkJ9F9Xizgxmd
	 Vyt/orWR+szgCcY3rkVmvVc7hHqMtTOTke2c4UWpUze076OI92anLslfhznkEJkE4sTgn
	 gtFN3uKmoC+HL4zKnklzIJnNKp9z1cgAGuMdXwyz4o1htWgeMnXFkVcIekAhyvcu7rQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858606;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R5eTy3cSorHrb2C/p3DHht/4w0xz/muRRJewBAhvHjU=;
	b=AUhJFWsOXLiFsPDY3q+xdTmScMcrb31kCJNm0Fym8dIUQGgN1JYf3fFB31WQtFP1lt5n
	 OklBWR3hJIYhBasnwaKTYOcw16z83ZhPqkmOgKGW5TrL4ZsYUE0yAdxt+J2kDtRgZ5kWM
	 KabQxccJ0KaGzOeOJcklKHAcxHuPR3v3ExMRelquttkLFMUHhwe4AnfOgYb005VGzb/fv
	 kriCd/sNz2pIy8txbmxYY8Y+AQPPCWCw0pYdlTIr0pM2DCtFe7QYtla95/48JniCplmq9
	 Bv118xT8pfP65gN6RLMA8GGxkUPF388DxmnOpcBdAEbZycU4rXxtjYnXkzWefJimkDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 46CFE1F000DA;
	Mon, 21 Dec 2026 13:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858606;
	bh=R5eTy3cSorHrb2C/p3DHht/4w0xz/muRRJewBAhvHjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=opqpBPDwkBHTSwZ/0ZU4kwBj0JEPCuE6cwpqi7J7jY3l+QH2MT+9yAMogYtpzdguh
	 cW4Rqmxv+826DjQNjHr6Ph9cRj4JVzbL9cdzvSzcvCY7B7dNu6obxOHUB+BDCASiru
	 rtrYnRdiaOiExGMm427Wioz6YHcbhfEhNT4pg3upTcjdK8EdSzh4gVqKB0joClw3zI
	 is/JvNpzyVL23geSCUas0tl5IzvULPY7uRgrROVSOpWxQyvsNXzeax2LbiF26Ir1Uh
	 4f3OCxiZCF+d7sZWA3enezu69edj+89NljIgCkJmsAI6QhB/3ohVq/qVO5U2AvRThV
	 s+hTGUzim1L6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C851656241;
	Mon, 21 Dec 2026 13:10:04 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 21 Dec 2026 13:09:55 +0000
Subject: [PATCH 1/8] busybox: fix CVE-2026-88830
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-busybox-cves-v1-1-a81b58ff5f41@ericsson.com>
References: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
In-Reply-To: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>, 
 Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858603; l=4338;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=RIAZN5nM90INV3FaMi3vmgWRXDGBZU1HQqdJvowPcpA=;
 b=DvLysr06QMljXPkD/u/7ttbF75PfcJxiDow+8CKXMfL5h4vTRuJK6eO8ctQUt2tLksq8O1gyL
 uWBVsy3kWaRAlWiSNo1DlJkJE6hIRRVGbOKdjoKusnVlgqPNVcIohSW
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:10:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253460

From: Daniel Turull <daniel.turull@ericsson.com>

Backport the upstream fix [1] for CVE-2026-88830 [2]: in TLS
Montgomery reduction, xzalloc(2*pa+1) counts bytes where pstm_digit
units are needed. The Red Hat report [3] describes this allocation as
a pre-auth heap overflow, but upstream notes that all callers
(pstm_exptmod()) pass a preallocated buffer, so the faulty allocation
is currently unreachable and [1] only hardens dead code. The
CVE-to-commit mapping is also recorded in Debian bug #1151048 [4] and
the NixOS tracker [5].

Tested with busybox ptest: no regressions.

[1] https://github.com/vda-linux/busybox_mirror/commit/89ac82774f90e270d04ed5299e5cf05dfbc314c1
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-88830
[3] https://bugzilla.redhat.com/show_bug.cgi?id=2531344
[4] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1151048#12
[5] https://github.com/NixOS/nixpkgs/issues/566430

AI-Generated: Uses Kiro (commit message only)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88830.patch           | 59 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |  1 +
 2 files changed, 60 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch
new file mode 100644
index 0000000000..44aea24dbc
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
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/89ac82774f90e270d04ed5299e5cf05dfbc314c1]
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
index a7113adeeb..50ed9da4b6 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -63,6 +63,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-136411.patch \
            file://0001-testsuite-provide-good-reference-.zip-file.patch \
            file://unzip_good.zip;unpack=0 \
+           file://CVE-2026-88830.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


