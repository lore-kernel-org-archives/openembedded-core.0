Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12421.1796632983485434370
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 00:43:04 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=D9nlHHah;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4062; q=dns/txt;
  s=iport01; t=1796632983; x=1797842583;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=mlJUwfgALy3D3stnyDY7N7m9bzD2f1YlHnlEQQgLRKo=;
  b=D9nlHHahOF4Q7t1vgRo9W0ts2ZG2+aahX2XfuMu6D3ZOTU7cFclmouw+
   9G52/XyMT7DsI/1KyHWwiizSUruIeeASpfZVm78h7TDL7H1SNXLLAcXs7
   sjOvJA261aLDJItT/in8UsaxmPi29z+8aK7rqEWYB5fuxeIvkEANAJ7dj
   sKrV18+BH2GgE6W+P9D8F6WZ8FLBgaJwGoIIKgnuYbYR0X4xgmXkbC1if
   KWT9ytA01uadNtMA7TwNqthLFBU20q+3cA29cDOWfoUk/Uk2IOsMfU0Bw
   2NLpnEg3TPAayzc0Yqs/X8TqHBEGs2n23wHpM0Pa2f4CcpTtVkbr/Qaq/
   Q==;
X-CSE-ConnectionGUID: dd2f0VbaTfetTfnbJpoT7Q==
X-CSE-MsgGUID: 3dDYv6tyR3eUOpnqXLxhzA==
X-IPAS-Result: =?us-ascii?q?A0BcAgC6cBZr/8pK/pBaHgEBCxIMggULgld1YUJJhFmPU?=
 =?us-ascii?q?4Ihi3mSNIF+DwEBAQ9EDQQBAZMrAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKA?=
 =?us-ascii?q?QEFAQEBAgEHBYEOE4ZPDZASASkPAXEBAwECAwImAi0jIYMCAYI6AzcCARG5c?=
 =?us-ascii?q?HqBMoEBg2kCQ1DYTA1ygWgBBQYUAYEKLoVCgyABhQZdGAGEficbgUlEhAl2g?=
 =?us-ascii?q?QWBGkIBAYU8gmoEgy6BVB6McwKBSIlySIECHANZLAFVEw0KCwcFgWgDNRIqF?=
 =?us-ascii?q?W4yHYEjOxcvWBsGBYEcgR6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQQ4HRVMJJ?=
 =?us-ascii?q?UMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHg?=
 =?us-ascii?q?QwnHRsXDgIoBhUhC4ELGgUHZhgNSBEsNxUZBD0BbgeVGoMfgQ4BEwEEE4EFQ?=
 =?us-ascii?q?CdeBpJtHZAmgiGBNZ9chC2MJZU7GjOqcwuYfY4LlgdNhGuBaDyBRwsHTSMVg?=
 =?us-ascii?q?yJTGQ+OLgsLg2CBf8xcJDUCCTIBAQcCBwIMAwuBaJACLYFRAQE?=
IronPort-Data: A9a23:9v+rHKw6r1FCFnikO3d6t+djxyrEfRIJ4+MujC+fZmUNrF6WrkUAm
 GNLDTyCO6vbNDD3f4x+adzj8xwPvJ+Emt5gGlc4/lhgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuaj1MsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJE06Z4NAxOx+PW9D6
 cAWLjovdhe/2NvjldpXSsE07igiBMDmJsYb/3pn1zycVa9gSpHYSKKM7thdtNsyrpkSQbCEO
 pZfNmYpNkyaC/FMEg9/5JYWlv2hl3L/bidwo1OOrq1x6G/WpOB0+Oa3a4uOIYTSLSlTth2Ui
 lPYoXjoOEoXCfuHzyO11mKslMaayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PK+kEOWX9NEN
 1dS/TIjq6U3/kGnQtTxGRqirxa5UgU0UtdKVul/4waXx++MukCSB3MPSXhKb9lOWNIKeAHGH
 2Shx7vBbQGDepXMIZ5B3t94dQ+PBBU=
IronPort-HdrOrdr: A9a23:7taMt6wbr5JEoX44zsc7KrPwGr1zdoMgy1knxilNoHtuA6mlfq
 GV7ZYmPHDP5gr5NEtMpTniAtjifZqjz/9ICOAqVN/INjUO01HGEGgN1+ffKkXbexHWx6p6yb
 pqdbR4BZnbCFh3itu/3SyDeuxQpOVuNMuT9IHjJ7AHd3AMV51d
X-Talos-CUID: 9a23:kyS7Cm1DhCSKQLjYsXN9gbxfFsx/fCXjxn7sLUKkNWhvQp+NTmPPwfYx
X-Talos-MUID: =?us-ascii?q?9a23=3Al9f6/g+1F6SOvPN9NMWxRRmQf5xkz5WwVlwcq84?=
 =?us-ascii?q?Lhu6cMzVAHyednh3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="62393300"
Received: from aer-l-core-01.cisco.com ([144.254.74.202])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 08:43:01 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-01.cisco.com (Postfix) with ESMTPS id 50F3B2A3A
	for <openembedded-core@lists.openembedded.org>; Mon,  7 Dec 2026 08:43:01 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id E866ECC1288; Mon,  7 Dec 2026 00:42:59 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][scarthgap][PATCH] m4: Fix CVE-2026-107189
Date: Mon,  7 Dec 2026 00:42:59 -0800
Message-Id: <20261207084259.3745529-1-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-01.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 08:43:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252175
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream branch-1.4 backport for
CVE-2026-107189 to Scarthgap m4 1.4.19. NVD identifies the
upstream fixing commit [1] in its CVE record [2].

Successfully built m4 and m4-native after applying the patch.
Validated runtime functionality with m4 ptest.

[1] https://github.com/autotools-mirror/m4/commit/69aef802fb25ab600d37210f44e5128633cbc432
[2] https://nvd.nist.gov/vuln/detail/cve-2026-107189

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 meta/recipes-devtools/m4/m4-1.4.19.inc        |  1 +
 .../m4/m4/CVE-2026-107189.patch               | 69 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 meta/recipes-devtools/m4/m4/CVE-2026-107189.patch

diff --git a/meta/recipes-devtools/m4/m4-1.4.19.inc b/meta/recipes-devtools/m4/m4-1.4.19.inc
index 4b1f847664..8a081c1e80 100644
--- a/meta/recipes-devtools/m4/m4-1.4.19.inc
+++ b/meta/recipes-devtools/m4/m4-1.4.19.inc
@@ -10,6 +10,7 @@ SRC_URI = "${GNU_MIRROR}/m4/m4-${PV}.tar.gz \
            file://ac_config_links.patch \
            file://0001-sigsegv-Fix-build-on-ppc-musl.patch \
            file://0001-Define-alignof_slot-using-_Alignof-when-using-C11-or.patch \
+           file://CVE-2026-107189.patch \
            "
 SRC_URI:append:class-target = " file://run-ptest \
                                 file://serial-tests-config.patch \
diff --git a/meta/recipes-devtools/m4/m4/CVE-2026-107189.patch b/meta/recipes-devtools/m4/m4/CVE-2026-107189.patch
new file mode 100644
index 0000000000..173abad173
--- /dev/null
+++ b/meta/recipes-devtools/m4/m4/CVE-2026-107189.patch
@@ -0,0 +1,69 @@
+From 9aace305f3975218849a55d6ce70605129fb15e3 Mon Sep 17 00:00:00 2001
+From: Paul Eggert <eggert@cs.ucla.edu>
+Date: Tue, 7 Jul 2026 12:25:34 -0700
+Subject: [PATCH] m4: fix undefined behavior for frozen INT_MAX
+
+Problem reported by Michał Majchrowicz.
+* src/freeze.c (reload_frozen_state):
+Use idx_t, not int, to record allocation sizes.
+(GET_STRING): Avoid undefined behavior if a frozen-state file
+has a string of length INT_MAX.
+
+CVE: CVE-2026-107189
+Upstream-Status: Backport [https://github.com/autotools-mirror/m4/commit/69aef802fb25ab600d37210f44e5128633cbc432]
+
+Backport Changes:
+- GNU m4 1.4.19 lacks ckd_add; the unchanged upstream hunk failed
+  do_compile with an undefined reference. Use its INT_ADD_WRAPV
+  helper for the same checked idx_t addition.
+- GNU m4 1.4.19 lacks ximalloc; the unchanged upstream hunk failed
+  do_compile with an undefined reference. Retain xcharalloc after
+  checked addition to allocate the same byte count. The upstream
+  allocator conversion is in upstream prerequisite
+  92641ac2ce8694e75f202f1bd2e3d8c99ee0df55.
+
+Signed-off-by: Bansi Raychura <braychur@cisco.com>
+---
+ THANKS       | 1 +
+ src/freeze.c | 7 ++++---
+ 2 files changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/THANKS b/THANKS
+index 86eab32..ae8910a 100644
+--- a/THANKS
++++ b/THANKS
+@@ -82,6 +82,7 @@ Matthew Woehlke         mw_triad@users.sourceforge.net
+ Matthias Rabe           rabe@mathematik.uni-bielefeld.de
+ Michael Fetterman       mafetter@ichips.intel.com
+ Michael L. Welcome      welcome@bigbird.llnl.gov
++Michał Majchrowicz           mmajchrowicz@afine.com
+ Mike Dupont             jamesmikedupont@googlemail.com
+ Mike Frysinger          vapier@gentoo.org
+ Mike Lijewski           lijewski@theory.tc.cornell.edu
+diff --git a/src/freeze.c b/src/freeze.c
+index 94671c3..df542e9 100644
+--- a/src/freeze.c
++++ b/src/freeze.c
+@@ -182,7 +182,7 @@ reload_frozen_state (const char *name)
+   int character;
+   int operation;
+   char *string[2];
+-  int allocated[2];
++  idx_t allocated[2];
+   int number[2];
+   const builtin *bp;
+   bool advance_line = true;
+@@ -246,10 +246,11 @@ reload_frozen_state (const char *name)
+     {                                                                   \
+       void *tmp;                                                        \
+       char *p;                                                          \
+-      if (number[(i)] + 1 > allocated[(i)])                             \
++      if (allocated[(i)] <= number[(i)])                                \
+         {                                                               \
+           free (string[(i)]);                                           \
+-          allocated[(i)] = number[(i)] + 1;                             \
++          if (INT_ADD_WRAPV (number[(i)], 1, &allocated[(i)]))           \
++            xalloc_die ();                                              \
+           string[(i)] = xcharalloc ((size_t) allocated[(i)]);           \
+         }                                                               \
+       if (number[(i)] > 0                                               \
-- 
2.44.4

