Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21708.1796912077120241353
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:14:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=awDfiDgJ;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB37D42ADA;
	Thu, 10 Dec 2026 14:14:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912076;
	b=WDPRjLwOxr9X12Q9bQKsjeRBVbecLfyp0/eE0sSEPffeUCLn23PPkQjCb8KMzn2Wzxfe
	 WynQa5f4IptL1Al41zLraOCzeYRzo5JwePQ5qlnxgsss33lE6Hx4CqLgX+DyAUHIAe8ad
	 wPePvaR6p4mdbV4rQnHt4q+fRn02HISQoEuMlC1Qi/SEHS58i1ENysoWeYbkjTtnoyXX/
	 I5+Hmm2SqySWPiRUWU1yHiaV9LvZy2eY83M3hQ3lAilD9NiXiwKIBU/3XiVdpnKD/wFKP
	 +G2odAJtNp1JLenCGQSlikymb5MLzLBK9JoM0UbTtag1KCs9M5VKKIODDlTHkWxFhmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912076;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=agcbSTPYuGA7zMDzECygm/kT6qTTMJLPqIAX3PjOE0M=;
	b=FwRwzruazIH2FSR/p4yIaSNOnDXr8dOYlxsLI0L8bS7WNUKqeukTmonTaMtf0fqtYTdC
	 /jUk0weZFthUWO1ZtdBDJ9AwJIFW/jb6UGN0kuBsN6dc2RTZzSZRzbA/X54QTdRavQUCs
	 RlespkZi+oiOpfoDVJwKFj2WeWkj/dOiczC01TDghbxcQ3ldlbFfHU9OxWOFws/nYTMWm
	 GkVBBkTrsvGkL53ZP0DaSb4KJnjF4nTF2WqixzSzkk3y9f77BwnHpJeU8Ne5i+gZfk+g7
	 Y0Zu6tlF4lyOz+mIprGjQ2X3I+kV6ojQk7KQcmCpdyhhI2eET3DBSp/RE8gKwMrvzIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0062C1F00A04;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912076;
	bh=agcbSTPYuGA7zMDzECygm/kT6qTTMJLPqIAX3PjOE0M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=awDfiDgJkbv22TzRFU4p7c1p3TT8pAAnbNqxFcHykzvPJ87me2m0fpeW1zMqI0Xa5
	 CytM/V7ovKTAqESg0o17MQ+hVT0NXSbXjkcvv7SiaffPzNcnM2bGXw/NMj6reTj+ma
	 YaPa31wUEPQV56jpVDN7hCKdxYXLGwS8iB/GqMXkNqrLoRGNcNuFy2F2+fQROGCImn
	 LUmsVHbjxDmbPH91AnDs6zWK3wcq8nEJUQ0paIEs9bRSxFroGeCr6siX3HM4Wgk8au
	 Pq9DGPVySUtwB0GQ33KiheZ4lDm/Ew0Qwn3Mp6cX09AtA67H+XkHqcX7rH2MAAUHcQ
	 sFanx/6JXGK3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 851EE520AF;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:14:27 +0000
Subject: [blacksail][PATCH 8/8] busybox: fix CVE-2026-88834
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-8-ad6613d300d8@ericsson.com>
References: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912072; l=3807;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=vOaxd7ixbe3YNdG2qzB7Tmfk7lDuczkpAeFg5vkh68A=;
 b=rEZhhgI2hbWenjDy9xbl1z5ZHga/MWcqbn9PFE6Ncu/ZAyevkFSjJnMqDa9v5uh65v4jmkzZt
 PyYrkc/wTCJBQcJaarq9QJ2ZEZLRTj7/ZwDNXKu2Ph07Wh0dger+5a9
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:14:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252526

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88834.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88834

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/b829bba95095b87834628adb38ea14b5885c0fbc

Tested with ptest:
Before: PASSED: 700, FAILED: 0, SKIPPED: 94, ABORTED: 0
After: PASSED: 700, FAILED: 0, SKIPPED: 94, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88834.patch           | 56 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |  1 +
 2 files changed, 57 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88834.patch
new file mode 100644
index 0000000000..e395a1084d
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
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/b829bba95095b87834628adb38ea14b5885c0fbc]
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
index d8dca1a1eb..8656918ff3 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -68,6 +68,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88831.patch \
            file://CVE-2026-88840.patch \
            file://CVE-2026-124742.patch \
+           file://CVE-2026-88834.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


