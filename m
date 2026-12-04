Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6775.1796386108302882805
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:08:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=OmGe0wjo;
 spf=pass (domain: est.tech, ip: 52.101.72.17, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DV2iLpovptJheYBJmTqsQ2cUHLr6Ic5Nl1yp7IzWlG9fthNNVz7pVt0IcQRzSPUclyijjHeh1niCHMVz/ZfUSlNk09d9TcqcV5pbC8bdNiIjgz8mAS72Od48u0yeTiSEHp18Lo8GK0LrsHL1WXuCuZhMuOIlAvAJFM7kPiUEiQzOu+Ojk/tjABzZesL2iIgb4hvILrr180E2LAIz0tfbp6PAwrjrh5VBIWRnLd7HVyIdEf/6zGrvk5wR3HA+eFLfYNEvgfnLXQyQfMdalVRe5EptiNzjTPEScdSPUBP9vqF9+U54bw8NC3sNmHUCyMELIq23O9frdR534XWd1v+fWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m+c1buWhv+A1cV9nSOZ9QFGZlYTS837rvxumakKIrEc=;
 b=FGZ/JCsWhwQ+3QXHtQ+rrsFqS6BTU1PS2qAvIwt6bpQQVXdNCqm7Cp+0coZapQ9Gzzi8BVW+mPjbkYw6I+dBMI98TwOv+4ldPAgiXBpS05YiFF/eFIf5+APGXGULBAV5EdH5v9cAAL/kmxIZYeOpGCv3WjtScvIwjVkyTCMP51DAvRcbT5pKPeaOpOy0ULmI4kdhkff3KyG2HJZl7MeLQmoSHwZOWi3UYUswEFD3Li5E4aDD9ON6y5EcpStQcR1R2y9vDB0EEhMbzhWEtsBjjBweCxIOkhE5cALoAix2c5uRg6rcg1CDJQqHd9Hyp6oaMpqKLR2jwJUYWVv80+9ZMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m+c1buWhv+A1cV9nSOZ9QFGZlYTS837rvxumakKIrEc=;
 b=OmGe0wjowtUbA2XFW2Td3hzmaowbpv+uebr2toHEHALttawodLbgCRLWahYMM4iiQLanSpLw4a5vZqpp1n7a3lOKGA/DMvrYO7dIE21YAq/7ckzD7V/UwMGBovIGoFZsCbBBVsWZpND350b3lOFn+2V0dBFUQglP93WYCrMGcqaujdZu0/DaPmMbqWdHaLCSm4BCG8TohLm5BL3QV7plIa1D+h3Dxnx5W2yrr35jeg7x087G34NyzAl5lzWO/dBwRyNhn+keElPXh4CXCp81xYQYvQh1ryXoP643ou6QCNvwtlN3o2UJZJ5YC6Jm8VY4WwCsWauiADkv4LPUn0WmJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by MI9P189MB079044.EURP189.PROD.OUTLOOK.COM (2603:10a6:290:bb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 12:08:27 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:08:27 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/5] elfutils: drop skip-the-test-when-gcc-not-deployed.patch
Date: Fri,  4 Dec 2026 13:08:18 +0100
Message-ID: <20261204120821.88472-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
References: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0155.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|MI9P189MB079044:EE_
X-MS-Office365-Filtering-Correlation-Id: fb413e53-3f89-43bc-dc77-08df51ff4d92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|10067099003|56012099006|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|12006099003|22082099003|29003799003|18002099003|11063799006|5023799004|6133799003|25016099003;
X-Microsoft-Antispam-Message-Info: tFZfG8jM/7brxDh2F/sR9uQpO/WoNObxY9Vpda0Oz/9DtIamxdEd7sZtRCy5sgVFFZnmipjLni0Kp5bIWfOpkjaynFWKDONgtB3LhnOsa3e+jdpfNaiTvRUyDDxX9CTyGHseif8RzzaEo2Ev4OLjmLKc/XBC/f5JHmExnDkw0pPe5KKGIKFUrBEgRma8Bqa5KQ7WwFt2qHZ99TPiRk47EnMsD9k2d2ZyCt+opHG9OluuP6aFD3rOHIwQ+aLofc8YGxEt8lU4XJdIJqR/Wp5/iY5Y3faxgDQQMaBSA1dg0sKXCIZgHg5bDVB7vErR3f2FoXTL+fjD9efc9GVEOJOFlWIqZcCf8/sUjM/q4jwV3i71e2ss1coJtIzWR3/Bo0welFKEjMn+/wj5aobcuGJJlsQW1oj48cgP2/L7NL/luK2gYmlEAVH7BY27GEgDWJe+N8aAOe8Xh5h9OB+Wk6XlCxIuk419ftC51oYNCJiKSBcddi1I9PPWrg637cR4lwNoB95feA+Pls6yZ51PHyJkNE7p+tPbU1P3ja/4KjIXBpjN/+II572YvOBGSOweDHDoQo4OIcQhfVVqlT1237n5LoaMY6oL19N0S2RC7PGQkkI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(12006099003)(22082099003)(29003799003)(18002099003)(11063799006)(5023799004)(6133799003)(25016099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mq36XN7VpHLxoFp04217WxVKhLQ86lX8PPaRQ2u9StlTaQAvBIKDBoOt8Gca?=
 =?us-ascii?Q?TCz4DbljAeCuhi10d7fs7cWWKpFn0cJ7nXB+Y9LLBHOxmhuD823COpcyozgM?=
 =?us-ascii?Q?qoK147hARN61kyUpzmZcsgYCMj9zz9ukn/RX1pk3zARRmllQHPTEUvQ6kquS?=
 =?us-ascii?Q?7wK3xivTVBSFUQHFHRPcJS4lWjz5JjlvoTvDoGbtg0QslUgw7FLdKifXuFgB?=
 =?us-ascii?Q?NbsEaeNTocPzKPEOE+mlKB3wA6MjV5yvoq/+eVh2i0rux1OM3qyImHneuPLc?=
 =?us-ascii?Q?3WOG7uV5SYYW7DaFBqKPxKPFO6VJY3/GNU0m1UhHGzFZSyMwvl9lPcC/MwIE?=
 =?us-ascii?Q?NQ9+ToTE/D3JE80+aONIw4EGlU5gmzStXwihS4rP5Bo868eNRYIXePzwF60K?=
 =?us-ascii?Q?sMeTdY/ysc39UWlsJYbCV5ONvdbjb64vhUlTRxPRGmQ8AymDmmjboWLWhsgI?=
 =?us-ascii?Q?cepLjayn+GbGwAmajSjiteB4qMgR9ZSCqaBb6YXBrGbnp/owX/loJ6Cu068z?=
 =?us-ascii?Q?7jHTx3Vjzrk5Xdmot4g9CB2qbmJBHC7xbKYZrcOLe1cofD11UT/D4eMclNWy?=
 =?us-ascii?Q?guPErNBvXmsdbnaKaGmwNtppaO6B/26K2jEDs/n8TwHYMIumL+/6gAZCp4y9?=
 =?us-ascii?Q?u+3gM8e1z4ozUaQCzGvWPMiJYh32/UdwQNeMyrDRm9fg/TO9/gaj4Xh9BZzM?=
 =?us-ascii?Q?bzNZYCOuS2CuYnvjZqq+KaXSRSk2cjM6d+FY5mNhOP3anTB8IXi4J+04Smt1?=
 =?us-ascii?Q?7O5i41wtWpmEh/dTrrnXDHbUoUz7JKmRmDN5UdFDmmUIwYgeHz/CoOJ9jefy?=
 =?us-ascii?Q?v1g7bVpI3nNmoGQAhJcb7nVtR8Cqm/B9vRA9yYSyKZV8CP3/pWFTEsGFPOzU?=
 =?us-ascii?Q?gIX0e+EkHc8ZeeYNM+GqeQqIGlN5+p4yQmdniOeXoxB9aGUrErNg0CId0NqP?=
 =?us-ascii?Q?4v6K/7elM/2NYAeP3ezhlI4YLFU7XF+yry/zLFlbox5IjflLuzuGP/qlsxoq?=
 =?us-ascii?Q?Tq2XXVqrIEMq9LWcE6OlVqcoq10zggdT8mfYH2ycWsuzIp+dQ7EgYDuGjJZI?=
 =?us-ascii?Q?t88wyqGq9d/TbeYPCARewM1kLiPkhOVxunuJnIArEju34+i+3sZY5MHn7nn5?=
 =?us-ascii?Q?4Jn/rihTX4SfxfRa0crucFpYQNUFTmz0HCvT3Ob9qfUfDfd5UddaP1UfZF7I?=
 =?us-ascii?Q?xLY1WZ5Cq4EqSr/n8hdHydPSNYJGnD7QqgpzWeBHVXijqBTas+Pb1OoRhw0Z?=
 =?us-ascii?Q?BX4jDK7cccY/P+vxZZZe0dfn5eCYcvI9o0OOP7p4oxVMRxj2eJswPXaoMQLQ?=
 =?us-ascii?Q?v/8l4z2e321fxz5j9Ye9nvwmIeLl9V/CAZ3ph3q50meGaxuDyMrFYLYsJig/?=
 =?us-ascii?Q?rHrk9LYwbyVqLlMNF+fzJa9+cparFTMXQti/QlpEp2Gffg2bzDf+wGzjzdrU?=
 =?us-ascii?Q?L8amtZJEGUsYe0Vc11rlIMHsw63UtFUQt2PgDxvgAmbsSyEmqTIZXM/xR41C?=
 =?us-ascii?Q?2Yde6CYQAcbd94ALZ1l49/9yS4m6AhbaMqg24MotuDcvBXVFt+ttsKKPaqQ/?=
 =?us-ascii?Q?rV4zXqr4kmno9pf6Rby2unxh0vOIfEo3vWkYh/jrD5NCLZ6Pj/U7x9Zgkgc3?=
 =?us-ascii?Q?U7uRgB0sJHMxL8HciMHsKpAoJ/zUIi8AlxtX4WUa2GNB4NF04QbEwHgcIEZ3?=
 =?us-ascii?Q?PxXiWWjkcT3GWF1JObdOxnVJpXuYR0dPC2RpIG7LNKi31IBXQpKWRIK4b49n?=
 =?us-ascii?Q?ZUekFq+XSQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: fb413e53-3f89-43bc-dc77-08df51ff4d92
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:08:27.1902
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ucdr87/rw7DEoVKypqEcfzUEeFBhbcYEObw+1cJM2nvjxqsztZaZCsWrgq/TfSL76fCO8l3XPeO7i9wFJyLsXv+QgR9jTk33aZN1zoD5jjs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9P189MB079044
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:08:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251956
Content-Type: text/plain; charset="utf-8"

elfutils-ptest RDEPENDS on gcc-symlinks, so the skip never triggers; the
four tests pass on glibc and musl.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../elfutils/elfutils_0.197.bb                |  1 -
 ...-skip-the-test-when-gcc-not-deployed.patch | 70 -------------------
 2 files changed, 71 deletions(-)
 delete mode 100644 meta/recipes-devtools/elfutils/files/0001-skip-the-test=
-when-gcc-not-deployed.patch

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipe=
s-devtools/elfutils/elfutils_0.197.bb
index 253e1a65f0e..3ae0ec85e82 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -15,7 +15,6 @@ SRC_URI =3D "https://sourceware.org/elfutils/ftp/${PV}/${=
BP}.tar.bz2 \
            file://0002-Fix-elf_cvt_gunhash-if-dest-and-src-are-same.patch =
\
            file://0003-fixheadercheck.patch \
            file://0001-libelf-elf_end.c-check-data_list.data.d.d_buf-befor=
e.patch \
-           file://0001-skip-the-test-when-gcc-not-deployed.patch \
            file://ptest.patch \
            file://0001-tests-Makefile.am-compile-test_nlist-with-standard-=
C.patch \
            file://0001-config-eu.am-do-not-force-Werror.patch \
diff --git a/meta/recipes-devtools/elfutils/files/0001-skip-the-test-when-g=
cc-not-deployed.patch b/meta/recipes-devtools/elfutils/files/0001-skip-the-=
test-when-gcc-not-deployed.patch
deleted file mode 100644
index 330b0565fc8..00000000000
--- a/meta/recipes-devtools/elfutils/files/0001-skip-the-test-when-gcc-not-=
deployed.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-From 1741d5bb8597aaeb6ef6caefc2f4091e3b2ecb2d Mon Sep 17 00:00:00 2001
-From: Mingli Yu <Mingli.Yu@windriver.com>
-Date: Tue, 21 May 2019 15:20:34 +0800
-Subject: [PATCH] skip the test when gcc not deployed
-
-Skip the tests which depend on gcc when
-gcc not deployed.
-
-Upstream-Status: Submitted [https://sourceware.org/ml/elfutils-devel/2019-=
q2/msg00091.html]
-
-Signed-off-by: Mingli Yu <Mingli.Yu@windriver.com>
----
- tests/run-disasm-x86-64.sh | 2 ++
- tests/run-disasm-x86.sh    | 2 ++
- tests/run-strip-g.sh       | 2 ++
- tests/run-strip-nothing.sh | 2 ++
- 4 files changed, 8 insertions(+)
-
-diff --git a/tests/run-disasm-x86-64.sh b/tests/run-disasm-x86-64.sh
-index 07b612b..7a32996 100755
---- a/tests/run-disasm-x86-64.sh
-+++ b/tests/run-disasm-x86-64.sh
-@@ -22,6 +22,8 @@ case "`uname -m`" in
-   x86_64)
-     tempfiles testfile45.o
-     testfiles testfile45.S testfile45.expect
-+    # skip the case if no gcc deployed
-+    which gcc || exit 77
-     ${CC} -m64 -c -o testfile45.o testfile45.S
-     testrun_compare ${abs_top_builddir}/src/objdump -d testfile45.o < tes=
tfile45.expect
-     ;;
-diff --git a/tests/run-disasm-x86.sh b/tests/run-disasm-x86.sh
-index 7ac73ad..f0d4796 100755
---- a/tests/run-disasm-x86.sh
-+++ b/tests/run-disasm-x86.sh
-@@ -22,6 +22,8 @@ case "`uname -m`" in
-   x86_64 | i?86 )
-     tempfiles testfile44.o
-     testfiles testfile44.S testfile44.expect
-+    # skip the case if no gcc deployed
-+    which gcc || exit 77
-     ${CC} -m32 -c -o testfile44.o testfile44.S
-     testrun_compare ${abs_top_builddir}/src/objdump -d testfile44.o < tes=
tfile44.expect
-     ;;
-diff --git a/tests/run-strip-g.sh b/tests/run-strip-g.sh
-index 1592121..9b8157e 100755
---- a/tests/run-strip-g.sh
-+++ b/tests/run-strip-g.sh
-@@ -24,6 +24,8 @@
-=20
- tempfiles a.out strip.out debug.out readelf.out
-=20
-+# skip the test if gcc deployed
-+which gcc || exit 77
- echo Create debug a.out.
- echo "int main() { return 1; }" | ${CC} -g -xc -
-=20
-diff --git a/tests/run-strip-nothing.sh b/tests/run-strip-nothing.sh
-index 710c200..3a81d8e 100755
---- a/tests/run-strip-nothing.sh
-+++ b/tests/run-strip-nothing.sh
-@@ -22,6 +22,8 @@
-=20
- tempfiles a.out strip.out debug.out
-=20
-+# skip the case if no gcc deployed
-+which gcc || exit 77
- # Create no-debug a.out.
- echo "int main() { return 1; }" | ${CC} -s -xc -
-=20
