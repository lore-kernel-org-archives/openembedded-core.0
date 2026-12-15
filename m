Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1545.1797378013958254110
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=EeBj//N2;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso1073548f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378012; x=1797982812; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H5gMrWou1NTyXnkSflbegEKLTwaQGsrUIOgr0VpU18Q=;
        b=EeBj//N2FZMwygbe5D6Np2D7r4H8DbNHNXRQwOt/lfAtsOy+QWTgp21TDTJn5ozQcj
         DWZ1EqtZ9XOyyxgepkxjuSHpnB0lVwM3/MbEWyxbZu4QXjSYEvA8Q4LKju+wbB9Glgk7
         /s/j291LiVqnXgrLcLU/qxmLUppiRsDe7oLKeMtqKMp9DGbwgeTGn2+i0cFDxQ+X0QuD
         wNaGvOR6O0LM5fpOPqKHdDtqLfl72u9FNYIGEJswNA7wyVsQFYD9Pl4F8/ChQd/t8RAI
         MPjo9aXfoXtMyfXKfLwAF8mLVmt6sOyh7IDHuynW2IvUYizEj/B8quP0b04Z4CjiSXVb
         rhGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378012; x=1797982812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H5gMrWou1NTyXnkSflbegEKLTwaQGsrUIOgr0VpU18Q=;
        b=0G4TVJZrvSoFUkUXMuHQ1lFS8BMvIc/+nyvXqc7oAq0gc2t/IQS0UsRXXfUw4pQIs6
         OuwrssB11RG6WvLqgYS24XN017C73vkAaqJdJSJ/FI+BcmjQtfqM+wHdQDrn3kRqF82u
         poRSqoLi82pdXX+usD766mAuQ0LG5pFvHpKNGWIDDu6tGTl6PPsY8Z9286ng7C4BZ/BV
         cJcEdP/tz0rIAhFPAfplRy9y8RTxLkBCouylh2f2iwL/0S6sK1iI7DmdUdMQa0q5vNqD
         t67tWbVonzbTDULOS70AEscZ5SX4wcoi0pCN77BLUM/KHcGDjn2E5HSZP8/2jtJAdhnB
         StIA==
X-Gm-Message-State: AB4q+uFC/7CGx5kPreb7aSvoyGlq19JXvqqFmeTcsa86kftHjK33NKO8
	CvC8j40adxuyBFjPGeEIw9MualRchgtZKlUqR83XPEI439TH+uOnUbSsngGyIzWvCR+ivm60x3d
	NqtcRwrg=
X-Gm-Gg: AZFdTZcvcf0QsJs5ujH4anrHK0qvpw45ng5dhBlX0rtNwqEnW2fvh7KesSalitLGhfK
	jvPBMwIstiZpNqQ+LoYJ9znrIqbnBkhT7OGE+6sCE4AQuGNoOPsPN3ZBC3UO0yKEHfDt2HkQjj8
	vgWAaTWpoh0rUSnzUJhlko2DC0KH1998iUgebPdceni2r3s9hvGakHKLFwhVoc3n8NDcBkfB9es
	PoGDg40Bh7ZBKExOQMMX4ggVl1Stpy3NaHJwIlY1UtBgda6gTkC5apyzZi4eCxJzW6GJlyYcxyS
	7avSwZpjS5tfi1PLMTaORvznq6KISgw6Jkrqf8stnL69BuRe7rtW8KfU9aDY76JxU0dQNeNiEqz
	TTOCwk6Fn178A/fOifgPHJlzpmP/kqo9uYu0fb6TalfytG+5wDq7LKOWgt12jI2oKd+4d+qESiw
	BvsHxz8s1ym9pxrMtHF7Gcyq1yMglbeHL+aBIzrR+l5tJkJXAuP6lZxOiLNzf/VmsH0mLhLBZ7R
	WOF88+ZwWXgZizEKhkt2oB/iAL669RnAyKKKVLJvJ8HIeTId5cuPLOc2j6+VTFEdaj0KN892g8u
	Rt+e2DYZ90R7/Z85siMyuJYOcN8Go+H2RIgW3aT0lHaaXlHE4386/MepCitXAcyU6Zxrv0Bg57W
	p8HzxKOAYwBBj0TAR3XqTmN4uabgqM19H+iIVJw6ms67C9L5qvw==
X-Received: by 2002:a05:6000:1868:b0:4e9:542b:5f56 with SMTP id ffacd0b85a97d-4ea7eebc360mr722046f8f.37.1797378012406;
        Tue, 15 Dec 2026 15:40:12 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:12 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 69/78] lrzsz: fix CVE-2026-105842
Date: Wed, 16 Dec 2026 00:39:04 +0100
Message-ID: <aebb869883ee4b11e212b22da6404328ff51a536.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253026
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
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch | 57 +++++++++++++++++++
 meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb       |  1 +
 2 files changed, 58 insertions(+)
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch

diff --git a/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch b/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch
new file mode 100644
index 00000000000..afa6a8ab3b4
--- /dev/null
+++ b/meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch
@@ -0,0 +1,57 @@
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
+(cherry picked from commit f8caa7b1b1a3a1bb50cf08677b15be7b17c2956f)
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
 
