Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21704.1796912076228782031
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:14:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=lqLWCz4/;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3951462987;
	Thu, 10 Dec 2026 14:14:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912074;
	b=EaQAr2sps/z2ManNZ40Qv2cMbrYFefxArr+W/jZvqLxxkwvKKYy/J4begtiQ1xKwHWOw
	 7ZJFLLZ0mvfhIgGT5zDeJ2UuMsNyQQkX4/D0HV3iAvSryYuX544pxDKlcAonU9GTLzQ3S
	 HYAWCg1UwE6CASXfpCAh04oTCaRpByh42gIHFU74P4d17rX3IMCaseVAYI4TIyUGy73Ut
	 /gcpL4SpcfTN2Tl6lftz7LcEB4f99mwFHpgVCWZCN29wWmZEzzHNT4DT5mmLj3u7TfL4G
	 66uXAGmSLHIJF6CjvQFZ7ylXB8eb6PyvoAVHfyZC0Zh0anHSsQjGzN/y6iZK6j5TeTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912074;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z8jai4GSrfRsDAqwKkvucMwyu3039XqsM19GlD8baJw=;
	b=aRRbx9/7/pmtUXVjNbaOYA5DnErdr5oERRyo7y9vVFPx2ihY1yRhRoFjOH1WncrqoLVO
	 75L/Uj2hEk6jNog8amjg77b9/+a77995eAUc/C5qQDKRqilQkkw0wYdIgPHJzaPqZ6VW1
	 x0uewkdKc5DlBWOJvwDDXHqgchROvguAiduOzqHNwWNgdYUw55xKgLR73tdTXaIbxdOUG
	 Q9EjgRO4c9urUlJoA30calXLjCwlGEAG3a+x4yVKLfuxQLft1xTbNFlP+GJHntNo/94ld
	 C60Mv/hqk847th0MxUZA+IaruWk2PL0VQC8Y0AhDZE0lNBoa4QuaIdPj3qbxM5aJTcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 015FA1F00A06;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912074;
	bh=Z8jai4GSrfRsDAqwKkvucMwyu3039XqsM19GlD8baJw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lqLWCz4/RGem9elpktl/+y7OZ5ylPPM61nemwqjPAhxvL7u7+OrlP/SAua1PhqQjH
	 aG7EnV2Fgp8PEx/lA4CNMn6VjTUvSoO+KacuYPDvAJFkrNUSmHkHgMzr/+HXBZSSSo
	 4VpbbVDZxnkkmUluzw1w8I0YGUk7ykAtVDpPOU0ZAd0JpKZJUerYv8FJoq9IkI+IIo
	 Q/P5K6bpZ4oKv/5qZ8yT7BE+3JY3yaCKvurNtYJOFXMeTLxE1T3EqqwPA2iLZONUHQ
	 Ad3LbMNrn3moDf2gHe+X4RdGwlZmfbzf5juUsu7Yi/+En3XAII4n0YVNX3w2ED9hh3
	 zKVbo6b0q+/Hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8166D5209C;
	Thu, 10 Dec 2026 14:14:33 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:14:22 +0000
Subject: [blacksail][PATCH 3/8] busybox: fix CVE-2026-88839
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-3-ad6613d300d8@ericsson.com>
References: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912072; l=2813;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=tT5Xv9yF2eeg8iDrZCCRKHezXS+udWzsn6gfOjfCerk=;
 b=PI7IzDwq/7uOyN+r/u2YGj5wcdMEQZ3m7jPy0AR8yfTXGg1FBQRC7KDHy1/qyK7ekKUsRjBIK
 SqvCBF/QBHeAWmUQlYRSQJCNi9AeBXvjzaBJvJ6eZNostYP62nBuKCg
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:14:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252524

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88839.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88839

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/c2dec52d37380d27d89827cf01a770f6b3b04e3a

Tested with ptest:
Before: PASSED: 700, FAILED: 0, SKIPPED: 94, ABORTED: 0
After: PASSED: 700, FAILED: 0, SKIPPED: 94, ABORTED: 0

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
index c401a32274..aa933baa01 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -63,6 +63,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-136411.patch \
            file://CVE-2026-88830.patch \
            file://CVE-2026-88832.patch \
+           file://CVE-2026-88839.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


