Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8670.1796856387508159052
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:46:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=VCgexqoU;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68039bef41=venkatasainath.ravikanti@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9HLs311183765;
	Wed, 9 Dec 2026 22:46:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=fbcQ7uOms
	Zi0bpL/GVxJ5vtcctutipPQe0XAfq10z0s=; b=VCgexqoUHadcsXPozVBrMxvs9
	MTeEOspc2/9ZAMRCyIUQ9QEOveVfDEVkytJG0lFA/kYRzgwYY/1RiHIe+tqt5Lic
	CEIyI2sO7bS360idEiAuHIVA8w8JV9jVRAEyMMSWfQudE1gFXfVHE4TNvoHrJvXQ
	zIfD/MDUAB83OQTL/nk6gihIUyyBpP4Ff8Mj3A/er81xjwmypxZTlZGG8sadZkwQ
	oWbzlHFqTLXIy2myeYehDitoDlo+dqQpTWCwV6d5qn5zWxVKyJQOjijA1a5JsmI1
	bkDqZB2afbn7kiOsyIJAHcOwMKGSgxQNa0tCz79hQ5WZcV4Aeu3jQnlHW3HXA==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc9k3yxaa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 22:46:13 +0000 (GMT)
Received: from ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Wed, 9 Dec 2026 14:46:12 -0800
Received: from oak-lpgbuild10.wrs.com (10.11.232.110) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Wed, 9 Dec 2026 14:46:12 -0800
From: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <jaipaul.cheernam@est.tech>, <mathieu.dubois-briand@bootlin.com>
Subject: [PATCH] flex: upgrade 2.6.4 -> 2.7.18
Date: Wed, 9 Dec 2026 22:46:12 +0000
Message-ID: <20261209224612.2139757-1-venkatasainath.ravikanti@windriver.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfXymKqmnJVYuKq
 VE029ZEC1Lik/8v05wMUyxJJRd8yBnvOpDr7hpJEiGXTCxYddeCp2hfUUa0U403LIH9YtBiuJQo
 J9lIRU6jCnzL3VmLJzlcUdjj57A8hN/TGZ4nFWp+ak3iGSz6JbJfKRYexGfgz4yxDFSthx15grn
 IXPhHybRnFbFGRwSDDgDtI4iYHjrxLdRxzeMPpfn44ai9EvaZaSnUzD1Cx0c8FEgtNnr5BpoFSI
 O8AdkDV/8p4e7riEqaQGovVAnUQLm6AcRmFoXuWez5/9UJRE3Z7ap7WYPogv0sQFHdnGG/hfHS5
 D3BqN/ZWfmJBhuROYg/hL84mEstDKBL2Sv6zV4IW2tcLL2htWgGvf2Rm3PYhnM/IQz/4yXnW/Sf
 bP1yNeiuRXylpVd6giJkkMh+5eSu6u6CWmu9LZPcOTbnVxdIsaJ2uCjqeI8Jx2QbR1DPrmMoL8B
 spvEq+b793CDrbJ5FLQ==
X-Proofpoint-GUID: FFNLZjXOa0YoGwyuHeSFINlQ6u2vB59_
X-Authority-Analysis: v=2.4 cv=ROUmjIi+ c=1 sm=1 tr=0 ts=6b19da36 cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=fTW__CHxibyLmBMfj2wP:22 a=BINUdPhRAAAA:20 a=NEAV23lmAAAA:8 a=mDV3o1hIAAAA:8
 a=t7CeM3EgAAAA:8 a=AUd_NHdVAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=FP58Ms26AAAA:8 a=7CQSdrXTAAAA:8 a=u_o9_tpwAAAA:8 a=omOdbC7AAAAA:8
 a=MCenrtr20z780C48Ml4A:9 a=MU-x3rr0QzMZm3bE:21 a=FdTzh2GWekK77mhwV6Dw:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=soVfbJ1gJpTQAXIVnEm1:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX3YC0yTRKlDId
 R8H4HcmnqInxpkGZK9twSC5A684MLLWscrIx9bTZO494hRcl6A3hkRU69QUs0Da0nWynbNAErsg
 1bvk8Hq/dCTLkMlHYqvgxfKMs5SFJSb0cMxQzBLj5r8RHTGR+pxe
X-Proofpoint-ORIG-GUID: FFNLZjXOa0YoGwyuHeSFINlQ6u2vB59_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 adultscore=0 suspectscore=0 clxscore=1011 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090086
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:46:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252483
Content-Type: text/plain; charset="utf-8"

AUH has been unable to upgrade flex because its rebase of the recipe
patches onto the new release hits conflicts in configure.ac.

Release notes:
https://github.com/westes/flex/blob/v2.7.18/NEWS

The 2.6.5 to 2.7.18 releases fix a number of scanner and generator
bugs, including m4 macros in #line file names and %option values being
run while flex executes.

Patches dropped as they are included in the new release:
 - 0001-Match-malloc-signature-to-its-use.patch
 - 0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch
 - 0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch
 - 0001-build-tests-add-missing-parser-scanner-dependencies.patch
 - check-funcs.patch

Patch dropped as obsolete, buf_linedir() no longer exists and the
remaining #line writers check gen_line_dirs correctly:
 - 0001-Emit-no-line-directives-if-gen_line_dirs-is-false.patch

The OE specific buildtests patch is rebased. A new patch makes
names_compat.nc skip, as the other compiler based tests already do,
when the target has no C compiler. It fails there otherwise.

License-Update: copyright years and a note about the scanner skeletons
updated in COPYING, no license change.

The new bootstrap stage1flex is built for the build host and runs m4
during the build, but configure hardcodes the target path of m4 into
it, which does not exist when building nativesdk-flex (the
autobuilder failure reported on the 2.7.15 upgrade). flex uses $M4
when it is set, so pass the native m4 as M4 to make. The generated
test-yydecl-*.sh ptest scripts embed the path of the native flex, so
strip the sysroot prefix from them.

Blank CC_FOR_BUILD and CPP_FOR_BUILD in the installed ptest Makefile,
as LDFLAGS_FOR_BUILD already is. configure adds -std=gnu23 to
CC_FOR_BUILD on hosts with an older gcc, so flex-ptest otherwise
differs between build hosts (the reproducibility failure reported on
the 2.7.15 v2). The tests do not use either variable.

Tested on qemux86-64: flex, flex-native and nativesdk-flex build, and
core-image-minimal boots with no kernel oops or call trace. Before the
M4 change, the nativesdk-flex stage1flex fails exactly as on the
autobuilder ("exec of .../usr/bin/m4 failed", status 141); with it,
the build passes. ptest on the target gives 290 PASS, 5 SKIP and 0
FAIL out of 295, the skips being tests that need a compiler. All 295
tests pass with a compiler on the host. Recipes using flex-native
(iproute2, libpcap, libconfig, acpica, bc, at, libpam, libnl, kbd,
libcgroup, unfs3, libxkbcommon, babeltrace2, gobject-introspection,
vala) still build.

AI-Generated: Kiro CLI (model selected automatically by the service)
Signed-off-by: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
---
 ...directives-if-gen_line_dirs-is-false.patch | 32 ---------
 ...01-Match-malloc-signature-to-its-use.patch | 25 -------
 ...uild-Support-ac_-cv_-build_prog_cc_s.patch | 52 --------------
 ...SE_SYSTEM_EXTENSIONS-in-configure.ac.patch | 32 ---------
 ...-missing-parser-scanner-dependencies.patch | 51 --------------
 ...ip-the-test-when-the-C-compiler-cann.patch | 39 +++++++++++
 ...et-for-building-tests-without-runnin.patch | 10 +--
 .../flex/flex/check-funcs.patch               | 67 -------------------
 .../flex/{flex_2.6.4.bb => flex_2.7.18.bb}    | 20 +++---
 9 files changed, 55 insertions(+), 273 deletions(-)
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-Emit-no-line-directives-if-gen_line_dirs-is-false.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-Match-malloc-signature-to-its-use.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-build-tests-add-missing-parser-scanner-dependencies.patch
 create mode 100644 meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/check-funcs.patch
 rename meta/recipes-devtools/flex/{flex_2.6.4.bb => flex_2.7.18.bb} (77%)

diff --git a/meta/recipes-devtools/flex/flex/0001-Emit-no-line-directives-if-gen_line_dirs-is-false.patch b/meta/recipes-devtools/flex/flex/0001-Emit-no-line-directives-if-gen_line_dirs-is-false.patch
deleted file mode 100644
index c8202b6bd5..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-Emit-no-line-directives-if-gen_line_dirs-is-false.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 440f3f55739468cd26e22f31871eca8cbbd53294 Mon Sep 17 00:00:00 2001
-From: Oleksiy Obitotskyy <oobitots@cisco.com>
-Date: Wed, 6 Jan 2021 06:12:14 -0800
-Subject: [PATCH] Emit no #line directives if gen_line_dirs is false
-
-If we set --noline we should not print line directives.
-But setting --noline means gen_line_dirs is false.
-
-Upstream-Status: Submitted
-Signed-off-by: Oleksiy Obitotskyy <oobitots@cisco.com>
----
- src/buf.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/buf.c b/src/buf.c
-index 185083c..4439e28 100644
---- a/src/buf.c
-+++ b/src/buf.c
-@@ -95,8 +95,8 @@ struct Buf *buf_linedir (struct Buf *buf, const char* filename, int lineno)
-     const char *src;
-     size_t tsz;
- 
--    if (gen_line_dirs)
--	return buf;
-+    if (!gen_line_dirs)
-+        return buf;
- 
-     tsz = strlen("#line \"\"\n")                +   /* constant parts */
-                2 * strlen (filename)            +   /* filename with possibly all backslashes escaped */
--- 
-2.26.2.Cisco
-
diff --git a/meta/recipes-devtools/flex/flex/0001-Match-malloc-signature-to-its-use.patch b/meta/recipes-devtools/flex/flex/0001-Match-malloc-signature-to-its-use.patch
deleted file mode 100644
index fc3b8c563d..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-Match-malloc-signature-to-its-use.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From cec508013706ef06dbac036905a90cbe075fa03d Mon Sep 17 00:00:00 2001
-From: Richard Barnes <rbarnes@umn.edu>
-Date: Wed, 2 Oct 2024 10:35:09 -0700
-Subject: [PATCH] Match `malloc` signature to its use
-
-Upstream-Status: Submitted [https://github.com/westes/flex/pull/674]
-
-Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
----
- lib/malloc.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/lib/malloc.c b/lib/malloc.c
-index 75e8ef9..701b9b3 100755
---- a/lib/malloc.c
-+++ b/lib/malloc.c
-@@ -3,7 +3,7 @@
-      
-      #include <sys/types.h>
-      
--     void *malloc ();
-+     void *malloc (size_t n);
-      
-      /* Allocate an N-byte block of memory from the heap.
-         If N is zero, allocate a 1-byte block.  */
diff --git a/meta/recipes-devtools/flex/flex/0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch b/meta/recipes-devtools/flex/flex/0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch
deleted file mode 100644
index be7cc5ff5d..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-From 41f4c52fa5661551842c5a57a2b6f93382176bd6 Mon Sep 17 00:00:00 2001
-From: Kang-Che Sung <explorer09@gmail.com>
-Date: Wed, 16 Oct 2024 21:56:44 +0800
-Subject: [PATCH] ax_prog_cc_for_build: Support ac_{,cv_}build_prog_cc_stdc
-
-Improve compatibility with Autoconf 2.70 and later. Add support for
-these variables for indicating build compiler capabilities:
-* ac_cv_build_prog_cc_stdc (corresponding to ac_cv_prog_cc_stdc;
-  Autoconf 2.70)
-* ac_build_prog_cc_stdc (corresponding to ac_prog_cc_stdc;
-  Autoconf 2.70)
-* ac_cv_build_prog_cc_c23 (corresponding to ac_cv_prog_cc_c23;
-  Autoconf 2.73)
-
-Upstream-Status: Backport [https://github.com/autoconf-archive/autoconf-archive/commit/8a970ce96721f516fef4226e5eca8da341159765]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- m4/ax_prog_cc_for_build.m4 | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/m4/ax_prog_cc_for_build.m4 b/m4/ax_prog_cc_for_build.m4
-index 77fd346..d48e622 100644
---- a/m4/ax_prog_cc_for_build.m4
-+++ b/m4/ax_prog_cc_for_build.m4
-@@ -45,9 +45,12 @@ dnl Use the standard macros, but make them use other variable names
- dnl
- pushdef([ac_cv_prog_CPP], ac_cv_build_prog_CPP)dnl
- pushdef([ac_cv_prog_gcc], ac_cv_build_prog_gcc)dnl
-+pushdef([ac_cv_prog_cc_c23], ac_cv_build_prog_cc_c23)dnl
-+pushdef([ac_cv_prog_cc_stdc], ac_cv_build_prog_cc_stdc)dnl
- pushdef([ac_cv_prog_cc_works], ac_cv_build_prog_cc_works)dnl
- pushdef([ac_cv_prog_cc_cross], ac_cv_build_prog_cc_cross)dnl
- pushdef([ac_cv_prog_cc_g], ac_cv_build_prog_cc_g)dnl
-+pushdef([ac_prog_cc_stdc], ac_build_prog_cc_stdc)dnl
- pushdef([ac_cv_exeext], ac_cv_build_exeext)dnl
- pushdef([ac_cv_objext], ac_cv_build_objext)dnl
- pushdef([ac_exeext], ac_build_exeext)dnl
-@@ -105,11 +108,14 @@ popdef([CPP])dnl
- popdef([CC])dnl
- popdef([ac_objext])dnl
- popdef([ac_exeext])dnl
-+popdef([ac_prog_cc_stdc])dnl
- popdef([ac_cv_objext])dnl
- popdef([ac_cv_exeext])dnl
- popdef([ac_cv_prog_cc_g])dnl
- popdef([ac_cv_prog_cc_cross])dnl
- popdef([ac_cv_prog_cc_works])dnl
-+popdef([ac_cv_prog_cc_stdc])dnl
-+popdef([ac_cv_prog_cc_c23])dnl
- popdef([ac_cv_prog_gcc])dnl
- popdef([ac_cv_prog_CPP])dnl
-
diff --git a/meta/recipes-devtools/flex/flex/0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch b/meta/recipes-devtools/flex/flex/0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch
deleted file mode 100644
index 60bf7ce8cf..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From ed1f7e9de0d6a1d5a9e581e02a63593d22cf1e52 Mon Sep 17 00:00:00 2001
-From: Explorer09 <explorer09@gmail.com>
-Date: Mon, 4 Sep 2017 10:47:33 +0800
-Subject: [PATCH] build: AC_USE_SYSTEM_EXTENSIONS in configure.ac.
-
-This would, e.g. define _GNU_SOURCE in config.h, enabling the
-reallocarray() prototype in glibc 2.26+ on Linux systems with that
-version of glibc.
-
-Fixes #241.
-
-Upstream-Status: Backport
-Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
----
- configure.ac | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/configure.ac b/configure.ac
-index 55e774b..c879fe1 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -25,8 +25,10 @@
- # autoconf requirements and initialization
- 
- AC_INIT([the fast lexical analyser generator],[2.6.4],[flex-help@lists.sourceforge.net],[flex])
-+AC_PREREQ([2.60])
- AC_CONFIG_SRCDIR([src/scan.l])
- AC_CONFIG_AUX_DIR([build-aux])
-+AC_USE_SYSTEM_EXTENSIONS
- LT_INIT
- AM_INIT_AUTOMAKE([1.11.3 -Wno-portability foreign check-news std-options dist-lzip parallel-tests subdir-objects])
- AC_CONFIG_HEADER([src/config.h])
diff --git a/meta/recipes-devtools/flex/flex/0001-build-tests-add-missing-parser-scanner-dependencies.patch b/meta/recipes-devtools/flex/flex/0001-build-tests-add-missing-parser-scanner-dependencies.patch
deleted file mode 100644
index 130eccc9b4..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-build-tests-add-missing-parser-scanner-dependencies.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-From 47e3916842ffefd7def84ae85758fdcceeb77839 Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@arm.com>
-Date: Thu, 20 Mar 2025 12:16:50 +0000
-Subject: [PATCH] build(tests): add missing parser->scanner dependencies
-
-With sufficient parallelism and `make --shuffle` to reorder builds the
-test suite occasionally fails to build with errors like this:
-
- tests/bison_yylval_parser.y:36:10: fatal error: bison_yylval_scanner.h: No such file or directory
-    36 | #include "bison_yylval_scanner.h"
-
-Solve this by adding the missing dependencies to the *_parser.o targets
-on the _scanner.h files.
-
-Upstream-Status: Submitted [https://github.com/westes/flex/pull/702]
-Signed-off-by: Ross Burton <ross.burton@arm.com>
----
- tests/Makefile.am | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 2cb51df..d0c199d 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -343,6 +343,7 @@ FLEX = $(top_builddir)/src/flex
- 
- bison_nr_main.$(OBJEXT): bison_nr_parser.h bison_nr_scanner.h
- bison_nr_scanner.$(OBJEXT): bison_nr_parser.h
-+bison_nr_parser.$(OBJEXT): bison_nr_scanner.h
- 
- bison_nr_scanner.h: bison_nr_scanner.c
- 	@if test ! -f $@; then rm -f $<; else :; fi
-@@ -350,6 +351,7 @@ bison_nr_scanner.h: bison_nr_scanner.c
- 
- bison_yylloc_main.$(OBJEXT): bison_yylloc_parser.h bison_yylloc_scanner.h
- bison_yylloc_scanner.$(OBJEXT): bison_yylloc_parser.h
-+bison_yylloc_parser.$(OBJEXT): bison_yylloc_scanner.h
- 
- bison_yylloc_scanner.h: bison_yylloc_scanner.c
- 	@if test ! -f $@; then rm -f $<; else :; fi
-@@ -357,6 +359,7 @@ bison_yylloc_scanner.h: bison_yylloc_scanner.c
- 
- bison_yylval_main.$(OBJEXT): bison_yylval_parser.h bison_yylval_scanner.h
- bison_yylval_scanner.$(OBJEXT): bison_yylval_parser.h
-+bison_yylval_parser.$(OBJEXT): bison_yylval_scanner.h
- 
- bison_yylval_scanner.h: bison_yylval_scanner.c
- 	@if test ! -f $@; then rm -f $<; else :; fi
--- 
-2.43.0
-
diff --git a/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch b/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
new file mode 100644
index 0000000000..b4f0ffe213
--- /dev/null
+++ b/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
@@ -0,0 +1,39 @@
+From f24fd4fe4e5fd9011b1aa9d7d2e6560d39487a07 Mon Sep 17 00:00:00 2001
+From: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
+Date: Mon, 30 Nov 2026 20:03:41 +0000
+Subject: [PATCH] names_compat.nc: skip the test when the C compiler cannot
+ compile
+
+The other compiler-dependent tests exit with status 77 (skipped) when
+they cannot compile a trivial file, for example when the test suite is
+run on a target that has no compiler installed. names_compat.nc runs the
+compiler unconditionally and reports a failure instead.
+
+Probe the compiler first and skip, in the same way as flexlexer_header.hdr.
+
+Upstream-Status: Pending
+Signed-off-by: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
+---
+ tests/names_compat.nc | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/tests/names_compat.nc b/tests/names_compat.nc
+index 0693548..6bdaf0f 100644
+--- a/tests/names_compat.nc
++++ b/tests/names_compat.nc
+@@ -27,6 +27,12 @@ esac
+ work=$(mktemp -d "${TMPDIR:-/tmp}/nc.XXXXXX") || exit 99
+ trap 'rm -rf "$work"' EXIT HUP INT QUIT TERM
+ 
++printf 'int main(void) { return 0; }\n' > "$work/trivial.c"
++if ! $CC_ARG -c -o "$work/trivial.o" "$work/trivial.c" >/dev/null 2>&1; then
++    echo "note: skipping $CC_ARG (cannot compile a trivial file)" >&2
++    exit 77
++fi
++
+ cat > "$work/own_type.l" <<'EOT'
+ %top{
+ struct yyguts_t;
+-- 
+2.54.0
+
diff --git a/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-tests-without-runnin.patch b/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-tests-without-runnin.patch
index 556c240b24..56ae496c9c 100644
--- a/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-tests-without-runnin.patch
+++ b/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-tests-without-runnin.patch
@@ -10,19 +10,19 @@ Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
  1 file changed, 3 insertions(+)
 
 diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 4ac3c17..0025cfe 100644
+index 84aa370..0d95090 100644
 --- a/tests/Makefile.am
 +++ b/tests/Makefile.am
-@@ -21,6 +21,9 @@
+@@ -23,6 +23,9 @@ AM_CFLAGS = $(WARNINGFLAGS)
  
- TESTS = $(check_PROGRAMS) options.cn
+ TESTS = $(check_PROGRAMS) options.cn skel_option.skel m4_injection.inj header_file_error.hfe fallthrough.ft bufsiz.bs flexlexer_header.hdr prefix_odr.odr names_compat.nc quoted_nul.nul line_placement.lp define_option.def call_arguments.ca
  
 +# This allows building tests without running them
 +buildtests: $(TESTS)
 +
  # The script testwrapper.sh will run most tests as is. A couple tests
- # in the suite end in .reject, .table and the like so that we can pass
+ # in the suite end in .direct, .cn. and the like so that we can pass
  # different arguments to the test runner. We list those extensions so
 -- 
-2.6.2
+2.54.0
 
diff --git a/meta/recipes-devtools/flex/flex/check-funcs.patch b/meta/recipes-devtools/flex/flex/check-funcs.patch
deleted file mode 100644
index 762275e7f8..0000000000
--- a/meta/recipes-devtools/flex/flex/check-funcs.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-Subject: build: Move dnl comments out of AC_CHECK_FUNCS
-
-Due to a bug, autoheader (2.69) will treat M4 dnl comments in a quoted
-argument of AC_CHECK_FUNCS as function tokens and generate a lot of
-redundant and useless HAVE_* macros in config.h.in.
-(Examples: HAVE_DNL, HAVE_AVAILABLE_, HAVE_BY)
-
-It seems to be this commit dbb4e94dc7bacbcfd4acef4f085ef752fe1aa03f of
-mine that revealed this autoheader bug, and the affected config.h.in
-had been shipped within flex-2.6.4 release tarball.
-
-I have reported the autoheader bug here:
-<https://lists.gnu.org/archive/html/bug-autoconf/2018-02/msg00005.html>
-
-As a workaround, let's move comments out of AC_CHECK_FUNCS.
-
-Upstream-Status: Backport
-Signed-off-by: Ross Burton <ross.burton@arm.com>
-
-Signed-off-by: Kang-Che Sung <explorer09@gmail.com>
-Signed-off-by: Zang Ruochen <zangrc.fnst@cn.fujitsu.com>
----
- configure.ac | 28 +++++++++++++---------------
- 1 file changed, 13 insertions(+), 15 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index 55e774b..5ea3a93 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -153,21 +153,19 @@ AC_FUNC_REALLOC
- AS_IF([test "$cross_compiling" = yes],
-    AC_MSG_WARN([result $ac_cv_func_realloc_0_nonnull guessed because of cross compilation]))
- 
--AC_CHECK_FUNCS([dup2 dnl
--memset dnl
--regcomp dnl
--strcasecmp dnl
--strchr dnl
--strdup dnl
--strtol dnl
--], [], [AC_MSG_ERROR(required library function not found on your system)])
--
--# Optional library functions
--AC_CHECK_FUNCS([dnl
--pow dnl           Used only by "examples/manual/expr"
--setlocale dnl     Needed only if NLS is enabled
--reallocarray dnl  OpenBSD function. We have replacement if not available.
--])
-+dnl Autoheader (<= 2.69) bug: "dnl" comments in a quoted argument of
-+dnl AC_CHECK_FUNCS will expand wierdly in config.h.in.
-+dnl (https://lists.gnu.org/archive/html/bug-autoconf/2018-02/msg00005.html)
-+
-+AC_CHECK_FUNCS([dup2 memset regcomp strcasecmp strchr strdup strtol], [],
-+  [AC_MSG_ERROR(required library function not found on your system)])
-+
-+# Optional library functions:
-+# pow - Used only by "examples/manual/expr".
-+# setlocale - Needed only if NLS is enabled.
-+# reallocarr - NetBSD function. Use reallocarray if not available.
-+# reallocarray - OpenBSD function. We have replacement if not available.
-+AC_CHECK_FUNCS([pow setlocale reallocarr reallocarray])
- 
- AC_CONFIG_FILES(
- Makefile
--- 
-2.25.1
-
diff --git a/meta/recipes-devtools/flex/flex_2.6.4.bb b/meta/recipes-devtools/flex/flex_2.7.18.bb
similarity index 77%
rename from meta/recipes-devtools/flex/flex_2.6.4.bb
rename to meta/recipes-devtools/flex/flex_2.7.18.bb
index ca040442af..6ab0c9d84f 100644
--- a/meta/recipes-devtools/flex/flex_2.6.4.bb
+++ b/meta/recipes-devtools/flex/flex_2.7.18.bb
@@ -9,21 +9,16 @@ LICENSE:${PN}-libfl = "BSD-3-Clause"
 DEPENDS = "${@bb.utils.contains('PTEST_ENABLED', '1', 'bison-native flex-native', '', d)}"
 BBCLASSEXTEND = "native nativesdk"
 
-LIC_FILES_CHKSUM = "file://COPYING;md5=e4742cf92e89040b39486a6219b68067 \
+LIC_FILES_CHKSUM = "file://COPYING;md5=2bd5c4986acf2ffb98ed66dc59d8e967 \
                     file://src/gettext.h;beginline=1;endline=17;md5=9c05dda2f58d89b850c399cf22e1a00c"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/flex-${PV}.tar.gz \
            file://run-ptest \
            file://0001-tests-add-a-target-for-building-tests-without-runnin.patch \
-           file://0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch \
-           file://check-funcs.patch \
-           file://0001-Emit-no-line-directives-if-gen_line_dirs-is-false.patch \
-           file://0001-build-tests-add-missing-parser-scanner-dependencies.patch \
-           file://0001-Match-malloc-signature-to-its-use.patch \
-		   file://0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch \
+           file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch \
            "
 
-SRC_URI[sha256sum] = "e87aae032bf07c26f85ac0ed3250998c37621d95f8bd748b31f15b33c45ee995"
+SRC_URI[sha256sum] = "c4c3c44ba8b8688b5004224a4667ba86a5a896b513ed67559bc63f474e58f261"
 
 GITHUB_BASE_URI = "https://github.com/westes/flex/releases"
 
@@ -38,7 +33,10 @@ M4 = "${bindir}/m4"
 M4:class-native = "${STAGING_BINDIR_NATIVE}/m4"
 EXTRA_OECONF += "ac_cv_path_M4=${M4} ac_cv_func_reallocarray=no"
 
-EXTRA_OEMAKE += "m4=${STAGING_BINDIR_NATIVE}/m4"
+# stage1flex is built for the build host and runs m4 while the build is still in
+# progress. Tell it to use the native m4 (flex honors the M4 environment variable)
+# instead of the target/SDK path that configure hardcodes into config_for_build.h.
+EXTRA_OEMAKE += "m4=${STAGING_BINDIR_NATIVE}/m4 M4=${STAGING_BINDIR_NATIVE}/m4"
 
 EXTRA_OEMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', 'FLEX=${STAGING_BINDIR_NATIVE}/flex', '', d)}"
 
@@ -70,12 +68,16 @@ do_install_ptest() {
 	    -e 's|${DEBUG_PREFIX_MAP}||g' \
 	    -e 's:${HOSTTOOLS_DIR}/::g' \
 	    -e 's:\(^LDFLAGS_FOR_BUILD =\).*:\1:g' \
+	    -e 's:\(^CC_FOR_BUILD =\).*:\1:g' \
+	    -e 's:\(^CPP_FOR_BUILD =\).*:\1:g' \
 	    -e 's:${RECIPE_SYSROOT_NATIVE}::g' \
 	    -e 's:${BASE_WORKDIR}/${MULTIMACH_TARGET_SYS}::g' \-e 's/^Makefile:/_Makefile:/' \
 	    -e 's/^srcdir = \(.*\)/srcdir = ./' -e 's/^top_srcdir = \(.*\)/top_srcdir = ./' \
 	    -e 's/^builddir = \(.*\)/builddir = ./' -e 's/^top_builddir = \(.*\)/top_builddir = ./' \
 	    -e 's:${UNINATIVE_LOADER}:${base_bindir}/false:g' \
 	    -i ${D}${PTEST_PATH}/Makefile
+	# The generated test scripts embed the path of the flex used to build them
+	sed -i -e 's:${RECIPE_SYSROOT_NATIVE}::g' ${D}${PTEST_PATH}/test-yydecl-*.sh
 }
 # The uninative loader is different on i386 & x86_64 hosts. Since it is only
 # being replaced with /bin/false anyway, it doesn't need to be part of the task
-- 
2.54.0

