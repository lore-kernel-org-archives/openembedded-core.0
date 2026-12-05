Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4627.1796509045532395592
 for <openembedded-core@lists.openembedded.org>;
 Sat, 05 Dec 2026 14:17:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=ShsZRHIP;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-256628-20261205221721b99c2d67a900020739-g4x8my@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 20261205221721b99c2d67a900020739
        for <openembedded-core@lists.openembedded.org>;
        Sat, 05 Dec 2026 23:17:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=DZf849GicxmkOt2NtoH2hujcAb4wNJOvK431PsCR+4Q=;
 b=ShsZRHIPma49pDQYnEpu5lC8pKcq4DjBuHIuP27D+E/26yfyLlbaCvBRbMzJATV4q2KVSm
 WXMniVy5plNb9V+GeO8mWy+xkume8091Nzjrtt2lTjRV4X9bDaRmV/z9TI5bAsZ+nq5AfO2o
 XfEA4qb/kDP29DTv3hAHfR5v0wD9d1zkx+ePu99PwOgOV5gqRwcO8pa5Dtlj7PLQNQcyRy5b
 k34cnYcP+4BZM8R3lkQ6Mk4dbKCmp1t97f8htJb/W/AApkGEdgcBgoOn1vKzo8EkE5lrBrcw
 CGnnWkRMlZGVk4vdgZFky1C5HIBMUQGgRwwOIFGx0kqzD2+jhcfXsc4A==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] glibc: stable 2.44 branch updates to a19add984c
Date: Sat,  5 Dec 2026 23:17:17 +0100
Message-ID: <20261205221717.1642481-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 22:17:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252115
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Update SRCREV to pull the latest fixes from the upstream
release/2.44/master branch, including fixes for the following CVEs:
* CVE-2026-121757 CVE marked in commit message in commit list below
* CVE-2026-121758 (https://sourceware.org/bugzilla/show_bug.cgi?id=34774)
* CVE-2026-124024 (https://sourceware.org/bugzilla/show_bug.cgi?id=34914)
* CVE-2026-126765 (https://sourceware.org/bugzilla/show_bug.cgi?id=34993)
  per https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=b42be3d484e0593a96215dd315b2c8a4eff1a356

Commits between the old SRCREV (f715e9491c) and the new SRCREV (a19add984c):

a19add984c CVE-2026-121757: Avoid advancing read pointer twice on UHC/CP949 decode error (bug 35016)
556261af84 nptl: Release robust mutex after trylock returns ENOTRECOVERABLE (BZ #27458)
18d998ebe1 iconvdata: IBM1390/IBM1399 encoders read past input bounds (bug 34914)
c7f65355eb math: Sync erfc with CORE-MATH ac1993d8 (BZ 35052)
b42be3d484 Add BZ entries for recent commit to NEWS
94eb1bac6e math: Do not set signgam in lgammaf@GLIBC_2.23 (BZ 35053)
e769121e67 math: Sync tgamma with CORE-MATH
72c99610ae math: Sync lgamma with CORE-MATH
809fd7179d posix: Fix double free after allocation failure in glob (BZ 34993)
d3528b8e93 powerpc: Fix stack buffer overflow in loader error messages (bug 34541)
d64d0b800d elf: Consume hex arguments in _dl_exception_create_format length pass
049ee6efc2 Add a few BZ entries to NEWS
625054f30f iconv: ISO-2022-CN-EXT: fix SO handling without a designation (bug 34774)
c90470a5a0 malloc: Fix mremap_chunk statistics [BZ #34706]
3d15d5591a malloc: Preserve errno in tcache_free_init [BZ #34890]

Testing Results:
+--------------+--------+--------+------+
| Result       | Before | After  | Diff |
+--------------+--------+--------+------+
| FAIL         | 70     | 71     |  +1  |
| PASS         | 6041   | 6045   |  +4  |
| XFAIL        | 16     | 16     |  0   |
| UNSUPPORTED  |        | 590    |  0   |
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
 meta/recipes-core/glibc/glibc_2.44.bb     | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/glibc/glibc-version.inc b/meta/recipes-core/glibc/glibc-version.inc
index 0971422e4a..4741316ce6 100644
--- a/meta/recipes-core/glibc/glibc-version.inc
+++ b/meta/recipes-core/glibc/glibc-version.inc
@@ -1,6 +1,6 @@
 SRCBRANCH ?= "release/2.44/master"
 PV = "2.44+git"
-SRCREV_glibc ?= "f715e9491c062bbb50d32ccb05a8debc488dda39"
+SRCREV_glibc ?= "a19add984c222ca8da3a788990126a05e358b97f"
 SRCREV_localedef ?= "cba02c503d7c853a38ccfb83c57e343ca5ecd7e5"
 
 GLIBC_GIT_URI ?= "git://sourceware.org/git/glibc.git;protocol=https"
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glibc/glibc_2.44.bb
index f5588d78ae..6b2494a944 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -24,7 +24,8 @@ CVE_STATUS_GROUPS += "CVE_STATUS_STABLE_BACKPORTS"
 CVE_STATUS_STABLE_BACKPORTS = "\
     CVE-2026-5435 CVE-2026-19542 CVE-2026-18374 CVE-2026-19499 CVE-2026-77117 CVE-2026-80489 \
     CVE-2026-8674 CVE-2026-86805 CVE-2026-89092 CVE-2026-95818 CVE-2026-97399 \
-    CVE-2026-84243 CVE-2026-100290 CVE-2026-115819 \
+    CVE-2026-84243 CVE-2026-100290 CVE-2026-115819 CVE-2026-121757 CVE-2026-121758 CVE-2026-124024 \
+    CVE-2026-126765 \
 "
 CVE_STATUS_STABLE_BACKPORTS[status] = "cpe-stable-backport: fix available in used git hash"
 
