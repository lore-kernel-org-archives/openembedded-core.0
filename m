Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1544.1797378013505669985
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=HSAmM1Lw;
 spf=pass (domain: smile.fr, ip: 209.85.221.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so871403f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378012; x=1797982812; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZsEhMtuiTNl0vMvVc1H4piWHR/q94Gb2cRnVUbsPafI=;
        b=HSAmM1LwEaYf++BFmx9u6vgbIHzY6Kx8JLBJ+bzg22m/xDsS4/xUesFAyzIOjqvLAM
         pV0/6GG1j4uwEFK8C0Yl0E2afR3xDkKp8PxO0PrLi4+1/Ew/ZGFK7Uql8UB57QKyy51T
         9GraceLK0QnxNP/vYMKk/J1PnGEOWhC+yb9mKsBmZx2077pgo3amHYz3FbEXRCz9rVVR
         U/uLWiDij6VcDitvMbpVC1hmdRrPRDzAM2BwE5A5DwSnC8fx6L9sfdtAn/XNz8P5aPnO
         uEvjp4/t4SLdX8PnGgEt9gw9i4X/QyXCAMpsJKkMA5h4gJ6XJ8tN7Br9OoRlEa43cToL
         8f7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378012; x=1797982812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZsEhMtuiTNl0vMvVc1H4piWHR/q94Gb2cRnVUbsPafI=;
        b=NvJkep5+hMI12KSYIlkbly6T79pqRoqmHwr24qRDetUlTNid8otLc9OAhjoievaSzv
         baXYI8hAAV1DjEM+T5JJJHK822cNjWM8GtWn8zfQBBH0ExmXRwUmdeOycoYLN0IZDAnn
         vdY23WB0/cfhhvUCewLsmDy7SCP4jSNtyDsZd3ELiZ7VF06FFHuGlfNPXKqgLKVK0L1I
         Qib6oL7F+zeuoN6sBP7Esp6ITY8k1ZK8nhGbc5Q7u0gCqYOWc5ewKFmVvlPZgEkSdrEZ
         3yVAfyz33Nv5ggq6Z+ADOXHK/u8eKnL7BXRhMfsa6GSuvNXlekngmCHqd7/5OAhYQP+D
         8Edw==
X-Gm-Message-State: AB4q+uGqr4sB/bTbI7YSriE0HZzqqVknTaZot+Uo3NWaCZ7041iGS8DQ
	p6Utd4ok3nm4K8chSivGvSXd/PRtssMolpc5SKfMSF3dw3C6zsiPWdo24K3huW8L77nlvnb+UPG
	QOe2ZXHw=
X-Gm-Gg: AZFdTZe3Y5vW9oCsRmtjQV6wJ8pt5WHPYZXKHEePBOMUcm7qTiO5R5WUSUq/y5orWTL
	nWzJh8op3zi5kCo+Xzn7xdJmuatRCj5d0GmGh1IpLMoMo20B3L++SxpHOt6zXwbANQzfU4jEa62
	VYM+HRtiagTmpW3vETRA+CNo+SKpMTbfCkCz1L0SHpI6/CMAaa59j0Aoc0pPS+MqUzX2nmqJwhd
	AAeFqwsHrEj+sMHF46fTcnfZ20NdpDDbKTKxXeG7hMzW60/70pFrowNAjNO/TakNQUoTgrBaJtY
	CS9j5VWvQKk3GcaCciQJJxlbJh9BZyXx/i23x8gQ9EVlw3E4xFbT40Sgu6A7Upj+iR4nf6KlPPm
	k9MEvnhHVrLsXNbUBjykpiUzG8TFp8a22ELVQIUVFF/7k1DJRJwqz5/rEXkLbrFV+tpH3Lj1p+R
	AHV4o9aK7fvSB7HptSwrDuBAn+e0NSAHc8EEDoO5NK/yt33cXMHJW6XAGYLhz+G3H2AWsn3lPHS
	4C5ImfvDlHciuiHCRNplXU7lWXhT3NVOhlz7SFNZhK2EFB2RgGhSiWTx6ylMLYpZ2bwb7QWQ3YC
	7u1EY5llCeRDVhdmI1AL3oB7bg7VQklNsLSGWG3NWirrsE+IEGC6TKtRml2BfqHp8r8hO/L3402
	8XBGMkt7feMj2Q4gVZCVaOZSJ/aNIuBgVns6boy8l67KuVIxJUkw=
X-Received: by 2002:a05:6000:22c6:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4ea5d93c12emr1399574f8f.38.1797378011953;
        Tue, 15 Dec 2026 15:40:11 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.11
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:11 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 68/78] lrzsz: fix CVE-2026-105840
Date: Wed, 16 Dec 2026 00:39:03 +0100
Message-ID: <7665927e470f710ca5d7d51d893db69ec6fbdcdd.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253025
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
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch | 106 ++++++++++++++++++
 meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb       |   1 +
 2 files changed, 107 insertions(+)
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch

diff --git a/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch b/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch
new file mode 100644
index 00000000000..1bf5eae803c
--- /dev/null
+++ b/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch
@@ -0,0 +1,106 @@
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
+(cherry picked from commit b1fc8a01e3a074f8462a29dca45ed7c8fd2ef665)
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
 
