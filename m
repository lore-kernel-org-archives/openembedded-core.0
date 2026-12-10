Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17605.1796896869433768188
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 02:01:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=dKGazE+5;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=10655; q=dns/txt;
  s=iport01; t=1796896869; x=1798106469;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XM+3fhbqN5hMaxTqjiouwxGb3cADYFRgiL9tDgFQlhY=;
  b=dKGazE+5lrExGIITkpPONq04pOV1m7Z4xJUxxcIhLAgbdpfl5v1LWH/N
   kPVGGZ9WgkQ8lLzO8comvVIPO3FoE9RwI6Aj925busnbTQ8d0X5NQG+5Z
   1ga01ZHXg4+AWU6XzyUAZzwKIso5nPObLYAtu/O/sQwxg67KKiN2patyf
   9HqiBges09gnCTNRwADAoLwCGD4MJfDpXqdVC4BVOOaEc0Cm2L5ikBj4a
   RNftHR7+C6u+r5uqSBo15e5hcB/QnO6+4z4RuqyT9s49OQZ67YNPk/vO9
   FSETo4nukIKOwWEpcUFj+XlO1qtNhQU0LQR9/kGCNp6aGAJHPGKRx1cm4
   g==;
X-CSE-ConnectionGUID: 0VmAvjWYSt2tc/NyWTYijQ==
X-CSE-MsgGUID: 93HjVbPzSJalP0z9xUGheA==
X-IPAS-Result: =?us-ascii?q?A0BNAgCCdxpr/9VK/pBaglmCGD91YENJA5ZKkVOIVIQFg?=
 =?us-ascii?q?X4PAQEBDy4WDQQBAYUFjiYCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBA?=
 =?us-ascii?q?QECAQcFgQ4Thk8NkBIBAgEEJgsBGAEtLAMBAlYEIyGDAgGCdAMRuV+BeTOBA?=
 =?us-ascii?q?YMpAYFU2zMBCxQBgTiFQognXRgBhH8nGxuBcoEVg2qBBYFcAQECGIEwhlwEg?=
 =?us-ascii?q?iKBDIFUHmSMDAKBSIoDSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHG?=
 =?us-ascii?q?wYFgRyBHoESgQNbgSsmXQEhgQaBdgKCUIIAAgFGQQ4HRVMJJUMSRyQiCBIJA?=
 =?us-ascii?q?RMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoB?=
 =?us-ascii?q?hUhC4ELGgUHbQcVGA1IESw3FRkEPm4HlS14gggNARI9FjsBByQgAmN6LSKSb?=
 =?us-ascii?q?x0JCJAVgiGBNZ4egT4KKIN7jCaNP4d8GjOqcwuYfYoLKoNWFpUjNGiEa4FoP?=
 =?us-ascii?q?IFZcBWDIglKGQ+OLgsLgRQBCYJChRPJRicyAgkDLwEBBwIHDgMLgWiQAYF/A?=
 =?us-ascii?q?QE?=
IronPort-Data: A9a23:6ykqEauVeWB3HUaJXaEHozCD8efnVAJfMUV32f8akzHdYApBsoF/q
 tZmKT/SO/uIZjDwc9BwOoS3oBtTv5ODzN4xHAtrrys8RigXgMeUXt7xwmUckM+xwmwvaGo9s
 q3yv/GZdJhcokf0/0nrb/656ykmiMlkf5KkYMbcICd9WAR4fykojBNnioYRj5Vh6TSDK1vlV
 eja/YuFaTdJ5xYuajhKsvja8Es21BjPkGpwUmIWNKgjUGD2zxH5PLpHTYmtIn3xRJVjH+LSb
 47r0LGj82rFyAwmA9Wjn6yTWhVirmn6ZFXmZtJ+AsBOszAazsAA+v9T2Mk0NS+7vw60c+VZk
 72hg3AfpTABZcUgkMxFO/VR/roX0aduoNcrKlDn2SCfItGvn3bEm51T4E8K0YIwothyKH9My
 s0jNGoRZVellt2K8bO5c7w57igjBJGD0II3s3x6iDWcBvE8TNWaGePB5MRT23E7gcUm8fT2P
 pZFL2AyMFKfP1sVYwx/5JEWxI9EglHzcDBcoVOErII84nPYy0p6172F3N/9JIfTGZ8MwhvwS
 mTurj/ZAC8QDM6k6zOByiq+1//ysiP2cddHfFG/3rsw6LGJ/UQUEBAQWF6xrPW1h0L7UNVFJ
 mQQ+zEytu417EGtQ9z3UhG0rXLCuQQTM+e8CMUz5RvIzu/f5ByUQzFeCDVAc9ch8sQxQFTGy
 2O0oj8gPhQ32JX9dJ5X3u78Qe+aUcTNEVI/WA==
IronPort-HdrOrdr: A9a23:W4OY8aqUFTxzeVKMhvisGREaV5odeYIsimQD101hICG9vPb2qy
 nIpoV/6faaslcssR0b9OxoW5PwI080i6QU3WB5B97LN2PbUQCTQr2Kg7GP/9SZIVycysdtkY
 F9bqN5FNr8SXJ+jcr8/U2ENuxI+qjizEht7t2uqUuEimpRGsZd0zs=
X-Talos-CUID: 9a23:vaHK+GwxVzsMRJqLHAvaBgVMJMUMbH/i/UzMeVOzTkB4d4GkSF2prfY=
X-Talos-MUID: =?us-ascii?q?9a23=3AdqQsGww4oLvkfDyl0FchfKSNL1OaqPX1KEIzm60?=
 =?us-ascii?q?UgOuNMRQoKWaNsRu3T6Zyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,89,1794873600"; 
   d="scan'208";a="63142145"
Received: from aer-l-core-12.cisco.com ([144.254.74.213])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 10 Dec 2026 10:01:07 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-12.cisco.com (Postfix) with ESMTPS id 22A4618000AFC;
	Thu, 10 Dec 2026 10:01:07 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id BEF2DCC1611; Thu, 10 Dec 2026 02:01:05 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][blacksail][PATCH v2 1/2] perl: fix CVE-2026-15534
Date: Thu, 10 Dec 2026 02:01:02 -0800
Message-Id: <20261210100102.2269820-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-12.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 10:01:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252497
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the two upstream regex cache changes [1,2] identified in the
CVE announcement [3]. The first adjusts the countdown states so the
second can use STRLEN counters and guard cache allocation arithmetic.
The follow-up discussion clarifies the affected version range [4].

The same source changes are merged on OE-Core master [5].

[1] https://github.com/Perl/perl5/commit/568e6fd238867bb9e99fa3f47cba3169009239e0
[2] https://github.com/Perl/perl5/commit/54cf3d44cbbedd17d774e9a37921963e8fd5d0cb
[3] https://www.openwall.com/lists/oss-security/2026/08/09/12
[4] https://www.openwall.com/lists/oss-security/2026/08/09/13
[5] https://git.openembedded.org/openembedded-core/commit/?id=490e4b309d15a5653d61371608972ac2000ecfc9

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
Changes in v2:
- Justify the local changes in p2's Backport Changes section.
- Keep the source hunks unchanged and cite the OE-Core master fix.
---
 .../perl/files/CVE-2026-15534_p1.patch        |  79 ++++++++++
 .../perl/files/CVE-2026-15534_p2.patch        | 136 ++++++++++++++++++
 meta/recipes-devtools/perl/perl_5.44.0.bb     |   2 +
 3 files changed, 217 insertions(+)
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-15534_p1.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch

diff --git a/meta/recipes-devtools/perl/files/CVE-2026-15534_p1.patch b/meta/recipes-devtools/perl/files/CVE-2026-15534_p1.patch
new file mode 100644
index 00000000000..5cfd64e9bcf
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
index 00000000000..5ef6a80804e
--- /dev/null
+++ b/meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch
@@ -0,0 +1,136 @@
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
+- Use STRLEN for computed and saved cache offsets, and cast the
+  pointer difference before multiplication. The cache bit count is
+  bounded as STRLEN, but a signed computed offset can overflow on
+  32-bit systems and an I32 saved offset can truncate a valid index.
+  The cast keeps multiplication in the guard's unsigned width.
+- Skip cache processing when the allocation guard rejects the size.
+  Otherwise a zero countdown can be treated as an active cache and
+  access storage not allocated for this match. Ordinary WHILEM
+  matching continues without the cache.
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
diff --git a/meta/recipes-devtools/perl/perl_5.44.0.bb b/meta/recipes-devtools/perl/perl_5.44.0.bb
index 2c2e0755788..8b301a851c3 100644
--- a/meta/recipes-devtools/perl/perl_5.44.0.bb
+++ b/meta/recipes-devtools/perl/perl_5.44.0.bb
@@ -15,6 +15,8 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://perl-dynloader.patch \
            file://0002-Constant-Fix-up-shebang.patch \
            file://0001-cpan-Sys-Syslog-Makefile.PL-Fix-_PATH_LOG-for-determ.patch \
+           file://CVE-2026-15534_p1.patch \
+           file://CVE-2026-15534_p2.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
-- 
2.35.6
