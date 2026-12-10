Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21732.1796912154296635710
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:15:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=I4ZmXEYl;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 59FBC6299D;
	Thu, 10 Dec 2026 14:15:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912153;
	b=gkP4p3pr1g1bmUb7OGPteJzr2hGK3UEzzRneaVwWr0s6iWHtNhbF084ws8axztZHchi2
	 Hce5KtwhG0zYQwgoX/aYMsvDpCMz4AsvcgGXvBoFZUnId5KDPts3MtMSpM3CqCn70v2fW
	 MqAxtfevAXNHnJItPlpe0j/HRr0WaMmSbaI6krxLlFB8GGobqoPFiRlMIE6vGzC8pE40O
	 cqSfLWIgPNKPdO1+LNjaqwI6oZG/R3iyA3qbJXzQii2SnYu4cbINzxKg9e0BipPFvek/y
	 /PV6XetDy6BS1fTAY0pCSeZn8O5ViLnm2gtTxjTY3a94NASEAIO02m/ZDia1QbSdTQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912153;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vlUbCqqwom8U+27c36FH63IajeI8kPKldscL51l7Qys=;
	b=0H6z95ZuXekE6gMC2dphTj6W/C8wZHUyAuqk4Bo43nl7FOoLmNw6vo55Dqlcglww1zmw
	 eVnSurJeoZuQiIL3/eGox663tShj0rz9lMINpE1dhvz4FMIONSqh+J2h8bY+EpND6ckcu
	 4YZUIJFU8CUm7NNWiF3xVpS29auP7MWvDh0e+2kNuDH50XyNTvaPF8RoY7Z1uv/J/4Bsr
	 4ecRkrM2Jsv6JHIWZOb53YfgCkzAPBtup4bZuYivtS5Ae79D0QL7OXsYLJGj30PaAZXTN
	 XsXQzZW2Y40tVHhFa4REVCYWpfKuca26d6okyJHU4GA7c20+qV2IpRh4pELMAGGanEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 408D01F00A06;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912153;
	bh=vlUbCqqwom8U+27c36FH63IajeI8kPKldscL51l7Qys=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I4ZmXEYl9ay82S/cv+uNjevsVanXit8JJQXgMEJQ9QndzVzLHih9hJg9IXTkGj5IF
	 wDwG+V6gA+8AjiE4aJqFEoDpli+92pymiruSOfKk7uLgkqjMUrSztKbLNzEvD9sAlQ
	 Ui/gjQVlp5hV7E8rhI92YaCncX/9MQl/6iZAHUs5Enulotqfd10Rnoa8/4Xm7Y0IfF
	 kCaR4j+HiSSa379zkKJU3FtriN2qM9BSa5IrcK00Os7MHhYeA9lTZWb0CegWZr26Fz
	 HufSLwbTQOXa7rUg0EtF7FE3ek/Vm26taXFn+TcnGjVKm4QOaqq51BaCAvXFngbway
	 5AgW+OKYJoMjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6236520B9;
	Thu, 10 Dec 2026 14:15:51 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:15:39 +0000
Subject: [wrynose][PATCH 3/7] busybox: fix CVE-2026-88839
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-3-131ccc42f758@ericsson.com>
References: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912150; l=2812;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=J3Hl1qvcjnStmM00DQHiuPgrcbrAVgPUm8F0Dboja4s=;
 b=yhynjyw6GAhdOZ9SuuCtwpczNVfpHqmTsk0lEHP2sVzzwZrevVaCLWka9kWNTIOCNYLrt1XGF
 Upkrldr9SGIB1vu1FgRgMCtnaZfb7h0LSYzUx+7IXPEi0K78ENByf1n
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:15:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252532

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88839.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88839

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/c2dec52d37380d27d89827cf01a770f6b3b04e3a

Tested with ptest:
Before: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0
After: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88839.patch           | 34 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb        |  1 +
 2 files changed, 35 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch
new file mode 100644
index 0000000000..c1d44eea79
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88839.patch
@@ -0,0 +1,34 @@
+From 5d45306a729f83d502cf1a844e89fac2da4b6d6a Mon Sep 17 00:00:00 2001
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
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index c84097a851..c0732e3e74 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -69,6 +69,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-38754.patch \
            file://CVE-2026-88830.patch \
            file://CVE-2026-88832.patch \
+           file://CVE-2026-88839.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


