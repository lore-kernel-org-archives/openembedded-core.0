Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7135.1797979090454163202
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 14:38:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=cPtcnOWd;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.228, mailfrom: fm-256628-20261222223806cf002dac4c0002072f-vdhpl0@rts-flowmailer.siemens.com)
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 20261222223806cf002dac4c0002072f
        for <openembedded-core@lists.openembedded.org>;
        Tue, 22 Dec 2026 23:38:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=yrufP45+OGUSojAMR0vh4FYYgxd5BgPEWPI89xEWVyo=;
 b=cPtcnOWdisW4p8rA8l9z6cgaYbfHWyQkwJucrp7uLjoxfn+vt9hPLXDr4NufbzD4xc+ft9
 G4J8JU840k3/3r2WiH0igPofhmPPnpYMvug2ana197tkntr/gaCsrND3vWzSMMVsUly7f8lH
 IBOHgbG+9ErbA8NuNpS8e6LgB7yfzs8S3qtaR6/YsCvYjOhil8J/fjMUxkY/sa5BLqsSXJjR
 NHDh1ke6nWF2qMxjzuBjbvHvHxfAdG2GkexFqd4szwlH8zq6GxK2XwhgShxtmq1tGA9txlT1
 FKGQeHu1v3qjcvUeKCPCtIViL25KuNtQv9o2H2J1qr5xqRD4nzkO8KLw==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] glibc: stable 2.44 branch updates to 21db70be62
Date: Tue, 22 Dec 2026 23:37:26 +0100
Message-ID: <20261222223726.6254-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 22:38:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253575
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Update SRCREV to pull the latest fixes from the upstream
release/2.44/master branch, including fixes for the following CVEs:
* CVE-2026-136270, CVE-2026-145112, CVE-2026-146837, CVE-2026-146838, CVE-2026-148716
These are described in
https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=4fb68e19c173d077ae34f07886b2db40787d9836
while CVE-2026-146837 is indicated in commit message below.

Commits between the old SRCREV (a19add984c) and the new SRCREV (21db70be62):
21db70be62 (origin/release/2.44/master) io: Read the whole directory in fts_children without a comparison function
3767f13e41 io: Stat the fts_children entries without a comparison function (BZ 35172)
94204e513b io: Do not alias fts to fts64 on mips64 n64
12a27e3e50 io: Do not alias fts and fts64 when inode types differ
ee48e27846 (kraj/release/2.44/master) stdlib: Restore FAIL_UNSUPPORTED in test-bz22786 when allocation fails
cea36da5af CVE-2026-146837: catgets: Restrict path traversal in catopen (bug 35137)
130a7a71ac CVE-2026-148716: resolv: Handle overlong server responses with RES_NOAAAA (bug 35140)
7635c22155 resolv: Context leak and assert after res_nsend with RES_NOAAAA (bug 35149)
833a517996 posix: Fix check_matching return value on allocation failure (bug 34949)
b29d2e0bb8 AArch64: Fix inconsistent tie rounding in AdvSIMD pow(r) [BZ #35142]
31160cc7f1 AArch64: Fix inconsistent tie rounding in AdvSIMD pow(r)f [BZ #35141]
7a7432bf06 posix: Fix double free in re_copy_regs (BZ 35136, CVE-2026-145112)
30ff431b19 nscd: Run tst-nscd-basic in a network namespace
9bbe41b6a0 support: Link links-dso-program with -Wl,--no-as-needed
d873791af3 intl: Add test for OUTPUT_CHARSET in AT_SECURE programs (CVE-2026-136270)
dbfe61f146 intl: Ignore OUTPUT_CHARSET in AT_SECURE programs (CVE-2026-136270)
72f64a83d5 Fix MB_CUR_MAX in locales with stateful converters. [BZ #35092]
437d009e01 nptl: Restore the caller's cancellation state in sem_open (BZ 35054)

Testing Results (flaky tests excluded by 2 runs):
+--------------+--------+--------+------+
| Result       | Before |  After | Diff |
+--------------+--------+--------+------+
| FAIL         |     72 |     72 |    0 |
| PASS         |   6043 |   6050 |   +7 |
| XFAIL        |     16 |     16 |    0 |
| XPASS        |      0 |      0 |    0 |
| UNSUPPORTED  |    590 |    590 |    0 |
+--------------+--------+--------+------+

Changes in testcases:
+-------------------------------------+--------+-------+
| Testcase                            | Before | After |
+-------------------------------------+--------+-------+
| catgets/tst-catopen-path-traversal  | ---    | PASS  |
| io/tst-fts-bz35172                  | ---    | PASS  |
| io/tst-fts-children-large           | ---    | PASS  |
| nptl/tst-sem20                      | ---    | PASS  |
| posix/bug-regex40                   | ---    | PASS  |
| posix/tst-regexec-regs-free         | ---    | PASS  |
| resolv/tst-resolv-noaaaa-truncated  | ---    | PASS  |
+-------------------------------------+--------+-------+

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-core/glibc/glibc-version.inc | 2 +-
 meta/recipes-core/glibc/glibc_2.44.bb     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/glibc/glibc-version.inc b/meta/recipes-core/glibc/glibc-version.inc
index 4741316ce6..ff587d09d9 100644
--- a/meta/recipes-core/glibc/glibc-version.inc
+++ b/meta/recipes-core/glibc/glibc-version.inc
@@ -1,6 +1,6 @@
 SRCBRANCH ?= "release/2.44/master"
 PV = "2.44+git"
-SRCREV_glibc ?= "a19add984c222ca8da3a788990126a05e358b97f"
+SRCREV_glibc ?= "21db70be62061aceded28ef1aa62606fde934463"
 SRCREV_localedef ?= "cba02c503d7c853a38ccfb83c57e343ca5ecd7e5"
 
 GLIBC_GIT_URI ?= "git://sourceware.org/git/glibc.git;protocol=https"
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glibc/glibc_2.44.bb
index 461f31a1df..1498f0243a 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -25,7 +25,7 @@ CVE_STATUS_STABLE_BACKPORTS = "\
     CVE-2026-5435 CVE-2026-19542 CVE-2026-18374 CVE-2026-19499 CVE-2026-77117 CVE-2026-80489 \
     CVE-2026-8674 CVE-2026-86805 CVE-2026-89092 CVE-2026-95818 CVE-2026-97399 \
     CVE-2026-84243 CVE-2026-100290 CVE-2026-115819 CVE-2026-121757 CVE-2026-121758 CVE-2026-124024 \
-    CVE-2026-126765 \
+    CVE-2026-126765 CVE-2026-136270 CVE-2026-145112 CVE-2026-146837 CVE-2026-146838 CVE-2026-148716 \
 "
 CVE_STATUS_STABLE_BACKPORTS[status] = "cpe-stable-backport: fix available in used git hash"
 
