Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49589.1797858608242647241
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:10:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=MjzoqpEy;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D0D961ECB;
	Mon, 21 Dec 2026 13:10:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797858607;
	b=E3p/4AX/o2TDdqnHvF7ZsWxSX4R/OqRX5m8DAP2f41YfkyhXPCvzCa7wRZc4AZfiAL73
	 wjPSMJQKeC4bSgQB4pNLIKvu4lunwaDQgLyfOQrQSapFTn4Nwnf86udGOrDWNBDTBjuAz
	 bpsgbdw/q6Kea1jNq44RMUjAm9CfJX/6+sJmVErNg+aHe1Hrv0DFzoGhNHImZ2yEFEDqt
	 5VmY36q9udclDFUq3zsG8+gP7qeGOeMm+2Rz16OgmaSV1+awpn9fIhDSoaxDeWSIb+5oJ
	 f1EAP5Wm++uPxNdEnVgS7kVWyNOQqvXzlct6FG17IbhqRPUy/8KD1FEKv1k12GzH/lQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ShvZDJaMTzysuEWmRlqlTO6rPe4XVJ7qRQrMmoynbkM=;
	b=AgDdbHVCMAYvYKFvcZ0T2rPkZkldLaAUt1c7RbCQaFfBuAJ1AWgLE73B9GvI5sM7vGcg
	 JUMrmnY1GAFwOMHTZ/5ND5D8+UDsTH9xkqsN8CFCuM1KS7PNiNTu8r6qKuG5Chnop7zVS
	 OE0Il6cu8t223bhW7gGrCBzboiYQdaRGj6q0m65lNrSyxBVo75cJpcI3TgAhlj+N3h7nO
	 n88+lEqmbvuBToPYidu8pR8p9aSJBh+v7XGCheTKztqQx6w+0v7HzTXAS44w2aGmcib+O
	 L2xjXszV5OEqCqXjPC7gBp2TFS2KBK4PQLLs+OsEeDa/MxfoqLXAwiEPnsl8WH+LjZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C09E61F000DC;
	Mon, 21 Dec 2026 13:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858607;
	bh=ShvZDJaMTzysuEWmRlqlTO6rPe4XVJ7qRQrMmoynbkM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MjzoqpEy3yVlIePiTSq/aWefRhcgDUEZrmhS/WG8Lwpc1H42AunmH5FFFv7c0vxyK
	 Jo48gg3ck/oQUaknmMcBKjVpCc5E2OIRIMRr2MYrVE9Z6XmMptwtjzDvuZw80YbOCe
	 6+ZioZFvbQsFK/7ZTMLtWjBZyIb6vxf3yiHdRhwheNItPedo0m8JKGpjUrsaC/VOe4
	 qjgnj9afrijxsTMowwEbAhDY0pETg6R1vhn/OnLj5btuoryNkWtc8gRQMFGOYb7IBo
	 okuTvevTFfcekB4IENB4V93H92/UUz6GA35SCA88ESkHbCDtsBEcdGc+gjGDbo3Hy8
	 B+SEI4XH+1VLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C72D56255;
	Mon, 21 Dec 2026 13:10:05 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 21 Dec 2026 13:09:57 +0000
Subject: [PATCH 3/8] busybox: fix CVE-2026-88839
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-busybox-cves-v1-3-a81b58ff5f41@ericsson.com>
References: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
In-Reply-To: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>, 
 Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858603; l=3327;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=BZ/SkbxVTI2EhDRlxX3uaDf9nUit+4DVU2qx6XgPBBM=;
 b=p3fXIIxGIKntiyXwqYuGis0d69XnE+Jz+zDoo/3AojSCcf3owxcEGFKlFktA2bIk8lKQPOQ6T
 d1jZF/TqUr/DF5+d75OfSj0SEB5XjYJc52K6GCj3vLoxIHrt13qUntC
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:10:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253465

From: Daniel Turull <daniel.turull@ericsson.com>

Backport the upstream fix [1] for CVE-2026-88839 [2], a heap overflow
in the passwd/group parser: tokenize() keeps using the stale *end
pointer after trimming whitespace, so parse_common() under-allocates
and gr_mem[] pointers are written out of bounds. The Red Hat report [3]
and [1] describe the same stale pointer; [1] tests *p instead. The
CVE-to-commit mapping is also recorded in Debian bug #1151052 [4] and
the NixOS tracker [5].

Tested with busybox ptest: no regressions.

[1] https://github.com/vda-linux/busybox_mirror/commit/c2dec52d37380d27d89827cf01a770f6b3b04e3a
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-88839
[3] https://bugzilla.redhat.com/show_bug.cgi?id=2531353
[4] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1151052#12
[5] https://github.com/NixOS/nixpkgs/issues/566430

AI-Generated: Uses Kiro (commit message only)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88839.patch           | 34 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |  1 +
 2 files changed, 35 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch
new file mode 100644
index 0000000000..0191f51f71
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch
@@ -0,0 +1,34 @@
+From fb200c3cfa981cb576027541372d32ed66fbe978 Mon Sep 17 00:00:00 2001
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
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index 2a1df0ed3f..e775aae3a0 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -65,6 +65,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://unzip_good.zip;unpack=0 \
            file://CVE-2026-88830.patch \
            file://CVE-2026-88832.patch \
+           file://CVE-2026-88839.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


