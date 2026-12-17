Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.35])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3166.1797543179129053777
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 13:32:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=F+/9/Inm;
 spf=pass (domain: est.tech, ip: 40.107.130.35, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JNsHW12aZmYVUFjO6qrwDULpswI8s/itCDfU8SQZlknaXp0KyCYmTrGOK+obbPJNaC9MofDI9W1wGRF8Xoi9qEYa1suruuLewprwSuEhNiUv27POANIQo1RVyXQrKM6OghXtsB7ss8EITe9suB9JXz9sIfORBCgmwQC0WS7jpTHtMS9SLlAiL1rRBC/EpwWuLCiTY4fiTQfzX8ABHkMyu5e/ZI0UJ6KG9uTCbTnvwY8SHZtOi/eAbPKpnFcciyFSVxWuJpzQvUrc3DoOaL7bfGLuFbgemd8NTdCeNLn3NEsG5GuGdceNo3LsHvFIhKJ3mPoT4IPjqFetr1q/dK6SCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oi1hkmjR63TReoBVYnCnCDZgDdv8cD/euBdlxU8/z9c=;
 b=Mko3LSz+JcoguOkR9eoBtA8TN9Hkhint20CYnzxl/kHMFGwQWs0prFJ2EIiUedg1Tj+57JBAa1ZUTeOHgcd4Wit+g0o1M71DhTJQCKf4c2EWGjP89X43evBfxc6gqxXbgFlUSUgZ060yjXCFPpAFXWRaU8XPVnMTJ9d6pZER/VsNwOfPo09PQY3j9dU4qBh775meAVxI42tNvMdTWR0f+JhD3osF9mWtq0zcoTYBZPKkBiCnAaISyC4lFeIHWzmNpFryCp1LNtGLF7hmpIA1vc7w+3Bld6PQ8EFlZOSw6tmRJbXK2hn1tjhz7W7VkBk0YqdMT91QRyck0iFelkJ3uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oi1hkmjR63TReoBVYnCnCDZgDdv8cD/euBdlxU8/z9c=;
 b=F+/9/InmtdjrIISwjicWhn6PLPOZS2J3DUOl3NnLdmUR2TwC2piVDIXyY7PiJNpU9wDAWXcr8G8p7KhU+IA2EUEz9HQe61K7U99v/VXnjjfisB3itQsiZO5NjJa/zXSan8+OSFYdNDw9G/LhkohGY1Cku7yd+SNfD8yiq158g41eOw67zXiQA1xpI5CijvGz+x7ZHKMOpdxB3T4a7/VrRDu98cILuJzU/vqyW/Xa47tl+U0N36Gg8HiNAjO4Tj8Paldls5ALModajnutaKFC832KCM0ePa7WLvdwDpPIBVWpEoTk6081LKSzCBO8pxUbMtdv5u7tC9ycMj27H5QFPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from VI0P189MB3116.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:2cd::21)
 by AS2P189MB2582.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 21:32:55 +0000
Received: from VI0P189MB3116.EURP189.PROD.OUTLOOK.COM
 ([fe80::2d33:bb97:b0f8:8167]) by VI0P189MB3116.EURP189.PROD.OUTLOOK.COM
 ([fe80::2d33:bb97:b0f8:8167%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 21:32:54 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] flex: drop 0001-tests-add-a-target-for-building-tests-without-runnin.patch
Date: Thu, 17 Dec 2026 22:32:52 +0100
Message-ID: <20261217213252.40835-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0334.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::24) To VI0P189MB3116.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:800:2cd::21)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI0P189MB3116:EE_|AS2P189MB2582:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2adef7c8-a1a5-43c7-a340-e4867327b607
request-id: d3f8c357-0787-49cc-145c-08df5c854f8b
X-MS-Office365-Filtering-Correlation-Id: d3f8c357-0787-49cc-145c-08df5c854f8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261022115727099003|261026121527099003|261021123027099003|261022075727099003|261102123227099003|261102124527099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: K08Fii8XnzsGOiGmCHqYFiqLp27XYA0q0bQ81mRbHbsp7JrDwzqD2qL4lpCOICYpTR/8ksuZ+6J+lDq976276oC1ZgNEWCVjJOf1XSaQSLIs8v0hCwDFH82OJ6cutl6XnHNrZv2DID85omcVYcuEq9BZUVglHMdy2Avk/Gk/VJr5UDlW/HCjnS9yyF1kVDJtuCix5VwculrfHcEJQlGnYkaIvFC/Hk5Rudo0lAB3eI5/PXZytlc+zD77kHs9c7GmuxPBMyB1t3f37eqTdKwIQ4eiamLykxVc2r9x8IKtsk0gN/7H5AyWafUwVkbNhcsM6l8r0RtUtH4Apgjmt6ePAgCNZQQ5uf2rWXmRrC2PRVoaVpkwt6CSKtd6dEyYHDDN3doT4P67GhVtxXorlF/75zMXftDvvWd3X1U7uYr0K81U+VKDq73fT0M6NPbMIcxb0C70oOdflBnPk57vXJr9a4eqe4MBgPlTnK0hPbvUPZIx+ftdakkz9DYnJqaAxoQFSjKqloJtj2bzXnKBNxS86YgyIJNx5PVLI1b3mVyOBpgLG/norFePHJUU0UJKeSjopb0i92LUh1L5g0LJ6Mx29qgrvNuAvF+0uc5eCIf09ybCTRG0kvrCgkvKQhiQddLIAdiiAphp8+jaPLilf0DsWa/qfpcLjXaFcBmtPjPFMvE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022115727099003)(261026121527099003)(261021123027099003)(261022075727099003)(261102123227099003)(261102124527099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2AtMuCuI4dB9dnW+tWh3ICoydbP7oYjlR39BjG9aUOB6OrWTcMePwtDlsWY6?=
 =?us-ascii?Q?iu0wMJoQGjcyahvhqevUpywOiTFZ1mkQm0+jXuWwf1Ae7t9V26j50tldQ8pO?=
 =?us-ascii?Q?kcMz8zqhKsK9tIVZoYDanc0Pw7lxR6ohXUqHsms7GKpxqQ8HryjSK46vGG5h?=
 =?us-ascii?Q?QNLCUy3UJNitxLk9WJQtG1d443M7Xa0ep/Brv3J0yrAVy257tI/vS8OWcC3T?=
 =?us-ascii?Q?Ar9srxZUz0RmhRtKH/no/OKodVGC7+GU7wF6H8+Q52Tp+lmirgIFQhtJQpWi?=
 =?us-ascii?Q?rrLqOKC/sl4Ok3QnfwCf2W98rY7BW47YdMQ7W/IRxFHjkiI4zy36poH1yWvF?=
 =?us-ascii?Q?2BAv+0e3zFjYQu6mpt97A9Fz8amL8De+P6kjlrMzP5wZ7jAB5ZDwQxw0H+Al?=
 =?us-ascii?Q?KA024NHew1NVgO0Iko5nPi8xn6CCC5WBBs3DT6OEkGZL3LWEPVsRN8cz6RVr?=
 =?us-ascii?Q?B26KO98avL4BNZ2u9MPP47eTILmC+89s1OOR4//2J25yALzP606FbHTmTb23?=
 =?us-ascii?Q?62FWT612qtLE1B0E+i9gp+SfB21Utubx7/zSRqZN7eHvKQ+5JfZaL7bAO2S9?=
 =?us-ascii?Q?UWSvJ3nCcBPMkQDMD9AoZzAD/F1Ol4pZa6N+P5EF9WhkhnIBHO0enjzpnhln?=
 =?us-ascii?Q?92auzbdKBLOzJna28XbNWhXHPYim4QEH31fvwX80R6oGaciSaRp7aW00EbsY?=
 =?us-ascii?Q?afli3OwuXfnXgKba8MoAOQ5ON/MjQrLczbNW0/xRy5xH13evd2uuyocNfcGL?=
 =?us-ascii?Q?RNtxDNvGpSnFRDOajX1zb+Nj3o2yTTAgJypgvURVm3hOhnSuSyR2Q5Irbx7K?=
 =?us-ascii?Q?1dha8NrVwcvcsvgGNeGpMuVemwBTVv1oT+yZ/feZNlPjk5kqvB8PxhNzbaQ5?=
 =?us-ascii?Q?HZEQj4e+BJ1I13/O6fR1uG4lknDGL/tHDKTiQCN+GHSi/o521797TdChR9JF?=
 =?us-ascii?Q?W3MEYwGEWPeRAOHdik6ikB3YYTs5Ts1HqL3gpUnI+NeVNegWC3jzTvfw0taD?=
 =?us-ascii?Q?BqqXe0iDgXyNeJNjJlehqSPL09mUoJpGiXBsKxPAdE/pTKn/AIW7nw33mWkg?=
 =?us-ascii?Q?WrtjxvyUM2wFhmzYX9LZINqcJmfxY3LHJqVr4b+wgWyMNMS8Jk1xBEFny1zv?=
 =?us-ascii?Q?+QzXrub8EmY1qhwADLdjrgKeBDkryPT/jnwhWX3NMuFMyY9njlpV/lvXB6lQ?=
 =?us-ascii?Q?GM4onv9xXnI6+uu8iud/Vg7u60s6hULRRbGFwY0DVJMcO1T1zMEEOsrdD5sv?=
 =?us-ascii?Q?aA7OUiu+/oFZoHlgyEEqDDMoJHhsYzkAXI/imp0bYY3vu4BbTD6zxIMGqRpR?=
 =?us-ascii?Q?lFXhubiXZzrNyujeL4FqCZElnFNoNqjYLnmKzLtEJoJZoZFaB8ot+J5WrmMr?=
 =?us-ascii?Q?YComTi3yM7PcUPswc/nthMVAhmAEjqJ6AG1hwtR5e4tzicaKDZJJNA23uFrz?=
 =?us-ascii?Q?/FDei+ok5rFQ8K1JhHyxLeYP4Huy/RE4ubxNy2ZaCdOKidZJX3guD/NS+DNJ?=
 =?us-ascii?Q?nnQKC/HSZdtQdwKWHrDmsZ/FdYHBUPm1opC23j3KOV8vMpPd5wRxSTi42XDB?=
 =?us-ascii?Q?oE/IBypvGiXZxgSxLpEyxp3Wjc/CXQgCbFigCipEAlQus1VgNJ3ni7KY5PLr?=
 =?us-ascii?Q?1kRML1Gb2vi/IyV3pDKraQPSSnXeNp9pr7euYabQ9W/xWTRw2ajfF667mMtD?=
 =?us-ascii?Q?I7zfioN6+pArS9PomGTErquaSQNuxXaJBH3pufik3LwijlIfty8QvMwUaQgp?=
 =?us-ascii?Q?wNoSEk4PIQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d3f8c357-0787-49cc-145c-08df5c854f8b
X-MS-Exchange-CrossTenant-AuthSource: VI0P189MB3116.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:32:54.6281
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MmWXWdQ4lC6SCsvRw+U7tg3zNPclNC57sQwSDxjSVHr63yaxOpXGKRK6SVTKXAb5Q35GxWYB4ctYjKjzC0BVpYBUD1cam25nttaz+ENgpcc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2582
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:33:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253236
Content-Type: text/plain; charset="utf-8"

Build tests from recipe.

core-image-ptest-flex: 114 passed, 0 skipped, 0 failed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...et-for-building-tests-without-runnin.patch | 28 -------------------
 meta/recipes-devtools/flex/flex_2.7.18.bb     |  3 +-
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-tests-add-a-target=
-for-building-tests-without-runnin.patch

diff --git a/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-bu=
ilding-tests-without-runnin.patch b/meta/recipes-devtools/flex/flex/0001-te=
sts-add-a-target-for-building-tests-without-runnin.patch
deleted file mode 100644
index 56ae496c9c2..00000000000
--- a/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-=
tests-without-runnin.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From b4aa18d939fc0c8825fa584dfcee1a7da61099cf Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex.kanavin@gmail.com>
-Date: Thu, 10 Dec 2015 16:09:26 +0200
-Subject: [PATCH] tests: add a target for building tests without running th=
em
-
-Upstream-Status: Inappropriate [oe specific]
-Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
----
- tests/Makefile.am | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 84aa370..0d95090 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -23,6 +23,9 @@ AM_CFLAGS =3D $(WARNINGFLAGS)
-=20
- TESTS =3D $(check_PROGRAMS) options.cn skel_option.skel m4_injection.inj =
header_file_error.hfe fallthrough.ft bufsiz.bs flexlexer_header.hdr prefix_=
odr.odr names_compat.nc quoted_nul.nul line_placement.lp define_option.def =
call_arguments.ca
-=20
-+# This allows building tests without running them
-+buildtests: $(TESTS)
-+
- # The script testwrapper.sh will run most tests as is. A couple tests
- # in the suite end in .direct, .cn. and the like so that we can pass
- # different arguments to the test runner. We list those extensions so
---=20
-2.54.0
-
diff --git a/meta/recipes-devtools/flex/flex_2.7.18.bb b/meta/recipes-devto=
ols/flex/flex_2.7.18.bb
index ce0902871ca..f863fe9ef2c 100644
--- a/meta/recipes-devtools/flex/flex_2.7.18.bb
+++ b/meta/recipes-devtools/flex/flex_2.7.18.bb
@@ -14,7 +14,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D2bd5c4986acf2f=
fb98ed66dc59d8e967 \
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/flex-${PV}.tar.gz \
            file://run-ptest \
-           file://0001-tests-add-a-target-for-building-tests-without-runni=
n.patch \
            file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-c=
ann.patch \
            "
=20
@@ -56,7 +55,7 @@ RDEPENDS:${PN} +=3D "m4"
 RDEPENDS:${PN}-ptest +=3D "bash gawk make"
=20
 do_compile_ptest() {
-	oe_runmake -C ${B}/tests buildtests
+	oe_runmake -C ${B}/tests $(makefile-getvar ${B}/tests/Makefile TESTS)
 }
=20
 do_install_ptest() {
