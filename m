Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8365.1796855561565937774
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=dH2sv9t/;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so1175132f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855560; x=1797460360; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZxPYChYlWxZCUCDiRSrKlQUYQ3g92hI8aj2OxmPwPQU=;
        b=dH2sv9t/Nrrgtocl/1GQPXH0fDkK0le0EwpauWtQmBaJTrUwd30iqwARnbtk2rnyNv
         WkwAXsiE+kG7pZzQ1U/6Ia+4Q3W2TQlBtoWR4ctKA2RWCm5QKwSR2FGfx70pJZmtwAjI
         AOJXF/QVnf/4xL+f2wYH49wCcaJ47WpX7F6kZHNvjdTcBpdkRliNSrnwJBXuFpQT2amS
         4hvLDqyXh8tSSghIqFd0gD8RdSgU0XLf1yEa92a2RBG6SuEYr2IIiF1XO0EdC+K5dzPa
         Lti41Om+vqemnROeAh8le6zRSMvJNH3OD6WtvvNSCbd6Y0IYT2fVNao7tEDWgyEtP4wV
         jN3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855560; x=1797460360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZxPYChYlWxZCUCDiRSrKlQUYQ3g92hI8aj2OxmPwPQU=;
        b=ojlWw0DiIhKXhEpTRlMEY9dKUshV+YuSOwLwV2x56wUC39Cxz6x/VEp2f7XpQEjXv+
         /MEXJzftspsPGaKtjZpIYGFvFxdpW2phec4z4FQvTr/sBakIhB2kHpeZTeTQN5/qagqU
         zl1sKzdyaSzRYfNINKGDek0v9XJVcH/3MgCkOCwaIEYSuJcsqEukW0a97aXB0zu7A702
         QD3lI1iYntXRbLYvgrExyFthdVfk+wH5oLdWzykf3YELI9mCHoRyEgtSWWcw/f98URKe
         LPl8EvzmzaY8GSBnBB9KA5xpJwmXu7k8vTT7C8bq+le5EWqU+VjHwDztnsnQSaqOpouM
         kptA==
X-Gm-Message-State: APuU4Z8UwLjnuGrvM8OA4YunziEL//sY/EG5VNwUo7bUHg3zH62UiARo
	i106xv592uFao+PwbLlKxzHTkb7r348NzXTwp/UCDxNY8upcHXD5DclWGH8BUSZn/qT7DhgAI2r
	/qNCMu6I=
X-Gm-Gg: AZFdTZfZU0FAH8dkBlu63BpI5bEozt3exDOlGyAAQRC5j7nHTf372pv7MKfPTm0inTj
	AkgDWWESNwIWZVREM6plVT6sTsZMlAMDo5q+pOht67gJXx2AcMER1ChAR0Bp1pfTPKHfcekHB1k
	QzuSANJtHMhssbPJ53tA7mmMp7Y/Z+sDEuy7OBDgnhoEf9gUe4t+b/20vhmWdt2ZGTbJYspAK1e
	kGg2BZyTlt/ABQRywjtcVnIB5+cIdw+lUFQUSJ2MoTkAjhRLuqLEIV307SFCAwtpkS0bJ2JV6Cp
	1VcftURj0NNxbf+f7Jzk1IMaDtn7gp54luVkM1UBotifecLjwJSTSLUAGOGdaP9usr19/U0cpAL
	tLZ0VSGEZFT0GZ9uUhLLaL9hrIt35svlhOo1ul+vIEPpWByfDYyQNT1t9aoxR+q9cT5m7vJWPDZ
	3ByHMo3PndPMTWvJtQb3uO8xQF0D/D7HEHSJN9lCaL9OPnKehDiGLGho4TSLEU/6QbRCJSpyWew
	kd5x/fUneMBlFYpPhFIGIql4oVVeRbMtw/m7Vrf8da5fC8ulrJ2rUKeaE0PClPAysWD7DJLn1Wz
	/NZsEKr3wy6fN6O+enAF3b/fpzcE1AVFokE85p8YxlsMqnrbaqci87ymLJ0nqVSei2ok07R6/a0
	U7COKXwVPv4Pu7hQ5UD5wKpj1WDkE
X-Received: by 2002:a05:600c:c4a4:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc0ed28519mr81739105e9.27.1796855560031;
        Wed, 09 Dec 2026 14:32:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.39
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:39 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 05/76] lrzsz: fix CVE-2026-105842
Date: Wed,  9 Dec 2026 23:31:06 +0100
Message-ID: <3bc1675abf30ae32fe45db73cc47c4a93c1ea4b2.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252411
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

Overlong sender-controlled filenames can overflow the fixed-size
Pathname buffer when copied with strcpy(), causing heap memory
corruption.
Backport upstream commit [1], which replaces the remaining
fixed-size Pathname allocations and copies with strdup(). This
allocates space for the complete filename and addresses the
vulnerability described in [2].

[1] https://github.com/UweOhse/lrzsz/commit/f8caa7b1b1a3a1bb50cf08677b15be7b17c2956f
[2] https://security-tracker.debian.org/tracker/CVE-2026-105842

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch | 56 +++++++++++++++++++
 meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb       |  1 +
 2 files changed, 57 insertions(+)
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch

diff --git a/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch b/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch
new file mode 100644
index 00000000000..08b5cbb4291
--- /dev/null
+++ b/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch
@@ -0,0 +1,56 @@
+From f8caa7b1b1a3a1bb50cf08677b15be7b17c2956f Mon Sep 17 00:00:00 2001
+From: Uwe Ohse at akiar <uwe@ohse.de>
+Date: Mon, 10 Aug 2026 18:40:36 +0200
+Subject: [PATCH] avoid buffer overflows by strdup instead of
+ malloc(PATH_MAX+...).
+
+CVE: CVE-2026-105842
+Upstream-Status: Backport [https://github.com/UweOhse/lrzsz/commit/f8caa7b1b1a3a1bb50cf08677b15be7b17c2956f]
+
+Backport Changes:
+- Omitted NEWS because its 0.13.0 release-note hunk conflicts with the
+  0.12.20 release history and is not needed for the security fix.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/lrz.c | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/src/lrz.c b/src/lrz.c
+index 168636e..e11f909 100644
+--- a/src/lrz.c
++++ b/src/lrz.c
+@@ -743,11 +743,10 @@ wcreceive(int argc, char **argp)
+ 		if (Pathname)
+ 			free(Pathname);
+ 		errno=0;
+-		Pathname=malloc(PATH_MAX+1);
++		Pathname=strdup(*argp);
+ 		if (!Pathname)
+ 			error(1,0,_("out of memory"));
+ 
+-		strcpy(Pathname, *argp);
+ 		checkpath(Pathname);
+ #ifdef ENABLE_SYSLOG
+ 		shortname=strrchr(*argp,'/');
+@@ -1288,15 +1287,16 @@ procheader(char *name, struct zm_fileinfo *zi)
+                 return OK; /* dummy */
+         if (Pathname)
+                 free(Pathname);
+-        Pathname=malloc((PATH_MAX)*2);
++
++        Pathname=strdup(name_static);
+         if (!Pathname)
+                 error(1,0,_("out of memory"));
+-        strcpy(Pathname, name_static);
+         if (Verbose) {
+                 /* overwrite the "waiting to receive" line */
+                 vstring("\r                                                                     \r");
+                 vstringf(_("Receiving: %s\n"), name_static);
+         }
++
+         checkpath(name_static);
+         if (Nflag)
+         {
+-- 
+2.35.6
diff --git a/meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb b/meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb
index ec98f690153..a6d1f62c61e 100644
--- a/meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb
+++ b/meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb
@@ -23,6 +23,7 @@ SRC_URI = "https://www.ohse.de/uwe/releases/lrzsz-${PV}.tar.gz \
            file://0001-lrzsz-convert-K-R-function-definitions-to-ANSI-C-pro.patch \
            file://CVE-2026-105841.patch \
            file://CVE-2026-105840.patch \
+           file://CVE-2026-105842.patch \
            "
 SRC_URI[sha256sum] = "c28b36b14bddb014d9e9c97c52459852f97bd405f89113f30bee45ed92728ff1"
 
