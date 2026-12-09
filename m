Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8303.1796855561113711139
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=OgP1iGr3;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso10357415e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855560; x=1797460360; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MSs04M3uFZrr5El4E/u/Bsw+tjqQb7j0XwnoBVnDWk8=;
        b=OgP1iGr3I9nSteKMB1Y0LTZ6hzgjMiUopMliUCv8asY1fJ5l+Iqw00B3aDiHTbG6o1
         nzPzYiXnsAB7+sCru86TGbqAsQeG00+jye4JZkjq9wDK4WC4FPXxyu7ZcAk8ALQm13Fl
         HDsPlduRmlmdFkzVMlyKGckHCV5AGLvVWibXCU2LZmP1ADTguQu+g5dd/X5XNK6xA7hF
         rLGmN/LE4jX8KPGWoBLjT3rB2rmsPL77eUPR2k+mh6zEfd0BVB3brOXRurxhgbABdZaP
         FMqx12HdfI3nGwpr9DYTI1FJ7AoVFpi8t/iWZjfvmZgvrSxIshXY0F3I3R86cPanM7x9
         nNbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855560; x=1797460360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MSs04M3uFZrr5El4E/u/Bsw+tjqQb7j0XwnoBVnDWk8=;
        b=kY2OVpxOVrjq9JNbPN8m8bE5LRca8zAQsBbUW0Ro7DvaLH3PEOJJpdcXqfvcYA/LNX
         5PbbIhyCiWAPKukWy0E70iImRhHPJa7/vfL3kNMznZOQ78/myI5U+vmekICviyjcL9js
         V2v+qYm8fC7SYkM9H/qY4alcxjagnbmETovhJA+4WISNhZ/RcKaMY5T8sqyLT+tR9VIT
         dpSq1QEC0E0ejh2UZghaHx2yVDEg2E3NjRY0gc83wFgwuuP3Tr1CSUcYJYQKZBeMeb6j
         XPsF9JEbjmycXpqh8Lfhy5if/hcHnCtVwO2xRHLtCre5PTFsHKlcNIpKTXfPFZeeZ9x6
         21Vg==
X-Gm-Message-State: APuU4Z/bbmiub4CfK5JbriCV3kQKqqiAz1pPRm+y/AiE1pN3ruwEC2gL
	D/Ku8eNZtuC8g6BEjKxBnA/czE/o95G7lgcO/wjAHrUUrfkDdUwa5VPJ+2Oc76IXX4jiAC74Org
	lO8jvMPo=
X-Gm-Gg: AZFdTZd57nT03/hYCInb/oPbupZMaYVoPkynh8NRSWB+hhPAOulgL2PlK6q+6GCysBQ
	fXMrCgrYkXhAlyzqQfuJxkdln+pfEuLBtKQEX+I+l+IDuKtx/sqbW+klr/vKW0NC4H8075wqGu9
	yKBVu/UsmfeKkQhT0CI8Lq0LxofwmphCkCo1BaGLxlQy0+N7IwqASWcziubtnXPq9dIwopAUj17
	CjOZxFecI8/XFxQoD2Q4uns1DqXwDXWpa0RwtLD/vxBTAcdVKwEZK34pnA5pl9cq7gJf7yFfIBP
	gxYtVv7UO6yNmd/v9KEzpoRnvT6trRnPaWAd+ErKRO5xYQUHUMB+q/rYIFfBWTY3GQiZRntTliN
	1R2HkNtt/sI0DSMRfXdfOW3Z17mX6hU3Pj0pacu7tzN7Tr6b+JQAXElju3DtaSJVegHY7o+7nuC
	WLgu9ZzWZzOwR/oAUR9BEQxIGh/SPXhX11qtzVXZPhnRxb6J1naT8VSCmgwGrBK+SBW9aIwI+4U
	BUJeFyeKQ8OG1POikV8/rY/hMBE0eseQGSJT5PGSEeUMuNE++pliypTznPZPUPDPsFuVPC6qf9S
	fjY1ZcF55odThmHrOSk6TrT27QK2YUypkofhNXxIkzV2Fa/M7QB+9Ip3hE1Y7byUripjUOC0umH
	XviewXUlse7R9PM0cuFFrzqQwphJX
X-Received: by 2002:a05:600c:3e85:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bc0ecd635cmr71643915e9.3.1796855559617;
        Wed, 09 Dec 2026 14:32:39 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.39
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:39 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 04/76] lrzsz: fix CVE-2026-105840
Date: Wed,  9 Dec 2026 23:31:05 +0100
Message-ID: <a0aaafc3b2ea5465107c8325b08a706e20d6f4a6.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252410
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

When built without PUBDIR support, lrz does not reject absolute
pathnames in restricted mode. A malicious sender can therefore
write outside the receive directory, subject to the receiving
user's filesystem permissions.
Backport upstream commit [1], which removes PUBDIR support and
makes absolute-path rejection unconditional in the restricted-mode
checks, addressing the vulnerability described in [2].

[1] https://github.com/UweOhse/lrzsz/commit/b1fc8a01e3a074f8462a29dca45ed7c8fd2ef665
[2] https://security-tracker.debian.org/tracker/CVE-2026-105840

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch | 105 ++++++++++++++++++
 meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb       |   1 +
 2 files changed, 106 insertions(+)
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch

diff --git a/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch b/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch
new file mode 100644
index 00000000000..e9820e3a4da
--- /dev/null
+++ b/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch
@@ -0,0 +1,105 @@
+From b1fc8a01e3a074f8462a29dca45ed7c8fd2ef665 Mon Sep 17 00:00:00 2001
+From: Uwe Ohse at akiar <uwe@ohse.de>
+Date: Mon, 10 Aug 2026 18:09:20 +0200
+Subject: [PATCH] remove PUBDIR, fix the 2nd security hole found by
+ tristaninsec
+
+CVE: CVE-2026-105840
+Upstream-Status: Backport [https://github.com/UweOhse/lrzsz/commit/b1fc8a01e3a074f8462a29dca45ed7c8fd2ef665]
+
+Backport Changes:
+- Applied the configure.ac change to configure.in, which is the build
+  configuration filename used by lrzsz 0.12.20.
+- Omitted NEWS because its 0.13.0 release-note hunk conflicts with the
+  0.12.20 release history and is not needed for the security fix.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ configure.in |  7 -------
+ src/lrz.c    | 16 +++++-----------
+ src/lsz.c    |  9 ++-------
+ 3 files changed, 7 insertions(+), 25 deletions(-)
+
+diff --git a/configure.in b/configure.in
+index b7c3c31..504bd32 100644
+--- a/configure.in
++++ b/configure.in
+@@ -37,13 +37,6 @@ AC_ARG_ENABLE(timesync,
+ 	  fi],
+ 	[AC_DEFINE(ENABLE_TIMESYNC)])
+ AC_SUBST(ENABLE_TIMESYNC)
+-AC_ARG_ENABLE(pubdir,
+-	[--enable-pubdir=/path   include support for a public writeable directory],
+-	[if test "$enableval" = "no" ; then 
+-		: 
+-	  else 
+-	    AC_DEFINE_UNQUOTED(PUBDIR,"$enableval")
+-	  fi])
+ AC_ARG_ENABLE(mkdir,
+ 	[--disable-mkdir   disable support for creating directories (lrz)],
+ 	[if test "$enableval" = "no" ; then 
+diff --git a/src/lrz.c b/src/lrz.c
+index 9c08a3d..168636e 100644
+--- a/src/lrz.c
++++ b/src/lrz.c
+@@ -1553,12 +1553,10 @@ chkinvok(const char *s)
+ }
+ 
+-/*
+- * Totalitarian Communist pathname processing
+- */
+ static void 
+ checkpath(const char *name)
+ {
+ 	if (Restricted) {
++                FILE *noleak = NULL;
+ 		const char *p;
+ 		p=strrchr(name,'/');
+ 		if (p)
+@@ -1595,20 +1593,16 @@ checkpath(const char *name)
+ 			p=name;
+ 		/* don't overwrite any file in very restricted mode.
+ 		 * don't overwrite hidden files in restricted mode */
+-		if ((Restricted==2 || *name=='.') && fopen(name, "r") != NULL) {
++		if ((Restricted==2 || *name=='.') && (noleak = fopen(name, "r")) != NULL) {
++                        fclose(noleak);
+ 			canit(STDOUT_FILENO);
+ 			vstring("\r\n");
+ 			vstringf(_("%s: %s exists\n"), 
+ 				program_name, name);
+ 			bibi(-1);
+ 		}
+-		/* restrict pathnames to current tree or uucppublic */
+-		if ( strstr(name, "../")
+-#ifdef PUBDIR
+-		 || (name[0]== '/' && strncmp(name, PUBDIR, 
+-		 	strlen(PUBDIR)))
+-#endif
+-		) {
++		/* restrict pathnames to the current tree */
++		if ( strstr(name, "../") || name[0] == '/') {
+ 			canit(STDOUT_FILENO);
+ 			vstring("\r\n");
+ 			vstringf(_("%s:\tSecurity Violation"),program_name);
+diff --git a/src/lsz.c b/src/lsz.c
+index 69f4fb8..3dd91b1 100644
+--- a/src/lsz.c
++++ b/src/lsz.c
+@@ -1009,13 +1009,8 @@ wcs(const char *oname, const char *remotename)
+ 
+ 
+ 	if (Restricted) {
+-		/* restrict pathnames to current tree or uucppublic */
+-		if ( strstr(oname, "../")
+-#ifdef PUBDIR
+-		 || (oname[0]== '/' && strncmp(oname, MK_STRING(PUBDIR),
+-		 	strlen(MK_STRING(PUBDIR))))
+-#endif
+-		) {
++		/* restrict pathnames to current tree */
++		if ( strstr(oname, "../") || oname[0] == '/') {
+ 			canit(STDOUT_FILENO);
+ 			vchar('\r');
+ 			error(1,0,
+-- 
+2.35.6
diff --git a/meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb b/meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb
index 403266743e0..ec98f690153 100644
--- a/meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb
+++ b/meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb
@@ -22,6 +22,7 @@ SRC_URI = "https://www.ohse.de/uwe/releases/lrzsz-${PV}.tar.gz \
            file://0001-Fix-build-with-GCC-15.patch \
            file://0001-lrzsz-convert-K-R-function-definitions-to-ANSI-C-pro.patch \
            file://CVE-2026-105841.patch \
+           file://CVE-2026-105840.patch \
            "
 SRC_URI[sha256sum] = "c28b36b14bddb014d9e9c97c52459852f97bd405f89113f30bee45ed92728ff1"
 
