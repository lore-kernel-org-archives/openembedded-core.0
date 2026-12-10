Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21572.1796912076019198857
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:14:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=UmUa8Mpf;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C10A5434DE;
	Thu, 10 Dec 2026 14:14:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912075;
	b=SfL0HFtqkV4jvfbMbF8b2eyqCWF0X88+vJPvGNJrcWvh1OlJD995/wPlbLbn0WikLfkk
	 ySdhSDUuvtisgMQvmn6/8knV++vpGbbKpsaeII3W3t1sd6AxElaoViPM2YvADUnr68iye
	 IHj8Klb8TRTQQ7jx9xlhCNXwXgOVPlu/XIuco86fgMpAzqEeoRO/Qw14VOgyA+n+02j8p
	 zC7V0bHf5J6ztbjBeMXUsDSBDTnzuw0rAm6MbGmoM2fFYLKTiOgQecXqPm9xcDksgjuzo
	 TDj1GO97kSvy//avJIZsScM0jHE2Apk+6moHLOlnfstG9nPgiclrGy8sJUEAiMdQ3gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912075;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VQRBbZ45YdRo3sz/Pj8x8+AXM8A1OIwvUcvKQnA/T5c=;
	b=ahupVHF0v1+xqSR5sqgmNGJSzITUMTc55rHFA7lw+XQz/U3Jp962CzK2i5/7f1YX1jUH
	 RfJ8yo7tV1X+W/CbsRadawR2raJKTYm0RkIgEtRBGyKETPlkybhiCMfeDb3sCCmjN3745
	 7Jk1YpU6PYH4PgZiio5vHApOcGLFMVbNCGrZP0lDIv3eRDhbHbTr6jESDsf4iF7BADG/s
	 XQb3c2LHVEBgnt2vlrOrK27jnxOWbxNIdquAd7HJboDDQhdT5GqHBetqW8XSYVz4nWCTv
	 h97G3Au9SZeZ+WqM4AGDomcQPJJ9MfwD/3QEwPptvcjevVQKEnU7E3AJdjUr8SIqq/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A13F11F00A07;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912075;
	bh=VQRBbZ45YdRo3sz/Pj8x8+AXM8A1OIwvUcvKQnA/T5c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UmUa8MpfkBRHwmu8iQYKyi1kSCTgIimE4w1Oz6RywKV7zuneC+aJyuEU7PPxMFUAw
	 0iZZhudgebFYbCBTn33rEAFF8cZrnComvakOG37AVXR4AvQmtBw2BOw0EdnDreq/5H
	 LfpJyvRRBnHqQq1Z7QRIpcJWZ20/zytE/w4anbrb58tAzxk9UbJ2jAuJgN98TB9QlC
	 T2MlEV739Lkh8eDJav+vGAcHKcTV9/bNt2N1aDaQCxi1b7k3ohj9RZyDlrUJoDWGnE
	 +IqEpYwqkC6mPt3G3cJ/TRCpeoZf+1yIrklntRBdAcNuzTX6L5/J8qOeUK21JzftAy
	 OsdJzKRYfqlMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C4FF520A8;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:14:25 +0000
Subject: [blacksail][PATCH 6/8] busybox: fix CVE-2026-88840
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-6-ad6613d300d8@ericsson.com>
References: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912072; l=2917;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=iE4ZDcCF7rWQjkzcDtNUV2eUL/UNTC8f4snu8eaY4qg=;
 b=mc1amuBoGhRobw/p0ASpRfaxGknWHEfDvIR4y0/N4svpb3y9MU9RkHtceeXcflnuNO/2TX5XL
 0n8mJg9cvXiAIVF9lLwO8cBK0qxrxMyyiRus11/erdHz1l6akQmC8yM
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:14:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252522

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88840.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88840

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/e97224f8fbad11a4d00feaec3391c27ed773f147

Tested with ptest:
Before: PASSED: 701, FAILED: 0, SKIPPED: 94, ABORTED: 0
After: PASSED: 701, FAILED: 0, SKIPPED: 94, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88840.patch           | 39 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |  1 +
 2 files changed, 40 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88840.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88840.patch
new file mode 100644
index 0000000000..a90204dcc7
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88840.patch
@@ -0,0 +1,39 @@
+From 351e247b0d87ff804aacda2293a59590f051292c Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Tue, 22 Sep 2026 02:38:38 +0200
+Subject: [PATCH] tls: fix off-by-one access past the end of the received
+ packet.
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-88840
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/e97224f8fbad11a4d00feaec3391c27ed773f147]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ networking/tls.c | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/networking/tls.c b/networking/tls.c
+index a75642045..6ae51244d 100644
+--- a/networking/tls.c
++++ b/networking/tls.c
+@@ -2467,7 +2467,9 @@ static void get_client_hello(tls_state_t *tls)
+ 	p += 2;
+ 	len -= 2;
+ 
+-	if (len < cipher_list_len) {
++	if (len <= cipher_list_len) {
++		/* The "<=" is subtle: it aborts even if we do have cipher list,
++		 * but have no compression size byte after it */
+ 		bb_simple_error_msg_and_die("malformed ClientHello");
+ 	}
+ 
+@@ -2522,7 +2524,7 @@ static void get_client_hello(tls_state_t *tls)
+ 	len -= cipher_list_len;
+ 
+ 	/* Skip compression methods */
+-	len -= 1 + p[0];
++	len -= 1 + p[0]; /* touching p[0] is allowed: len was > cipher_list_len */
+ 	p += 1 + p[0];
+ 
+ 	/* Parse extensions if present */
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index fc300ff53c..e1fe7522b4 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -66,6 +66,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88839.patch \
            file://CVE-2026-108119.patch \
            file://CVE-2026-88831.patch \
+           file://CVE-2026-88840.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


