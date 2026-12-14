Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74315.1797252650789570070
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ZEJ7AOIX;
 spf=pass (domain: est.tech, ip: 52.101.83.46, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nzzepV5g76xCB96aRxf975LB1u/7CBpHK6B8rLPPE5UFeNwrdMFu4AvVOXaIsMHOCn0Ni8G3b4sJzox35sW9EMyirDpSTTleAuBR6/efiArZxFRVlERYUWsjy87JkGDWtreydjLR/cCCW+9mWMUcAm/jobwD6wn3v0PSUEtgPc8ppwk7EtGJWuhFvHsv5y0X7xR2DaPAOlthdOOmvOdmoWs/ltnUkUGMRATznu5Ub+1jnLkNMUjPTGpyEUaiYhGCvP4BZrNMl6mMYBFjdjR/YNXIS6rMsGJsZl5OUcUI3zOpjTLXNsIH8qMzG8NoEK6o7Afz+/5AeQp1256d60FYtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lax5/wOVL8GXue+um9xwtVvIzw+j1aBdhpG62LkRfIs=;
 b=JBP6SgLfnhenvbSVs/6ViPHZryZvIR+jYox95/neBcbMM0lCGE2lanwKjN6BHaLeURLTjq7EamIbZwqMtP/o2P5nlwKhvu5DNHAuhMOz2w6hjToFIZAHLEt0O7Aw4q2n8+y6kFpjJW13QgG88JyYta3SyQMmIy9LBOyykozyq1VTxk8MaS/K+xAv+ffbdHlnQtkILW+Q/yTzupx3+D6l0K+g+7Hxsj3Q0TJIKrVGrGylC2mQMIpaWK3WCywb2towtq9kopV8lHeMdqcuniAUDUkriIdIbSjokBzE7jq3OL055XHk9Mn0F01bUB7dxAVyax9b/4v5oKjrmKl5QOl/qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lax5/wOVL8GXue+um9xwtVvIzw+j1aBdhpG62LkRfIs=;
 b=ZEJ7AOIXh/tUn2PbQWg9mY8+7I+kpbkZOpbuUqqvOO3mKkiVD0RY2mJgBVxW7NuOnL/Or8elWEuPUXNO2fj3zcBjANNf4R5D2naXi0w3fWth+rMxj1j6twsf4jl802cGoh6gc2eP42ajoIikkkvV3D/hALMlP4WYvJyvAMKMbsGSJeeYgt+D0oOImldZUBwGqYfCi7maMDqPvxoWF8609c6w6gAR8DOnZaij5AMZnFvul4JdlQz8lYpnz7pOYEDdwJENHADom0xsqJVuuFLrJy/y0lGEtb5W+FHdTmgSr/LBRB4k0IjS7ipNYBWJLYcnJj26c5C3AimW4EYZmjZUjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB4P189MB2485.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:47 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:47 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>,
	Khem Raj <raj.khem@gmail.com>
Subject: [PATCH 15/29] glibc: drop 0010-eglibc-Help-bootstrap-cross-toolchain.patch
Date: Mon, 14 Dec 2026 13:49:05 +0100
Message-ID: <20261214124919.96271-16-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO3P123CA0021.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:388::9) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB4P189MB2485:EE_
X-MS-PublicTrafficType: Email
client-request-id: afbc87be-8156-46af-9e9e-776b91a91f53
request-id: 2bb89926-7e8c-4a75-8c6a-08df59e0c256
X-MS-Office365-Filtering-Correlation-Id: 2bb89926-7e8c-4a75-8c6a-08df59e0c256
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|5023799004|11063799006|261009223027099003|261009221227099003|3023799007|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: A/PLZBWTRNJd2X32rExUXpVRoRrifNFlUZfndb4+JFWhQpGN65xD+ce9nspTSa7ARQj31jsfQmc4pi/sHPHcJ8JraScp/JgLivv3VMQXr94/EugHbQ+OuM4c6nUzZhT2ryhQFHgpRjrXCqNVA44SFYmwkM64vAenLWeMDFt2exalC5DfQKNZ+OwjS++eL4lwy/erj9zrXykkJBfRu/e4kyAMhUxCcmGqGWiZnTAeOZxBUQ+1AQxHAMtspqAqAKz/h+mIn80fjkaxewzU/fyf0sIgD0cuQt/EWDkKtr5hT/46tJXN6nmwixAxwXow/swrYfrfYPh8OKXUD+CyMoZf8jlMZ8QosHv7WJVQ5VrCY8lfv8b8fTowiZa7cJeoXWv7oDcFY4qagZTvnlJCzw1KXiNTr+rcJEBfa2TTXqZ05NfX91qzQNmpdF65e3r7aWAeA0WpkjpXZ2uRFc17UmkeP51yZPjAQrst8l2FKPOmF3/DR8UpmhO1ulxn+0hIA8msUXhg2p3FIMUCg4e/6lbFBfviEnVaLHDw2j98GmX6q+wD075hsu80RvukFU+awdKDPMK+FDgfnzv/gcCLZGGSIIx0YgMh47+z3eds/7nxm3F9+wfuwtX0a9crOz6GLTgB
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(5023799004)(11063799006)(261009223027099003)(261009221227099003)(3023799007)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Vimj2zigeinCPRIyKvK1qjoFis5xivPbjVnbLrO8wN/q57kfjjI5ankeoeZa?=
 =?us-ascii?Q?O+Yv0AU1VIqjJMcIz+BG0FolcmKD33qKvWF2ELkrs93tqXzbS15EdAkaaCGv?=
 =?us-ascii?Q?knCEDW1GpDg/BtRHuglQFCtxU4b5nHnsZeF5tyi4RgO0ctBjLWWteMKHGSC4?=
 =?us-ascii?Q?PCZ8mv7fG7FUr1pKq8AYzZ13MEEZR4h4d8OUYeJ65eTB7m+0MnxHoZgmKBDf?=
 =?us-ascii?Q?UrrMtBEtG3wDzGUUU1lClfhq2glKYjAmlkSJY9NVnnN0NIsV5x8Wy881S4b5?=
 =?us-ascii?Q?N24LHWL5Fs9gAbxvmObIOee35hhrmoFLdstwAy94Xg1H0OymTFLM42PQHGGe?=
 =?us-ascii?Q?wSPZH7TSNNDwlYlJjts6+Tu+a0PUnNr+483k6Esi9mDqOop6ONukHW0X4uTg?=
 =?us-ascii?Q?q3UfpcqdxHx7xJv87LoRfrTdunZh+sAVfpq0e5M1P7d3+GIuBNqwCR22g3U1?=
 =?us-ascii?Q?YH6Lf/fyqV1j4R+kgStNm7/SaxEqEo+xt8BBCgnGulHsz8xjIxkWEU0Goyas?=
 =?us-ascii?Q?k9NEW2u0tcdxQuH5oLN3HgAbCfQFlZqa3RWZjy9ODn5FrhGK+bqfU4DUylWN?=
 =?us-ascii?Q?uhFQxwd+R+Enz5cs0yNlCIY4MVYUmJ1pgEHah3IPp2hsqvHzP8JtwIDMMhJ8?=
 =?us-ascii?Q?YMM4JkbhSipGPE00umNmQ0WCtvE52IxZdnBKRjjozGwdcpMoH28meYc9k+8S?=
 =?us-ascii?Q?glw56efQclDRkrZ4vNEBIeyGm6hyMHhV7XstSXnsCkfSZkQq5nnUrPj/bsUB?=
 =?us-ascii?Q?zCfAgkMdcz8LyLRdMw38R2y1xIA9x836smQ64zMJwH3chmQ7tx2fyWFjSQMX?=
 =?us-ascii?Q?mQrqW0hOTaUpcVMrdEMjcPljc5bqFjldmatGyF7ytz6YzcBDrufKsrNinQ07?=
 =?us-ascii?Q?6Xo/J5gg0tzPkv7n3w2dF66k1jO7g0KVBpgND4AA4WAHTvbUop7B1ZmuBFLO?=
 =?us-ascii?Q?SSx+alLBVXm8JbZ+cPsvIOHxWafq/eITJgIjpblVhozIQtGiA3r7KVRuUwPq?=
 =?us-ascii?Q?NfTSDpA37dXfzmEeDdx2Oi9IWIJ35r+QJlqC2I5quZ4751tpEAGX4BBzQmS/?=
 =?us-ascii?Q?D4QTeAiXhDALncrbSBPiyXQAJSvj9ImbEZSO6B7VXBTxwIXdXDCfQjGedPF3?=
 =?us-ascii?Q?duKd6yPi5DvSnBjfVJqUUvV/AYPWoHjovOEUUF0NtUNvF7+4YIdLVFFgj86j?=
 =?us-ascii?Q?43OBtYwXx9J76HKgPkYlnOKAbVWtfKAmcfN7sYZy2IMreBbXHiUSDwGuMEd3?=
 =?us-ascii?Q?6kPyHK3KlGdOF2c4YCaInCUViNS7xHOaSbnisRrOCB/e7XwceemFvu57U2S5?=
 =?us-ascii?Q?4LSDVyxyJZDLpSxGmoFnCMsAQGmLyKiOQXOZDvNpP3XLmXVp7dn+V9NUt0ci?=
 =?us-ascii?Q?oZDMTj0KNpNKeqMMqGu7YgNyunynmR2DE3Di26Ln/iaKp/47nHgJdGvDoU8o?=
 =?us-ascii?Q?GqhHc2k0iDpliUktZNNPr5ebRjmO01/Aw4nKaAjmCEQ/mQbh8+G9hfaxLRsk?=
 =?us-ascii?Q?PoGOvB9GgqvoQADLTZMbG0Kh0z3bXpmPacvYI4DIY+TY74WSI7fvA7XlAdFA?=
 =?us-ascii?Q?1pGSpTn+BYhGZV9xsnbC3TWXYrDoFLjqghZxQICgMUsW9Yrb9IxTjSgOsfJb?=
 =?us-ascii?Q?XCvETvt2NO1jrV3zEegJyeNlshTStHDiJL5hPE/o2aPA5OydhzPuUKc03fDs?=
 =?us-ascii?Q?hBkesBqYWTpGFFzGFZQ9/wZxP9BFyREC9hhnIVrEddz95CuSGZay+sKz6eL+?=
 =?us-ascii?Q?q368KLHNXw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bb89926-7e8c-4a75-8c6a-08df59e0c256
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:57.9468
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4r2TWJbtQGnks42zunrlIB55KObjhRnVl1YwCB0ZvYUyg1KsU2PxqzrgyBc+QBrqb3CoXiXWvoCM+OxEVBozUqUgV3hqs5lXQc2OKMf2j/c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4P189MB2485
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252777
Content-Type: text/plain; charset="utf-8"

The patch was ported from eglibc to install glibc headers, with a
placeholder gnu/stubs.h, before glibc itself is built, which
glibc-initial needed when bootstrapping the cross toolchain.
It only takes effect with install-bootstrap-headers=3Dyes,
and nothing has set that since glibc-initial was removed [1].

Tested on qemux86-64: glibc built with and without the patch installs
the same headers, including gnu/stubs.h

[1] https://git.openembedded.org/openembedded-core/commit/?id=3Dc5df105e758=
3e43da9b682f739bebaf873dcd2f4

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...glibc-Help-bootstrap-cross-toolchain.patch | 97 -------------------
 meta/recipes-core/glibc/glibc_2.44.bb         |  1 -
 2 files changed, 98 deletions(-)
 delete mode 100644 meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstra=
p-cross-toolchain.patch

diff --git a/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap-cross=
-toolchain.patch b/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap=
-cross-toolchain.patch
deleted file mode 100644
index b7291e39fd5..00000000000
--- a/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap-cross-toolch=
ain.patch
+++ /dev/null
@@ -1,97 +0,0 @@
-From 7993f4c21523e089a403c8ccf68d4b04f15dfb73 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Wed, 18 Mar 2015 00:49:28 +0000
-Subject: [PATCH] eglibc: Help bootstrap cross toolchain
-
-Taken from EGLIBC, r1484 + r1525
-
-        2007-02-20  Jim Blandy  <jimb@codesourcery.com>
-
-                * Makefile (install-headers): Preserve old behavior: depen=
d on
-                $(inst_includedir)/gnu/stubs.h only if install-bootstrap-h=
eaders
-                is set; otherwise, place gnu/stubs.h on the 'install-other=
s' list.
-
-        2007-02-16  Jim Blandy  <jimb@codesourcery.com>
-
-                * Makefile: Amend make install-headers to install everythi=
ng
-                necessary for building a cross-compiler.  Install gnu/stub=
s.h as
-                part of 'install-headers', not 'install-others'.
-                If install-bootstrap-headers is 'yes', install a dummy cop=
y of
-                gnu/stubs.h, instead of computing the real thing.
-                * include/stubs-bootstrap.h: New file.
-
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- Makefile                  | 22 +++++++++++++++++++++-
- include/stubs-bootstrap.h | 12 ++++++++++++
- 2 files changed, 33 insertions(+), 1 deletion(-)
- create mode 100644 include/stubs-bootstrap.h
-
-diff --git a/Makefile b/Makefile
-index a6aabca691..9054e21df6 100644
---- a/Makefile
-+++ b/Makefile
-@@ -76,9 +76,18 @@ subdir-dirs =3D include
- vpath %.h $(subdir-dirs)
-=20
- # What to install.
--install-others =3D $(inst_includedir)/gnu/stubs.h
- install-bin-script =3D
-=20
-+# If we're bootstrapping, install a dummy gnu/stubs.h along with the
-+# other headers, so 'make install-headers' produces a useable include
-+# tree.  Otherwise, install gnu/stubs.h later, after the rest of the
-+# build is done.
-+ifeq ($(install-bootstrap-headers),yes)
-+install-headers: $(inst_includedir)/gnu/stubs.h
-+else
-+install-others =3D $(inst_includedir)/gnu/stubs.h
-+endif
-+
- ifeq (yes,$(build-shared))
- headers +=3D gnu/lib-names.h
- endif
-@@ -425,6 +434,16 @@ others: $(common-objpfx)testrun.sh $(common-objpfx)de=
bugglibc.sh
-=20
- subdir-stubs :=3D $(foreach dir,$(subdirs),$(common-objpfx)$(dir)/stubs)
-=20
-+# gnu/stubs.h depends (via the subdir 'stubs' targets) on all the .o
-+# files in EGLIBC.  For bootstrapping a GCC/EGLIBC pair, an empty
-+# gnu/stubs.h is good enough.
-+ifeq ($(install-bootstrap-headers),yes)
-+$(inst_includedir)/gnu/stubs.h: include/stubs-bootstrap.h $(+force)
-+	$(make-target-directory)
-+	$(INSTALL_DATA) $< $@
-+
-+installed-stubs =3D
-+else
- ifndef abi-variants
- installed-stubs =3D $(inst_includedir)/gnu/stubs.h
- else
-@@ -451,6 +470,7 @@ $(inst_includedir)/gnu/stubs.h: $(+force)
-=20
- install-others-nosubdir: $(installed-stubs)
- endif
-+endif
-=20
-=20
- # Since stubs.h is never needed when building the library, we simplify th=
e
-diff --git a/include/stubs-bootstrap.h b/include/stubs-bootstrap.h
-new file mode 100644
-index 0000000000..1d2b669aff
---- /dev/null
-+++ b/include/stubs-bootstrap.h
-@@ -0,0 +1,12 @@
-+/* Placeholder stubs.h file for bootstrapping.
-+
-+   When bootstrapping a GCC/EGLIBC pair, GCC requires that the EGLIBC
-+   headers be installed, but we can't fully build EGLIBC without that
-+   GCC.  So we run the command:
-+
-+      make install-headers install-bootstrap-headers=3Dyes
-+
-+   to install the headers GCC needs, but avoid building certain
-+   difficult headers.  The <gnu/stubs.h> header depends, via the
-+   EGLIBC subdir 'stubs' make targets, on every .o file in EGLIBC, but
-+   an empty stubs.h like this will do fine for GCC.  */
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glib=
c/glibc_2.44.bb
index 6b2494a944d..d01bc8d9251 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -48,7 +48,6 @@ SRC_URI =3D  "${GLIBC_GIT_URI};branch=3D${SRCBRANCH};name=
=3Dglibc \
            ${NATIVESDKFIXES} \
            file://0008-yes-within-the-path-sets-wrong-config-variables.pat=
ch \
            file://0009-eglibc-Cross-building-and-testing-instructions.patc=
h \
-           file://0010-eglibc-Help-bootstrap-cross-toolchain.patch \
            file://0011-eglibc-Resolve-__fpscr_values-on-SH4.patch \
            file://0012-eglibc-Forward-port-cross-locale-generation-support=
.patch \
            file://0013-localedef-add-to-archive-uses-a-hard-coded-locale-p=
a.patch \
