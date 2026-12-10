Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21647.1796912321096592893
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:18:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=F5RBaZ7D;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C9795456EA;
	Thu, 10 Dec 2026 14:18:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912320;
	b=XEH6pfm7lYp2Z5SHaYsDD0qG6SH9w8NU20PRU/kSoisCIhVTAwjIx8Hf8FFH/vdjvz67
	 GcFhMf75iPyGn/M2a5tC7qNFY5a+ACLOqIM6EO4YxhnWMIOaRn/XRh1Ig5WtNIfQkVjFz
	 /v3k4JMvKllR1SxklhT/vaGq3cFPQdJapUr3hZtdRy36jeqDcUCR4NMsSuqbpf29SwD+k
	 yXj71Wom3xqk6am7U8LC8986q53XGUCMnyx+izHBVoxUmakEybfagsaqCvBxP+ZqLiBE5
	 wfSBx1HdTU+gMaLXBFPdJ44PCr1/gcxUYnF2J6zQeWjuPvYtqVExLZOTFDmz2gJjiWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912320;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qs2Bq5tvLqnbUlQl/SQQajFS/d8fzLOcHEtDw+EalOc=;
	b=GhAO3sHO6qvdN78fldSsLqB1DYGMnaL2SDkX24q2HIYEo7g1Ubf/KKxswHpClk5DW027
	 eNb3d0KvRdlYEj7KWrwiAo20BC1SBLlRS96Sz+7ntQIUURMsHsFrKOhq8xZ+Dvv8o6lZV
	 ZR26iuVXQepUvPgU3BWBKZBdkSqJqmrJnHT9AQf1LLG/2ZjzRAdMPglVVWxN91AeVCEXg
	 cRSiD+0nc03+xTI+DAxNdD76WsKye9NiIB70MUdvSU77927KyOrzaq5R2iOb320OBADbf
	 MQj5YavcZk8iq6D+zuW4kOZT1nGjAbawChm8wa7tDT2FEOr33VRO2p4DKJ7o3ST/Rlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14AA51F00936;
	Thu, 10 Dec 2026 14:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912320;
	bh=Qs2Bq5tvLqnbUlQl/SQQajFS/d8fzLOcHEtDw+EalOc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F5RBaZ7DIUZ9A+oHCsy9MMXDRv2svmz6SRY5f+AoH2vvJ297i5WGM/kNHxC89H+k3
	 6mKEsMlX2PSOKWDv8CJLvY4WgbeHHtcLQRYRAQRR/bX/Yu1kr7p/q6ng+rQyuouPdV
	 DyJaKDpYncdhaZsxVLPDxlJ2yW2hDYNrGn3oSmHB4InZQXATtWr+UQKiuwi7IoC/sb
	 frJKveRNx1UL/lvjapSzhbkCrNV7B6T4E0x5ypKCYS/uFyfFw1PdULgcjZoQI7ZTYY
	 RoyQxKSC6qRpIVRFSzeeKA3IcavH45qaMZvrkUMcnJtnP4oCImLCyPjYnMV7KfY1Ua
	 smQfH6A0CrHIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94A32520CF;
	Thu, 10 Dec 2026 14:18:39 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:18:31 +0000
Subject: [scarthgap][PATCH 1/7] busybox: fix CVE-2026-88830
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-1-22abfadcb8f6@ericsson.com>
References: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912318; l=3709;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=tC2oCCaYS13sEUqxKUMzQTGFaRBrJ6DMKIcygT1DgAA=;
 b=4yUDKh6rB8aJ2cqUxgZdQ9xgmRNgUB3lRoy3ZnQI9yw+18jhueJkhxsJhFWLNkkjbGNtEO5DF
 nkU2HIJ8bTSBAfNS9/S7yTiUDI7S+rb11xS4GEdGsJ6BowCJaWPNXRZ
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252536

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88830.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88830

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/89ac82774

Tested with ptest:
Before: PASSED: 622, FAILED: 0, SKIPPED: 90, ABORTED: 0
After: PASSED: 622, FAILED: 0, SKIPPED: 90, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88830.patch           | 59 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.36.1.bb        |  1 +
 2 files changed, 60 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch
new file mode 100644
index 0000000000..5fce215701
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88830.patch
@@ -0,0 +1,59 @@
+From 8eb0b4daa97aed016bf56b3ee9d593cdbf175de3 Mon Sep 17 00:00:00 2001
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
diff --git a/meta/recipes-core/busybox/busybox_1.36.1.bb b/meta/recipes-core/busybox/busybox_1.36.1.bb
index 70d984b7c6..93ce455241 100644
--- a/meta/recipes-core/busybox/busybox_1.36.1.bb
+++ b/meta/recipes-core/busybox/busybox_1.36.1.bb
@@ -68,6 +68,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-29004-02.patch \
            file://CVE-2026-38754.patch \
            file://CVE-2024-58251.patch \
+           file://CVE-2026-88830.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg "
 # TODO http://lists.busybox.net/pipermail/busybox/2023-January/090078.html

-- 
2.43.0


