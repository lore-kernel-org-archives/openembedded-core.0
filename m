Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21651.1796912323004113766
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:18:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Iy8LAorN;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDCA545AC6;
	Thu, 10 Dec 2026 14:18:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912322;
	b=0XQuFsdzq2kOE29n1GotDH02MnQ8WoACT+poNEQuOpVqnIhPNNIu0VNVIp3Wok8V7E6p
	 YX72QReOjMma2jIvNGJlYpsW/cxUpLVUIUxhA5IrbWYwOM+N4QMQ/9Of85TQsLGOo7vQE
	 Teijrwc8y9duyDApwmVnDSSOTf8FBMkE3K7q1aKcYnm97dnWT02nKZK/n4lyJcuKCQ7OU
	 /sxlqyK5y6t6IZ7ciULRbB5uIDxXUDJQnZy7c+my+P7zrBicMWp8J0kpIwWRoYVa4DI9o
	 tpMmY5nIBd7toOzV4U9/uQl2eRSJze+JUBN0XK+e2d4SsfFjY/oFmmcah7sZH0r4/rQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912322;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sH/2zrWgozX4r02+rtY84iKMVTcBOBqbRiu+EvvpBKk=;
	b=Wnv9PJMb7XObLI60FAwn+G2Q0Rpx2s1jR8d41vMVVf/P2ZY2y8/gvpNSJhPrEUOyTREK
	 zUAxYVSTe6aZtyTOIdwTW9BWImD/OJ2R31+jvGOqf25FPyiyqKTZkiPXR10dNumW42yp+
	 e6i9NVhAB7UjYhnfalIFZh71dMQF6oSV/oUKCe2ijbXNxhLvsa5iuHxQAbsB1XX/QcDFB
	 Xj7yRED20Yv0oPuqn/FyImyn0LJz3vzSeTsAI3W9uFa20cdmpErJK/uRJIL03XfxYh/90
	 Zy9XMEHnsR01bmtXCUnnTgaZpWGC9eBX+ruS6AA7VpZ0Si08/8dICNkpUMSCFeKNlbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43DFB1F00936;
	Thu, 10 Dec 2026 14:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912322;
	bh=sH/2zrWgozX4r02+rtY84iKMVTcBOBqbRiu+EvvpBKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Iy8LAorNzkuYskHjyKcIV3pyX+adT+DgsUQaXwW08BREYfJ3sOnXuMPQFKERdalH5
	 7v66ZyWu+l/L3m4bM7u2Py6sGebRRA29nWoAKknAAtKvGGiDh345tJBsWi6RTBIEBQ
	 L2A+0P3luomHY6pS1msLmqz5HE0cWXFn4LPYHgyU0Y26J8WnzcJ4AxTP33JlNK+iRd
	 AaBASe14xot3/MgJeDEnN99Lg+NiIWXYvjs9GKmz4KV5uCf+9QKuapm5lNrGW72IVr
	 2jbnaP3WN0EUMx88n8mWY1R82VFoWmlLlszJVxsoHiPb4OjpcMthIx2UzkKM0T+beB
	 9QE/YQ54bxNVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4FFE520E3;
	Thu, 10 Dec 2026 14:18:40 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:18:37 +0000
Subject: [scarthgap][PATCH 7/7] busybox: fix CVE-2026-88834
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-7-22abfadcb8f6@ericsson.com>
References: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-22abfadcb8f6@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912318; l=3836;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=/1X8k2vLD91NdQemJr7JLm0sgqLyUTwAyYF+jZxmEGY=;
 b=WZuwbHoFtrvXofhGBKTAPejlbB24lAh06g9M39pFbL/pJu5GNfEWyTs6MwKapfrkzhR7ozyIn
 Fg7fJN55Lm2CTLgwrInWtPNGxeTR1fKMFlT1NV197d+PH/tLCbHujZq
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252543

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88834.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88834

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/b829bba95095b87834628adb38ea14b5885c0fbc

Tested with ptest:
Before: PASSED: 622, FAILED: 0, SKIPPED: 90, ABORTED: 0
After: PASSED: 622, FAILED: 0, SKIPPED: 90, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88834.patch           | 56 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.36.1.bb        |  1 +
 2 files changed, 57 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch
new file mode 100644
index 0000000000..69ce722f9e
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch
@@ -0,0 +1,56 @@
+From 1c91f6239eabe669656695220dec792c685e2561 Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Mon, 5 Oct 2026 22:59:11 +0200
+Subject: [PATCH] httpd: do not try to use obviously bogus password from
+ /etc/passwd
+
+If password is 'x' or '*' and yet, /etc/shadow has no entry,
+do not run the crypt machinery - go to the next entry.
+
+function                                             old     new   delta
+check_user_passwd                                    444     462     +18
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-88834
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/b829bba95095b87834628adb38ea14b5885c0fbc]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ networking/httpd.c | 10 ++++------
+ 1 file changed, 4 insertions(+), 6 deletions(-)
+
+diff --git a/networking/httpd.c b/networking/httpd.c
+index ffc58e10b..e319b25a4 100644
+--- a/networking/httpd.c
++++ b/networking/httpd.c
+@@ -2049,7 +2049,6 @@ static int check_user_passwd(const char *path, char *user_and_passwd)
+ # if ENABLE_FEATURE_SHADOWPASSWDS && !ENABLE_PAM
+ 			char sp_buf[256];
+ # endif
+-
+ 			colon_after_user = strchr(user_and_passwd, ':');
+ 			if (!colon_after_user)
+ 				goto bad_input;
+@@ -2104,8 +2103,9 @@ static int check_user_passwd(const char *path, char *user_and_passwd)
+ 					 * At least glibc 2.4 does this. Be extra paranoid here. */
+ 					struct spwd *result = NULL;
+ 					r = getspnam_r(pw->pw_name, &spw, sp_buf, sizeof(sp_buf), &result);
+-					if (r == 0 && result)
+-						passwd = result->sp_pwdp;
++					if (r != 0 || !result)
++						continue; /* no shadow, and passwd entry is bogus one-char string */
++					passwd = result->sp_pwdp;
+ 				}
+ #  endif
+ 				/* In this case, passwd is ALWAYS encrypted:
+@@ -2118,9 +2118,7 @@ static int check_user_passwd(const char *path, char *user_and_passwd)
+ 
+ 			if (passwd[0] == '$' && isdigit(passwd[1])) {
+ 				char *encrypted;
+-# if !ENABLE_PAM
+- check_encrypted:
+-# endif
++ IF_NOT_PAM(check_encrypted:)
+ 				/* encrypt pwd from peer and check match with local one */
+ 				encrypted = pw_encrypt(
+ 					/* pwd (from peer): */  colon_after_user + 1,
diff --git a/meta/recipes-core/busybox/busybox_1.36.1.bb b/meta/recipes-core/busybox/busybox_1.36.1.bb
index 8ec7432372..eec321ab49 100644
--- a/meta/recipes-core/busybox/busybox_1.36.1.bb
+++ b/meta/recipes-core/busybox/busybox_1.36.1.bb
@@ -74,6 +74,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88831.patch \
            file://CVE-2026-108119.patch \
            file://CVE-2026-124742.patch \
+           file://CVE-2026-88834.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg "
 # TODO http://lists.busybox.net/pipermail/busybox/2023-January/090078.html

-- 
2.43.0


