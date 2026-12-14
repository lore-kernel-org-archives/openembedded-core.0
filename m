Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.7])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74324.1797252661079391072
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=TdlA4iBG;
 spf=pass (domain: est.tech, ip: 52.101.65.7, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GAMXKB5jWuzUXRhHrWPjJwgXyvIoSOJ7ghCFuA6e5mG/eogmgIOeFRFZWP7Znw45gnMvkbIOKdHixKqjK+MyR6M9R6bWqYWtbtSOkhng2byrkGmiNr4h8+tvG5Nk8hQ9qTZXTlsZTfjWhizXGRvJ3My7f2Jys4pz6KjhDdpZfGU5TNzIxlrY5BBH38jOggkoMJKJv9ZIbhC6xm0TZvFQkwwttY1yKfD9ACRn8dgBSCd+h14Ko1DIpXAzehpuCG42VgIWIAu6Ct+oPJLLTSJUJSM4I49ajOobUwRxshAYQlgougZAHPIayKeSgANAi/UUn8ii8V3MyeUxTDW3M5HFrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tDy30FneYoeGvIbKmu0w4oFPVLShURy23bY25NPmRlU=;
 b=P+JU5BJ74d3onElJ1o1Jg1V1Da1qrgEJqb66vSz4I5+m676agI60NNj44gzKLs3Vf9nBBFXNk7hnPxA2DlexkltY9wllThkCUulr8jsBn6kUwt5F8K0SgykIWt8AdXp+xLVzeOZyM77okiHX1eWDffLbi9SsoesoUt9t8oIw4JFijuzMi5s0W4JBUVh6OcdipY+V6cLClDboLVjLXUAZW1krSWU7yJuMairl9/s725K2mqzVk3XpiH5fkfvB0LELMPtzurXZaxTMGTXSdkd5c7kefCLkdHLTlXWXKHEZSBMLj6TKLI9mq3f9xXqYuZGL9jZ/PvuEJNy9OpVTI8DgPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tDy30FneYoeGvIbKmu0w4oFPVLShURy23bY25NPmRlU=;
 b=TdlA4iBGAdXizgSMhXizqojQjUuKVVeWUQuh2Oh2R9QHGz7Ff2fgWvXxYl1iWc4MjMX77VXRvtK9iFPB1AjNPg9tIRqjYF2cFvgUCtH2BGdYvR17XY/wgqetpBJbYMYD7CLPd3/Eat3GhiqjmdY+Mf4TvcgUatxP/MGE8DXW0wpnD+7hZabi64IGVthYuA7rO7wHpkviLCGYIp5/HH+P8B5lbqb2q6s6MSBUgc6/ofgNC6h9Vmb9+r4QpxB2fTO+ECt2mDjAvWCxaNub2lrlbMuWmlK3Hz9dzDe4xoCRiRC4iwt7NFJ7cI2Mkr3uvsokZdC6G6jdF/dmLViXw/OFyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV4P189MB3558.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:57 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:57 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 20/29] nettle: drop buildtest patch
Date: Mon, 14 Dec 2026 13:49:10 +0100
Message-ID: <20261214124919.96271-21-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0028.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::15) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV4P189MB3558:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8f00f46c-c21e-4ffd-b585-02745114517a
request-id: 0805aa34-755e-48a4-51d8-08df59e0cae2
X-MS-Office365-Filtering-Correlation-Id: 0805aa34-755e-48a4-51d8-08df59e0cae2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021123027099003|261022115727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: JuG4Dg9HzMS7RKc+OZVv0Y7QRULtg7I0+8XqyDhfjDBL97BTlmn2x52zNfGhOWtFN7rQ57pT/XmOLnXZ6hVueKGfvvvsl5DtIkAp/XJFU8PmqzLiCGtkBeYkxN1bsAz8zMlyrOSRQm6bd3/X3dZ4QdwCUQY6GvPCQODu4JyBWukxvTCNmE9ccAgH1/MiEv2uJI9S3rry0n1XCZHabu941TVCFYqMyoqD4wIup9pFUsjw3ePP1IW9pHrquw9j6LpExnSVWuVZ8V9+IZDiTIET76y1liNgmn15p6NX/IwONgnj4j6tvzMu/COIW90A7ZOS0U7vXrrSBuUEsXjOZk3sz8AI5X1xwO21LFDMom7YAOuT+YXCvcjkageGFkOsZrogX/pxY41xWkPLYbLiRy3PLErwiL5W2DSWWcJ73R/zKTCt0HKQwzHKkENfTtG8uQ/y0FK67P30HkyN7b8Yn7jQbC7iLoHVeKuZGQ4YqX5f74xSGn53uTOdU3d8X6sEeboH0PpskERTakzsvPyZAbJZ9tuqMrUhZ3XS6bXvFXtd8VM4NUiLdcny8ZXhUYjnkP1tylmzw9HbW+B/U143PX78ePS3LcuPxaxxBS7q3Nnxqd3DmUI9quGCKKlr42fdkIXvGYUnocRvi4QTzSErXe3czS+YH9Xbw9IbibT43iwpNTE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022115727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AJfJuq0ru8/uHg0lj6y/2l5N2dlH/sx5ENsnOrqpgUkcBeP0fZE2Nepw1dfi?=
 =?us-ascii?Q?J0QylCbLy0BJX/WQ6xlo15t9AAA1+tk0gEHaEsvwVL/RLmkGTO6sGN6jtoF/?=
 =?us-ascii?Q?UpIDoM1VKhmx83xrvLrehIVMcx1lMffJlTD1p24Ct9glCOca/iH/QMPcCBDI?=
 =?us-ascii?Q?gciWNj5jSKDOINLWRPO0TOblyMqOQA4i0UrNFR+qQrRgm9kddG4wDq1KSdME?=
 =?us-ascii?Q?v1EkeOqksf1+bdx8MvoT9usdInix4gBiiZXDjxzOiM+EIFsz9uoAA9ieY1pU?=
 =?us-ascii?Q?4JdF28/BUQZW+kYTb2XFtbUJTMrcga5gBEdxzKoHR0x7ZBPLe3zYmYry+Eqz?=
 =?us-ascii?Q?TQOyex7Pjbq8cHEh45PM9m/lbG3hVZKHDJvaVOBeOh2vbhDIwj1EO6vmBXex?=
 =?us-ascii?Q?d6VbO56oRqkZOzsL8gcwrYv4ygNleH3UzTjTfG26dg8HDMatruRMozXATGZT?=
 =?us-ascii?Q?e8+KuuDHdo3002nfGIEpMXqRZmDe1bkwfbb/4rY2Od3+op402O5Kt0B9PEey?=
 =?us-ascii?Q?9DzPW/WgyQyWWJtjYTBAjMad3iwQvgDjFWox1Rj7ctqvPkdgF/XCy/bXCbpG?=
 =?us-ascii?Q?I83Oiu+qFtHscIA13/KlBmsTOkVHzoPD3aDAmumItrvvSgO4tLUWxs6M2njS?=
 =?us-ascii?Q?qzZ4eUFLB0Ig9ReBdCa7eHIgNcOMzzsIXUZMJUCIKpzA76BmPW6q/knXGdUb?=
 =?us-ascii?Q?ZCAM/TTVL9cnAKyGswupLm1d9/lwCrm7+3DQwLbPz5NnSBoRGldfyyVo/Uco?=
 =?us-ascii?Q?Z9xBZ6p4cypHVp8hV9kQ1Svbe5VNelr5NxWyvB+IdVkRX52Oudpp+nJ54QdA?=
 =?us-ascii?Q?tGFOJkoR59EswzjpJt+vuEUWbEkMBAsZyZzUWGVswijB75iZF93W0u+nwZDO?=
 =?us-ascii?Q?kiZFOfJwvAoHOv8COlHAQkd1dZrsXpCnlD2bCLolUOqy6vyF1p6K0C9/XRvT?=
 =?us-ascii?Q?2GegFrJjuKNm1nJ/nr1we8ICRZKSeggW2L3odvCAXd9olyzKMCBoK6fxmpOI?=
 =?us-ascii?Q?iz3vk/PzL/fjWKkeZL7H3u+spRmQNUzC/Rxaf/NW+JUoJnpXc6G1NfdLvH10?=
 =?us-ascii?Q?uEk1gTJu8bmVPBl4EPp5+54OuyQHoNxL+Ne8SrYDdvYECWPHV+cSdBR5Znby?=
 =?us-ascii?Q?RR++LAK22BpBOaJizYuxvyuD0BGv5FsbsPBdPoU36vLM6GFiZFyuUdOBr5yz?=
 =?us-ascii?Q?XUKt6NrPsrrXGC6JVdCyji4Tto3ZNkbt5az2DyCmKuRGhQUe80WoO4qudw66?=
 =?us-ascii?Q?QyKtG2nAVU54+Chb66BtltFPtw5jr8/VMbWMhlsU0FupQTXsdfHi0LnPnytl?=
 =?us-ascii?Q?1eooAw6EagM8wYrTiHi6O3tK/g2QxIg21/CN0lUowft69KmpSuor8V5wtrMT?=
 =?us-ascii?Q?9r2TRxJNF2a1YR27XWULxad2dzGK5d2s+jDhfdvESPnCmbyhuWtZgaBxNao4?=
 =?us-ascii?Q?s0bgvJ8iY9Gpteq5Y9jgW/9eN6E6Xbrfv7i/FY0VeXcZnPyVmEKHFkx8Znk2?=
 =?us-ascii?Q?Bfq1iubHADvUcUoTMcOjWPNdDAkA544OGHNyOlGrJ4RDhSyySTp3LpUq5Gum?=
 =?us-ascii?Q?jrYxDusLqHfKfeZmBm6RKgI10X4C2pSqCvGiihxSL3W9SZJ6JgaQOkAM7MfJ?=
 =?us-ascii?Q?H7Zpntq2tivhEaLrh7/c/vX+fPQ4PzmhllnwBpXR5G0NjtocEeePEaVluGY1?=
 =?us-ascii?Q?3Kj45kNJOPuRmNGb8rFhFdiMpc87j7oOMmB1EI/s3rpDZy5qhKt03PNQL1VH?=
 =?us-ascii?Q?mhxKW1wVkw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0805aa34-755e-48a4-51d8-08df59e0cae2
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:12.3866
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 32BFaJJVzAVYwh76zUuCXVPqlD/z8ZSQvQJvIu5nUmduZnH54NkoiYvoCYVLrOG+XdvMwOlcDw1ZzCxlGC0fYr/wOrXGeIXyy5jK4H9f7fE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4P189MB3558
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252784
Content-Type: text/plain; charset="utf-8"

Build TS_ALL with makefile-getvar instead of the patch's buildtest
target.

core-image-ptest-nettle: 115 passed, 15 skipped, 0 failed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...get-to-only-build-tests-not-run-them.patch | 49 -------------------
 meta/recipes-support/nettle/nettle_4.0.bb     |  5 +-
 2 files changed, 3 insertions(+), 51 deletions(-)
 delete mode 100644 meta/recipes-support/nettle/nettle/Add-target-to-only-b=
uild-tests-not-run-them.patch

diff --git a/meta/recipes-support/nettle/nettle/Add-target-to-only-build-te=
sts-not-run-them.patch b/meta/recipes-support/nettle/nettle/Add-target-to-o=
nly-build-tests-not-run-them.patch
deleted file mode 100644
index 7e1d26b125a..00000000000
--- a/meta/recipes-support/nettle/nettle/Add-target-to-only-build-tests-not=
-run-them.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-From 232da891d3468acfeb80eaf6fa1fad9454242ed6 Mon Sep 17 00:00:00 2001
-From: Trevor Gamblin <tgamblin@baylibre.com>
-Date: Fri, 2 Aug 2024 09:48:43 -0400
-Subject: [PATCH] Makefile.in: Add target to only build tests (not run them=
)
-
-Not sending upstream as this is only a start of a solution to
-installable tests: It's useful for us already as is.
-
-Upstream-Status: Inappropriate [not a complete solution]
-
-Signed-off-by: Jussi Kukkonen <jussi.kukkonen@intel.com>
-Refactored for 3.4
-Signed-off-by: Armin Kuster <akuster@mvista.com>
-
-Refactor for 3.10, including turning it into an mbox for easier use.
-
-Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
----
- Makefile.in           | 3 +++
- testsuite/Makefile.in | 2 ++
- 2 files changed, 5 insertions(+)
-
-diff --git a/Makefile.in b/Makefile.in
-index 9399985..4d4046e 100644
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -56,6 +56,9 @@ clean distclean mostlyclean maintainer-clean tags:
- 	  echo "Making $@ in $$d" ; (cd $$d && $(MAKE) $@); done
- 	$(MAKE) $@-here
-=20
-+buildtest:
-+	echo "Making $@ in testsuite" ; (cd testsuite && $(MAKE) $@)
-+
- check-here:
- 	true
-=20
-diff --git a/testsuite/Makefile.in b/testsuite/Makefile.in
-index b2f0518..c93b9b6 100644
---- a/testsuite/Makefile.in
-+++ b/testsuite/Makefile.in
-@@ -144,6 +144,8 @@ $(TARGETS) $(EXTRA_TARGETS): testutils.$(OBJEXT) ../no=
n-nettle.$(OBJEXT) \
- # data.
- VALGRIND =3D valgrind --error-exitcode=3D1 --leak-check=3Dfull --show-rea=
chable=3Dyes @IF_ASM@ --partial-loads-ok=3Dyes
-=20
-+buildtest: $(TS_ALL)
-+
- check: $(TS_ALL) $(TS_ALL:sc-%=3D%)
- 	TEST_SHLIB_DIR=3D"$(TEST_SHLIB_DIR)" \
- 	  srcdir=3D"$(srcdir)" \
diff --git a/meta/recipes-support/nettle/nettle_4.0.bb b/meta/recipes-suppo=
rt/nettle/nettle_4.0.bb
index 374433b9764..1b5bb181618 100644
--- a/meta/recipes-support/nettle/nettle_4.0.bb
+++ b/meta/recipes-support/nettle/nettle_4.0.bb
@@ -16,7 +16,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING.LESSERv3;md5=3D30002=
08d539ec061b899bce1d9ce9404
 DEPENDS +=3D "gmp"
=20
 SRC_URI =3D "${GNU_MIRROR}/${BPN}/${BP}.tar.gz \
-           file://Add-target-to-only-build-tests-not-run-them.patch \
            file://run-ptest \
            file://check-header-files-of-openssl-only-if-enable_.patch \
            "
@@ -33,7 +32,9 @@ EXTRA_OECONF:append:armv7a =3D "${@bb.utils.contains("TUN=
E_FEATURES","neon",""," -
 EXTRA_OECONF:append:armv7ve =3D "${@bb.utils.contains("TUNE_FEATURES","neo=
n",""," --disable-arm-neon --disable-fat",d)}"
=20
 do_compile_ptest() {
-        oe_runmake buildtest
+        # testsuite/Makefile includes ../config.make, so it must be read f=
rom
+        # inside the testsuite directory
+        oe_runmake -C testsuite $(cd ${B}/testsuite && makefile-getvar Mak=
efile TS_ALL)
 }
=20
 do_install:append() {
