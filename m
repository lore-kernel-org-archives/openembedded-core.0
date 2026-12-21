Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49588.1797858607823698519
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:10:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=gMvoEqdf;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BBE6861294;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797858606;
	b=eW5SNT7YJHjaoKI71eYl9PpqHUXr7ShNJXppCn2nv+CGiDCSyxL2KT8JG+tPz+dflEuB
	 StnnT+cRdO5SRzRiRSFRaQyDFmkCl8rppV9MCzMgyO/qxSJUtCHIhrUHvGBxRZdRVw330
	 xVgwdzcIjK87s65Tp6rMYWzqQH4J0yGclx+qfXt4JMmnFBiTzOcAnByvsAlTMdialjpR0
	 XY1pjpeSppry90uJrFHyXQYsPZq7dX5m9GZbEf49rlnLWcw+ymZZVcihTYbXC3OaiDlxU
	 WaEx9WIvD69T3o/vGNZlM7JjiuD/6WTVlUJV1Y/M9hyf5A4Wbj+6eNJCCJCQW+hZ4Ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858606;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8s8GpFvUW7P8XDfcmqLmiUVmb0hUuSWsF6JymzmMi1A=;
	b=HvfwU0aPQtLf6Wc+Eq9TKX383khf3JWrL09pVs+JTHwxAWr8/K6Duw+sAvTxySItailA
	 7IahKBO0xNEw6UpgHbpZSHeuP92WizIIyf2yO2PvPhZhvkyWFPYCVTr5xAKydGTTwfI/4
	 Vm1yXhRI4L8OOzwx8jRyIwU8hkGAxy4icUVhPmvOI8wXJgUJsGxspi785nsSEL/7kjKYU
	 9ukOZfLyPKKtsQOxpnM8FTSb+pCTYebgJgON4RmIIvKPuCnB2GCScjyF4JSCr87wXucFL
	 q+gte7tpFfnZupvWFgH0NGbfe+31PSHMSRRfZGhKHQGUGtqfjHiEIq7BT03WOmntkNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87FB21F000DB;
	Mon, 21 Dec 2026 13:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858606;
	bh=8s8GpFvUW7P8XDfcmqLmiUVmb0hUuSWsF6JymzmMi1A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gMvoEqdfx+FbKowCIhB2BBH6yvIopzQbO/VpX8JU32uw0XKE7TQEtBpz9aPK82xCU
	 0KXYQH20fhwZPdhubZY4O8WiwqiUGn1HD6XtEqJJKrnu4GTI3jUeTgogXRNCBqo32D
	 VuxNfWLkFEPvUQanWQFnmVUMaC0bfct5oG2fLxKF+3eO2CvoaR83ek6/9UoAceQH48
	 zcuv+AGcRqAYbIpkyW2SHQU2bVNbFQWb10BeYgXUHQVrRcllwP9IXsp03cREQkPc3Y
	 LddeNRa7K5/6+ZnNUA4C6qgrNXc4XWz+uA42oRbXCCuMyIFLMOMUdF/fyQu9RhpmYk
	 p81DpfO1Pl54w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15B2F56251;
	Mon, 21 Dec 2026 13:10:05 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 21 Dec 2026 13:09:56 +0000
Subject: [PATCH 2/8] busybox: fix CVE-2026-88832
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-busybox-cves-v1-2-a81b58ff5f41@ericsson.com>
References: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
In-Reply-To: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>, 
 Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858603; l=4247;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=GSE4kr4MOv71Rmq6V5j317JMo/zcaQzKOv+/fcmxQHI=;
 b=1iSALhOFGm50FSozr9rFnmqDq+mOLRe4h9OntDbi3CmhMwmWfBeD2OrEwOQ3Xm7TJIuZpxrhu
 /u854WJ8fuOB0rmyE1dIi6RShkgKI9I6FJK1PnpwVIGyKLUpQ6rVVfr
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:10:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253464

From: Daniel Turull <daniel.turull@ericsson.com>

Backport the upstream fix [1] for CVE-2026-88832 [2], a heap overflow
in romfs volume_id: the on-disk volume name length comes from an
unbounded strlen() and is memcpy()'d into the fixed-size label. The
Red Hat report [3] describes this path; [1] switches to strnlen()
bounded by VOLUME_ID_LABEL_SIZE and clamps volume_id_set_label_string().
The CVE-to-commit mapping is also recorded in Debian bug #1151050 [4]
and the NixOS tracker [5].

Tested with busybox ptest: no regressions.

[1] https://github.com/vda-linux/busybox_mirror/commit/9073c1d15c9953c6f1e39145815fc5dccfa6081c
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-88832
[3] https://bugzilla.redhat.com/show_bug.cgi?id=2531345
[4] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1151050#12
[5] https://github.com/NixOS/nixpkgs/issues/566430

AI-Generated: Uses Kiro (commit message only)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88832.patch           | 52 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |  1 +
 2 files changed, 53 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch
new file mode 100644
index 0000000000..4b0dc41ce0
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch
@@ -0,0 +1,52 @@
+From db6ba3ffc70806adb635c47457699749fab3926d Mon Sep 17 00:00:00 2001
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
+index b59aa99b2..a2bee28ab 100644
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
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index 50ed9da4b6..2a1df0ed3f 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -64,6 +64,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://0001-testsuite-provide-good-reference-.zip-file.patch \
            file://unzip_good.zip;unpack=0 \
            file://CVE-2026-88830.patch \
+           file://CVE-2026-88832.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


