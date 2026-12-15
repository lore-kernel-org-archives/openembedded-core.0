Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1543.1797378008556130298
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=eLiEGHj7;
 spf=pass (domain: smile.fr, ip: 209.85.221.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so978540f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378007; x=1797982807; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JxYi0J86cIvi1m0Rf+lM7VUPgUnv3MKYUPeJ4OsU2dw=;
        b=eLiEGHj7qYr8bdIOeMWwQldvAKOBy20Pabw5r5v+odAOsuxuFMr85uxn9hzPpsz5jX
         6imCDZByHurGcboukHEoBr0TKbolZSv5+rBwBhJNZcwxBINEIaqDt+9GODO5xmuAbXtr
         bv0ChrhWiZ2S8HQez5Wp95c2+B1jJRvq3UNJBgBHP+dO4J+1JToEbZKD3TZxGBugUmiq
         QcBRXOcB3LkIc7FUNxS2eJ8Kb40kGTG5rDfvxIlc8u9uL+z1WK8MKd3YV4onkOl4OyaF
         9SssWecewrsonHKOtY0KEcK/qwH5TGmFsJkDtS5uMhcuA7aA+qFG6iBzeR5TtIQQJlQ4
         UzPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378007; x=1797982807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JxYi0J86cIvi1m0Rf+lM7VUPgUnv3MKYUPeJ4OsU2dw=;
        b=SquuOImeXUZ1bLBE6UCIwa6hT6OK0MDd9PlHOXR16wfkrh34GPWijIQqgu5A6BuYYc
         e7A0ZpQXW7V1kg/Uzy5wrl/7xexQtDzR7t6lO7QjRYJf/h8qLQfHxPYiTfYtVEFXvfPO
         o3x4GRvJHu3jzFHwJo4avfAsCqYkOxpnMgg+d9PR34AnT8LGjbO1E+vCu9oAewwWisCL
         aoZ/3FfjmoSkdMTLta3yJcYWQzAFe6iU1rDmvrAQoLzHRZASppIUBr4kBRPMAP8WnOrc
         HTR5PMyYVTfAdoAww4csRedfv+luRzr/MhuoU1lJRkSVwEgJaaPNXOrADISS8OsxCfmV
         OgAQ==
X-Gm-Message-State: AB4q+uF/0wNkQW1/NlCOGuGvH8lnON67k5pdFSJaDnNplzLYsjsXSrUk
	aeOG73FFItwgmscHI9uORNwcUd09TCmTe6zQwwHEeumHdrm9FgyYdfe/WopLA4vAALpw88g17I4
	ggmmh0/s=
X-Gm-Gg: AZFdTZedxdWeLSmFcy42QgygBNgkenqBfvUxci68/616ZQdC8/k2YfVI/Q5H3ivUTdM
	4ONtV8SzDviuFNOxz10I475FPo7DFXJcC9Usqb7QAESKKtvSViX/jiWvA2dGRnoeU541TmrI8FJ
	/6hNpk5QpWGEUjMYhPhCxB7uiFYqSZGPOSX6+7DdiTSy1WTO71uVUcKxQ27vx742iVc1skDR9/3
	HQbudWXNhr+k0XJbPUy9MKYnhxR2tEth3hReGs90ZsQV6Z4GtSmDaDfI6B7EIqgujY80ww1AH0k
	Up8F3KOlN1PAO07pKunV3u/ELHeQczujqWukNmNGtF4LmUvGFWC/7FChRuRquH6wH7kdpeFipYB
	BHvAEWxameB5JXEXQPH824e51IKLirFT2cYvOYxadE2kvNcRLj6Aw0avBVU0/f4MvJ/X67UUA33
	at44JwYMM5S9cuJ+EGzEp4029IKap1LKCtH6zvBZh4SObWRL2Sicy9+fVuZ77xJk2MY1Q3V6VAt
	U7AIgkMqX6TKdlcDoXcclXKQ9vEciVi1afrczD1oD9+n2M6XYe7niRqeIBRgI5IApG2VHOzP3yj
	qlZ6uuyIm4eM40zjTLNYsroYFCp3IdA6pTvKHxTQttxn5E3TanZqZrSLgugwV8tIsxLpgI5tlPR
	WQ+3EEIVUEWsbZrqXYS/EAAI9DTPRVhzHc3cEdWAmlB8irCfCJGOmxZtjiwYVYxZ4+186gVM=
X-Received: by 2002:a05:6000:2dc2:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4ea7ce1106dmr788566f8f.24.1797378006828;
        Tue, 15 Dec 2026 15:40:06 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.06
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:06 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 59/78] busybox: patch CVE-2026-136411
Date: Wed, 16 Dec 2026 00:38:54 +0100
Message-ID: <f4a5745353050e77de0952a99ceafd34b1503a52.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253016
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
 meta/recipes-core/busybox/busybox_1.37.0.bb   |  1 +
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
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index 6cabd625265..9066f43eb59 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -69,6 +69,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-38754.patch \
            file://0001-lineedit-fix-printing-lines-during-tab-completion.patch \
            file://0002-lineedit-fix-left-over-print-to-stdout.patch \
+           file://CVE-2026-136411.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"
