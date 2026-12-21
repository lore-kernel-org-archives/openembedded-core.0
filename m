Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49591.1797858608984377946
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:10:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=SX/7Rb3Y;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5771361EDA;
	Mon, 21 Dec 2026 13:10:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797858608;
	b=gURrTkXJPGl7Y1P3FOEvDWON1Onz73P7J40kIIqgAsuSfvIIeWeBjy5oobUQrWzi2K3g
	 L4SksNhDywEZpI78S9ozAIbCo8Fp1z6PipbxmU8pAKV2/dl98bSLJtqHf4Dqipp321DeZ
	 LJ+K8R60MfglMO+U9ir9g7J1eygPa8WY+SLUhxgbGTG5kkN95/rxFyqQhD2BVoT6nCqZw
	 tz1VriJyb7TvVp5ZnYR+fu9b8zIYj0Nv/YQobXPX9nCRAFf7G+PMZXKan2cbIzWGFk4L+
	 qdcw7IfXcGjhPElJ+EIf/rNAO0RKxg8VlzgsCbEOjR9vL+cNunNXJ4ZniJhU6xZLR6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858608;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JcsXscASeUw9pfgyyprhO6EqSY+h0e8HwE0jdb+edtY=;
	b=kSZDuGTqWrtAjXX/0BlxqOoA4yYp4vazl60Gx6O76BF32hVr/o6+tkFYrplYNzG6dA16
	 JsB4VprtQPEdFYhLTwtlkGN7iCwsqgY2R9kgVRH6AgnGr/dc/nlLg2kDHlCnoSOEA9HJt
	 9ZF8/DgAcByOK8mRZ1IDgU7SjHOTQ9yBy8EHSvRBdv7WYD5O/ohDjFk619trhAXtm8BHN
	 GphAGFNrpZ7TPLr+/myGKhRSJyGMwFzeWD1eUQOAL7Ul7BJEjERN/QYLegktsdAHeXDD+
	 LVDpzO28ZnNR8Is7NKUoMdEbA0JQTasdbyBVXV6cM2h15wzFBqa8TZlxmz9qLaN/0cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E9BA21F000DB;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858608;
	bh=JcsXscASeUw9pfgyyprhO6EqSY+h0e8HwE0jdb+edtY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SX/7Rb3Y+m8y7BiIxK3p4cmLB8rURxojo3Mz37bZolVK1Me6aQIbIjyFBl83uCfxn
	 qZ0n3Pjx0UZsXXgETEvbvKHqxfhHqje4+VDIyIQdQQHRPr6siVj7DjhRMMMxwLUI3l
	 8SnehcOWfRlfAmlSPzHo9ynYd31E8Sr3Q9VTzQNqNUp1ghLn2kaye7At/7Mw1f6K90
	 S2H1TvHI1CnPhPUMwjNoaeSW/a7AfIOsDpRNJCTVGH7ObwaG8s46bCdFHS4WRqD0j9
	 9Fy74HeL8nLyGmRRIz/oOh3gFeiGn9bVOszCgEU7F/OdOZWMsHgU4bdn7HgEfzSqRn
	 U2GbVgHvhtQ+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7712556267;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 21 Dec 2026 13:10:02 +0000
Subject: [PATCH 8/8] busybox: fix CVE-2026-88834
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-busybox-cves-v1-8-a81b58ff5f41@ericsson.com>
References: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
In-Reply-To: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>, 
 Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858603; l=4466;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=ym7CNHec2ha4fzea3/OSeQ3Lq6LHhe3iADTPPFew/jU=;
 b=H6tvTrj6gMLnOccwNOhEX/50pCNAyyfdOAUI9jEbEhoJJ8SWUax1ekr2aZ/FsrIziUR2jjk5k
 hFJ3EV5MnVnBx5qUt5NK2J9IKUs372pME1Efh6ujwBDI3Al6CfIUVla
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:10:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253467

From: Daniel Turull <daniel.turull@ericsson.com>

Backport the upstream fix [1] for CVE-2026-88834 [2], a user-existence
oracle in httpd basic auth against system passwords: when
getspnam_r() fails, the "x"/"*" passwd placeholder is still checked,
so existing and non-existing users fail differently. The Red Hat
report [3] attributes it to the missing else after the failed
getspnam_r(); [1] skips such entries. The CVE-to-commit mapping is
also recorded in Debian bug #1150941 [4].

The patch context is adjusted for 1.38.0, which lacks the yescrypt
($y$) check present around the hunk upstream; the change itself is
unchanged.

Tested with busybox ptest: no regressions.

[1] https://github.com/vda-linux/busybox_mirror/commit/b829bba95095b87834628adb38ea14b5885c0fbc
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-88834
[3] https://bugzilla.redhat.com/show_bug.cgi?id=2531348
[4] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1150941#12

AI-Generated: Uses Kiro (commit message only)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88834.patch           | 56 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |  1 +
 2 files changed, 57 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch
new file mode 100644
index 0000000000..cb0ea3e695
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch
@@ -0,0 +1,56 @@
+From 8be385fb3a1fc742cc496256be395a555dfb50db Mon Sep 17 00:00:00 2001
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
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/b829bba95095b87834628adb38ea14b5885c0fbc / context adjusted: 1.38.0 lacks the yescrypt check]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ networking/httpd.c | 10 ++++------
+ 1 file changed, 4 insertions(+), 6 deletions(-)
+
+diff --git a/networking/httpd.c b/networking/httpd.c
+index ad59493d7..76594b013 100644
+--- a/networking/httpd.c
++++ b/networking/httpd.c
+@@ -2173,7 +2173,6 @@ static int check_user_passwd(const char *path, char *user_and_passwd)
+ # if ENABLE_FEATURE_SHADOWPASSWDS && !ENABLE_PAM
+ 			char sp_buf[256];
+ # endif
+-
+ 			colon_after_user = strchr(user_and_passwd, ':');
+ 			if (!colon_after_user)
+ 				goto bad_input;
+@@ -2228,8 +2227,9 @@ static int check_user_passwd(const char *path, char *user_and_passwd)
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
+@@ -2242,9 +2242,7 @@ static int check_user_passwd(const char *path, char *user_and_passwd)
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
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index 55f2477c72..2ebc81b553 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -71,6 +71,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88831.patch \
            file://CVE-2026-88840.patch \
            file://CVE-2026-124742.patch \
+           file://CVE-2026-88834.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


