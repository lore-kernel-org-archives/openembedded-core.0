Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8402.1796855589738450871
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=d8KJVy4y;
 spf=pass (domain: smile.fr, ip: 209.85.221.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1046000f8f.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855588; x=1797460388; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef1/IF/GiSPyrVGXWY05JTFeL0Z2nzkU12FuLoqkQcs=;
        b=d8KJVy4ypIw4r1hsXyoz6HNvCLYSrbjWif1cr8anU6otKwAeOH1xSlcRVBBHStVYvN
         Mc+dkiNKwnvlDedJhHydy+3j97QkdAGNxEiJraF2CPTPXjM1Xfi7ppk+7F3bmtzp+IWL
         tfpEbOR9ki9WyVMp5AeRSceaU0D5+WF4pD1LSMOipR2w4tXpePKEVdcr9h1jmKdWTPyX
         W1JZ2kArmF6iNrJMk/awKZxtzKzXCttvcQ5znAiFTSOzuMBd1ogXYZe8lcmjOV9ChP0W
         r6QJp8/fKqPL5vhxSw9NtOWWUGl0THLB65Mzr7p/4hy5PqvgZq1J0IUZNrALI9azr662
         9C4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855588; x=1797460388;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ef1/IF/GiSPyrVGXWY05JTFeL0Z2nzkU12FuLoqkQcs=;
        b=Ojbw6fzYmCtG+rGoTOsecTWd6AAHvAWgUMehqGO65XrOrxSDGGravd12GYe9ACjhyZ
         uL7uA1zN2H2ZyUL39Pi2hcNCTj+BnRR5LlPk2ppClqIOzhbhomf2DlirCSr4cE0S1MB2
         PEfR13drpWP6Fus1XK8UDKKlcKuPyhYUjt3Ic4s1ni2G8VPJYMfrJ/hNeOnsOvmeMpBO
         ntt4/3pPjL421BCvr8vuypcsnHhJE7cB57mfevIhZMKoK4+HZsTpysbEhVBdUFnBFZmu
         Y1mgSxlwFOuJptLtzB75Z58WUPzXwyvlMeVWwq3uMO9E9xXCVyHhj3cSqvyK2y9zzLnv
         gLfQ==
X-Gm-Message-State: APuU4Z+xoEG4esUM92ELzZtGHcwfp4m1rId1pCfC5xxn+USW3yPNPs2q
	Yp+fGT19dEtyoUsEyQOdkWjlLtvJNUdgrbfSnjbKBtsqWCLmTlyp4cb980/PUCRrNXNX1wYnOHk
	v7kd6wYY=
X-Gm-Gg: AZFdTZeIebUAUfvUrxOiP6aB4ilsXsArcJ7EAQL7s/2Qj1lKICzG0OWGhyNWQKBJHpM
	aef+gIriagIyEK/E8FCFzr0AthOrRtnm2QLKgZl5F0BU2LJj1svBuKVKYZn7Ph6qMmAvu2eRheb
	VU3/U98dbypL5aAbmAA48Aai1pnSA72giAxanv7fx87Rw7PgI+OSTwCv2i2HhRzYWntsApZ5Cfe
	zP9AnegByae+izKYgu0MkYu3rg1WfoouH9sMj3bLHJ8aGOONLAzhjcbhNFqgzjE1yDSRQZ4khCN
	tVRa4+bacRpugucwQLFA4lpxiQiZ/HjG9WRth5zGRGn7Boqmbum9bBOwuFOC38X+WjJyCdNcLwG
	wkFuydLwaP2YGqP1Ws67nf0im8G7+L8EmoL8pIPX49/osDwrb/tLQWk2adOpegldzf+oSQ9BQZg
	xksc07KQLn95WMvqZQ4UGkBaQ24dcYwUNPTJJfWhwku/yiYbpa3hZLOVsod3BsspAS9DClO+HhW
	YvWGfTa+D0Jjd/I786kbQpoNo+zuz+b286o0xihN9erm2MnTxb/Lxgguw6yGFLBLtSltNWlWW+i
	Xqf6PlZDYp7zWDh67J9O4Jx4bASqvGP2QMGL/JLA2mOr24i3iiSWBd6Bev0FfjojoxOX5csD5rE
	gqLtPyzf5iYLSAbE3Y55Lnq7Ho8cs2Gv2xDZZu5w01HAgcENSIA==
X-Received: by 2002:a05:600c:3545:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bc0ed341a9mr77212865e9.31.1796855587995;
        Wed, 09 Dec 2026 14:33:07 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.07
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:07 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 56/76] curl: fix CVE-2026-92391
Date: Wed,  9 Dec 2026 23:31:57 +0100
Message-ID: <8a7c9b5dce6dff2cd236089c87fe2dbf7e3f150c.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252462
Content-Type: text/plain; charset="utf-8"

From: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>

This vulnerability, marked as High [1], was fixed upstream [2] since
v8.23.0.

Backport the fix to curl v8.22.0.

[1] https://nvd.nist.gov/vuln/detail/cve-2026-92391
[2] https://curl.se/docs/CVE-2026-92391.html

Signed-off-by: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../curl/curl/CVE-2026-92391.patch            | 200 ++++++++++++++++++
 meta/recipes-support/curl/curl_8.22.0.bb      |   1 +
 2 files changed, 201 insertions(+)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92391.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-92391.patch b/meta/recipes-support/curl/curl/CVE-2026-92391.patch
new file mode 100644
index 00000000000..80ab126ee76
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-92391.patch
@@ -0,0 +1,200 @@
+From e1926bb54733cc768d31c4153720f6fb7d927706 Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Sun, 13 Sep 2026 00:06:44 +0200
+Subject: [PATCH] mime: do curl_mime_free() non-recursively
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Verify with test 3595: deeply nested curl_mime_free()
+
+Closes #22927
+
+CVE: CVE-2026-92391
+Upstream-Status: Backport [https://github.com/curl/curl/commit/d7546809d5bd548b69ec49fca26565c8f6f0d344]
+
+Signed-off-by: João Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ lib/mime.c                 | 28 +++++++++++----
+ tests/data/Makefile.am     |  2 +-
+ tests/data/test3595        | 21 ++++++++++++
+ tests/libtest/Makefile.inc |  1 +
+ tests/libtest/lib3595.c    | 70 ++++++++++++++++++++++++++++++++++++++
+ 5 files changed, 115 insertions(+), 7 deletions(-)
+ create mode 100644 tests/data/test3595
+ create mode 100644 tests/libtest/lib3595.c
+
+diff --git a/lib/mime.c b/lib/mime.c
+index 6004375..41150dc 100644
+--- a/lib/mime.c
++++ b/lib/mime.c
+@@ -1109,20 +1109,36 @@ void Curl_mime_cleanpart(curl_mimepart *part)
+   }
+ }
+ 
+-/* Recursively delete a mime handle and its parts. */
++/* Non-recursively delete a mime handle and its parts. */
+ void curl_mime_free(curl_mime *mime)
+ {
+   curl_mimepart *part;
+ 
+-  if(mime) {
+-    mime_subparts_unbind(mime);  /* Be sure it is not referenced anymore. */
+-    while(mime->firstpart) {
+-      part = mime->firstpart;
++  if(!mime)
++    return;
++
++  mime_subparts_unbind(mime);  /* Be sure it is not referenced anymore. */
++
++  while(mime) {
++    part = mime->firstpart;
++    if(part) {
+       mime->firstpart = part->nextpart;
++      if(part->kind == MIMEKIND_MULTIPART && part->arg &&
++         part->freefunc == mime_subparts_free) {
++        curl_mime *subparts = (curl_mime *)part->arg;
++        part->freefunc = NULL;
++        cleanup_part_content(part);
++        subparts->parent = mime->parent;
++        mime->parent = (curl_mimepart *)subparts;
++      }
+       Curl_mime_cleanpart(part);
+       curlx_free(part);
+     }
+-    curlx_free(mime);
++    else {
++      curl_mime *parent = (curl_mime *)mime->parent;
++      curlx_free(mime);
++      mime = parent;
++    }
+   }
+ }
+ 
+diff --git a/tests/data/Makefile.am b/tests/data/Makefile.am
+index 4a27927..e0ce23a 100644
+--- a/tests/data/Makefile.am
++++ b/tests/data/Makefile.am
+@@ -2091,7 +2091,7 @@ TESTCASES = \
+   test3401 \
+   \
+   test3500 \
+-  \
++  test3595 \
+   test4000 \
+   test4001 \
+   \
+diff --git a/tests/data/test3595 b/tests/data/test3595
+new file mode 100644
+index 0000000..b2b1dd2
+--- /dev/null
++++ b/tests/data/test3595
+@@ -0,0 +1,21 @@
++<?xml version="1.0" encoding="US-ASCII"?>
++<testcase>
++<info>
++<keywords>
++mime
++</keywords>
++</info>
++
++# Client-side
++<client>
++<tool>
++lib%TESTNUMBER
++</tool>
++<name>
++curl_mime_free
++</name>
++</client>
++
++<verify>
++</verify>
++</testcase>
+diff --git a/tests/libtest/Makefile.inc b/tests/libtest/Makefile.inc
+index 26c72e5..3d25a83 100644
+--- a/tests/libtest/Makefile.inc
++++ b/tests/libtest/Makefile.inc
+@@ -325,5 +325,6 @@ TESTS_C = \
+   lib3105.c \
+   lib3207.c \
+   lib3208.c \
++  lib3595.c \
+   lib5000.c \
+   lib5004.c
+diff --git a/tests/libtest/lib3595.c b/tests/libtest/lib3595.c
+new file mode 100644
+index 0000000..1f343f5
+--- /dev/null
++++ b/tests/libtest/lib3595.c
+@@ -0,0 +1,70 @@
++/***************************************************************************
++ *                                  _   _ ____  _
++ *  Project                     ___| | | |  _ \| |
++ *                             / __| | | | |_) | |
++ *                            | (__| |_| |  _ <| |___
++ *                             \___|\___/|_| \_\_____|
++ *
++ * Copyright (C) Daniel Stenberg, <daniel@haxx.se>, et al.
++ *
++ * This software is licensed as described in the file COPYING, which
++ * you should have received as part of this distribution. The terms
++ * are also available at https://curl.se/docs/copyright.html.
++ *
++ * You may opt to use, copy, modify, merge, publish, distribute and/or sell
++ * copies of the Software, and permit persons to whom the Software is
++ * furnished to do so, under the terms of the COPYING file.
++ *
++ * This software is distributed on an "AS IS" basis, WITHOUT WARRANTY OF ANY
++ * KIND, either express or implied.
++ *
++ * SPDX-License-Identifier: curl
++ *
++ ***************************************************************************/
++#include "unitcheck.h"
++
++static CURLcode test_lib3595(const char *arg)
++{
++  UNITTEST_BEGIN_SIMPLE
++
++#if !defined(CURL_DISABLE_MIME) &&                                      \
++  (!defined(CURL_DISABLE_HTTP) ||                                       \
++   !defined(CURL_DISABLE_SMTP) ||                                       \
++   !defined(CURL_DISABLE_IMAP))
++
++  curl_mime *root = NULL;
++  curl_mime *current = NULL;
++  curl_mime *sub = NULL;
++  curl_mimepart *part = NULL;
++  int i;
++
++  if(curl_global_init(CURL_GLOBAL_ALL) != CURLE_OK) {
++    curl_mfprintf(stderr, "curl_global_init() failed\n");
++    return TEST_ERR_MAJOR_BAD;
++  }
++
++  /* Create a deeply nested mime structure to verify that non-recursive
++     curl_mime_free works properly. */
++  (void)arg;
++  root = curl_mime_init(NULL);
++  fail_unless(root != NULL, "curl_mime_init root failed");
++  current = root;
++
++  for(i = 0; i < 50; i++) {
++    part = curl_mime_addpart(current);
++    fail_unless(part != NULL, "curl_mime_addpart failed");
++    sub = curl_mime_init(NULL);
++    fail_unless(sub != NULL, "curl_mime_init sub failed");
++    curl_mime_subparts(part, sub);
++    current = sub;
++  }
++
++  /* Free deep structure */
++  curl_mime_free(root);
++  curl_global_cleanup();
++#else
++  (void)arg;
++#endif
++
++  UNITTEST_END_SIMPLE
++}
diff --git a/meta/recipes-support/curl/curl_8.22.0.bb b/meta/recipes-support/curl/curl_8.22.0.bb
index 4c6a088e62a..6445aae4260 100644
--- a/meta/recipes-support/curl/curl_8.22.0.bb
+++ b/meta/recipes-support/curl/curl_8.22.0.bb
@@ -19,6 +19,7 @@ SRC_URI = " \
     file://CVE-2026-92389.patch \
     file://CVE-2026-87865.patch \
     file://CVE-2026-92386.patch \
+    file://CVE-2026-92391.patch \
 "
 
 SRC_URI:append:class-nativesdk = " \
