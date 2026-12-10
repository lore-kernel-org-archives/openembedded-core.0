Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21733.1796912154507749165
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:15:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=ZVrSPOSE;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CC5843C8D;
	Thu, 10 Dec 2026 14:15:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912154;
	b=em1d7hdOEVK8sHH1elWwf+DeVploapMcvfBtUBbm8l8BoUKj7lQKKRHTnXtPmoqcJ+7x
	 56T7fQK3IEipwhq/DKHb7uOQkeRz62Zy4SlgU4k5p1wYVKw5vRQ3U7Vj/ly6nGlPcgCP8
	 bbbD3orSdFHnmU58TWvIIYRVtZJNMOtz//kycx8uAhQA3SXlhqZBxGNcu0GbUr5foWzIn
	 YXS8OCR8bwzjxeVtmmoLnsPy9t2xAyBTEUAIfMDRY5JllXbzxZPhb4xWXiS25ILhUy5EC
	 NnUaTqD2T45rGA/O5Oq82CDl2XAr4wJlzs2CrfPs/12SQYl6+IKBdQpKY9kOVmVWzCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6G1n+aP4ouPhyLaLGQmh+l4j91qn5ZEfv9HOWW/qwzg=;
	b=2en02s/2dfEriIQkTa1D9QkD93i1qBxng8XtFN8uHIqOwVc2ZN5lIcPMmu3fCRD+Jdbx
	 ZYJBUTGQt5BkUxOZcTrx7ts359yfO7IyPbRcMWWqC8Iyd9O+1eYgy/EQ0NGIfKFztR4gS
	 rk747ToiQg/0b3PuzatnS8YRgE0Zo6CI21FYoQCggvudHnNunvYFICzcVdoxgcKI+U/oH
	 pnY3vBickkv9VnxQnFLSj4p3mTIgkuWa7OK4KoEkaz3TAUb/OY4K3Uw9skGClRBE+7eSt
	 /k0FaSQ4h9u9XlfN+JlCAU56h/VD0cG7HUn3itJKS+KJf1VZ8/E0JsP95S+wgdO1fyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 163C21F00A1C;
	Thu, 10 Dec 2026 14:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912154;
	bh=6G1n+aP4ouPhyLaLGQmh+l4j91qn5ZEfv9HOWW/qwzg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZVrSPOSEIth65ELo3eVSWL1J+CcBSECbOJ/4mcEvaAetHfxlc9961Ab9OsW6V4C57
	 JGfcLu/4PqfHMgIxgWjee1Uv8A6SLtmQBa48J+uYIxxlTaiQDWEaDd52nPV2RKRP4b
	 ZK7swBhGaIC4xebhazyHcA7S+4lzIZIQxscMm4Eu8b79NF/Zk2ucF+RsiAY+aFdq+S
	 Xze70t2rnCO+jgQaN8f3mPyZkroSjvQB/GUGZTciVTs0XhR7PPHQZBTYqQlScfhIT9
	 bD6ZrPBTNWKgDz8ozT+riY3rgnI0n+ypFnSWlc4vlcXHJjPO9hlVgKWvnlTRGAU5h6
	 tMe1yPZJjlLAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96D80520C8;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:15:43 +0000
Subject: [wrynose][PATCH 7/7] busybox: fix CVE-2026-88834
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-7-131ccc42f758@ericsson.com>
References: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912150; l=3808;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=9kjAXIJ7OckrXsJDlrtINyNuLpo1aYofklyhQfOLf2I=;
 b=4UBSzKC4JWQNKmPmqPVTiBtH75UsSDoOkdH2J0kgmKg3Cf/J8LanE0a7AAH5+EFYaGeKK/U8E
 58jGkVL5ob0BOa0TD3d/rE8hRjDb/CNLY0q81Q8TLQa7P9Vju9lwLcX
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:15:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252533

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88834.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88834

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/b829bba95095b87834628adb38ea14b5885c0fbc

Tested with ptest:
Before: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0
After: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88834.patch           | 56 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb        |  1 +
 2 files changed, 57 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch
new file mode 100644
index 0000000000..2fda4f616a
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch
@@ -0,0 +1,56 @@
+From c5f773c1efff24103d3ebffbc75bf498ed1f40be Mon Sep 17 00:00:00 2001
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
+index ddcb03bca..e73fd48b6 100644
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
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index e7473e70d2..41d15980b3 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -73,6 +73,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88831.patch \
            file://CVE-2026-108119.patch \
            file://CVE-2026-124742.patch \
+           file://CVE-2026-88834.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


