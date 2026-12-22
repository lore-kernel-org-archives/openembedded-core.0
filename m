Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7269.1797979100652770923
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 14:38:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=f8NdZDiB;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.228, mailfrom: fm-256628-20261222223823c0905304980002072b-bswwlu@rts-flowmailer.siemens.com)
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 20261222223823c0905304980002072b
        for <openembedded-core@lists.openembedded.org>;
        Tue, 22 Dec 2026 23:38:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=13D4ZprBHBq2XKUpz/55qKSPCLtDcGu82SUywSmOy3Q=;
 b=f8NdZDiBsXMJBJ9QPLtV3aXycysovBNxzdQJ3algAd73pz2YL9rApmOI00W4GRuhnYIMNy
 ThB6IAqCje/CBMe/EPk4ZEIuwFEcZIsyfMPckU8nVjXTqki2kkAMZGBGpwHuQchISIIK3dHm
 GGQF82tvNmi0D81fMdrnzxcZjSx0VXCRK0TlQlhaaUZcedwkMnAuZJ4KuWLfyuhRX6BTF8E+
 2emAHDgQMtR0polzR2RT+P79hFsZ5EL1eoLQIrB9/e1WLlhIVEQ5+jcXdwH3siL2mL8pbduX
 7kB0azfoAlLypWsBr09V+psCgQor7S1sUSulIoZL6OW0W7jOQ03Hh1DA==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [wrynose][PATCH] glibc: stable 2.43 branch updates to 894db60b05
Date: Tue, 22 Dec 2026 23:37:51 +0100
Message-ID: <20261222223751.6308-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 22:38:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253577
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Update SRCREV to pull the latest fixes from the upstream
release/2.43/master branch, including fixes for the following CVEs:
* CVE-2026-136270, CVE-2026-145112, CVE-2026-146837, CVE-2026-146838, CVE-2026-148716
These are described in
https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=4fb68e19c173d077ae34f07886b2db40787d9836
while CVE-2026-146837 is indicated in commit message below.

Commits between the old SRCREV (c35a0335ca) and the new SRCREV (894db60b05):
894db60b05 CVE-2026-146837: catgets: Restrict path traversal in catopen (bug 35137)
a518d1764e CVE-2026-148716: resolv: Handle overlong server responses with RES_NOAAAA (bug 35140)
d57de90718 resolv: Context leak and assert after res_nsend with RES_NOAAAA (bug 35149)
c4346d8d74 posix: Fix check_matching return value on allocation failure (bug 34949)
fbe5008b11 AArch64: Fix inconsistent tie rounding in AdvSIMD pow(r) [BZ #35142]
d6f8691104 AArch64: Fix inconsistent tie rounding in AdvSIMD pow(r)f [BZ #35141]
4abc1ca3c4 posix: Fix double free in re_copy_regs (BZ 35136, CVE-2026-145112)
870d8e79ed intl: Add test for OUTPUT_CHARSET in AT_SECURE programs (CVE-2026-136270)
6570e979ff intl: Ignore OUTPUT_CHARSET in AT_SECURE programs (CVE-2026-136270)
8918113131 Fix MB_CUR_MAX in locales with stateful converters. [BZ #35092]
45b8830021 nptl: Restore the caller's cancellation state in sem_open (BZ 35054)

Testing Results (flaky tests excluded by 3 runs):
+--------------+--------+--------+------+
| Result       | Before |  After | Diff |
+--------------+--------+--------+------+
| FAIL         |   1145 |   1145 |    0 |
| PASS         |   5510 |   5515 |   +5 |
| XFAIL        |     16 |     16 |    0 |
| XPASS        |      4 |      4 |    0 |
| UNSUPPORTED  |    655 |    655 |    0 |
+--------------+--------+--------+------+

Changes in testcases:
+------------------------------------+--------+-------+
| Testcase                           | Before | After |
+------------------------------------+--------+-------+
| catgets/tst-catopen-path-traversal | ---    | PASS  |
| nptl/tst-sem20                     | ---    | PASS  |
| posix/bug-regex40                  | ---    | PASS  |
| posix/tst-regexec-regs-free        | ---    | PASS  |
| resolv/tst-resolv-noaaaa-truncated | ---    | PASS  |
+------------------------------------+--------+-------+

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-core/glibc/glibc-version.inc | 2 +-
 meta/recipes-core/glibc/glibc_2.43.bb     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/glibc/glibc-version.inc b/meta/recipes-core/glibc/glibc-version.inc
index 9f6564b0ae..4dd66dcae2 100644
--- a/meta/recipes-core/glibc/glibc-version.inc
+++ b/meta/recipes-core/glibc/glibc-version.inc
@@ -1,6 +1,6 @@
 SRCBRANCH ?= "release/2.43/master"
 PV = "2.43+git"
-SRCREV_glibc ?= "c35a0335cad5f6d0a48f38b59c08610e2e166711"
+SRCREV_glibc ?= "894db60b05147859102bdc36ba3923ce76fb6d1a"
 SRCREV_localedef ?= "cba02c503d7c853a38ccfb83c57e343ca5ecd7e5"
 
 GLIBC_GIT_URI ?= "git://sourceware.org/git/glibc.git;protocol=https"
diff --git a/meta/recipes-core/glibc/glibc_2.43.bb b/meta/recipes-core/glibc/glibc_2.43.bb
index f77ab84898..670f709320 100644
--- a/meta/recipes-core/glibc/glibc_2.43.bb
+++ b/meta/recipes-core/glibc/glibc_2.43.bb
@@ -26,7 +26,7 @@ CVE_STATUS_STABLE_BACKPORTS = "CVE-2025-15281 CVE-2026-0861 CVE-2026-0915 CVE-20
     CVE-2026-6368 CVE-2026-19499 CVE-2026-77117 CVE-2026-80489 CVE-2026-18374 CVE-2026-8674 \
     CVE-2026-89092 CVE-2026-97399 CVE-2026-19542 CVE-2026-86805 CVE-2026-95818 \
     CVE-2026-84243 CVE-2026-100290 CVE-2026-115819 CVE-2026-121757 CVE-2026-121758 CVE-2026-124024 \
-    CVE-2026-126765 \
+    CVE-2026-126765 CVE-2026-136270 CVE-2026-145112 CVE-2026-146837 CVE-2026-146838 CVE-2026-148716 \
 "
 CVE_STATUS_STABLE_BACKPORTS[status] = "cpe-stable-backport: fix available in used git hash"
 
