Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8405.1796855591029103264
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=k9ukux6M;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e3b22e971so821666f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855589; x=1797460389; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9qym8gmPTba1i/owji8IckOyu9xyQV7H0kPRpmFTUC0=;
        b=k9ukux6M43jKmVDMoj265VWPLDXlyvca69McPWo7Mdxm8UURooEPZGOzbdh0uAYa6W
         lNgx1A0EMLVz3R/7kYJ8/43AFKBawy8HqP0PvUPC21XihULoDPfbIN3AMblZb6NVDe8l
         5AwNZozX/tzjtijQvfLs1WCRC4vsIhYlPHl2i+pwNKRvl6qK3zYFVqqCgM1mTtn3ehTH
         T6MECzEYnJpn6felFTZLINzww//r/mo4a9B9c3sRI4CR9SMtctXNCK5Gw/L8ByNA65gs
         YQdCxK+pmTGt1I/GrEGhkJRLrKhsi5zzL2q70dNrIi8nv/mKbkKu8yQ13L7GBLzu3l1G
         Jknw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855589; x=1797460389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9qym8gmPTba1i/owji8IckOyu9xyQV7H0kPRpmFTUC0=;
        b=h+nenMbdBooL412kXKekXuhB1DXwbiawqkoY34kwp5OS1WqI8Alt5j6e3Smk6O8cCN
         RpBMc1BHV13haOfXWaeusYxW5wYlig04WZch6yvHdGhLv6RDF2k/TQu9GRm3jOkLVHNx
         h6lQz4u5tft/+xnSL4dxPOn7qQT4x/1Gov8BtBj99NtZQqIyL548lubCxOmf3zdWvujA
         MKnLvkLUWGttmu68pDtCW/enbadoQGV7gQl35RyqL5YrgJDAJ+56ovWpYXeIMUF78efO
         o7Pl56KllhreKYiPaxjqAAxXEyijedtOiUUxaLa4Unjqftchna8f7VPPhMYFaBUoqT4D
         C3Fw==
X-Gm-Message-State: APuU4Z/YjQAAeeU8yR4Nt8ehWdbqtdSIDE+Upgl4A8wM7+ylox++eRdH
	YLQ7deYx56qL5UGajB3gRtP9DuAlufTLHppqjvNwrOAfRVgwpMRFWGPBhpY2mKUUJcdM4NOoLa+
	ceqQm3t0=
X-Gm-Gg: AZFdTZcdFjPpYP+FQMHr9LH0MZ4Qalwl5gvcR2y8XqOQ3bLIlQCPb6X1afa3ReKny2z
	UkdfMIzqjKXhOIbHMWE9eNdHwc9mWE0UNIjtHlNp2ROjfCygcaUEn6oXFvxEwChpKaGV1K/JY83
	P9pdbMtcUTc/LpeiZqlqF4/wCXUtYrmjc2Ah3YgcsSMcxQwK2yZrYiUMIoOQUsCkr7Zqtkl5fNV
	R7UfJVSDV4ZImq8xmknefkfgnK1P8aAAzgBnfUR9rtBIysgbIIaQuwx+cxmWl4uKn141KN6H6GP
	42LFxtrjLq+IPbZFCMji4lQe3wbj33P7NZRgCeYee5rIgecUyoLsclRTzOoTvfNseucH3IySyLM
	hQPkY88j+6e3CMDjxWOnzU77cKYkkc0mRyVpUc5EguzZZMMDfV43i9BiQw7n/VClRB4NUFvlHoV
	WngHETGx9GzxHGEyAEv7UZTKCpexS6b9iDkFNguT7YJb7r1/Kg5UhgxtWF4ymN70fwEnScdFMGx
	wDxuAzE9UGkVB2MDJga9+ThzlVLTwbzvy1M1ruOyivaNuTPXaMxJGNcKNg3Mu8jmjDKiSBOAn0C
	/rUVlZPO1x+YMqGIfujFCFR2Pa9CRCRWvkaLcYw5i0gqrjIbMYmLp+MYibwaBweqHdBgg8uRzkF
	u4rPZqLQLnjcQYWSSqkcdfXellz9XOGHf16aCAiFtBWFu/WqdCQ==
X-Received: by 2002:a05:600c:4694:b0:4bb:f078:9a47 with SMTP id 5b1f17b1804b1-4bc0ed114f1mr74498325e9.17.1796855589482;
        Wed, 09 Dec 2026 14:33:09 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.09
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:09 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 59/76] busybox: patch CVE-2026-136411
Date: Wed,  9 Dec 2026 23:32:00 +0100
Message-ID: <43492845b06c46ce4d46b296fce2582ac1cff574.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252465
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick commit mentioned as "patch" in NVD CVE links.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit e0be2dba659b8ccc88f6ffeca3c2918eb9d7c262)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../busybox/busybox/CVE-2026-136411.patch     | 84 +++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb   |  1 +
 2 files changed, 85 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-136411.patch

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-136411.patch b/meta/recipes-core/busybox/busybox/CVE-2026-136411.patch
new file mode 100644
index 00000000000..048bb867c4f
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-136411.patch
@@ -0,0 +1,84 @@
+From b67f7b7d14ac98ca84491718d364b955d21a9cd5 Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Fri, 6 Nov 2026 20:33:51 +0100
+Subject: [PATCH] tftpd: make DIR argiment work for non-root too, strip leading
+ /
+
+function                                             old     new   delta
+tftpd_main                                           573     589     +16
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-136411
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/b67f7b7d14ac98ca84491718d364b955d21a9cd5]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ networking/tftp.c | 29 +++++++++++++++++++++++------
+ 1 file changed, 23 insertions(+), 6 deletions(-)
+
+diff --git a/networking/tftp.c b/networking/tftp.c
+index 9771a8225..c617cb0eb 100644
+--- a/networking/tftp.c
++++ b/networking/tftp.c
+@@ -362,8 +362,8 @@ static int tftp_protocol(
+ 	 * tftp -> "\0\4\0\1"
+ 	 * ...
+ 	 * Download with option of blksize 16384:
+-	 * tftp -> "\0\1FILENAME\0octet\0blksize\00016384\0"
+-	 *         "\0\6blksize\00016384\0" <- tftpd
++	 * tftp -> "\0\1FILENAME\0octet\0blksize\0""16384\0"
++	 *         "\0\6blksize\0""16384\0" <- tftpd
+ 	 * tftp -> "\0\4\0\0"
+ 	 *         "\0\3\0\1FILEDATA..." <- tftpd
+ 	 * tftp -> "\0\4\0\1"
+@@ -375,8 +375,8 @@ static int tftp_protocol(
+ 	 *         "\0\4\0\1" <- tftpd
+ 	 * ...
+ 	 * Upload with option of blksize 16384:
+-	 * tftp -> "\0\2FILENAME\0octet\0blksize\00016384\0"
+-	 *         "\0\6blksize\00016384\0" <- tftpd
++	 * tftp -> "\0\2FILENAME\0octet\0blksize\0""16384\0"
++	 *         "\0\6blksize\0""16384\0" <- tftpd
+ 	 * tftp -> "\0\3\0\1FILEDATA..."
+ 	 *         "\0\4\0\1" <- tftpd
+ 	 * ...
+@@ -916,7 +916,15 @@ int tftpd_main(int argc UNUSED_PARAM, char **argv)
+ 		G.pw = xgetpwnam(user_opt);
+ 	}
+ 	if (argv[0]) {
+-		xchroot(argv[0]);
++		const char *DIR = argv[0];
++		if (chroot(DIR) == 0)
++			DIR = "/";
++		/*
++		 * If chroot failed, assume that we aren't root,
++		 * and at least chdir to the specified DIR.
++		 * If chroot worked, move current dir to new "/":
++		 */
++		xchdir(DIR);
+ 	}
+ 
+ 	result = recv_from_to(STDIN_FILENO,
+@@ -944,12 +952,21 @@ int tftpd_main(int argc UNUSED_PARAM, char **argv)
+ 	G.block_buf_tail[0] = '\0';
+ 
+ 	local_file = G.block_buf + 2;
++
++	/* If someone really wants to expose their entire filesystem, "tftpd /" is the way to do it.
++	 * Most people don't want that.
++	 * Prevent escape via absolute paths or /../:
++	 */
++	while (local_file[0] == '/')
++		local_file++;
+ 	if (local_file[0] == '.' || strstr(local_file, "/.")) {
++//TODO: disallow only ".."?
+ 		error_msg = "dot in file name";
+ 		goto err;
+ 	}
++
+ 	mode = local_file + strlen(local_file) + 1;
+-	/* RFC 1350 says mode string is case independent */
++	/* RFC 1350 says mode string is case insensitive */
+ 	if (mode >= G.block_buf + result || strcasecmp(mode, "octet") != 0) {
+ 		error_msg = "mode is not 'octet'";
+ 		goto err;
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index a75c6394e9b..7a230542880 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -60,6 +60,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2025-60876.patch \
            file://CVE-2024-58251.patch \
            file://CVE-2026-38754.patch \
+           file://CVE-2026-136411.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"
