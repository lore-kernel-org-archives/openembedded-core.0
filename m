Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1539.1797378005996399395
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=abJTO7EB;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso740243f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378004; x=1797982804; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y0dtigTms6H3PYbgLCPF1FKDEUxL8M5+Xrsvr7Ihqe4=;
        b=abJTO7EBJN0vWYDY0FIh/Ucj+W/aQt7c0rTKW65GvX6BE+QdjDg30wUSqIHUuaJEgJ
         yQcypk42eyvV4xe8iyNRwYwT1wDoT8P9C1g6R8acuSob+Zf/pdsZuLE9G0BHRvi5lZQa
         TEonJXRhxiLk4/gqCntSgVWcrwMjeRATjQQRsl11d5HN2ecPMRiD72oAhdXRLulhrQII
         qMpRTXBorlIYAbTE95X/8gbmmrG7FenW4DBO9ctfq21UfTn6HOovVb271UcdrWI7FF1z
         yORDyQ1t2OKBhnObPuLxRu8js8shgQ5/JSYIkM0cnaTeelQEoChI/twHjgSNqOhVQoY4
         nKVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378004; x=1797982804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=y0dtigTms6H3PYbgLCPF1FKDEUxL8M5+Xrsvr7Ihqe4=;
        b=bUIEdom1H7rT44wAEheqi1p69/rVVeLNcriQT1WQyWc7G5oqe/sIxiGpk7yN/o97Zl
         T2Wkiq2YMaDvKWKvdAeJqxlORIm7ia9I/MS3T6Ud9UKrOFGz9auUXWbiQJ+ggjPjYWh8
         kpHI/eJWKbGG/O+f30dLhlOf5dLsgCqMuJZi/aYjUA/v7HQ+Dve4TASoJAie0AFz0z1S
         5RvV9oahoR7pq0zML3HHloHYePShD7m1/xcRBeyWi4jfQeFK/Tt37uovlU09VArDeMYp
         Nbc2LW2tYqCXAl+L3p9r025iy52UEDHCF5LKKe+Cfw7qRl4b1SvMQuWVc83JWrTi9ju1
         0Kxg==
X-Gm-Message-State: AB4q+uGXf7sF8cq9KDcxwSTm3bhsZKobmIERvaB9ihM//Y7aDjKFuSg3
	eYGlDz/BxUxIIm4/kvnWI8Gy8GQCnadKl5G7vmWxeZ+optMaN7CDcl19zipLXuH0AN6UsDuTCIA
	wGz/Bzno=
X-Gm-Gg: AZFdTZdOzJAUcN4aaLTPUZjEVA6sfHZJKWrxlO6tBKnYFhfe81Ga1tVIxKcgt3g6w7U
	7bB/sF5vfOAdCWL1pJteqNoSIVfHcKte0yNylVg9ztLuGVjTkwvySS8AL8U1pLercloKo85UaED
	pCsafhmNKLO2tEQexajDz6ETsvptC97+5f38ui2ka468TiQE6lM7sm+B1UZr4kRZG+KpcpoDwLW
	Zek+SfYs+gGHI5Hoc8mWK/tcEeZ9eXlTsJLkczis+HF1koke1NJvZgXMs6ycH3xIINmIYir99ZC
	hnI7gnpMEVVDIsvU0xifrD0Z/ROpyzcrIU9sNvq718yIKeHRIbgB53E80Oe4ZcJtLjVBzbT8OTi
	bvCsDfsBujYcGHZvoTHDRZrssMmgqQ93PoQeJ21dAnfMBPeqzeQPQkwLbtMxXRywDVExYU301+B
	evznJuNAbq9BHvTGScA7LqxR8lQjwoLX26CMppYukd2u+nDJ7B6iHHKP5iwYGc5LX/Jt0+0v2Zd
	omIKE/+sbSL7/KVlTzsL7TBwInLsTEMPwxYsiKN9e/EqfXOOkfAPzptwXTnx0xL6rdTih0+T5C5
	JuhTyFcGgAjHCrixsrNG5+h/ToBIf+LV56fcYP977ktaSn5BZWZopLh6QN+FqJGVvwrc6u2H2Aq
	sqXUNgoJQ8R8hCrBHW01WmAAc8K6p6ygX2JB67qv24u588XhHRQ==
X-Received: by 2002:a05:600c:4f48:b0:4bd:92b9:7743 with SMTP id 5b1f17b1804b1-4bd92d2a937mr15656805e9.5.1797378004451;
        Tue, 15 Dec 2026 15:40:04 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.04
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:04 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 54/78] glibc: stable 2.43 branch updates to c35a0335ca
Date: Wed, 16 Dec 2026 00:38:49 +0100
Message-ID: <673107a10ec08d02de72d5d204064dfdc2e52b2d.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253011
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Update SRCREV to pull the latest fixes from the upstream
release/2.43/master branch, including fixes for the following CVEs:
* CVE-2026-121757 CVE marked in commit message in commit list below
* CVE-2026-121758 (https://sourceware.org/bugzilla/show_bug.cgi?id=34774)
* CVE-2026-124024 (https://sourceware.org/bugzilla/show_bug.cgi?id=34914)
* CVE-2026-126765 (https://sourceware.org/bugzilla/show_bug.cgi?id=34993)
  per https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=41a489d0532d145601f74809a03f8c3df971a0b6

Commits between the old SRCREV (124e9adcd4) and the new SRCREV (c35a0335ca):

c35a0335ca CVE-2026-121757: Avoid advancing read pointer twice on UHC/CP949 decode error (bug 35016)
132ffa0884 nptl: Release robust mutex after trylock returns ENOTRECOVERABLE (BZ #27458)
33dd058451 iconvdata: IBM1390/IBM1399 encoders read past input bounds (bug 34914)
3492f4475f math: Sync erfc with CORE-MATH ac1993d8 (BZ 35052)
41a489d053 Add BZ entries for recent commit to NEWS
5ff53c9b1a math: Do not set signgam in lgammaf@GLIBC_2.23 (BZ 35053)
b42da6510f math: Sync tgamma with CORE-MATH
531a682fe3 math: Sync lgamma with CORE-MATH
8f86c00093 math: Sync acosh with CORE-MATH 887cab6f
95a049c9ef posix: Fix double free after allocation failure in glob (BZ 34993)
87b31f8ef8 powerpc: Fix stack buffer overflow in loader error messages (bug 34541)
7d08e832e8 elf: Consume hex arguments in _dl_exception_create_format length pass
e7879481b6 Fix resolved bug list indentation in NEWS
b259708f86 Add a few BZ entries to NEWS
5f7cc102a7 iconv: ISO-2022-CN-EXT: fix SO handling without a designation (bug 34774)
f80cc18cff malloc: Fix mremap_chunk statistics [BZ #34706]
7e33f3a653 malloc: Preserve errno in tcache_free_init [BZ #34890]
81a7bd50c9 Add a few BZ entries to NEWS

Testing Results:
+--------------+--------+--------+------+
| Result       | Before | After  | Diff |
+--------------+--------+--------+------+
| FAIL         | 111    | 112    | +1   |
| PASS         | 6633   | 6637   | +4   |
| XFAIL        | 16     | 16     |  0   |
| XPASS        | 4      | 4      |  0   |
| UNSUPPORTED  | 561    | 561    |  0   |
+--------------+--------+--------+------+

Changes in testcases:                Before  After
iconvdata/tst-bug35016                  ---  PASS
iconvdata/tst-iconv-ibm1390             ---  PASS
math/test-signgam-compat                ---  PASS
nptl/tst-robust-trylock-notrecoverable  ---  FAIL
posix/tst-glob-nospace                  ---  PASS

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: Fixed a 2.44 -> 2.43 typo]
---
 meta/recipes-core/glibc/glibc-version.inc | 2 +-
 meta/recipes-core/glibc/glibc_2.43.bb     | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/glibc/glibc-version.inc b/meta/recipes-core/glibc/glibc-version.inc
index ec079d9127a..9f6564b0ae2 100644
--- a/meta/recipes-core/glibc/glibc-version.inc
+++ b/meta/recipes-core/glibc/glibc-version.inc
@@ -1,6 +1,6 @@
 SRCBRANCH ?= "release/2.43/master"
 PV = "2.43+git"
-SRCREV_glibc ?= "124e9adcd407737f0462aa4ba38a37678e8941ec"
+SRCREV_glibc ?= "c35a0335cad5f6d0a48f38b59c08610e2e166711"
 SRCREV_localedef ?= "cba02c503d7c853a38ccfb83c57e343ca5ecd7e5"
 
 GLIBC_GIT_URI ?= "git://sourceware.org/git/glibc.git;protocol=https"
diff --git a/meta/recipes-core/glibc/glibc_2.43.bb b/meta/recipes-core/glibc/glibc_2.43.bb
index 5d2344389ff..f77ab84898b 100644
--- a/meta/recipes-core/glibc/glibc_2.43.bb
+++ b/meta/recipes-core/glibc/glibc_2.43.bb
@@ -25,7 +25,8 @@ CVE_STATUS_STABLE_BACKPORTS = "CVE-2025-15281 CVE-2026-0861 CVE-2026-0915 CVE-20
     CVE-2026-5435 CVE-2026-5450 CVE-2026-5928 CVE-2026-6238 CVE-2026-6791 \
     CVE-2026-6368 CVE-2026-19499 CVE-2026-77117 CVE-2026-80489 CVE-2026-18374 CVE-2026-8674 \
     CVE-2026-89092 CVE-2026-97399 CVE-2026-19542 CVE-2026-86805 CVE-2026-95818 \
-    CVE-2026-84243 CVE-2026-100290 CVE-2026-115819 \
+    CVE-2026-84243 CVE-2026-100290 CVE-2026-115819 CVE-2026-121757 CVE-2026-121758 CVE-2026-124024 \
+    CVE-2026-126765 \
 "
 CVE_STATUS_STABLE_BACKPORTS[status] = "cpe-stable-backport: fix available in used git hash"
 
