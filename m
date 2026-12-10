Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21783.1796912322503403289
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:18:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=n98TVhMD;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 77C5F629AE;
	Thu, 10 Dec 2026 14:18:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912321;
	b=IoppwX1CY3+FtLauF7ln+NZj4D8O1/0tYLj15tkJA0t8WyJxt9dNKGcbWnfjBtAky7rI
	 5pif41AC3HXnOzqi7aDeqpNYH0etAlkH8Lf8l7ipaTL4rL4ot63gR76CEMDBjhz1Ks5qq
	 HipzNSKVNcdOEq9pItgfhux2dIxeAVGi0jlCgRvgV7JkuDG1I6DFe9RhTFdmDEjdXcHrs
	 sNrp8Nrpl0oEeDSggX9h3+zsx4s2cOrny6XyabtImUMZAdPQR7X7x5ZYkuKs5VIZWklCC
	 zrd6IiZ/kFutVlcD6YAvWVk1cmlryS2BatnwCYOfRQL3QGJ/b8LSZB1OFwfJacWye4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912321;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WZOtYxSzvFMrJXQDjSWVQvheSGtADDqs2CtCdoeBHM=;
	b=0NOVgP2r2/K9c20fNNiI+ORuR2U3cxdtAkzcWbq/MM4cH8VOcKqq/xSDNlwahjcDp+O8
	 jDI/cbMjUbiU8jwyu3KyFnSooGMtyN5BXlzkxrlWOiiivyE2jqdQ8kr0toKA51gUIgV7a
	 93ocWtdnqKJekiMDL8VvV+wTA4EKcB+0M4KuQ37oFg+sg4onv1LF19gmGE+F9ZjylXqZA
	 7oX3CzSoTvaDFPNa/uA1Tj7aKq/uAYj0KOsfPc0D0espmOpiiVGkopIS0q5Nl4aQ/H26v
	 urp6AsK97rEzTglm2TsjSPPVmyv2uUIlHseUMc/5v+T/f9QN6cX1cqZTy/bnTGQMkpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41EEF1F00A06;
	Thu, 10 Dec 2026 14:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912321;
	bh=2WZOtYxSzvFMrJXQDjSWVQvheSGtADDqs2CtCdoeBHM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n98TVhMDVuV51jzkJczJhsu25KgTbTDTmjWHhrNoXhZP0yOwzPPnb+Gnbd5NzerfK
	 VyxAEcIgGbDq471jw8kABuCLuF2WWYv6x0SzWTO17e7McFDFKrt8gsf8Bp+UsbRuH7
	 v38lYyZ+aLJxlbGoniuSToAn8c5Rfdll2Zo9L3sYGpV7G4CLLmR49GPSJ8ZCeulFpF
	 T2YHfGF3BlaLH0N2IETxMETc45Mblg80ESxR6BbNMZMuWlUvCxjWXwxQ1BqvUdEGzN
	 V6QLF5xzAFeSnM6Zi3q1d5/R31ZRkPwxj2d0PNjAherXdWNVgJwtnb2TiyF8Wh/hPa
	 4FjBKUn7W7gIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3FAD520CC;
	Thu, 10 Dec 2026 14:18:39 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:18:32 +0000
Subject: [scarthgap][PATCH 2/7] busybox: fix CVE-2026-88832
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-2-22abfadcb8f6@ericsson.com>
References: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912318; l=3725;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=SGpls/UMXuJFySdaU/3eb/A6c++46PNh3ZFeFhS/gZA=;
 b=yfj5WJZtqUOeMMvS2as093jMzvFKLGhhBPdmOWbrHUHYA+bQLNDAt4WYR0sew8n+T2bG+SIfH
 WcgtDYPrMRiDWKy7ibFm1WWSA05V12ssKY4Di5GDYg+01658XsWylEo
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252540

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88832.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88832

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/9073c1d15c9953c6f1e39145815fc5dccfa6081c

Tested with ptest:
Before: PASSED: 622, FAILED: 0, SKIPPED: 90, ABORTED: 0
After: PASSED: 622, FAILED: 0, SKIPPED: 90, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88832.patch           | 52 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.36.1.bb        |  1 +
 2 files changed, 53 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch
new file mode 100644
index 0000000000..1826f30087
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch
@@ -0,0 +1,52 @@
+From 2f1c5f22e8fb5298446eeb1777590295763a7716 Mon Sep 17 00:00:00 2001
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
diff --git a/meta/recipes-core/busybox/busybox_1.36.1.bb b/meta/recipes-core/busybox/busybox_1.36.1.bb
index 93ce455241..7a7d9ffc3f 100644
--- a/meta/recipes-core/busybox/busybox_1.36.1.bb
+++ b/meta/recipes-core/busybox/busybox_1.36.1.bb
@@ -69,6 +69,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-38754.patch \
            file://CVE-2024-58251.patch \
            file://CVE-2026-88830.patch \
+           file://CVE-2026-88832.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg "
 # TODO http://lists.busybox.net/pipermail/busybox/2023-January/090078.html

-- 
2.43.0


