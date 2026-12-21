Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49590.1797858608832215241
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:10:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=fSSvLb8D;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FE1861ED7;
	Mon, 21 Dec 2026 13:10:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797858607;
	b=BEKfUHYw7tDR8DPgKlDkaEE1u1fDbw7WOdF/XBjxM7Gy9pwiJOLixLxs0vxVddb6JHdh
	 pBnJlZuit49f8sahjGsWfnPirbgdMirp9uDeuq2HI4diF3RQRDKVCrIN1S+7o6222i0er
	 vGQmgnd1ndenxpGLvOJzAHPgL0kgxWeWIEupT6EFqfMCMxNeTS49mgasYqvZEDyo5U6qE
	 Ff8iX3QiZVfDHJerFcrbeFKjSlk48cCYlunjaq1e/nx9PkBicjToSJyFAJOn+2xO2Knvq
	 aPEpTKPo1c8ca5VW0Xcyf7fSiIDa8AXLuZRkOb2ZBFFqjSUPX3KAib0tNSj64YhK6Fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dIgQnb+013Sj3JsWeZr2ZERaISRWFlgUlceKArcF2Yk=;
	b=Hcmi/Led1i6EqelWfXkgpQMsk84wUqpNbiWQypztUNLw3GU52rkUT/k6c5jGOy/6Y4mB
	 MgX94SI90Oi9+yfSha5f1xnY2W+Xf+pzh2hK+w299s2dmIIi8iPezIpK+tmpnyT7wYymO
	 M51knE3v+SA+FB9RwR/MbfnaHBsQ8RNl0I9kzmGF+OQr9ZXjaiTU+MM6HSQVFFeqpOBJA
	 +1xN48SX+MyCzPww+RRv313J8/enQnOeKSS3mN08eu9gKmWATy1Jn7H4lNdXB4hhmldFE
	 moAhjfQ6CSODT74EmrqG3YfE0GKzwKRx6/uIIssgYQW95yOLxgV8Xyfn0t1UbHSZcfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5787C1F000DA;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858607;
	bh=dIgQnb+013Sj3JsWeZr2ZERaISRWFlgUlceKArcF2Yk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fSSvLb8D1A3wFKsUeGCaz22QDJTPj3Re3497jHHJ/nS6BkeyRVbv36CFsyXcSCW3y
	 1RiD/VQY2qpmbSRaOOPnRDTZzAS/9giVj7aSPqQO2z5G8aNDZwO0q4750Q0CPYG51e
	 EUxbJjFQqUTrggDTh0eju91ixE4WIsKWsiaRCgVSZuCulOpgvnm9RnqsvtXoRS8WX8
	 opsYqEooTI/N6ntzLx7KKd5NODsptn7nnpw4H5MnbEXI2/7Ut7evyJhy3MD+iDNDHE
	 6nkevdJybm/RaQI9ctulzudJhCdFP27PpKFlyAAbon9q6+w3pw1RLGMCG1NkTM9dRG
	 fhE1Xihyo7w7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAD275625D;
	Mon, 21 Dec 2026 13:10:05 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 21 Dec 2026 13:09:59 +0000
Subject: [PATCH 5/8] busybox: fix CVE-2026-88831
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-busybox-cves-v1-5-a81b58ff5f41@ericsson.com>
References: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
In-Reply-To: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>, 
 Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858603; l=7272;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=sIyYdXXdWkirZ2BpBG/a/1Dx+1p3MCoJ8CDH0RUkpck=;
 b=t3jfU9PikHBLQ2x9sgnOz8dKdBr+4MzRbNARHWtNQfaTaFlWBpVaZZ76FGTzUS7BGSeiZ4uzk
 iBCDte/GK4fCnNV+8A1pb1X4nKzXDicxPVFXCWFo8/G+DeBEqKnodJH
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:10:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253466

From: Daniel Turull <daniel.turull@ericsson.com>

Backport the upstream fix [1] for CVE-2026-88831 [2]: an httpd deny
rule with an invalid CIDR prefix such as "/999" keeps the parsed IP
with a zero mask, so it matches no client instead of denying all. The
Red Hat report [3] describes the "/999" case; [1] ("httpd: fix
handling of "D:1.2.3/999"") zeroes the IP on parse errors so the rule
becomes deny-all. The CVE-to-commit mapping is also recorded in Debian
bug #1151049 [4] and the NixOS tracker [5].

Tested with busybox ptest: no regressions.

[1] https://github.com/vda-linux/busybox_mirror/commit/339e3c62f5bcf252839c8abca5325f48a22f21aa
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-88831
[3] https://bugzilla.redhat.com/show_bug.cgi?id=2531346
[4] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1151049#12
[5] https://github.com/NixOS/nixpkgs/issues/566430

AI-Generated: Uses Kiro (commit message only)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88831.patch           | 138 +++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |   1 +
 2 files changed, 139 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88831.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88831.patch
new file mode 100644
index 0000000000..8a3babd677
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88831.patch
@@ -0,0 +1,138 @@
+From 17349ae6d43e7a737bd2e543b569cbf68f80bf54 Mon Sep 17 00:00:00 2001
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
+index ad59493d7..bc446a838 100644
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
+@@ -381,8 +381,8 @@ typedef struct Htaccess {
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
+@@ -653,11 +653,11 @@ static ALWAYS_INLINE void free_Htaccess_IP_list(Htaccess_IP **pptr)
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
+@@ -695,10 +695,10 @@ static int scan_ip(const char **strp, unsigned *ipp, unsigned char endc)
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
+@@ -713,15 +713,16 @@ static int scan_ip_mask(const char *str, unsigned *ipp, unsigned *maskp)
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
+@@ -890,15 +891,18 @@ static int parse_conf(const char *path, int flag)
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
+@@ -2045,7 +2049,7 @@ static NOINLINE void send_file_and_exit(const char *url, int what)
+ }
+ 
+ #if ENABLE_FEATURE_HTTPD_ACL_IP
+-static void if_ip_denied_send_HTTP_FORBIDDEN_and_exit(unsigned remote_ip)
++static void if_ip_denied_send_HTTP_FORBIDDEN_and_exit(uint32_t remote_ip)
+ {
+ 	Htaccess_IP *cur;
+ 
+@@ -2337,7 +2341,7 @@ static void handle_incoming_and_exit(const len_and_sockaddr *fromAddr)
+ 	char *urlp;
+ 	char *tptr;
+ #if ENABLE_FEATURE_HTTPD_ACL_IP
+-	unsigned remote_ip;
++	uint32_t remote_ip;
+ #endif
+ #if ENABLE_FEATURE_HTTPD_CGI
+ 	unsigned total_headers_len;
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index b49a13e48e..f24c741af2 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -68,6 +68,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88839.patch \
            file://CVE-2026-108119-01.patch \
            file://CVE-2026-108119-02.patch \
+           file://CVE-2026-88831.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


