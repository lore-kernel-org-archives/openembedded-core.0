Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14747.1796307541759927494
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:19:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=uCBt57U2;
 spf=pass (domain: est.tech, ip: 52.101.70.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pz4RZq8RFf9O9ndLE2tTthcfj4aSneGO6TqkGGsSpJgldV+6XxluLQepdMcl+92ac1RfLfEjqUB/guy0P0ktbCiDAIvK5+AgdWTPX2qx0yW3P7uvQvPvUA+CitD8ys5pUtUZkbRksZoLwjkpID5TOmXLKaJti2efpQ0mkA2F55bTTCJINnjYY3Ta/46iyAy1OOKv5xwn8ZQX36LhjcPSaPw3lICnf4TBpLz9T3NBQMn7fpx0njyI4UAAozb3db874T5RjpKf+fJZ08sC25YJWr+VgEpD3HyHU++Tbm49PlcCVB+x33ATAMUfbVBF6mTawj4NkI1TGGvoOI60YhKKtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AhuBzTgvCS1f+jCovzaLRsq1JoM05El2jbXAWcP7vvo=;
 b=KJF54UzAgPHvlAqm2o1lmcUrr+ZOi91XeqjQkQwmxedkoBhYb1Vp9g1cvK1nxCd2st8ay8iYK5D18cmsFd+7QEZxnIw8sRUa5FwWpZIYNq3VF5HQuFUvqQs66URyrAM8KiR1Qp0+RsHVM4XlU+0zOTDq65/1kh116G19itzlKxBvdqMw9VHi6JpBptjd7h0Q/3wiWG7P5QgorueHmZStvku2BlxSUXgz0+TmrY414xtccOYQADurEolPZkEAhxUQVdfb72mHeELDuujTT6z5L2eSX//Yug6kCqo5+sBq9lNDnrnL95l+0flvi+QhHnRN/8RB7mb+YXUbtix+6dh4wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AhuBzTgvCS1f+jCovzaLRsq1JoM05El2jbXAWcP7vvo=;
 b=uCBt57U2d4HaJEczhgSZcpjDPy1uMggjOSz76b0XyZYkdYhXv6poYoNOeysC6dqH+vEe3vwcCaDft52wUY6xLcYGSlVy9ZqiBP+aF7z1M1l47hgmTjo3JKObZuttNDhkj5tRk6XvbLHyiN1b7dNaZSjNOjeNIO8NotxjETujWOYMJNFie3GEkFntM8u8khplZWQAlFR6e2oT+EBKPuQ7Wta48f5OcpRYG9ynUmCzEgjGrYRgmvxfrFN8uRbcbp29UfEqCpXLjNIxLHjaoDaGAjgRmffCCneNE2exlv+l0zfJgTm17yUk2dzvN+fcOS8wLhZ9Kdb/bpPomLAzU0PgaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DBBP189MB1178.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:1ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:18:58 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:18:58 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/4] strace: use PTEST_SKIP for the skipped ptests
Date: Thu,  3 Dec 2026 15:18:47 +0100
Message-ID: <20261203141849.81105-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
References: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LN2PEPF00020232.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::514) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1178:EE_
X-MS-Office365-Filtering-Correlation-Id: dc2a269e-7f0f-428f-7f1f-08df51485cfb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: +kg1L9yQydDIsH2oNDRddccRhAuAtChGOSnWVuAakAWVq8aRO0qlawy0FrjgSjb+wW/Dy6T6wjHLpQhdPCaGWHEObcDmzJqlVXXDTt6PtbHDSQGN75X16UvxicTmI5iRRaIpEl4+0bDf3F4ErGDSm79cMP5c4H4ogkyzEvJHt7juPLkOud+VMF3pFmMGlp+EzweNjMzfdmDb6pzdcvYLtfXLbCWrrEibTwmEgrTcPGb4ufTca8Ob2y/P8eL0ocU95FKcWJwVq1XFt9xc/wm+zM8dyeEf7kaDfOo/VP/VNesYYVq7G2WEKCzVZtA6Agd+xsJQtN2w3Xw0PE1XtQZFZAGh4pJmVEayOtNzgS0Iu6QSr/GJOvtTbyHtEjcyWNRzj87ZA6Uz22aHtfEcbzCKA5lsi5SpEAXB+DhnT/DR3IJsxxUvr1uMzdsSyKH8ax8t9fKz9qPReH5CvC8RGMTiCslfwvQlsjwweUvF0oN3WwNQJd//SU1xWa0p0abKHjdobiC5O6xsVXxbHAByhn/IEGeKHTIHnq+sjkgXVHit5HE8+J7LjX2hm3pqJgDKLLD4SCFrtvrXz60zTmlUHSRX+wjT699LskqZhmc2MIZhtEmMvjHGMHPDN5/6Gb/3/3wQEZgrgc4huin89j/VMUqwy9blgLuMM6RdOkDt4V/Oar0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Llt1oElIMyhFc9Hjrm0i4zoCgWf+jr9UWL8Z8jOPef8nxTtBrI7xjbl86yz8?=
 =?us-ascii?Q?UMc6gk/vP4Ng/Uk3MbAR7KgTElHBA+lg2hgjnSEC5mjoNIVlL5TxKNj+rUFQ?=
 =?us-ascii?Q?7sl0ySkq2GT5a3U8ISP+pNlZkjBmuoJ/uk+x1NGaP4V0dJO0R3rFRZJdZ55D?=
 =?us-ascii?Q?+xGXxgbHRbpRo5K1JaNK6QofDDe5n5BXx8WkePVEWzAHl3Y0OpjhyaxfBC8y?=
 =?us-ascii?Q?9sMlDe6FNAmQp8xG+sig2ygmYFxX4qTHY8uTr1IMoZ/E5P99idzrO0BF2oPG?=
 =?us-ascii?Q?yVs91ZWRm0RFNKotvHtXhKvj0UGTN6h0YTsG0pQmBK4kmS6TV9lgCJyBmfRF?=
 =?us-ascii?Q?u3mLBiyZf8zuXcW0+slmC0XXfdJsZAVPSObYtYWfdclOGY88PvWEqG/eILcp?=
 =?us-ascii?Q?8Qwwpm1R/1DX0TSFifq0vyX7Sac7LTL3uu0l3XWR+J4y8kzPQrMYcEtjGvXD?=
 =?us-ascii?Q?oPx1uZU11KsBnrJgqV8Th+CHg0qpZNy1o2pMTDdpp6QwbaWjdAwWRry5hW4U?=
 =?us-ascii?Q?u45XLhel54/V5kmtD0R5yaW82m2XEcxiFrI5cWUnM8tOnARoqzo6BAMRwzCA?=
 =?us-ascii?Q?JM6C11QycnmJQZx3tIVf9wZXa2uDFuDTvDz8azP/6VrnfWLZpbRSg0mztvc3?=
 =?us-ascii?Q?JW0kLnBZJCy6/fmhQXhLPXfo11cBjxmaEnfVuw3S0mNPw0rWfUG+YzuAm9HW?=
 =?us-ascii?Q?Md7uu2G4zmw2V+Gv746Rml5zM5fdzAEFY6Vwtv8wKOVW0hAVuboUh43zJvV2?=
 =?us-ascii?Q?ulRRsQ4/P7isDqKtgj2HRs2jsQXq2eLKYUdp3zsZVsgnDidSjnbZjGmzIpQ3?=
 =?us-ascii?Q?QLYpWL5GF64hOEBpOJsnekm18U7F+vrGmQifGtak7wFMUv9rOhkYs1SmX/h4?=
 =?us-ascii?Q?jDHOxFjCYx+p3OLSSdt0V4GiBRItfzLWDkYuCm8GlenyFpfNXKIUiPaN1LEl?=
 =?us-ascii?Q?fgY1L8pOllVNiuwSKOcnxhK31u6HGOoDGjmxkuVWY59SDgm/dFEhJ7g4XnKe?=
 =?us-ascii?Q?f/e13CiOG25XID5ApUWEO0W9u3u+JCsexKi5s+p5XmvSWvJS4gPqOEco3XNa?=
 =?us-ascii?Q?1W/doweYVnXY5pPyCUjgs0jXga6pFaYquGmlWam96YrBFcUsLimbjvYsHNa6?=
 =?us-ascii?Q?0TS8xhIJ8e9i5a0oQ8qaGqSQsQKbjiBuzuQpqGTDX3/pcbccyoEbEzLhruTU?=
 =?us-ascii?Q?/StbkA+nHmakQMMNlio82Z8DZ/wTzbyQwgtEsVSQS8XYhKYtzmCuY8+cXMv1?=
 =?us-ascii?Q?fmLIJ2Nw2Vrx1eZA7O0neiUCyQRAnazIzZYsnyr8lUTaDI/k+cF72B6DgXDX?=
 =?us-ascii?Q?h7OOP98ny0aP/jISqy2QS9pTLf7fUQ2Y036lwMUijNC3nuhNtins8gJ86Z6Q?=
 =?us-ascii?Q?D79GeUzKKk1Jh0PYZHeVtalsjWT34ZC4QGvANxE6JeXxNqjVn4j+2r0eRqsG?=
 =?us-ascii?Q?EzVy2DVOi1nxqpZYYVfaIt+HAxpaLPsbj+et+ywn9yX/f6ogbzbz5maobnIu?=
 =?us-ascii?Q?HhijdHbag1RRsDB5rQmpWhJUg5lVeP/ysj1HHcPGrpscoLhluRymWTn5vRq/?=
 =?us-ascii?Q?aidoGIHLyqWRbApUZx+E6wlHYPEuni+UVB8dvZ+BHnGdciMV2D8RdglxmZZS?=
 =?us-ascii?Q?3xlnQz45D4jlG3heLD/7iCpKHzaHYU9MF2wPKK4vpZIp/8rlhmEzJjD5v2Rs?=
 =?us-ascii?Q?WOG0QzLPtN2+T6O8ZId2fNkunMhbcy6hrFf7kx0JmigKL7Lf4TlWMdWTh8Py?=
 =?us-ascii?Q?j9bqxD8L2w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: dc2a269e-7f0f-428f-7f1f-08df51485cfb
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:18:55.1041
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XiJwSca0C2dFCCEwhCFwcug7UmMKuhdAKSG+FyAe/aSMH1+qFoZTb9dNG6StVATLndm4Ki+ae7A00E3YJzYX/V45vua7pE6YQKU5gI7XxyE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1178
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:19:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251894
Content-Type: text/plain; charset="utf-8"

ptest-summary (qemux86-64):
  PASSED: 1173, SKIPPED: 352, FAILED: 0
  SKIPPED: clock_nanosleep.gen.test
  SKIPPED: delay.test
  SKIPPED: nanosleep.gen.test
  SKIPPED: strace-r.test

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../strace/strace/skip-load.patch             | 62 -------------------
 meta/recipes-devtools/strace/strace_7.3.bb    | 19 +++---
 2 files changed, 9 insertions(+), 72 deletions(-)
 delete mode 100644 meta/recipes-devtools/strace/strace/skip-load.patch

diff --git a/meta/recipes-devtools/strace/strace/skip-load.patch b/meta/rec=
ipes-devtools/strace/strace/skip-load.patch
deleted file mode 100644
index cab890f148..0000000000
--- a/meta/recipes-devtools/strace/strace/skip-load.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-From 5c9048988e5000fb0f175afde05a23be2ef0fa15 Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@arm.com>
-Date: Sat, 30 Aug 2025 00:47:03 +0200
-Subject: [PATCH] strace: skip a number of load-sensitive tests
-
-Skip tests which are known to be unreliable under load, typically because =
they
-care about timing.
-
-Upstream-Status: Inappropriate
-Signed-off-by: Ross Burton <ross.burton@arm.com>
-Signed-off-by: Osama Abdelkader <osama.abdelkader@gmail.com>
----
- tests/clock_nanosleep.gen.test | 1 +
- tests/delay.test               | 1 +
- tests/nanosleep.gen.test       | 1 +
- tests/strace-r.test            | 1 +
- 4 files changed, 4 insertions(+)
-
-diff --git a/tests/clock_nanosleep.gen.test b/tests/clock_nanosleep.gen.te=
st
-index 7a6025b..f0e6dbb 100755
---- a/tests/clock_nanosleep.gen.test
-+++ b/tests/clock_nanosleep.gen.test
-@@ -1,4 +1,5 @@
- #!/bin/sh -efu
- # Generated by ./tests/gen_tests.sh from ./tests/gen_tests.in (clock_nano=
sleep -e trace=3Dclock_nanosleep,clock_gettime); do not edit.
- . "${srcdir=3D.}/init.sh"
-+skip_ "Test not reliable under load"
- run_strace_match_diff -e trace=3Dclock_nanosleep,clock_gettime
-diff --git a/tests/delay.test b/tests/delay.test
-index f74e27f..1510c76 100755
---- a/tests/delay.test
-+++ b/tests/delay.test
-@@ -9,6 +9,7 @@
-=20
- . "${srcdir=3D.}/init.sh"
-=20
-+skip_ "Test not reliable under load"
- while read -r denter dexit denter_us dexit_us; do
- 	[ -n "$denter" ] || continue
-=20
-diff --git a/tests/nanosleep.gen.test b/tests/nanosleep.gen.test
-index 41928de..f8a87cb 100755
---- a/tests/nanosleep.gen.test
-+++ b/tests/nanosleep.gen.test
-@@ -1,4 +1,5 @@
- #!/bin/sh -efu
- # Generated by ./tests/gen_tests.sh from ./tests/gen_tests.in (nanosleep =
-a20 ); do not edit.
- . "${srcdir=3D.}/init.sh"
-+skip_ "Test not reliable under load"
- run_strace_match_diff -a20=20
-diff --git a/tests/strace-r.test b/tests/strace-r.test
-index a85558d..9ae9677 100755
---- a/tests/strace-r.test
-+++ b/tests/strace-r.test
-@@ -9,6 +9,7 @@
-=20
- . "${srcdir=3D.}/init.sh"
-=20
-+skip_ "Test not reliable under load"
- r_opt=3D"${1:--r}"
-=20
- run_prog ../sleep-timing 0 "$TIMING_FILE"
diff --git a/meta/recipes-devtools/strace/strace_7.3.bb b/meta/recipes-devt=
ools/strace/strace_7.3.bb
index 8f1cc5fb93..90beafae39 100644
--- a/meta/recipes-devtools/strace/strace_7.3.bb
+++ b/meta/recipes-devtools/strace/strace_7.3.bb
@@ -11,7 +11,6 @@ SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/strace-${=
PV}.tar.xz \
            file://run-ptest \
            file://ptest-spacesave.patch \
            file://0001-strace-fix-reproducibilty-issues.patch \
-           file://skip-load.patch \
            file://0001-configure-Use-autoconf-macro-to-detect-largefile-su=
p.patch \
            file://0002-tests-Replace-off64_t-with-off_t.patch \
            file://0001-m4-Backport-ax_prog_cc_for_build.m4-macros.patch \
@@ -56,17 +55,17 @@ do_install_ptest() {
 	    -i ${D}/${PTEST_PATH}/${TESTDIR}/Makefile
 }
=20
+PTEST_SKIP_DIR =3D "${PTEST_PATH}/tests"
+
+# These tests care about timing
+PTEST_SKIP[clock_nanosleep.gen.test] =3D "Test not reliable under load"
+PTEST_SKIP[delay.test] =3D "Test not reliable under load"
+PTEST_SKIP[nanosleep.gen.test] =3D "Test not reliable under load"
+PTEST_SKIP[strace-r.test] =3D "Test not reliable under load"
+
 # Too long without output for ptest-runner on qemuriscv64. Keyed on riscv6=
4, as
 # strace is not machine-specific, so also skipped on riscv64 hardware.
-STRACE_PTEST_SKIP ?=3D ""
-STRACE_PTEST_SKIP:riscv64 =3D "qual_fault-syscall"
-
-do_install_ptest:append() {
-	for t in ${STRACE_PTEST_SKIP}; do
-		sed -i -e '1a . "${srcdir=3D.}/init.sh"\nskip_ "Too slow under QEMU on r=
iscv64"' \
-		    ${D}${PTEST_PATH}/${TESTDIR}/$t.test
-	done
-}
+PTEST_SKIP[qual_fault-syscall.test] =3D "${@ptest_skip_if('riscv64', 'Too =
slow under QEMU on riscv64', d)}"
=20
 RDEPENDS:${PN}-ptest +=3D "make coreutils grep gawk sed locale-base-en-us"
=20
