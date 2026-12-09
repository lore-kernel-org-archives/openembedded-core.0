Received: from aer-iport-7.cisco.com (aer-iport-7.cisco.com [173.38.203.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3925.1796794990055210577
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:43:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=AofjuZVs;
 spf=pass (domain: cisco.com, ip: 173.38.203.69, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=10218; q=dns/txt;
  s=iport01; t=1796794990; x=1798004590;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=VSemaZ8/Yx7yR1tn6YI4us9WxwreK1SUn9/fyf+OKmY=;
  b=AofjuZVs9DnGKWj62mTwVh0w1/kP2eqb8i1mTRy6x9Mz+OQIHSLrZXSO
   neluDysPw5/PSzKjGlXkKSg8VXFP0/6noRCBhSqfbB5G9NCA7EOhaEw5E
   MMaSsi+PbQCjc2h/Pmhb95cb3zIn2TPq5UnpEUiXwp/o3pKnOrhF+abE5
   iacUMjPyzRSb3JVu7FE5bwt4QFEfWrvIKI56p5wSAhrY/oBJjz9l3VoMZ
   aQZszaq8F5CrVJKPyIFjoYod8OWPvzQDimcvBNIbqgITeNrUWf1c53VFS
   XJsc9pNsz2vkZs1EP788UG29rRaN+D7Suz1zvzMjBmSfAaIOvxgXyuBD2
   A==;
X-CSE-ConnectionGUID: GNBGp2CvTkebt0xtXMjH7Q==
X-CSE-MsgGUID: 4bln7TtXQxiZYwfEooq7Ag==
X-IPAS-Result: =?us-ascii?q?A0BMAgDm6Bhr/81K/pBaglmCGD91YENJA5ZKmieEBYF+D?=
 =?us-ascii?q?wEBAQ8uFg0EAQGFBY4mAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBA?=
 =?us-ascii?q?gEHBYEOE4ZPDZASAQIBBCYLARgBLSwDAQJWBCMhgwIBgnQDEbtGgXkzgQGDK?=
 =?us-ascii?q?QGBVNszAQsUAYE4hUKIJ10YAYR+JxsbgXKBFYNqgQWBXAEBiCYEgiKBDIFUH?=
 =?us-ascii?q?mSMDAKBSIoDSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBH?=
 =?us-ascii?q?oESgQNbgSsmXQEhgQaBdgKCUIIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBG?=
 =?us-ascii?q?jU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELG?=
 =?us-ascii?q?gUHbQcTGA1IESw3FRkEPm4HlSx4gggNARI9FjsBByQgAmN6LZMRHQkIkBWCI?=
 =?us-ascii?q?YE1nh6BPgoog3uMJY0/h3waM6pzC5h9igsqg1YWlW9PhGuBaDyBWXAVgyIJS?=
 =?us-ascii?q?hkPji4LC4EUAQmCQoUTyUgnMgIJAy8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:NuQDH6CbZt3y7xVW/33iw5YqxClBgxIJ4kV8jS/XYbTApD0nhTAAn
 TcaCjiCO/uOa2r8f98gbtyxpxxUucTQnNMxOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX9imYtWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE7NNEI1lsFpMk+et9HTle6
 cw9KhBSV0XW7w626OrTpuhEj8k5ac2uN4QFtzQ4kXfSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWcHgBfoO3WjPn8bC586lea5j1H0ciZTrxSeoq9fD237klIojOCxboe9ltqiGc9RmBmku
 lL/72XLMw4UGduY0GWs/Sf57gPItWahMG4IL5W/7vNsjViZy2AfBRFTXlyhrNG9i1WiQJRYM
 0ES9y8koKQ++UDtScPyNyBUu1aNswRZX59bFPc3rVnRjKHV+A2eQGMDS1atdeAbiSP/fhRyv
 nfhoj8jLWUHXGG9IZ5FyoqpkA==
IronPort-HdrOrdr: A9a23:VRi/K6ByPZNrNpzlHema55DYdb4zR+YMi2TDGXofdfUzSL38qy
 nAppUmPHPP5Qr5O0tQ++xoRpPhfZq0z/cciuMs1NyZMjUO1lHFEGgb1/qA/xTQXwvj6+Vaya
 BsN4J6CNH2EBxGqPyS2njdLz7lq+P3lpxBQozlvhBQcT0=
X-Talos-CUID: 9a23:Iiag5WPTyfM8ue5Ddw9N21ZOMd4ZcXDX0C/AP3+dC0Y2cejA
X-Talos-MUID: 9a23:L01UnwV+pj4P6wrq/GPmgDc9CNtY2rSvOnESn7gBvNDbHCMlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="66140465"
Received: from aer-l-core-04.cisco.com ([144.254.74.205])
  by aer-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 05:43:08 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-04.cisco.com (Postfix) with ESMTPS id CD32A1800036D;
	Wed,  9 Dec 2026 05:43:07 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 8198ACC1611; Tue,  8 Dec 2026 21:43:06 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][scarthgap][PATCH 1/2] perl: fix CVE-2026-15534
Date: Tue,  8 Dec 2026 21:43:02 -0800
Message-Id: <20261209054303.2630653-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-04.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:43:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252324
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
 meta/recipes-devtools/perl/perl_5.38.4.bb     |   2 +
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
diff --git a/meta/recipes-devtools/perl/perl_5.38.4.bb b/meta/recipes-devtools/perl/perl_5.38.4.bb
index 8ce5d3f..42c8be0 100644
--- a/meta/recipes-devtools/perl/perl_5.38.4.bb
+++ b/meta/recipes-devtools/perl/perl_5.38.4.bb
@@ -25,6 +25,8 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://CVE-2026-57432-02.patch \
            file://CVE-2025-40909.patch \
            file://CVE-2026-19487.patch \
+           file://CVE-2026-15534_p1.patch \
+           file://CVE-2026-15534_p2.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
-- 
2.35.6
