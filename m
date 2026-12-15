Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1535.1797378004595932319
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=j4bd9S1H;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so12148925e9.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378003; x=1797982803; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNDsb7nL1Ko7pp8vBrvyPOCeaBdkv47PHjhBncY+soM=;
        b=j4bd9S1HN7xYZyE20wqs4AHDU91A5KhdHUhGGZon0taCNLp8Aw1lExud0sAitovdZR
         rsoujUWEPn9GTEB3kz8ON7skLjOj7CUpZxo0sGjSO+I2A4gTqD3byNRO1RwWT8q0mCdx
         fnW06QgWd9CvCx8LXt2+BWpgqklfQLNv4R259D8v1xAJhT7gogIf0XQqj/1kzX9lpudm
         H+ESn4jliVFtiJd9ySa3MQeMjrruVaO2dK3W5zdlwTyy6rqmpVP5V2E144exAIFMZpra
         /0k0WyKjEC34zUdolpXlVyKzRGHzeUt9wIjOuQ4Eg7meIMQzsqgD0aDZFK3ooN0+hb2P
         htxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378003; x=1797982803;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNDsb7nL1Ko7pp8vBrvyPOCeaBdkv47PHjhBncY+soM=;
        b=amjS7CGn+OJtMHXUAKppb7dNwhr5pzVOETjgBHlyWjO15rXv/gOK2dIcA3Ix7WCnbx
         xmoRkbkFErvDDuk+BDLvJItd1TyGV68w4jZttBzMrJMEDVGZIXwgQ1DjzwzOyrEzyvX/
         sd2qiLOjqsN1JsM2O5MF6drT6aRpoKX+gBFXwHZakb+T6nVWhP8+5C4p56/PnAKbB2TO
         GoXdyCaRJ8gKhl1Fee9wBvNP557hh9DCqW4mm/YLVnVKwFuu1hzOPmVSONkUFsa2OMOu
         QpixnIE/kdd+jQ79jGwXWPNBfmu/zyiGa88SV23hWMi+d78LEpS/LMm4m9ncIufF9y9b
         wYVQ==
X-Gm-Message-State: AB4q+uHpBZwq73gjXV3URhM9hoIlybQ518Uc0BcyVdiurYgLacQSr58h
	qRTY9rrKj14Wh2MoogUOvDSXUyvSascruRdB2UXfyGQ96/8imSbwlWKPC5lThxP+OKLlU6EWPpU
	nWxbzvQ0=
X-Gm-Gg: AZFdTZdIXlruLHwz/O84P53FrbCEmwpGOJISEDupbFfuxSRYghDVo9Rgv+Q6tsIXNjz
	NQSJ+fxnzd2BMxNQoXNSYr8jExzSfJbNE8Qu32B7GSoxP5+bBVKigIOUhLosTpuzZ85cFy7NYz6
	om1l/8NhX2X1GQ/sXxOodAo45DY36KHE4HLQcCcmYPGCWYzMAbOEoWqH0nDB4ln1GRaUinjQSqZ
	qoFqS/tPwv3snUq2dBL3rcrJSv82NsDXKJPpvr43xIPTiL2mya2uKRlh0YbkP6agQYF9M62USOG
	Z7jiF44XAHT4MTUrQO2W0WYXYjsCePMnKtnjGnb0v3nZLlOp1u9JO5uBarSlGjkWpnbLuZ/dBUA
	QyXar8iUHwvBCsEWXzZc+RFk/4K4kQ8kSEhKDEaFD5vFPAI8u1IYx61vHj3zypbbC5yTpMy0i7Q
	8pOFIn/qhATeaT330rQNj/RG+OoX8GS1yhsy1MNoGUDpVhlCWPgCYS6/5b6YnIo8VszzLMe5pze
	7xP/rAFc8X86klbZ58gLc/ypu1bJXey0RErRWyvLZKg1p2mo6WeUV/ww5lmMyD11fTM+yco9XWG
	pPPqV1nOWGVGa+4/+Pgqz2W97XKODBkkV61Ijxm6uxlMsQ2Z684Gh/4Ng86ZcfYDQrdIGwdi8fM
	sZBEYKpQCXAoLXE+ZKW5MHpwhbm4dd4PSjNuDFtUplNk9AUg3pg==
X-Received: by 2002:a05:600c:1390:b0:4bd:8de7:2121 with SMTP id 5b1f17b1804b1-4bd936cbeb4mr8846145e9.30.1797378003085;
        Tue, 15 Dec 2026 15:40:03 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.02
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:02 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 51/78] m4: patch CVE-2026-107189
Date: Wed, 16 Dec 2026 00:38:46 +0100
Message-ID: <3a3ca4bc37f42c48321fb8e1c81099e0fa12e092.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253008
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
index 1af9b9a7830..020cecb7896 100644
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
