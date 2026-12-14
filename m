Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74255.1797252626920633608
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:27 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=vFFAZeHe;
 spf=pass (domain: est.tech, ip: 52.101.84.45, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NgFs+hlevgw3qgDJ+1CPWfbj3SN/CTDY6YXu6crFu+mbQq7V782SdGJiyha1XLv7IzK5W2XEMdUz3CVhpvBqqGIV7C7uHQb0bXJkmuDbs9B0nbh4EQfrvVVw9M07bvmyyVQp2acBK4csLEDPx8i/yx93T5V3DhB/dk9osE1VpqSwXbTgfXq1s8F7hTXraYHzRWp+DZ+rb3Ph53vQovvuRly6+8wCtLDQeBTSRLDtLKo8x+kn0DIhHot9kMQTZRT3nCL7r+3V9n5ITrrAG0k8GjPd2cq9RG+IrGu/DAuXCpvrJ73hRsYNtXqO2Pf0XMDS3OSca07fbTWX0BvvOBo8tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rk1u2hCenEGztVgEVWIYeDd0uqxpCwa8HTAmkedoqt0=;
 b=cVNv999JIyacelDTxYJCDNWarl5eUx1U3j3IgvkK7+xP9Yz3HZwzXP4/0qGDNCSk1KSvi2mPV0CP+wsHSTQHAxNyY/xg5xloBgd8wNasJ7GMKOniRNDnMVSCiGzimm+D5s1SC9njzcMnV/ued9h6KXm7dRi7oRhWlfFwUPq2w1DySFz5aChYJ3aFJ9CoymesXrDgYk1jfw3tyV6izN344K4BgSlZn7oDf3sE2RcRd5RDKacnOqLLzCigHMVbjPmjpPIN9uL27fSAFmKJkCeKl++fzsf4m0uQfpB/69GXz6m3xfwNjLAM5mKPrQHWwy4qMP7kgtrRMh7Kxorw5Zp81Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rk1u2hCenEGztVgEVWIYeDd0uqxpCwa8HTAmkedoqt0=;
 b=vFFAZeHe1YfJJVY5Jpmsn1urGi3Fli6sKzR1/4nlSfWM0oItr8FfR0251oLBwhDf3aooFe0Iv68orSwL9qaxWmFeTybO/OqmDz+khXuwANTNVAbzMWOhDa/PEUuuNDm1gs9rNZJLgry4oBr5MecFGVLT1dKvZwOu3e2E6qiNJ8AJnuDTUAHenKcNApoqk91FW/sQuY3yWL+riiqEGrzwO/hWauzFFw1k2rj7bn+X6GtpYJigrIM2ilVDn3gBCcozUBUqIt4suz7D1QODqf9S+iKTB4i/3ZVInEyqwqW70FzS81+siCJdLL7RSoAsdnYdkIhgYcOF0hrQBjMqMX9ZJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PA1P189MB3699.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:22 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:21 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 09/29] libaio: drop system-linkage.patch
Date: Mon, 14 Dec 2026 13:48:59 +0100
Message-ID: <20261214124919.96271-10-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0076.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bd::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PA1P189MB3699:EE_
X-MS-PublicTrafficType: Email
client-request-id: a2c0e2ea-5196-4224-851d-4ea182a7c2c4
request-id: 2ae863ec-e076-47f9-fcc1-08df59e0bbd1
X-MS-Office365-Filtering-Correlation-Id: 2ae863ec-e076-47f9-fcc1-08df59e0bbd1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|10067099003|3023799007|6133799003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: +gkM2WiAvpjyffb0lDXXLMGpqadcVBk1QJNE4nyvSVo4UQF1yybtpeYwWPrUbbXrsGdwwrhg5E/6jDGPqimvDglogDUJ7kWGoCGXRW9mpk5bJonXwEd3wSRHlekaeMnomArhiOXuM/OerXGdJaO8WQ3mI/nSsbRTYCeaRdr+hwgK7fK19PPVbsapkmIip9cGe/wwV/C6c4KzHWxBSj2D3Uu3WSnbRtnD84II3JxF4qGh8pQgaGeYfTWPt5xlUhprHFC2R70+Pnw0iQrvRvXZjijKgSObce8Zb4KnuN3rwwsdmL46E32C7juEnMRS5o/OZdNPSSPBCzJO5fjEIg/78eDotC0B4rodoJrgWh9acG10yOENx3yrMI70XX25SUHRx1biECzDb9uOs23CTTPi43FP8avJjHdF8m5LsdN6GzdAzazijTBAt2vuyfi2GWpCUjOM19wPj3WZqT2LGY/68XhWVmEgdPojxS//QXbWok6DfYdtItrEsprzLU4h1KMjkxg26VhF+pKA2RCFFU/+6kPVRiOHEWqCR2RKxDrLISqVOuxUgcPIUw83NQeJcw8RcrBMVBfXhGgltv2xefFnyKB7JJV3js1U5csjMnv8+gqbqMXNAXQ1avn5Ivf5lgPW
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(10067099003)(3023799007)(6133799003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ynxxQjtj059EdQcGGS7WHCXTVMwXCCwrM1/k/Egul2l5okC4qVz4KgnrdKMa?=
 =?us-ascii?Q?M/1JUQBAP5AFj3TomrbIj2QWC4Sx4H3Le7r21xYdXowAF9Wr2lKfy5/Ii4x5?=
 =?us-ascii?Q?lgP6Jug//v9xb2K3Ww2NQJmH8rsOKtp0TbTgHcMNKpPCCGcdkyPFGoXrJg+p?=
 =?us-ascii?Q?h7eQKEX+D1LCyoN2H+9bMdo1+dpWKciiF4aYiTxIClvRTX19z0xYjaHCh3hb?=
 =?us-ascii?Q?x1dOGAPRiijRbvcyMya3l0f3upSUUEV8mYiodXYNvQcjBURXW84tG9otw5oR?=
 =?us-ascii?Q?ym/Z48B5Mxh/yem+iABSWq16e3ih/ammKQuRW4Wbxvya/+rl+mYXRCc+1yw3?=
 =?us-ascii?Q?TBUQldm+r/CXV+a2zyzbvcpHVS7bhYQgqx/MXozj1/zI7bmX7AmOkHNhnN/z?=
 =?us-ascii?Q?ZbzmqWveHLZoYMpQ6tts5BKKKFKN3gqJeVN2RzZCZUTA7EP4DmkowwcBVi+A?=
 =?us-ascii?Q?TWx89gho22bp4N8YJ9qMYrmkeWC1o4AmfL/ENngWhlr9oi3G/BJ5eH612T+y?=
 =?us-ascii?Q?K9tc8bLQX24FaVSSDra/vZaAu9aptF1bf13Dwqho/+bLgP1HqZBP9XkFn+RE?=
 =?us-ascii?Q?XyeFZ813ywcTZy7KGYRv3gcVQ4dXDFW3uliYaZxX67XSFcafkfPJyvqIDtg5?=
 =?us-ascii?Q?6JA3Cw9tjfYbMujZulWt+260Jyc/VBtiF0+CE63uvWVCoO7RjVkb3dh8SiP4?=
 =?us-ascii?Q?2OZU4L1wknfNs291MQ4/lgPry2nPSHcNdMGEPyA0xQ7omaQ05ElORSsjeQv0?=
 =?us-ascii?Q?50dAeBx8uOC+CASKCAKYsFFP3YsmohvtA5ne69WhCislT1rMyrP7eolHJRuG?=
 =?us-ascii?Q?DrzerMeCABNYg8i3bAiF+DrYyyfK+2RG5+tjvazikmLm4D7U2Uc0b+V+MIyl?=
 =?us-ascii?Q?QEl2v/JSiogOXq/RRQuHS9HqZsDlDAM+ATLPWqV9SfJ3zT05QPC1LLG2ZhRP?=
 =?us-ascii?Q?dzFpRSkxQ3YxnGgFbUhDKzZwNV/Vb9l397C8Rino999h0V5SMl7Z15pQVCjY?=
 =?us-ascii?Q?mEOOvSs1vhHZHQIDjxstp4SwvT9i9ahH/RUUVxcWyUUl3jU35Z6RjtiC+GMX?=
 =?us-ascii?Q?pa+SOUlpI1QZjJXhmVqGMUIv2DxzhEl754E3H6xX9ZATRPk3omf1YzdbsAkU?=
 =?us-ascii?Q?6yA53bxuIVuj0ysBclF7DEL9i5t/X37j9c4lvD3IOcBa9YyloyNL7Th0pt45?=
 =?us-ascii?Q?fd9v7KsU/OjfzIWDwiYxRXzZH+dCiHd1ISllH2NnH0GTP9XeWsOu/mssDgoQ?=
 =?us-ascii?Q?t/bbSUQishiNNpXTmjG1EESY8NAmrewnMviAV1udxf6Q8xzNIUgLY3wm9Pz4?=
 =?us-ascii?Q?tIxfmMwiEfqvfe8JjMkSfEGBilm+MMWzOs9GdCFUt42T+LgSiVggnigAOTIy?=
 =?us-ascii?Q?M/Z5kRZ3pGVLfVKbSbFPSJbTqU/FZQRFqomHBjJoRDY4AhXxxnr5xX3KZwIK?=
 =?us-ascii?Q?rIPtG0pTifioGbt4dUj7HFqieF2gZO//W/AxYZnNDKqWZlqsE1x0Z22vgaM3?=
 =?us-ascii?Q?4yxjb6a64id3l24YUqaneO72LZC61oRBnbrUgWAcmT69pshOhym+hzP1azp/?=
 =?us-ascii?Q?1s6H9S7Ki6NUnj2ZvQVzP4X+hM0Lx+eGIn/oVGggfH8DJxiAe8e/KiwL6s2N?=
 =?us-ascii?Q?DBg08gZsuTbV2B07AjgI+9m1QrJTpgDTI2C9887cAU4VT7FnP0SBOHckX+N+?=
 =?us-ascii?Q?jleIDSIwfStcSlDsJiSX13o+PV7VJuMqMylYSswFcWrF47LqORSPOFwEObQt?=
 =?us-ascii?Q?BDmr4ZGzNQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ae863ec-e076-47f9-fcc1-08df59e0bbd1
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:47.0253
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cgDDbQ0zRe0kUsJHVBtD39nPiS7DEhy/jG68JKmocgTu6SBN4s19MvScMzvrH9FpAhtbGPhBHKI0zatBRMnytheZ3mP+0SOaSRFNuASVS6Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3699
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252772
Content-Type: text/plain; charset="utf-8"

Upstream stopped passing -nostdlib -nostartfiles in 0.3.112 [1].
Makefile already appends $(LDFLAGS) to LINK_FLAGS, so it is redundant.

[1] https://codeberg.org/jmoyer/libaio/commit/672eaebd131c789a528e3a9cd089b=
4b69a82012b

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../libaio/libaio/system-linkage.patch        | 33 -------------------
 .../recipes-extended/libaio/libaio_0.3.113.bb |  1 -
 2 files changed, 34 deletions(-)
 delete mode 100644 meta/recipes-extended/libaio/libaio/system-linkage.patc=
h

diff --git a/meta/recipes-extended/libaio/libaio/system-linkage.patch b/met=
a/recipes-extended/libaio/libaio/system-linkage.patch
deleted file mode 100644
index cc91ea99d91..00000000000
--- a/meta/recipes-extended/libaio/libaio/system-linkage.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 94bba6880b1f10c6b3bf33a17ac40935d65a81ae Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@intel.com>
-Date: Fri, 6 Nov 2015 15:19:46 +0000
-Subject: [PATCH] Don't remove the system libraries and startup files from
- libaio, as in some build configurations these are required.  For example,
- including conf/include/security_flags.inc on PPC results in:
-
-io_queue_init.os: In function `io_queue_init':
-tmp/work/ppce300c3-poky-linux/libaio/0.3.110-r0/libaio-0.3.110/src/io_queu=
e_init.c:33:
-undefined reference to `__stack_chk_fail_local'
-
-Upstream-Status: Pending
-Signed-off-by: Ross Burton <ross.burton@intel.com>
----
- src/Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/Makefile b/src/Makefile
-index 37ae219..22e0c9a 100644
---- a/src/Makefile
-+++ b/src/Makefile
-@@ -6,7 +6,7 @@ CFLAGS ?=3D -g -fomit-frame-pointer -O2
- CFLAGS +=3D -Wall -I. -fPIC
- SO_CFLAGS=3D-shared $(CFLAGS)
- L_CFLAGS=3D$(CFLAGS)
--LINK_FLAGS=3D
-+LINK_FLAGS=3D$(LDFLAGS)
- LINK_FLAGS+=3D$(LDFLAGS)
- ENABLE_SHARED ?=3D 1
-=20
---=20
-2.25.1
-
diff --git a/meta/recipes-extended/libaio/libaio_0.3.113.bb b/meta/recipes-=
extended/libaio/libaio_0.3.113.bb
index 5f4c5547a11..9ecaefb7230 100644
--- a/meta/recipes-extended/libaio/libaio_0.3.113.bb
+++ b/meta/recipes-extended/libaio/libaio_0.3.113.bb
@@ -8,7 +8,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dd8045f3b8f929c1c=
b29a1e3fd737b499"
 SRC_URI =3D "git://codeberg.org/jmoyer/libaio.git;protocol=3Dhttps;branch=
=3Dmaster;tag=3D${BP} \
            file://00_arches.patch \
            file://libaio_fix_for_mips_syscalls.patch \
-           file://system-linkage.patch \
            "
 SRCREV =3D "1b18bfafc6a2f7b9fa2c6be77a95afed8b7be448"
=20
