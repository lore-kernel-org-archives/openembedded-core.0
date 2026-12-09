Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8398.1796855587137909184
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=IupFUrd5;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so2983785e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855586; x=1797460386; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cRm/mLnxU6XQe8eZxj8Fl5dGth1Udw0hz/Ijlj/dFbA=;
        b=IupFUrd5OvAB+ybSYuAvH3uDHhO1IIEms/Hlm096RRB18HrP1YtSg5793ES0BSVeD0
         CemY/fuCY7xxcG7D2twaqGVGlBse2r3A9hCPiwry0beBASjD3DepV823DeRJalcJvvPh
         uSB59x/pG/JTVbOansvtu26U8l3dawcSVUSRxRbwYcU6QxcWkFD1ihg9TfWYtirVDChA
         KyVaTWNFyCRUm8tuut0Xnx1rpehqRnv9P+AS9bftTFpXm/mRB5DiYhJcEi7lSXzVsrim
         sw+gBzFnr7WkvoDtXbr4onCjL8cmKNY0Iv666o289a+QbtIai/CRCy6v0XqcYTHkIvjG
         xD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855586; x=1797460386;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cRm/mLnxU6XQe8eZxj8Fl5dGth1Udw0hz/Ijlj/dFbA=;
        b=ZRSIZpGIOzHW7YeRJpHF/CXfjGzmykphd2afdhFaHBzXLKCPNXRRtz8iGSyZ9YFOR6
         k0QwZFat9Tq6gBze/Yac9W+tnoDbf1bDPQiedSKmSfqtRrhNSRqPMOjai4QJlXBCj1kj
         gqWLqgwyXm1xW239NpaG8AYYuwwzVoRBc0fQnb33qJvmrlO3kqYd35np7O9KWLQHKBB/
         bjzpUR3A28drN46tbKf8BPAUYbFMdTjrgI/M5K1zy/QTcrYiGXIlmyqU3jL3u9c9ICHc
         7Y34/jhm10TfxaRrXbpBnKLUu1ITGhJTuwMRv1m9e3LxFSfU7mYhMr1J/UZItI/3G3pl
         Fi8g==
X-Gm-Message-State: APuU4Z+acD4/jnYUzz+Sm0MjEaeemjWGZ/TQyQgfpxUp/V8iHdhn70yz
	u419dTyZA8el3cPGk/ymPSD2DkvuPE2ewQO1MWepe9FsJWwrd3jAlTcKATYhwwy8e5LkiAiD7f6
	iY8jEBAU=
X-Gm-Gg: AZFdTZd44ISmXMiiR5Q+EpwmDr7vjyVN9/YrvxExGbtyI+LO4+93x64LOT4m662VoJt
	z9KFi6J3ejIKasdLN6jJ76GdBW79wdz3iRK9nMx63GpHBCgJf8pvjj79LpG/sqB/47bAkx1pvBQ
	asfggZk1d8dARQGQ1oWNbSHtA448SXQZ9vuiF3LYKnC86RRe//xM33E8mSgRcMXZTNajlRVWBdt
	beoBxW8U2ucq0TGklxbfkGld4kgC36kzwyu2D6SWl04gXvzkK12B9gB2I/ykvCopm1STtnDPpB0
	aUnvBLZgFJG3UEy4iRpxigLCTo9IEVcpMoGPUOi9jnMX1eOWbExOsTklxjRz1NRpJ2m43VGTOfl
	pfuhRXoux50XHITlm1bOIDOXwgH4+WlhpAV7oq+FkSAgfSAY1KuAob0nZAx4Ww163lSqgvs182h
	qCfJ3Gs6U5961r5j220AE05uXn+fg8Nc0xqVjt27PYwTdaf7pajQE+5KnVx0EgQPMA7KgPB0rCW
	9/gDk6sTr/JXDmpQ7/GRu3nfKTUtopr2yu0Gzes71Q2SzEAy1GJjEtIGaMOVBUPE78uYN5vNBzF
	t71FWl8r+y0qmqDoLV9zv/TdHwJdy6QKRJhia7DmZc9iU966p7iNqxx47DYLPZBcNF4mtAwUxQc
	aiqGa23ejIOK7j852Cjzp+zlVsecQ
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc19d0b4fdmr15451645e9.0.1796855585622;
        Wed, 09 Dec 2026 14:33:05 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.04
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:05 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 51/76] m4: patch CVE-2026-107189
Date: Wed,  9 Dec 2026 23:31:52 +0100
Message-ID: <5d8a993d8aac2e7abec330c460e7edf39b95135b.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252457
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch mentioned in CVE description.

There are two adaptations to the original patch.
1. add hunk with include statement, it is part of large refactoring
   and not worth to backport just to add a trivial line
2. add single line change of converting xcharalloc to ximalloc from
   commit [1]. This makes the final hunk have identical output as
   the original CVE patch. It is not worth to try to backport large
   refactoring which anyway also does not cleanly apply to release.

[1] https://github.com/autotools-mirror/m4/commit/92641ac2ce8694e75f202f1bd2e3d8c99ee0df55

AI-Generated: Uses GitHub Copilot

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: c69183e0ddc04335ef0bfe2823aac61f8f4ec6e3)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/m4/m4-1.4.21.inc        |  1 +
 .../m4/m4/CVE-2026-107189.patch               | 82 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 meta/recipes-devtools/m4/m4/CVE-2026-107189.patch

diff --git a/meta/recipes-devtools/m4/m4-1.4.21.inc b/meta/recipes-devtools/m4/m4-1.4.21.inc
index 41f8021d025..bae193e9e01 100644
--- a/meta/recipes-devtools/m4/m4-1.4.21.inc
+++ b/meta/recipes-devtools/m4/m4-1.4.21.inc
@@ -7,6 +7,7 @@ GNU M4 also has built-in functions for including files, running shell commands,
 inherit autotools texinfo ptest gettext
 
 SRC_URI = "${GNU_MIRROR}/m4/m4-${PV}.tar.gz \
+           file://CVE-2026-107189.patch \
            "
 SRC_URI:append:class-target = " file://run-ptest \
                                 file://0001-test-c32ispunct-Check-for-musl-along-with-glibc.patch \
diff --git a/meta/recipes-devtools/m4/m4/CVE-2026-107189.patch b/meta/recipes-devtools/m4/m4/CVE-2026-107189.patch
new file mode 100644
index 00000000000..0964748bacf
--- /dev/null
+++ b/meta/recipes-devtools/m4/m4/CVE-2026-107189.patch
@@ -0,0 +1,82 @@
+From 69aef802fb25ab600d37210f44e5128633cbc432 Mon Sep 17 00:00:00 2001
+From: Paul Eggert <eggert@cs.ucla.edu>
+Date: Tue, 7 Jul 2026 12:25:34 -0700
+Subject: [PATCH] m4: fix undefined behavior for frozen INT_MAX
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Problem reported by Michał Majchrowicz.
+* src/freeze.c (reload_frozen_state):
+Use idx_t, not int, to record allocation sizes.
+(GET_STRING): Avoid undefined behavior if a frozen-state file
+has a string of length INT_MAX.
+
+CVE: CVE-2026-107189
+Upstream-Status: Backport [https://cgit.git.savannah.gnu.org/cgit/m4.git/commit/?id=69aef802fb25ab600d37210f44e5128633cbc432]
+
+There are two adaptations to the original patch.
+1. add hunk with include statement, it is part of large refactoring
+   and not worth to backport just to add a trivial line
+2. add single line change of converting xcharalloc to ximalloc from
+   commit [1]. This makes the final hunk have identical output as
+   the original CVE patch. It is not worth to try to backport large
+   refactoring which anyway also does not cleanly apply to release.
+[1] https://github.com/autotools-mirror/m4/commit/92641ac2ce8694e75f202f1bd2e3d8c99ee0df55
+
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ THANKS       |  1 +
+ src/freeze.c | 11 +++++++----
+ 2 files changed, 8 insertions(+), 4 deletions(-)
+
+diff --git a/THANKS b/THANKS
+index 3802f8b9..75f160b4 100644
+--- a/THANKS
++++ b/THANKS
+@@ -90,6 +90,7 @@ Matthias Rabe                rabe@mathematik.uni-bielefeld.de
+ Michael Fetterman            mafetter@ichips.intel.com
+ Michael L. Welcome           welcome@bigbird.llnl.gov
+ Michael Witten               mfwitten@gmail.com
++Michał Majchrowicz           mmajchrowicz@afine.com
+ Mike Dupont                  jamesmikedupont@googlemail.com
+ Mike Frysinger               vapier@gentoo.org
+ Mike Lijewski                lijewski@theory.tc.cornell.edu
+diff --git a/src/freeze.c b/src/freeze.c
+index 34f0e057..1bae4c00 100644
+--- a/src/freeze.c
++++ b/src/freeze.c
+@@ -23,6 +23,8 @@
+ 
+ #include "m4.h"
+ 
++#include <stdckdint.h>
++
+ /*-------------------------------------------------------------------.
+ | Destructively reverse a symbol list and return the reversed list.  |
+ `-------------------------------------------------------------------*/
+@@ -183,7 +185,7 @@ reload_frozen_state (const char *name)
+   int character;
+   int operation;
+   char *string[2];
+-  int allocated[2];
++  idx_t allocated[2];
+   int number[2];
+   const builtin *bp;
+   bool advance_line = true;
+@@ -247,11 +249,12 @@ reload_frozen_state (const char *name)
+     {                                                                   \
+       void *tmp;                                                        \
+       char *p;                                                          \
+-      if (number[(i)] + 1 > allocated[(i)])                             \
++      if (allocated[(i)] <= number[(i)])                                \
+         {                                                               \
+           free (string[(i)]);                                           \
+-          allocated[(i)] = number[(i)] + 1;                             \
+-          string[(i)] = xcharalloc ((size_t) allocated[(i)]);           \
++          if (ckd_add (&allocated[(i)], number[(i)], 1))                \
++            xalloc_die ();                                              \
++          string[(i)] = ximalloc (allocated[(i)]);                      \
+         }                                                               \
+       if (number[(i)] > 0                                               \
+           && !fread (string[(i)], (size_t) number[(i)], 1, file))       \
