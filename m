Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21597.1796912153822762245
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:15:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=lTrlvhRb;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B06E45A54;
	Thu, 10 Dec 2026 14:15:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912153;
	b=qiENAsjI3jZ7eSIHIUC4jRwRunKJFEov/OyKBoenfjCvH3BXpRzJ1Ej8LR+PSZrquhb6
	 s6myHbOMl57lE9nM4/2VpcUUjYdHfq3+KVKp7sItZnYiYBQ2kLiMM6PMFcMIwxgxgeO4y
	 +E6Ud2c1nAdxJzhAIMCHUUjJeIBMFwa9KY/K3Xu4RGjNE4sfSCaUFoxHkO44hx5+AuP6M
	 2dn42LtiUnLa1COif7I9JTF9wYKFLG6nAMnulflhBUVdxwdprX+MMKyVE3MbcLV7QSqma
	 UZeomtI21m1aaF9qpQBp5TWVA7/nDRc2yKENq0HzYnnmcj7mhE1J7LfpcAvgBIZoasg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912153;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=woXM+xMyechYz9t+6EzCL5a9PDibtxr879gOxPrbBzQ=;
	b=Y39kxZl/9vs5/SscC+ilwQrkHoxcfqbRR6vyHCwnE1LQv6dm0Z1PXJlgBpQ4f5CcwMML
	 uWVOdkrxHSj6vPwcyxIgD1C8+6i4q19TuMWz8CDMBHvCFiw3WgW16MXwEHcu2/UQXElCm
	 ktNRYYUFLgAJt48lq72E8iB23BiVfJ5+dMserQJTCfXb3Dcy0q2LF0rDSxWcK432Htbr/
	 FrqN/UVWgWyOj1sd7EDgK8l+A9bs/siVOFk+YOvNlXaRYxm/u8hwTXywgVMACp2PcSdSt
	 nSFgOVIuhLwXJoOUc7/7pX65b+CdwnvEjLKqncs5ged9Z1U5ER34wb2BD8pJ14fZhfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7220F1F00A13;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912153;
	bh=woXM+xMyechYz9t+6EzCL5a9PDibtxr879gOxPrbBzQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lTrlvhRbA9YugrbgQSpU9YiS/09uMwpZqRjkG+nYlQ25X2ChKcODrVBmegLmPYN7h
	 I+nn0TEX5zr4PBP40BXX6aH1KyRyWVwv3qCY19NYFhM/w4+hxeQZDnn6A8g3uS7J6r
	 jaPNOCaf4MTow7Br/Cvv6Henq2Vxz8DT306N3ZLyfK1Sd233QVWmGy3gzLzqXuWuMn
	 cydEmiILrnjalEJRxbMYkbhWv8YVmKfjAH2Yg5oszSQ96eLEza2MaUdraKLfImia35
	 VtBIOi57GPv7PXQRi018L3AhFIveyotNJ8WSXMLBCnqW5/xTqymEDfDTImWChkfuQf
	 f8lqSHtKmw4ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 031AA520BD;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:15:40 +0000
Subject: [wrynose][PATCH 4/7] busybox: fix CVE-2026-88831
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-4-131ccc42f758@ericsson.com>
References: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912150; l=6735;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=EyI0I7quMLYcyCq8bWPGrwRMCgrJXd5yxCprU5whN8I=;
 b=RpPAIPxkLy5G5Z79H2YpeqRJro0VXT5CbGvfbE1noWl8pm3sHqaYenvfmUYBixV5XfkzUKoWC
 vvDgOxQHC28DRSopu9wqV41W+97A+qVuX8+N1Ir28MvkwEMozISrQvT
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:15:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252530

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88831.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88831

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/339e3c62f5bcf252839c8abca5325f48a22f21aa

Tested with ptest:
Before: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0
After: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88831.patch           | 138 +++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb        |   1 +
 2 files changed, 139 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88831.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88831.patch
new file mode 100644
index 0000000000..5610b6dbd8
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88831.patch
@@ -0,0 +1,138 @@
+From eb5a3f494dd5b910cac4bf66630da07f93522e85 Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Mon, 21 Sep 2026 04:40:37 +0200
+Subject: [PATCH] httpd: fix handling of "D:1.2.3/999"
+
+An error in allow/deny rule should be interpreted as D:0/0
+("deny all") but was interpreted as D:IP/0. Fix this.
+
+function                                             old     new   delta
+parse_conf                                          1323    1330      +7
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-88831
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/339e3c62f5bcf252839c8abca5325f48a22f21aa]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ networking/httpd.c | 32 ++++++++++++++++++--------------
+ 1 file changed, 18 insertions(+), 14 deletions(-)
+
+diff --git a/networking/httpd.c b/networking/httpd.c
+index ddcb03bca..76e0bef28 100644
+--- a/networking/httpd.c
++++ b/networking/httpd.c
+@@ -41,7 +41,7 @@
+  * H:/serverroot     # define the server root. It will override -h
+  * A:172.20.         # Allow address from 172.20.0.0/16
+  * A:10.0.0.0/25     # Allow any address from 10.0.0.0-10.0.0.127
+- * A:10.0.0.0/255.255.255.128  # Allow any address that previous set
++ * A:10.0.0.0/255.255.255.128  # Same as the previous
+  * A:127.0.0.1       # Allow local loopback connections
+  * D:*               # Deny from other IP connections
+  * E404:/path/e404.html # /path/e404.html is the 404 (not found) error page
+@@ -63,7 +63,7 @@
+  * Deny/Allow IP logic:
+  *  - Default is to allow all (Allow all (A:*) is a no-op).
+  *  - Deny rules take precedence over allow rules.
+- *  - "Deny all" rule (D:*) is applied last.
++ *  - However, "Deny all" rule (D:*) is applied last.
+  *
+  * Example:
+  *   1. Allow only specified addresses
+@@ -345,8 +345,8 @@ typedef struct Htaccess {
+ /* Must have "next" as a first member */
+ typedef struct Htaccess_IP {
+ 	struct Htaccess_IP *next;
+-	unsigned ip;
+-	unsigned mask;
++	uint32_t ip;   /* host-endian */
++	uint32_t mask; /* host-endian */
+ 	int allow_deny;
+ } Htaccess_IP;
+ #endif
+@@ -592,11 +592,11 @@ static ALWAYS_INLINE void free_Htaccess_IP_list(Htaccess_IP **pptr)
+ #if ENABLE_FEATURE_HTTPD_ACL_IP
+ /* Returns presumed mask width in bits or < 0 on error.
+  * Updates strp, stores IP at provided pointer */
+-static int scan_ip(const char **strp, unsigned *ipp, unsigned char endc)
++static int scan_ip(const char **strp, uint32_t *ipp, unsigned char endc)
+ {
+ 	const char *p = *strp;
+ 	int auto_mask = 8;
+-	unsigned ip = 0;
++	uint32_t ip = 0;
+ 	int j;
+ 
+ 	if (*p == '/')
+@@ -634,10 +634,10 @@ static int scan_ip(const char **strp, unsigned *ipp, unsigned char endc)
+ }
+ 
+ /* Returns 0 on success. Stores IP and mask at provided pointers */
+-static int scan_ip_mask(const char *str, unsigned *ipp, unsigned *maskp)
++static int scan_ip_mask(const char *str, uint32_t *ipp, uint32_t *maskp)
+ {
+ 	int i;
+-	unsigned mask;
++	uint32_t mask;
+ 	char *p;
+ 
+ 	i = scan_ip(&str, ipp, '/');
+@@ -652,15 +652,16 @@ static int scan_ip_mask(const char *str, unsigned *ipp, unsigned *maskp)
+ 			/* (return 0 (success) only if it has N.N.N.N form) */
+ 			return scan_ip(&str, maskp, '\0') - 32;
+ 		}
+-		if (*p)
++		if (*p) /* 'xxx' had something apart from just digits */
+ 			return -1;
+ 	}
++	//else: i = "automask" (the count of explicit IP components: "10.0[.]" = 16)
+ 
+ 	if (i > 32)
+ 		return -1;
+ 
+-	if (sizeof(unsigned) == 4 && i == 32) {
+-		/* mask >>= 32 below may not work */
++	if (i == 32) {
++		/* mask >>= 32 below may not work (according to C standard) */
+ 		mask = 0;
+ 	} else {
+ 		mask = 0xffffffff;
+@@ -828,15 +829,18 @@ static int parse_conf(const char *path, int flag)
+ 			if (scan_ip_mask(after_colon, &pip->ip, &pip->mask)) {
+ 				/* IP{/mask} syntax error detected, protect all */
+ 				ch = 'D';
++				//bb_error_msg("ERR");
++				pip->ip = 0; /* could be set before error is detected - zero it (again) */
+ 				pip->mask = 0;
+ 			}
++			//bb_error_msg_and_die("ip:0x%08x mask:0x%08x", pip->ip, pip->mask);
+ 			pip->allow_deny = ch;
+ 			if (ch == 'D') {
+ 				/* Deny:from_IP - prepend */
+ 				pip->next = G.ip_a_d;
+ 				G.ip_a_d = pip;
+ 			} else {
+-				/* A:from_IP - append (thus all D's precedes A's) */
++				/* A:from_IP - append (thus all D's precede A's) */
+ 				Htaccess_IP *prev_IP = G.ip_a_d;
+ 				if (prev_IP == NULL) {
+ 					G.ip_a_d = pip;
+@@ -1921,7 +1925,7 @@ static NOINLINE void send_file_and_exit(const char *url, int what)
+ }
+ 
+ #if ENABLE_FEATURE_HTTPD_ACL_IP
+-static void if_ip_denied_send_HTTP_FORBIDDEN_and_exit(unsigned remote_ip)
++static void if_ip_denied_send_HTTP_FORBIDDEN_and_exit(uint32_t remote_ip)
+ {
+ 	Htaccess_IP *cur;
+ 
+@@ -2184,7 +2188,7 @@ static void handle_incoming_and_exit(const len_and_sockaddr *fromAddr)
+ 	char *urlp;
+ 	char *tptr;
+ #if ENABLE_FEATURE_HTTPD_ACL_IP
+-	unsigned remote_ip;
++	uint32_t remote_ip;
+ #endif
+ #if ENABLE_FEATURE_HTTPD_CGI
+ 	unsigned total_headers_len;
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index c0732e3e74..6fe8439146 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -70,6 +70,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88830.patch \
            file://CVE-2026-88832.patch \
            file://CVE-2026-88839.patch \
+           file://CVE-2026-88831.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


