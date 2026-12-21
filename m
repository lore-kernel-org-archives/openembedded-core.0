Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49586.1797858607747152662
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:10:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Mepd0kzz;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 80797443C2;
	Mon, 21 Dec 2026 13:10:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797858607;
	b=sx6BzIlV5+WJv96I7h1NE5IJ/6ycnJq+THkSWckIe4WDt3FEkQ/fiWiZIcjFOpEuQeea
	 UFzeFmJwhaYR4OZo3+nr/p1T2C9CyTYmn05DnHJsZNNEbDeYGlLh4AnADATzyeYRH6tIY
	 xBvcJ2HmQSzHsLiAyDGhjeM617uiz6FYmHX0QTwWUJ/VDzo1fLVx3QWkmyk95gRzzaK/o
	 3MgN4AEzskNWM08TWJ8Hhe/nOiRxK9OC42Wo3yeaZ8hTtRo9eDbER65PMNKjXg5oQ5a1C
	 LiGUtG3jtwXb7m8z7cfN+L+33mYQqo8jqqVDG5NlxCGKmKqArjZpL6zkWSI+m88arfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tSInlWvUn8A4Dh/zNWNP4XQrULAHRpb8GOV37tDciSI=;
	b=GBM3UOOcemVJExaSPcKQZ64mfocBIy7jvF+U2bS6oDJMztgcdb9GF5g6mkE8Ngm2XJRD
	 7jhl29RqQ76zHBAiHfPr5F+hRJNQHaN1KJOflaqCbVfJ8FC9R+9FP1sMTiLSOFr9mp6na
	 nnuGzjt4wpEAiewwER/lG6xr9V+JekySA+10hBoHH4mxbFlXXw8QrDXyq1C6nFBVW6I/Q
	 Az1SnU6GcTc4ZCnFUg35+4xtBS2gID8eDammd5FZ80ERNsPmrHHTJq2Y56FdHO+1zpqkW
	 AJT9Z35NfkWYxT+0FP3/r2JsI7/8f8mr5a+rvjLl0OMfzq5eKpVzf/GiIkDHC73mtjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A68E1F000DE;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858607;
	bh=tSInlWvUn8A4Dh/zNWNP4XQrULAHRpb8GOV37tDciSI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mepd0kzzndCCWQ84aZoRg4iSjeTP5tn375RCfuDfzWNvmJ4cWDmx9lQKOmZOaOala
	 MIO96X+nKR0oWfIxS7Cgn6DSEv29MthCz9/anR97ITw9iBCfqEftrDUpbayI0bn85M
	 P+Iapmayu7sJL3D61mwthQP7fedaKap5Ms74bifmVZb/5VKX8ioaFQCOlOsroPqZPu
	 AjVj/ExiqSemzoeFWNFZSZGRS1yf8xAiTZsxP8dk73OoFSc0/dJ6flpg5X04iLBd0k
	 9aWPCnKTNbmB0dEAhPDQianXjrwTirhJotlcqTt3DzloTiSkwtBx2BYzQoBYdSHr0h
	 +2vWjK5HopQLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04D6B56261;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 21 Dec 2026 13:10:00 +0000
Subject: [PATCH 6/8] busybox: fix CVE-2026-88840
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-busybox-cves-v1-6-a81b58ff5f41@ericsson.com>
References: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
In-Reply-To: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>, 
 Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858603; l=3456;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=7dLZFSUZHuRbuQeZpbVPvBvdL9onjavKj5eBohq6DvE=;
 b=Pi22UyI55rMbbF7sQBya2MNZBnPxaOsakUEvuo5gA49FJVVaOlUF1afBe5AhgiWejNZaIR+Lk
 7DH7hAPAKEvC+mw6zHWW1mZpy8YLxZNxouMkrok5QGeESWjc0OsFhYH
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:10:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253463

From: Daniel Turull <daniel.turull@ericsson.com>

Backport the upstream fix [1] for CVE-2026-88840 [2], a pre-auth 1-byte
heap over-read in the TLS server: get_client_hello() reads the
compression-methods length byte without checking that any data is
left after the cipher list. The Red Hat report [3] identifies this
read; [1] makes the length check require that byte. The server code
was added in 1.38.0 [4], so this version is affected. The
CVE-to-commit mapping is also recorded in the NixOS tracker [5].

Tested with busybox ptest: no regressions.

[1] https://github.com/vda-linux/busybox_mirror/commit/e97224f8fbad11a4d00feaec3391c27ed773f147
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-88840
[3] https://bugzilla.redhat.com/show_bug.cgi?id=2531354
[4] https://security-tracker.debian.org/tracker/CVE-2026-88840
[5] https://github.com/NixOS/nixpkgs/issues/566430

AI-Generated: Uses Kiro (commit message only)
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
index f24c741af2..178194846a 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -69,6 +69,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-108119-01.patch \
            file://CVE-2026-108119-02.patch \
            file://CVE-2026-88831.patch \
+           file://CVE-2026-88840.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


