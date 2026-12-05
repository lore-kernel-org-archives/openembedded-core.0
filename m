Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4630.1796509068094157739
 for <openembedded-core@lists.openembedded.org>;
 Sat, 05 Dec 2026 14:17:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=QOqrZUXx;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-256628-202612052217469f49a92ce7000207e7-ml7mgt@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612052217469f49a92ce7000207e7
        for <openembedded-core@lists.openembedded.org>;
        Sat, 05 Dec 2026 23:17:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=YmyVrKZWJU+SfDP1v6e74x5pIG9lbd0xwKNa59MWV6M=;
 b=QOqrZUXxlz8f+LOrlIQ/XtuqbECkHXuIxgHPQ3mB9qDOCFJjMszazuK7hr+TR1D9jlmwFl
 8dKRuEIKclSmn+9mkAFauKvYagbunjSwMIeBTm9pDp8/gWOLd/9hps8ZPnpXQh646DsM/FuR
 YMoh87w7LaiLgjAvaO7t1gBY+NTTW7ziLfWquruJevDOkVL+XUuJCXgjXtHckKfFfIX025lb
 IDVctro7BlGDBLWW1WvmOjGypvPU3FZXNT0QwN8xpScsl3FTB0rtjzo72jIjGglPHcmF3sbw
 vEwn5tk1OJhj7+/rf7i/F5Yq1klHXdf8mrWj/fiaTLyAs4fcCoJZX/dQ==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [wrynose][PATCH] glibc: stable 2.44 branch updates to c35a0335ca
Date: Sat,  5 Dec 2026 23:17:42 +0100
Message-ID: <20261205221742.1706473-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 22:17:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252117
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Update SRCREV to pull the latest fixes from the upstream
release/2.44/master branch, including fixes for the following CVEs:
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
---
 meta/recipes-core/glibc/glibc-version.inc | 2 +-
 meta/recipes-core/glibc/glibc_2.43.bb     | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/glibc/glibc-version.inc b/meta/recipes-core/glibc/glibc-version.inc
index ec079d9127..9f6564b0ae 100644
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
index 5d2344389f..f77ab84898 100644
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
 
