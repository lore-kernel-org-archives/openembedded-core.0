Received: from aer-iport-2.cisco.com (aer-iport-2.cisco.com [173.38.203.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30784.1796194753942389272
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:59:14 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=F4Mn7+U/;
 spf=pass (domain: cisco.com, ip: 173.38.203.52, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=10269; q=dns/txt;
  s=iport01; t=1796194754; x=1797404354;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=p3VWCPmDW6y0xy/6jQ8CiM7Jfkqtv7kDkhVv9CLVoNQ=;
  b=F4Mn7+U/ENW9pRL/7V+8Jvddp7Aq3Px8+8BuHFYpjDkpVMxWCwvZUrOE
   e18aEWDf/ebtpi0Ogwi0kWZkeNb5V12+FVA+GXt2JKA9xHZQnd+ZvRe+W
   uBPVBGAnKci5znrjht2PLfGHhyR1QG6SyVjuJk7kayPGYXCBZS73BOAT6
   2Vtu/RPefEUtPSIqYAlVuRwp50rperX6ohzZGo8hlqXeYt7uo9oHzjkU+
   T54vtC2lgvPJP1G7TYP1iY528ErJd1AgDjo5hUjQ7I1PXow2Tw5SfKgyL
   tofTos6jnc5uwWcKIzPC/E5B832VSLWMkzR6wY1QAOdr/Aah1PAK8vDEI
   g==;
X-CSE-ConnectionGUID: LM3vJwjhRxKISyysPKDlmw==
X-CSE-MsgGUID: /0mk4WmqRmO3PjOLyzHghw==
X-IPAS-Result: =?us-ascii?q?A0BMAgBawQ9r/9VK/pBaglmCGD91YENJA5ZKmiiEBYF+D?=
 =?us-ascii?q?wEBAQ8uFg0EAQGFBY4lAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBA?=
 =?us-ascii?q?gEHBYEOE4ZPDZASAQIBBCYLARgBLSwDAQJWBCMhgwIBgnQDEbdWgXkzgQGDK?=
 =?us-ascii?q?QGBVNszAQsUAYE4hUKIJV0YAYR+JxsbgXKBFYNqgQWBXAEBiCYEgiKBDIFUH?=
 =?us-ascii?q?mSMDwKBSIkOSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBH?=
 =?us-ascii?q?oESgQNbgSsmXQEhgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBG?=
 =?us-ascii?q?jU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4EKG?=
 =?us-ascii?q?A1IESw3FRkEPm4HlEh4ggYNARI9FjsBByQgAmN6LZMRHQkIkBWCIYE1nh6BP?=
 =?us-ascii?q?goog3qMJY0/h3waM6pzC5h9igsqg1YWlW9PhGuBaDyBWXAVgyIJShkPji4LC?=
 =?us-ascii?q?4EUAQmCQoUTyUgnMgIJAy8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:8LB43a4P2AXiC6A6fZnAzgxRtGzGchMFZxGqfqrLsTDasY5as4F+v
 jBMXGDQOa3YYmr1f4pxa9zjph5X6pCDm9VgHgBv+XpnZn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo/KUzBHf/g2QqazhMsfrawP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eGahD5MRoA2F05
 d85EyEcdSigq+az3+fuIgVsrpxLwMjDNY4F/3UlxjbDALN/G9bIQr7B4plT2zJYasJmRKqCI
 ZBENXwwMFKaOkYn1lQ/UPrSmM+khXT7ejxJoXqepLE85C7YywkZPL3FboaMIoLUH5Q9ckCw4
 TrD/DjGBwggMfvE8Tii1mO+puDPgnauMG4VPPjinhJwu3WU3mEVBRgcWFe3rPX8gUmkVvpbK
 lcI4WwptaU0+UmhQ9XxUhH+p2SL1iPwQPJZHvd/7ESGzbDZpl/DQGMFVTVGLtchsafaWAAX6
 7NApPuxbRQHjVFfYSv1Gmu8xd9qBRUoEA==
IronPort-HdrOrdr: A9a23:s9YtW6xHxzvzP0gyEY20KrPwGr1zdoMgy1knxilNoNJuHfBw8P
 re+cjzuiWUtN98YhwdcLO7Scu9qA3nlaKdiLN5VdzJYOCMggWVxe9ZgbcKuweQeBHWx6p6yb
 pqdbR4BZnbCFh3itu/3SyDeuxQpOVuNMuT9IHjJ7AHd3AMV51d
X-Talos-CUID: =?us-ascii?q?9a23=3A6i+zxGv84exMqp5bc8fEIxhS6IsBVybD7mjSI3W?=
 =?us-ascii?q?oKkdSWayOcXy8/KZ7xp8=3D?=
X-Talos-MUID: 9a23:0mLqeAlvZdJ1vXSjk8gVdnolbMJrv5urEXoIts4+ue6gJD5QNDeC2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="64106629"
Received: from aer-l-core-12.cisco.com ([144.254.74.213])
  by aer-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 06:59:10 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-12.cisco.com (Postfix) with ESMTPS id CA9DD1800034F;
	Wed,  2 Dec 2026 06:59:09 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 7022DCC1611; Tue,  1 Dec 2026 22:59:08 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][wrynose][PATCH 1/2] perl: fix CVE-2026-15534
Date: Tue,  1 Dec 2026 22:59:00 -0800
Message-Id: <20261202065901.211525-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-12.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:59:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251785
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the two upstream regex cache changes [1,2] identified in the
CVE announcement [3]. The first adjusts the countdown states so the
second can use STRLEN counters and guard cache allocation arithmetic.
The follow-up discussion clarifies the affected version range [4].

Include local corrections for gaps retained by the upstream fixes:
compute and save cache indexes as STRLEN, cast the pointer difference
before multiplication, and skip cache processing when the allocation
guard rejects the requested size.

[1] https://github.com/Perl/perl5/commit/568e6fd238867bb9e99fa3f47cba3169009239e0
[2] https://github.com/Perl/perl5/commit/54cf3d44cbbedd17d774e9a37921963e8fd5d0cb
[3] https://www.openwall.com/lists/oss-security/2026/08/09/12
[4] https://www.openwall.com/lists/oss-security/2026/08/09/13

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 .../perl/files/CVE-2026-15534_p1.patch        |  79 +++++++++++
 .../perl/files/CVE-2026-15534_p2.patch        | 132 ++++++++++++++++++
 meta/recipes-devtools/perl/perl_5.42.3.bb     |   2 +
 3 files changed, 213 insertions(+)
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-15534_p1.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch

diff --git a/meta/recipes-devtools/perl/files/CVE-2026-15534_p1.patch b/meta/recipes-devtools/perl/files/CVE-2026-15534_p1.patch
new file mode 100644
index 0000000..5cfd64e
--- /dev/null
+++ b/meta/recipes-devtools/perl/files/CVE-2026-15534_p1.patch
@@ -0,0 +1,79 @@
+From 568e6fd238867bb9e99fa3f47cba3169009239e0 Mon Sep 17 00:00:00 2001
+From: David Mitchell <davem@iabyn.com>
+Date: Tue, 30 Jun 2026 11:19:45 +0100
+Subject: [PATCH] regex super-linear cache: make countdown unsigned
+
+The super-linear cache is a block of flag bits malloc()ed during regex
+execution for patterns such as:
+
+    ((aaa)+)+
+
+which can go exponential in run time. The idea is that after the pattern
+has been executing for a while, the cache is malloced(), and subsequent
+failed iterations set a flag in the cache indicating a fail at this
+position, so that it can be failed quickly if a similar point is
+reached again after backtracking.
+
+The "executing for a while" bit is determined by setting a counter to a
+largish value, then counting down each time a WHILEM node is executed.
+When the count reaches zero, the cache is malloc()ed. When the count
+reaches -1, the cache becomes active, and no more decrements are done.
+
+This commit changes it so that the zero and -1 above become 1 and 0.
+This will allow the counter be made unsigned.
+
+This commit's only side effect is that the SLC will become active one
+iteration earlier than it did before. This isn't really an issue, as the
+current count start value is an extremely vague heuristic: the value
+used at the moment is (string length) x (the number of WHILEM nodes
+which can participate in the SLC).
+
+Actually changing the counter's type to unsigned will be done in the
+next commit.
+
+CVE: CVE-2026-15534
+Upstream-Status: Backport [https://github.com/Perl/perl5/commit/568e6fd238867bb9e99fa3f47cba3169009239e0]
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ regexec.c | 8 +++++---
+ 1 file changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/regexec.c b/regexec.c
+index 61b5c4a..53987b7 100644
+--- a/regexec.c
++++ b/regexec.c
+@@ -9142,7 +9142,8 @@ NULL
+                     reginfo->poscache_iter = reginfo->poscache_maxiter;
+                 }
+ 
+-                if (reginfo->poscache_iter-- == 0) {
++                if (reginfo->poscache_iter == 1) {
++                    reginfo->poscache_iter--;
+                     /* initialise cache */
+                     const SSize_t size = (reginfo->poscache_maxiter + 7)/8;
+                     regmatch_info_aux *const aux = reginfo->info_aux;
+@@ -9163,11 +9164,10 @@ NULL
+                     );
+                 }
+ 
+-                if (reginfo->poscache_iter < 0) {
++                if (reginfo->poscache_iter == 0) {
+                     /* have we already failed at this position? */
+                     SSize_t offset, mask;
+ 
+-                    reginfo->poscache_iter = -1; /* stop eventual underflow */
+                     offset  = (FLAGS(scan) & 0xf) - 1
+                                 +   (locinput - reginfo->strbeg)
+                                   * (FLAGS(scan)>>4);
+@@ -9183,6 +9183,8 @@ NULL
+                     ST.cache_offset = offset;
+                     ST.cache_mask   = mask;
+                 }
++                else
++                    reginfo->poscache_iter--;
+             }
+ 
+             /* Prefer B over A for minimal matching. */
+-- 
+2.35.6
diff --git a/meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch b/meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch
new file mode 100644
index 0000000..bfbbb36
--- /dev/null
+++ b/meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch
@@ -0,0 +1,132 @@
+From 54cf3d44cbbedd17d774e9a37921963e8fd5d0cb Mon Sep 17 00:00:00 2001
+From: David Mitchell <davem@iabyn.com>
+Date: Tue, 30 Jun 2026 12:14:52 +0100
+Subject: [PATCH] regex: make superlinear cache 64-bit clean
+
+(See the previous commit for an explanation of what the SLC is).
+
+The iter and maxiter variables associated with the SLC are currently
+declared as I32. This causes various possible issues, including
+potential out of bounds reads and writes of the cache in the presence of
+very large strings and many WHILEM nodes: for example when the string is
+over 128Mb and there are 16 nodes (the max).
+
+Following on from the previous commit which made iter never be negative,
+this commit changes the variables' type to STRLEN (typically equal to
+U64 on 64-bit systems) and does calculations in a way to avoid potential
+overflows. If an overflow *could* occur, the cache isn't enabled.
+
+Previously, a -ve overflow was "fixed" by setting maxiter to I32_MAX, and
++ve overflows weren't detected.
+
+No tests are added, since this code only affects very large strings
+using lots of memory and iterations, and such tests would crash on small
+memory machines.
+
+CVE: CVE-2026-15534
+Upstream-Status: Backport [https://github.com/Perl/perl5/commit/54cf3d44cbbedd17d774e9a37921963e8fd5d0cb]
+
+Backport Changes:
+- Correct upstream index-width gaps: use STRLEN for computed and
+  saved cache indexes, and cast the pointer difference before
+  multiplication.
+- Skip cache processing when the allocation guard rejects caching,
+  before reading or decrementing an uninitialized or stale countdown.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ regexec.c | 31 ++++++++++++++++++++-----------
+ regexp.h  |  6 +++---
+ 2 files changed, 23 insertions(+), 14 deletions(-)
+
+diff --git a/regexec.c b/regexec.c
+index 53987b7..e265e95 100644
+--- a/regexec.c
++++ b/regexec.c
+@@ -9133,22 +9133,29 @@ NULL
+                 if (!reginfo->poscache_maxiter) {
+                     /* start the countdown: Postpone detection until we
+                      * know the match is not *that* much linear. */
+-                    reginfo->poscache_maxiter
+-                        =    (reginfo->strend - reginfo->strbeg + 1)
+-                           * (FLAGS(scan)>>4);
+-                    /* possible overflow for long strings and many CURLYX's */
+-                    if (reginfo->poscache_maxiter < 0)
+-                        reginfo->poscache_maxiter = I32_MAX;
+-                    reginfo->poscache_iter = reginfo->poscache_maxiter;
++                    STRLEN len = reginfo->strend - reginfo->strbeg;
++                    /* number of participating WHILEMs */
++                    U8 n = (FLAGS(scan)>>4);
++
++                    /* Only do the calculations and enable the cache if it
++                     * won't overflow. This test is equivalent to:
++                     *    ((len + 1) * n  + 7) <= max(STRLEN)
++                     */
++                    if (len < ((~(STRLEN)0) - 7)/n) {
++                        reginfo->poscache_maxiter = (len + 1) * n;
++                        reginfo->poscache_iter = reginfo->poscache_maxiter;
++                    }
++                    else
++                        goto whilem_no_cache;
+                 }
+ 
+                 if (reginfo->poscache_iter == 1) {
+                     reginfo->poscache_iter--;
+                     /* initialise cache */
+-                    const SSize_t size = (reginfo->poscache_maxiter + 7)/8;
++                    const STRLEN size = (reginfo->poscache_maxiter + 7)/8;
+                     regmatch_info_aux *const aux = reginfo->info_aux;
+                     if (aux->poscache) {
+-                        if ((SSize_t)reginfo->poscache_size < size) {
++                        if (reginfo->poscache_size < size) {
+                             Renew(aux->poscache, size, char);
+                             reginfo->poscache_size = size;
+                         }
+@@ -9166,10 +9173,11 @@ NULL
+ 
+                 if (reginfo->poscache_iter == 0) {
+                     /* have we already failed at this position? */
+-                    SSize_t offset, mask;
++                    STRLEN offset;
++                    SSize_t mask;
+ 
+                     offset  = (FLAGS(scan) & 0xf) - 1
+-                                +   (locinput - reginfo->strbeg)
++                                +   (STRLEN)(locinput - reginfo->strbeg)
+                                   * (FLAGS(scan)>>4);
+                     mask    = 1 << (offset % 8);
+                     offset /= 8;
+@@ -9187,6 +9195,7 @@ NULL
+                     reginfo->poscache_iter--;
+             }
+ 
++          whilem_no_cache:
+             /* Prefer B over A for minimal matching. */
+ 
+             if (cur_curlyx->u.curlyx.minmod) {
+diff --git a/regexp.h b/regexp.h
+index fbe89eb..6d8fc6f 100644
+--- a/regexp.h
++++ b/regexp.h
+@@ -830,8 +830,8 @@ typedef struct {
+     char *cutpoint;      /* (*COMMIT) position (if any) */
+     regmatch_info_aux      *info_aux; /* extra fields that need cleanup */
+     regmatch_info_aux_eval *info_aux_eval; /* extra saved state for (?{}) */
+-    I32  poscache_maxiter; /* how many whilems todo before S-L cache kicks in */
+-    I32  poscache_iter;    /* current countdown from _maxiter to zero */
++    STRLEN poscache_maxiter; /* how many whilems todo before S-L cache kicks in */
++    STRLEN poscache_iter;    /* current countdown from _maxiter to zero */
+     STRLEN poscache_size;  /* size of regmatch_info_aux.poscache */
+     bool intuit;    /* re_intuit_start() is the top-level caller */
+     bool is_utf8_pat;    /* regex is utf8 */
+@@ -1044,7 +1044,7 @@ typedef struct regmatch_state {
+             CHECKPOINT  cp;             /* see note above "struct branchlike" */
+             CHECKPOINT  lastcp;         /* see note above "struct branchlike" */
+             char        *save_lastloc;  /* previous curlyx.lastloc */
+-            I32		cache_offset;
++            STRLEN      cache_offset;
+             I32		cache_mask;
+         } whilem;
+ 
+-- 
+2.35.6
diff --git a/meta/recipes-devtools/perl/perl_5.42.3.bb b/meta/recipes-devtools/perl/perl_5.42.3.bb
index 1a8b0e1..d118e4d 100644
--- a/meta/recipes-devtools/perl/perl_5.42.3.bb
+++ b/meta/recipes-devtools/perl/perl_5.42.3.bb
@@ -16,6 +16,8 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://0002-Constant-Fix-up-shebang.patch \
            file://determinism.patch \
            file://0001-cpan-Sys-Syslog-Makefile.PL-Fix-_PATH_LOG-for-determ.patch \
+           file://CVE-2026-15534_p1.patch \
+           file://CVE-2026-15534_p2.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
-- 
2.35.6
