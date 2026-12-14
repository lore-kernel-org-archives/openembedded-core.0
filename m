Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.66])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77892.1797262449982246069
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:34:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=cpMt/vqR;
 spf=pass (domain: est.tech, ip: 52.101.72.66, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WGoj56A1TwE2faP1jOHqe1aIAGpOs1b9MEQ2QBZwki6ZXsbBYoPMftcsL1FhxQt97E/8NjaMa5099NsVsPx1CPgKuv65B7nQEDdZ6v2XLoSShptNOu5/S9cd2eOEmbnkbPXjWEItD2igV+wyVKO5CSGVYfEh4zqo8D9VPeGhTKR6RMtII8mphpctRW92ctAxdNCE4/uWzoVYalNctEPL9S6XREAzjw2mci5qR73ztRtTM8hrnJS97GxK9cq8LgjyKFPv+OtVOz4djfl2BK1Y1pHfaRaa8eSMQT9LXS3Jf0CKPjcQfNsiI4S6WZkPCS1r8pEjQn/SXQ0H8ZTLqbgx6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZU/22iJ2Ev8kHK+fGIFdTsP3mRR+zc6MnKtzVgTDxA=;
 b=Mxf1jj6DgNKnFJ6wqaBYJ8Epm+OCfpVol24pjwR7sown15E+RftC4WJybOqJylhKjEQNbQhzjJGOpZmJxvOZK9YeC01vP/vm/ydEuu5qPp629jYCZS0eC20bBzSLPkvRBccmJZxAGrvmCB1Ab7p1WTbMuUjWWzpln6vdy/Rr6l2Q442IyUZLRSuWkrPARNsqmuQDqoN15Qrblj0jbomTv/6Atc2xSDWQHDuXJU/HxphqQrEv+hSxitf3uQNOyTzp0x+nPPlDFkTWNt20mqX4zweYp06JNc6UNiBNE1xbXeStmathrgQahzHV4nRyCMUJWEs/eN/Loqw4EyhM0DPd/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZU/22iJ2Ev8kHK+fGIFdTsP3mRR+zc6MnKtzVgTDxA=;
 b=cpMt/vqRo2vP1g8I2h4owBg71Y3ieChs+F72+tqjO3m9hxIycDhKsZZndkjp8ANq04S/QHcmOx/jhkdogK+dTPuz2sVr+ViaFZ3/cGhNS3vVVOjQt7wCrZ1hUf1/nNC2fvKA1dLHRyM+yxdzE5fQu1pRDpCG1xGQSg1a/afewg/PgZp9aTArmxT4Aj9ZlwbmtvK8K+WCc6fTVgrsGz48t2EwmWA0Eprx1q3Q9WKj2e+BM3RN8Zb9sQSS9k4pP/w7kqaqo3GTweF/zGpoMa3GuF0OYI37w0bMkpgKpy9OFOnZXCga9aPFaNtsShYMxRolkIgf5JJPEd6jQ7Jg1UH6/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM8P189MB1171.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 15:33:11 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:33:11 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 2/2] elfutils: use upstream's parallel test harness for ptest
Date: Mon, 14 Dec 2026 16:33:09 +0100
Message-ID: <20261214153309.98582-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204120821.88472-6-jaipaul.cheernam@est.tech>
References: <20261204120821.88472-6-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0344.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::9) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM8P189MB1171:EE_
X-MS-PublicTrafficType: Email
client-request-id: ef02f551-941b-4688-ae2d-f15bf95a57de
request-id: ce104314-952a-4086-4549-08df59f78f6b
X-MS-Office365-Filtering-Correlation-Id: ce104314-952a-4086-4549-08df59f78f6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|10086099003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022115727099003|261102124527099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261022113327099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3nfWW6lIwEF+h1ipuZYsB5UwCGDht4UFvYZCD/tIQG3krzQGN18igK/z0uWkj53siShxXIpNmhj0+aRNsmKGu008nmANT/Of72xenNRGuc/CDcPnTEK0vDl9IwvJyd2JW9KIaRseEwQhMto080RauU7uGZIAKWDdDljHJcBvZ33ds2dYSIGBhdMgSyEYCEkrKoV2LiX486cC8mNYnkKpfTwtc/7DguL5EN6aT8DsvHQ5qmgU/lz178RcGKw6WeY6yPJRcCnbQFgJs7dMFO7JfY8OrLrk89dg1MlNQh91HDtE1w71McFQ5cLQqU3iquXgQ2bIrRKv3hhJPqeA7Wvk6UGTG/oHPndmPChIGp+i9hBbYwVrmfapBjUlVbeI/j2LVz0QsJfouEH1VrrTsg9tnKh7s1Yeuz3AQ4OJtFeqvPi3nRhO9ghMUCjMxvLwS6vQO6EHEXf+zV9289Ao4QOtix4KdbpiOrP9yI/9N5XHWFU7rzKHIdz9QcHbhdqaeKJFhvGzZkbNFJy3t++af9bAeZ8vfDA0ab01BezBnd6mCkCHPPyLRO8DRrI+HCrXqW8nbPDhc338b5VSAlaCF2aujI86SDVEwEuAc3JKM8+hHSSXXq5iqvMrEZMbtabPTDlSl4KxDnA83GSTRs4ts9AtzuYUgYu3cFIIjDxbs1Lp8Iw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(10086099003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022115727099003)(261102124527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022113327099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?M2+g0vpp+YoYkF7/figPicrXdS053Gy76IJV8BLhb2K6z7Chvu82wjyfBgo3?=
 =?us-ascii?Q?ItkOD/NiAApQYvYHpL5bMCfpnt/G5foze983l7HaxtIYANAVJFcYjLROHHy9?=
 =?us-ascii?Q?BwSc/An0u4FqDFufd/Unp8tS3vmXZVo7oTrJsil3zHFXt24f1NuhWM++aIce?=
 =?us-ascii?Q?4JY52KAT8ZfjK7J1t0a+FmON1kN4NQCRZsA2khCm33a6/kNxcSESdxUun44H?=
 =?us-ascii?Q?cXqFQZKNEq4yiPFnihafpn9J/P3djZSvv8evcB6DxVURyv2lL1o6tA2Vp8x6?=
 =?us-ascii?Q?NyzNR9fC348FSLHL+cSuNRLIUZ3OeyjCARM6XRyOPdcs0FWSodO4gNCEGL0G?=
 =?us-ascii?Q?Wk6lA9b4pFUgroJmN2qfDqG4rHWgaGjzyuVBmQMVRRZOBQDL+Fd2yMwrBLjj?=
 =?us-ascii?Q?zJZb5et3zvAwVc5fCNkegXjs0IcIgiHwSZdE+FVFmz2uop7yPjZB1eSTUZJn?=
 =?us-ascii?Q?tJJOGC/oxwUNa5sbL6L9uEAdcJ7vPC9QcV+cYtPwVRaUQrx6fXSTEjI+AR/c?=
 =?us-ascii?Q?lqBiGFFCbQ1J4mj28W8MH26rXTOfLTk/qlA8jSi6MVZa+Hy88e5bnSSsX/qF?=
 =?us-ascii?Q?YxtWVFpjdqzVciS+gkFv4Y3e/qQAUgDCTPulSI/FlgnxN/gkB4XN6XKGO7EM?=
 =?us-ascii?Q?SbutUEuJt3q3lOMsTh2wRPUQSokXzwqE6zapdY/9A9Z7Q4w14NYQPpikw+Tt?=
 =?us-ascii?Q?FlRolJlSsq/wppdgCnSmeT/kjhm1uLLpOz0wB6c6fSdwgYVW5pZW4yJn4HxD?=
 =?us-ascii?Q?1K/O0V0sFKK0UYtb9O20GirVft/EhmhyVQDqHn/3KDYlgmMQS6u77DaOZq+N?=
 =?us-ascii?Q?SGc9BJpfWYX0dr/jPVUUdV4ciDr1PTEOW9ybG84K2tTv+Tv+mvIBB7NXCnAe?=
 =?us-ascii?Q?QQUp6Y6d2qW0X/oYjyD3EHaWDF66nuyZqUJRhLbhEu4ZhdFc1BfP+Xp+VvSo?=
 =?us-ascii?Q?vw7iyE4BURi22A2+5QB/3FqsibMyDT+mRQWGztYOYHXrTx0KSimTpJMus3sK?=
 =?us-ascii?Q?1d9E3iNuZRlvAZUk3bTP4E0GF4497uqFjXk3/2wOw7ZeFFL595AEEfhgPHRB?=
 =?us-ascii?Q?fZgCRzSM5LkHmywfoz51lfj4odCoZCLNGalXM4IUm04jds5tR/GLmU3KYRQ2?=
 =?us-ascii?Q?ovhRMyl81NSI2rPlPl+jKk7DYyS+WK67rGwy1oRGIbIMFYb4wUN1ehUq5HEL?=
 =?us-ascii?Q?beya/1Z/wPIBVUPwP6eR/jjxvI4arwjabSVYOZaTnGmUeGIAbNP7tEyfzEQ5?=
 =?us-ascii?Q?986mfvo0isjMb5hM6DJWmQj0V46MpsCwgkCbeE/aOxI0PQOnNRkcf1wzRyse?=
 =?us-ascii?Q?32HUHh5eyRyXfdyHolNt7YwRxZG4bxvVyIDlHNfb92TEhb+IEPO1bjqmqFF+?=
 =?us-ascii?Q?Wfs6F7L6CE6BoYP7C2dBWB5Lt7DKgbHIUvbUmLTazX5eE24pzTB3hhhkjzkN?=
 =?us-ascii?Q?HmjRU24OoKSXJbpJi3BVNalkTe79By7hN40D8TKVPnBQUxzuNz0wS0ixeagx?=
 =?us-ascii?Q?KR5kzpzAULSE7FqluY3lKUFXXU/MiGcXDMI4qNlKYABeLnsBIzjdo92KQPT2?=
 =?us-ascii?Q?vNlsdoqfs2G+6c3SQ4eOYzt0cm2VexEqijIWn6yavaAFkYQ5LYAxO9RPnTij?=
 =?us-ascii?Q?YloStfN/UyJSalpc5HeZDZ7jXqYHbHCC81mA1Kp28F+3AXl46/opsHM/DVWl?=
 =?us-ascii?Q?1T2mvQFtfNl8T1G5IXSc9FRyVD9KvK42ejyLsTR5cQwGziNYaCehvN6e5NAc?=
 =?us-ascii?Q?hjcSf2NqyQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ce104314-952a-4086-4549-08df59f78f6b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:33:10.9288
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 00tle9uh6TTlrCBv4aZSG1rMOtOnb2KSyLqOj7ZaitcrDmbvd3hlOEJUYnnzw7jfCSu8iBexhMQj/EwQu3D9h7FVCuV7Ayzyrf0hhKttdq4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1171
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:34:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252847
Content-Type: text/plain; charset="utf-8"

run-ptest uses installcheck-local, so serial-tests is no longer needed.
Install config/test-driver, pass AWK=3Dawk and print test-suite.log on
failure.

core-image-ptest-elfutils on qemux86-64, passed before -> after:
  glibc: 261 -> 257, 0 failed
  musl:  254 -> 250, 0 failed

The 4 dropped passes were PASS: lines printed by elf-from-memory and
ar-getarsym-mem, miscounted as tests. Both still run and pass.

AI-Generated: Uses Kiro CLI (claude-opus-5.5)
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../elfutils/elfutils_0.197.bb                |  3 ++-
 .../elfutils/files/ptest.patch                | 23 ++++---------------
 .../recipes-devtools/elfutils/files/run-ptest |  7 +++++-
 3 files changed, 12 insertions(+), 21 deletions(-)

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipe=
s-devtools/elfutils/elfutils_0.197.bb
index 2171d41c1f5..1718da14b58 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -57,7 +57,7 @@ do_compile_ptest() {
 	cd ${B}/tests
 	# test-nlist has a custom rule using test_nlist_CFLAGS (-g -O0), which la=
cks
 	# the debug prefix maps and leaks build paths; use the standard CFLAGS
-	oe_runmake buildtest-TESTS oecheck 'test_nlist_CFLAGS=3D$(CFLAGS)'
+	oe_runmake oecheck 'test_nlist_CFLAGS=3D$(CFLAGS)'
 }
 PTEST_PARALLEL_MAKE =3D ""
=20
@@ -105,6 +105,7 @@ do_install_ptest() {
 	cp -r ${B}/tests/*                      ${D}${PTEST_PATH}/tests
 	cp -r ${B}/config.h                     ${D}${PTEST_PATH}
 	cp -r ${B}/config/profile.sh            ${D}${PTEST_PATH}/config
+	cp ${S}/config/test-driver               ${D}${PTEST_PATH}/config
 	cp -r ${B}/backends                     ${D}${PTEST_PATH}
 	cp -r ${B}/debuginfod                   ${D}${PTEST_PATH}
 	sed -i '/^Makefile:/c Makefile:'        ${D}${PTEST_PATH}/tests/Makefile
diff --git a/meta/recipes-devtools/elfutils/files/ptest.patch b/meta/recipe=
s-devtools/elfutils/files/ptest.patch
index 771a6470ac5..9dfa21eae2e 100644
--- a/meta/recipes-devtools/elfutils/files/ptest.patch
+++ b/meta/recipes-devtools/elfutils/files/ptest.patch
@@ -3,36 +3,21 @@ From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Wed, 1 May 2019 16:37:48 +0100
 Subject: [PATCH] Changes to allow ptest to run standalone on target:
=20
-a) Run the tests serially
-b) Use the standalone test mode which allows the tests to be run in their
+a) Use the standalone test mode which allows the tests to be run in their
   'installled' locations on target (but not any of the standalone build pi=
eces)
-c) We want to use the binaries from their installed locations so the run-s=
ubr
+b) We want to use the binaries from their installed locations so the run-s=
ubr
    script needs tweaking to run them like that. The rpath conditional isn'=
t
    enough since we want the second entry in the case statement.
-d) Add an oecheck make target which we can use to build the test binaries =
we need
+c) Add an oecheck make target which we can use to build the test binaries =
we need
=20
 Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
=20
 Upstream-Status: Inappropriate [oe specific]
 ---
- configure.ac       | 2 +-
  tests/Makefile.am  | 2 ++
  tests/test-subr.sh | 6 ------
- 3 files changed, 3 insertions(+), 7 deletions(-)
+ 2 files changed, 2 insertions(+), 6 deletions(-)
=20
-diff --git a/configure.ac b/configure.ac
-index d3c0292..76bdda2 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -43,7 +43,7 @@ AC_COPYRIGHT([Copyright (C) 1996-2026 The elfutils devel=
opers.])
- AC_PREREQ(2.69)			dnl Minimum Autoconf version required.
-=20
- dnl We use GNU make extensions; automake 1.10 defaults to -Wportability.
--AM_INIT_AUTOMAKE([gnits 1.11 -Wno-portability dist-bzip2 no-dist-gzip par=
allel-tests])
-+AM_INIT_AUTOMAKE([gnits 1.11 -Wno-portability dist-bzip2 no-dist-gzip ser=
ial-tests])
- AM_MAINTAINER_MODE
-=20
- AM_SILENT_RULES([yes])
 diff --git a/tests/Makefile.am b/tests/Makefile.am
 index 261649f..bb36d3a 100644
 --- a/tests/Makefile.am
diff --git a/meta/recipes-devtools/elfutils/files/run-ptest b/meta/recipes-=
devtools/elfutils/files/run-ptest
index 3c6c14e47f9..4be9ff7f035 100644
--- a/meta/recipes-devtools/elfutils/files/run-ptest
+++ b/meta/recipes-devtools/elfutils/files/run-ptest
@@ -3,4 +3,9 @@
 #This script is used to run elfutils test suites
 cd tests
=20
-make -k installcheck-local CC=3Dgcc abs_srcdir=3D$PWD abs_builddir=3D$PWD =
srcdir=3D$PWD top_srcdir=3D$PWD/../ abs_top_builddir=3D$PWD/../ elfutils_te=
strun=3Dinstalled elfutils_tests_rpath=3Dno program_transform_name=3Ds,^,eu=
-, XFAIL_TESTS=3D"@XFAIL_TESTS@"
+make -k installcheck-local CC=3Dgcc AWK=3Dawk abs_srcdir=3D$PWD abs_buildd=
ir=3D$PWD srcdir=3D$PWD top_srcdir=3D$PWD/../ abs_top_builddir=3D$PWD/../ e=
lfutils_testrun=3Dinstalled elfutils_tests_rpath=3Dno program_transform_nam=
e=3Ds,^,eu-, XFAIL_TESTS=3D"@XFAIL_TESTS@" || {
+	rc=3D$?
+	# The parallel harness writes test output to log files; show it on failur=
e
+	[ -f test-suite.log ] && cat test-suite.log
+	exit $rc
+}
