Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21731.1796912153946828308
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:15:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=TvY8tNwd;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC92B45A7C;
	Thu, 10 Dec 2026 14:15:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912153;
	b=bHmm4yXu5kRcn4facJubTOsuNt1F87RA6pkCAUZabr8eHGlQsXitmg+xtq2lD/Y18Lse
	 6Uuyq9KrWV2Q2MywDEnVW9dLn3a6G5HkQAGYdtZ9B3uaoIcdq6oOo3IL0m6v3dZwhjKm6
	 JwJl+4KKPIH9DF7x6hxlVOtdm4rG+Vr6NR9EiWrNqvIJTOfeezCuqHyl+H0OZ1FMHLFYg
	 OKwYSNp1mvmAgx8DVAhIIJjTZJQgpnktmn5E5GcZaQe4iSlODEIZrFM8P1AbpO2oEwpVq
	 wv140mzKHflPC4u0JFlNvN4nPO6ATpAfxx9LoIkF72P6oY5re8nF3V/UfemU30oEhZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912153;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=92XIvuSuRd7E+TsEz2GMT0txguUpCCVsU9HEjBiycpk=;
	b=JQV8d4a9hBGv6RxOcsqrZ1R+I/wR5mpFsWwRDPETBs9OiI8Nnu5pMhc9vDAerilXZWB0
	 V63mbEVGz9knYLW2GPJSu5K7DNejSJKlCmHhfbv0J6qhdZZjE0ulCtngFgaxu/ITSTkRN
	 SUnPbpzoRszGOU/K8Stz7Np0HxC3oWetImGPK0bx0ZeD8TuaEs/Y0C+LxcJgEgzpu5SRV
	 22x8CNJkYgq/TxNZI2GfLAspG1Ntf591AFSmPlvgiJv33h5Qx0c4UaRYSP0dgWMVWPI99
	 YLNHISGxnkm9z2qMMFUz/yGNYWOdtDGnfmhbj5xi7ImUn/x5aFrFGXo3pReiyA57pUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 107DA1F00A07;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912153;
	bh=92XIvuSuRd7E+TsEz2GMT0txguUpCCVsU9HEjBiycpk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TvY8tNwdBBrOQ+Z7+LFnPThzcKk5NeVbESdASv2pN8fBsdw5+/wVDu2KvCB+6UIzY
	 4U1JBqSDdQaDSeWtwTGlJwFOjhNhlVEMeUvv0gXFCadoRIuK5H8VSNDSz5obhGNh9x
	 7/EBBrUSx+8EgdS0Iw3vohoRMxEQOALmijRy7xbL01Iij8Pe/9XPBwGDxQTAzvEmkj
	 RuPBD2JW+cb6GQTECsnififl9vYNboXirxlBb/f3HUTb0vh+rvDbtn8WFwGGMMLf+o
	 VEDsyR+vxXd77Tk0bLxcbY/vP733BrLDg9E2CybMyIFMJn1FaiiXyOZ/AgQ/PqmGcb
	 lE10X+o/ffIBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96759520B2;
	Thu, 10 Dec 2026 14:15:51 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:15:38 +0000
Subject: [wrynose][PATCH 2/7] busybox: fix CVE-2026-88832
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-2-131ccc42f758@ericsson.com>
References: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912150; l=3700;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=rdUAs0okRGEcw3b4Z/lwgnDlQZipHcCukjLDXpx9e88=;
 b=JC1m41lnPJV6kifCNyn17yuTZfOAUhTfOvJ4S+8hazZ4D0QvogJEItaDO2dZzSP0E7N5gVJWa
 Qg88BCLViPfBu1nN/efeBxm8egNco8YwCiz1gjTMp4RaPeHtGgcq1oh
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:15:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252531

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88832.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88832

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/9073c1d15c9953c6f1e39145815fc5dccfa6081c

Tested with ptest:
Before: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0
After: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88832.patch           | 52 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb        |  1 +
 2 files changed, 53 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch
new file mode 100644
index 0000000000..537b54e3ce
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch
@@ -0,0 +1,52 @@
+From 97a7d1081cbbcec59d3bc31f6bd0a5a7b5b99a65 Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Mon, 21 Sep 2026 05:34:19 +0200
+Subject: [PATCH] volume_id/romfs: limit the maximum size of label to
+ VOLUME_ID_LABEL_SIZE
+
+function                                             old     new   delta
+volume_id_set_label_string                            71      81     +10
+volume_id_probe_romfs                                 94      97      +3
+------------------------------------------------------------------------------
+(add/remove: 0/0 grow/shrink: 2/0 up/down: 13/0)               Total: 13 bytes
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-88832
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/9073c1d15c9953c6f1e39145815fc5dccfa6081c]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ util-linux/volume_id/romfs.c | 4 ++--
+ util-linux/volume_id/util.c  | 4 ++++
+ 2 files changed, 6 insertions(+), 2 deletions(-)
+
+diff --git a/util-linux/volume_id/romfs.c b/util-linux/volume_id/romfs.c
+index bd74fda8d..475144c43 100644
+--- a/util-linux/volume_id/romfs.c
++++ b/util-linux/volume_id/romfs.c
+@@ -44,8 +44,8 @@ int FAST_FUNC volume_id_probe_romfs(struct volume_id *id /*,uint64_t off*/)
+ 	if (rfs == NULL)
+ 		return -1;
+ 
+-	if (memcmp(rfs->magic, "-rom1fs-", 4) == 0) {
+-		size_t len = strlen((char *)rfs->name);
++	if (memcmp(rfs->magic, "-rom1fs-", 8) == 0) {
++		size_t len = strnlen((char *)rfs->name, VOLUME_ID_LABEL_SIZE);
+ 
+ 		if (len) {
+ //			volume_id_set_label_raw(id, rfs->name, len);
+diff --git a/util-linux/volume_id/util.c b/util-linux/volume_id/util.c
+index 061545fde..ce86d831d 100644
+--- a/util-linux/volume_id/util.c
++++ b/util-linux/volume_id/util.c
+@@ -116,6 +116,10 @@ void volume_id_set_label_string(struct volume_id *id, const uint8_t *buf, size_t
+ {
+ 	unsigned i;
+ 
++	/* Do not overflow label[VOLUME_ID_LABEL_SIZE+1] */
++	if (count > VOLUME_ID_LABEL_SIZE)
++		count = VOLUME_ID_LABEL_SIZE;
++
+ 	memcpy(id->label, buf, count);
+ 
+ 	/* remove trailing whitespace */
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index 62a1abd7c0..c84097a851 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -68,6 +68,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-29004-02.patch \
            file://CVE-2026-38754.patch \
            file://CVE-2026-88830.patch \
+           file://CVE-2026-88832.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


