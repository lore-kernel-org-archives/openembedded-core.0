Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1545.1797378010176388642
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=TsqqEDXa;
 spf=pass (domain: smile.fr, ip: 209.85.221.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso836910f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378009; x=1797982809; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F0cUZBYKCeND63ahN/Mb70OyQtoyE/1XKPf6szGmduk=;
        b=TsqqEDXanCYdCcfgcsyp0PknGbBu4bYjQrvn37J8fp7e6yuZGd0wDCeYBXTJF8Mq7u
         chNYHSpzOFaVCiOEZlaTVd4ybSJM+FH4keuJBv7Xs6K6qL6bVCT5dIvWKaFC6va7Iiv1
         eQcc9Z0DmDuyDgP5IoXq94lkh1bQJvHonLRHLrJMo0EQteJhxbhvDcR2pECqfVdkDHiP
         G3iyGETKxvdEU/pVU+zylwESIvypx0np7vRAZRURyeFz2RgQUiHLlBPmMEMijYmSLweq
         ntdQMl/5Aw0feEtJTRZB2OeN6zttVts74tkz6aVqN0O6iXdvNzZw+qMYocxRYfH/XSwV
         t38g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378009; x=1797982809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F0cUZBYKCeND63ahN/Mb70OyQtoyE/1XKPf6szGmduk=;
        b=hYP5e/AapDzfwDhPy1pn8o3DWywGUPmuCq076D6JCP3T3PHI8IIADjSGVrHM9/iqvQ
         XGIwrpXdl5nSwEi2YVkkHlm0cRyqUs8RZ9WRdt9MiRDR0hGN1HOjUoP2G/VgiTOfmtAC
         jw9mz6GU0yAPKlUUPYcXdVY7Ls0gWgAiipdLolcbN+wdfz+W0KezWlvW5xC4s7hP2WA+
         7h8FYcAj+bVYmK/R8eno0C4bDb3+9LLLG+5CqfXfbysl7y4+F+5cXziSQrfNGLL2Yr2p
         gAGFIJ6bRipUnM9eD449Phe2nF8X7K/aaCzCqfr372tHfVgrbJpo3ECytruhvIAVIWQ5
         kIkQ==
X-Gm-Message-State: AB4q+uGw9VTJkJyr2CRUo5qU+gcpBJj9BkoXdjwh5zysULQzQK1jJeno
	ueo2IBHbFA7Og95OIRNDZfKCqCokAnbf2T1LTccIcNKYXGm/mlxa+LJkA4u2c7noBlY9PuOhQbo
	Vqh3wfLY=
X-Gm-Gg: AZFdTZf64OsLZff8ZCANX8gU8O+6PWyM913nbokyM9QH75VIWY+uX2upYvBr4RW2zU/
	ja04iT175y0rVp32sZQ53uvmDqfsMKM7EOjJPbp8LgDyKCf7FuknLnr+gVXTCtMhEBZsGl4ejb5
	hsNoYhYo3MPg3V+StFkw7qg4+erRvsdQKubMz7BIObMi6AR2SxoVYYjzM8bqyRF8VUlb9+57h9K
	Dz9g4evsliUD0ujbOLJMt94FL4XBIEY7pTNzp8E+rKB7pVqFO75SXyYap9ohiy6271NhaCpkcHX
	1d8psDyVT0JBDeTIpXzyyz3pmT2GlOY6dF87jv9RBMpgB61t73uF8ldUs9+P3rXmf8UxuJ7bJIJ
	svaOXVp0sVDJPkuj26xJD4o0SLxZwmmeNxIlYBUphSe9eTTqdA5uLzYiYbiLXzdubNOo19JGHR2
	4bVRTR9UC4awCRhnXlK4MB4vNLWAshwt2Iml0c73P/yw/vNcOJam57+vHprtX2OFk2aEZETf+5E
	Evw8Iuc288aJF6kSjWc7VMXS9N43aJ859BMJ7aYw+U0F1aGsI5WKblMnk3mEx6Kk4DnT7zf2qik
	aQ01v3fHuY7jcMCrQQ3+eJyeWBoLWXUJKWU9JyYL0Sq4/E2AlVHnyN9dy6zoiLLozbUR08ix2FU
	Vq69brK4XauK3l67RhVDwEium86WDMqmaMIROwx3FcKHClf3NRw==
X-Received: by 2002:a05:6000:2584:b0:4de:5621:7b9a with SMTP id ffacd0b85a97d-4ea5cbc9cd5mr1294421f8f.50.1797378008726;
        Tue, 15 Dec 2026 15:40:08 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:08 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 61/78] gpgme: patch CVE-2026-129975
Date: Wed, 16 Dec 2026 00:38:56 +0100
Message-ID: <03445a599c3685436f2d26326b776f2216b11bfd.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253018
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch per https://security-tracker.debian.org/tracker/CVE-2026-129975

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../gpgme/gpgme/CVE-2026-129975.patch         | 64 +++++++++++++++++++
 meta/recipes-support/gpgme/gpgme_2.0.1.bb     |  1 +
 2 files changed, 65 insertions(+)
 create mode 100644 meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch

diff --git a/meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch b/meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch
new file mode 100644
index 00000000000..b0924134a88
--- /dev/null
+++ b/meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch
@@ -0,0 +1,64 @@
+From 14499348b966cd7b3d72afee15a5cd51cdd0a727 Mon Sep 17 00:00:00 2001
+From: Werner Koch <wk@gnupg.org>
+Date: Sat, 14 Nov 2026 13:43:00 +0100
+Subject: [PATCH] Fix a double free in the status line read code.
+
+* src/engine-gpg.c (read_status): Immediately assign the realloced
+buffer to the context and not just at the end.
+(read_colon_line): Ditto.
+--
+
+This fixes a 24 years old bug introduced with
+Fixes-commit: f12433c1e476f52c92496a885c1ffcd10fa2a322
+GnuPG-bug-id: T8557
+Reported-by: Johan Carlsson (https://hackerone.com/joaxcar?type=user)
+
+CVE: CVE-2026-129975
+Upstream-Status: Backport [https://github.com/gpg/gpgme/commit/14499348b966cd7b3d72afee15a5cd51cdd0a727]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ src/engine-gpg.c | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/src/engine-gpg.c b/src/engine-gpg.c
+index eea97bc7..66e567b0 100644
+--- a/src/engine-gpg.c
++++ b/src/engine-gpg.c
+@@ -1483,7 +1483,9 @@ read_status (engine_gpg_t gpg)
+       buffer = realloc (buffer, bufsize);
+       if (!buffer)
+ 	return gpg_error_from_syserror ();
+-    }
++      gpg->status.bufsize = bufsize;
++      gpg->status.buffer = buffer;
++   }
+ 
+   nread = _gpgme_io_read (gpg->status.fd[0],
+ 			  buffer + readpos, bufsize-readpos);
+@@ -1595,8 +1597,6 @@ read_status (engine_gpg_t gpg)
+     }
+ 
+   /* Update the gpg object.  */
+-  gpg->status.bufsize = bufsize;
+-  gpg->status.buffer = buffer;
+   gpg->status.readpos = readpos;
+   return 0;
+ }
+@@ -1636,6 +1636,8 @@ read_colon_line (engine_gpg_t gpg)
+       buffer = realloc (buffer, bufsize);
+       if (!buffer)
+ 	return gpg_error_from_syserror ();
++      gpg->colon.bufsize = bufsize;
++      gpg->colon.buffer  = buffer;
+     }
+ 
+   nread = _gpgme_io_read (gpg->colon.fd[0], buffer+readpos, bufsize-readpos);
+@@ -1715,8 +1717,6 @@ read_colon_line (engine_gpg_t gpg)
+     }
+ 
+   /* Update the gpg object.  */
+-  gpg->colon.bufsize = bufsize;
+-  gpg->colon.buffer  = buffer;
+   gpg->colon.readpos = readpos;
+   return 0;
+ }
diff --git a/meta/recipes-support/gpgme/gpgme_2.0.1.bb b/meta/recipes-support/gpgme/gpgme_2.0.1.bb
index ae20f785e63..f466a2f8a19 100644
--- a/meta/recipes-support/gpgme/gpgme_2.0.1.bb
+++ b/meta/recipes-support/gpgme/gpgme_2.0.1.bb
@@ -22,6 +22,7 @@ SRC_URI = "${GNUPG_MIRROR}/gpgme/${BP}.tar.bz2 \
            file://0001-use-closefrom-on-linux-and-glibc-2.34.patch \
            file://0001-posix-io.c-Use-off_t-instead-of-off64_t.patch \
            file://0001-autogen.sh-remove-unknown-in-version.patch \
+           file://CVE-2026-129975.patch \
            "
 
 SRC_URI[sha256sum] = "821ab0695c842eab51752a81980c92b0410c7eadd04103f791d5d2a526784966"
