Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21650.1796912322842748177
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:18:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=YYlnrCjK;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92FA645AC4;
	Thu, 10 Dec 2026 14:18:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912322;
	b=lWVBBGHLDBIEpHiM0i9vuwQSOxKpSBOTTxf/7IA4JQ90lHraP9jEQWqmjKW83Ly1JB7L
	 ZlKjpiX8HZCoKtLGs0hlPCE/2h4fTvG4rk5FoNqIGv7/4PjCq3L/+HmpTrFxDSOTftAc2
	 hflkeGVttUZIxA4pxBJJJ8/uTz+QWUHHy43N2PRDL67dF2pircPLF9G4d/NY0n0dFmTes
	 RsxY9DKmBlxfHwHSz7x9b3DTVtN8BYqj4xuVmKWYkCTdO9JI3WYxxpMduM5io6H24sWfK
	 ZmyawLrUtNrsCFjq5lRc6dyGVeFkPm8SV6/QrjJi77+dcSTh1a9DgmBP4XyeSa43mUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912322;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mcyUsV3cLKSBYKFmw52PG6Ng2lAKoBHo9y5wAhH7+Y0=;
	b=vUZqD4e6m1VTB52ZYUH3MiLGi4wzadaKGK4K9PLTF9K7pkV8ECEDxuhaT024QatO32tt
	 7mGXaHlVMiIrSL2b12CdN2F/EiyeuFPeG9wGC+pKiUJhvY/8qWW5oTnwMqM8MDdLaCMWl
	 15GcuNKaDPwPHiVk3SLdMuOYXe+5YtENP8EO7hun2mcAysxtjv18MIbu1kJTaJ80ilOc5
	 007MzPqk432c+8UV/YHsVtDPV9N2gvgZ/eaIXjbZaZl8qFxMFdq3fVY4O3zWOARTY8TdD
	 mKzTawVJddi0QFxQP8+1uvCzkn9dOJCYDFSaRZL3Pk+Y+HhHpQH7CA2kLOqUmS31L+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7333F1F00A10;
	Thu, 10 Dec 2026 14:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912322;
	bh=mcyUsV3cLKSBYKFmw52PG6Ng2lAKoBHo9y5wAhH7+Y0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YYlnrCjKasVqum2uET43lyTpsQNP5hb9cZCy/B7RyS++2M5Iqy6YxZsYUoczPTiWv
	 x+qZvtPXTF//CMFg6kw+mcV6uWCSJfjQmKgai1MPyIjTZjh8tO7rBSvXZzb0gIloP5
	 yVisfLHM/z3cbqPy+I2El9bCfRq7zVxdXaEY7WNYiEA9MyMAP6rvxkOMrnBi90LwiZ
	 xK05BWc4H50VP74NspTPxxps8v0EdZDPbgV9N04W4h81iRoHQ1/s5D5FTqIk5PBwOH
	 BZuIReZPM3uIHn7v88Mck0Thc+Z7MZpd5X1H19nrkPE00LtEoiaEYTqcWhEGR+6FUI
	 oxCZH1laNY15A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01282520D3;
	Thu, 10 Dec 2026 14:18:40 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:18:33 +0000
Subject: [scarthgap][PATCH 3/7] busybox: fix CVE-2026-88839
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-3-22abfadcb8f6@ericsson.com>
References: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912318; l=2840;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=rM9W6TlOkAR49SGufN2j1Ktuw1O9d6tGpWHI/gEnzuA=;
 b=Uz+441gwxCOPl/zfoE/qSRl0ACN1V0Ax3zvJ0v9HsxE2qJNkOdNqHtMM8PyCgtnfgakWjxsbf
 V4ai6/eGpuBA+Z8QOzgnIqh2gI6giBw6SSx+bPTBUw4Wypqe1Y7Dsqj
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252542

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88839.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88839

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/c2dec52d37380d27d89827cf01a770f6b3b04e3a

Tested with ptest:
Before: PASSED: 622, FAILED: 0, SKIPPED: 90, ABORTED: 0
After: PASSED: 622, FAILED: 0, SKIPPED: 90, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88839.patch           | 34 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.36.1.bb        |  1 +
 2 files changed, 35 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch
new file mode 100644
index 0000000000..edc2d9bc3e
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch
@@ -0,0 +1,34 @@
+From af18725a81b0b6acf347894abde652797277d58f Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Tue, 22 Sep 2026 02:19:06 +0200
+Subject: [PATCH] libpwdgrp: tokenizer fix for trailing whitespace removeal.
+
+The tokenize() function trims trailing whitespace via
+overlapping_strcpy() but continues to reference the stale *end
+pointer. Fixing this.
+
+function                                             old     new   delta
+tokenize                                             120     119      -1
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-88839
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/c2dec52d37380d27d89827cf01a770f6b3b04e3a]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ libpwdgrp/pwd_grp.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/libpwdgrp/pwd_grp.c b/libpwdgrp/pwd_grp.c
+index 10debbcdb..48a49fc24 100644
+--- a/libpwdgrp/pwd_grp.c
++++ b/libpwdgrp/pwd_grp.c
+@@ -171,7 +171,7 @@ static int tokenize(char *buffer, int ch)
+ 			if (p != end)
+ 				overlapping_strcpy(p, end);
+ 			num_fields++;
+-			if (*end == '\0') {
++			if (*p == '\0') {
+ 				S.tokenize_end = p + 1;
+ 				return num_fields;
+ 			}
diff --git a/meta/recipes-core/busybox/busybox_1.36.1.bb b/meta/recipes-core/busybox/busybox_1.36.1.bb
index 7a7d9ffc3f..024ef12288 100644
--- a/meta/recipes-core/busybox/busybox_1.36.1.bb
+++ b/meta/recipes-core/busybox/busybox_1.36.1.bb
@@ -70,6 +70,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2024-58251.patch \
            file://CVE-2026-88830.patch \
            file://CVE-2026-88832.patch \
+           file://CVE-2026-88839.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg "
 # TODO http://lists.busybox.net/pipermail/busybox/2023-January/090078.html

-- 
2.43.0


