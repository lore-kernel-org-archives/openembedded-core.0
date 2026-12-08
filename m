Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.9])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10438.1796729219610812226
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=SgR8lsTa;
 spf=pass (domain: est.tech, ip: 52.101.83.9, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R0TIAawjV0fve/2ltJPownNJgD3JKTy0x3HorkQ7tsoL8DXdccHZXip8Rd426qcw4jVsrImL8hjVpAGqmjusXl0l5V8JW1ZPtGVpfArvhE/udMxhB73RJ66+jrrWqjbtuoItE/VvP0uBUte+gOKts7EapUoOKd2qLQzjrGJ514J3DAHLUYPwSnBYd2643MB9l2kMm1OdAQH1Qj5iNFXXK5Avz8IY8I8CoCIMBjVryNt8+uoq77rt7hAvTzTiiRLwyoOmRvNPjDXLLXLWtw2J//BQ6s3K9JHq+5Vogr6IU0bFDLKHVf4nWgR0tuJsJzXcFGcjHVLve0G2qH8VyjRo4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JpaDLYMqrfWvLj6+7vN6iEUeqpi5SVy1ohybV29ukYU=;
 b=ha7VTLXhnNp2bH9EP/rki1cka2n60E8Je53Om0vgDbok9X+5CdL4HvdnjHfWDNAjhnMTkPZnKztKKBPR2AhTMLNFNvZB87OkAVGxtaPJMoIhKPlbpKx1ZHpEBkH9+HoVPXALfCf821AFEFh/GgLiHNPtlXtutWDl8XVS2Mu6ZhUbVSXGJs0UYSW6OqN/Z59gNM3m3wgu6h5lQrBEwNuax1mK494Y6suCM9HecX2JiKcPLYGblFHpzO1ph7KKVVuvlx2NKifB1Nn0qMpKdMAT0wseZ3tCDPQMvuHpQ/5VaCWd3+JCOIsEhq9/rVDTfu97fwk3ASpIqCJDmFYjQVN4bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JpaDLYMqrfWvLj6+7vN6iEUeqpi5SVy1ohybV29ukYU=;
 b=SgR8lsTaHp6SN0Q+s/J27E4R2TUCX7Nj1nVLiMVTlTrom2xWRcVE1JnHv9Y2VUhyDW5rj5ZRYqKJoKSW4pkb3iFXzOtD3+4odvvVxKeHxRmIuFBg+EW2xOoTHtJWymRYHnjZ0KC9GNtf4w2U1bk0+R4sgXkPO0XKxwl/jMagIZLfRbkv1QUGZ9RhdKFiAMeQXtSx5Em2pzAxyZ/qoUNChB7stNz3yKRswvEcQW+aAk6NfYe4WaGrJ+ggaYfzVD9RY2xnOmLk1Atef/W3x5lMZ/r0qQkqOyNMRRDgSFYOU2yIvCRxmLQKg7cJCti5s/N0qS8h4WEZZAzvNa8sWRPtWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV2P189MB2405.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:56 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:56 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 28/30] fontconfig: Drop revert-static-pkgconfig.patch
Date: Tue,  8 Dec 2026 12:25:58 +0100
Message-ID: <20261208112600.18869-29-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LN2PEPF000202C3.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5ae) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV2P189MB2405:EE_
X-MS-PublicTrafficType: Email
client-request-id: 23b29f48-9157-4df9-bc8d-8a6b40c2a08a
request-id: 38598c9d-28af-422a-8d64-08df551e2a55
X-MS-Office365-Filtering-Correlation-Id: 38598c9d-28af-422a-8d64-08df551e2a55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|18002099003|22082099003|12006099003|13003099007|10067099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: INYgf2GkOHELiOXnD2eBIwnz4IPkeU7WTgL4245Hy851hqj7bxyryQ5s8Go5+BuOcWbesvGjYSbBJF1Ab/pzYKV5o1I1ZNYzftSvh05xACDsUpsoVvElSxJQAA5PiAULBP0iMosFbGimQ0G2xDvDZAgrifcQmkH2kb5xOWZCKQQaCtB09sgAbhWWIUUE3Tj8ZPX1hgViOAyHEmRrdVQcfj2EdaKz7OIUctpZ4MAeyCgy6r7EAYHJeY7dIlXx7nRgG+1ClCqLSMmO5JPJO7YzGY7ht0Ig9pPwWIVlwtBQ0pOvbEgTmRERrg5wTRDIG8vYcFGP6mWhO6m20sP1I5DYRXLjPXpKixCk0I8j1s4zKF2eBmehxFcc9VnREucY1NPKay1+hiM4DnuEcbw7AXz3Yy5kOMP54qe/vUCC7BuWrSuzCND2MVnGARwk+yEZWf0uvvCQ4CzZWAs2rfEWObvLTb/P5apbEoVO//uATkKBc8ZxzhiRXUuRnk+hK33l0vLCnKJJ1NyvIv3WudCW7utb4QJfNc3o58qZ6P1LoW9LEyab1sSZReOSBQ9oct7b9KBdPWzXDCfJqAgVZyEq68zC/rHhffGYmlT37aBqtGAnAJY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(12006099003)(13003099007)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?e0UCHeE5NSxBTlgYvSyqnQp12IoOd8FD7a9ZnOM0kqs6uWRMLbX/S2Phw/Tr?=
 =?us-ascii?Q?/DWR1RyTw99bcEzGP31d1OYLGHwhCkpP3QPF/F4BOM6w7Iz1fMaQtjEVqXGF?=
 =?us-ascii?Q?zgpxnnS4oeVr0YPQkokdl5T8Oa6Lur64R08kGcnQhW1kzLkvy5ZAg0RgGYz6?=
 =?us-ascii?Q?wyf6apE92zewxnnZefSM7Z4Al7bAfxv73zyHBa3wh8NoAlFbW3vvK0IXaTE+?=
 =?us-ascii?Q?FN3NGfdazTLbReAVQnLaynVOA4edVscmXFp/GQdCLWbFZObT6dBuT036OgZi?=
 =?us-ascii?Q?8r/aqATXosKY44DB4DoYYJ4piV5ePlH7iLor+euzsxwgDmJbtQrU+A2FFoPT?=
 =?us-ascii?Q?xZmrVLT4yOIItVI+EIVs6xrMtfo9OOcPs0uxLkbG7XfgjDKniY5I1v2aRXye?=
 =?us-ascii?Q?86p5JrhA++N9xqHpOKuq4r2pJofmfKIZJYdCLhdLS9y6r9nWiwEf1s+v7Bsg?=
 =?us-ascii?Q?svP23xe1v6O8u/wuyZ730PwfXQuXG+nM398OhAKPCTEQJY5G7qQ0FKB0nfDe?=
 =?us-ascii?Q?uApBnKqcvgtb5G26IPdQ6DtfmBE8/JxznXrG/oJIT0+S/3LoE7t9kD2ugPUt?=
 =?us-ascii?Q?9Gib0qvg9ush3rEccBu2IR331lwnCmVOe6GTCJT6fTNUovU7XCTsZxezCogR?=
 =?us-ascii?Q?1FFPgKhIEZnt/VZQgDApeRaXtPX28kXppMqIX83DOSZt/41iF/HaKiUuJ9jU?=
 =?us-ascii?Q?lRxX6WxQjU6c41oegRnH+92+pJWi9H/fi54m2rd2plRd4zu9Cmgh5ZK8d+Vv?=
 =?us-ascii?Q?oN9Ajqt2qzoBDhn+SyTNjk9QiExDC70VI5A5qWCg+EDoQP5uPPgZhi8fkrMH?=
 =?us-ascii?Q?Bt6qdJLoi8wZl3PNr5Aa//11v1Lt/k8Y+4/YULhFU5VHs57e9u+woFP2hr6a?=
 =?us-ascii?Q?wAhTHZwXub8rv64KWA8dIj+ZxukJv55CA1t9RC1OsrRKuWlkma9eWF5fc65T?=
 =?us-ascii?Q?c7qCJYJ8L9uUnKHppSel0AARzSYkJl3hS+fGeR7Hzu8qb+MjGBExe9SnBvtG?=
 =?us-ascii?Q?SKSfQxinQZKvSbYAJW1ymRMC9uGB4pKFUfw9ZuI/GMOmKh32Aj1WpTnTubya?=
 =?us-ascii?Q?TTllcdZR3KZA2V8+GyY0sSGl0tBb3EVKvxu4oRLo9W7I9sZyvT6uhr6QJXF0?=
 =?us-ascii?Q?9du3DyRn64HsZ/unkELMYoY6BLNbE+j1dBJaocVTrobeOE5Xr4G17eMYIojD?=
 =?us-ascii?Q?oe3uVm7CnnLjL1JeepDjIgZkm8Tgr60SA7HimhKYA2Rm92Wi9pDz5Z0+HZx6?=
 =?us-ascii?Q?D+q8dJCj7APZHQgrAcjs6wNoYbdu9THQ22WRHsTRaCprl+yaFzHN5q4OkeMy?=
 =?us-ascii?Q?yGJgsBqj3ebgz0FpS2CDFzcYFvWT4TUZ0gN2YIQx9dHGBhVkyxGjJrXQqkch?=
 =?us-ascii?Q?ZWuqNAQbL5NCOxteFWfOOx7ff2SOV0zhnDLEHYWydtZsIEMrYWO2k5kqq7EX?=
 =?us-ascii?Q?dg7ndc8kpRuJPQZSx+CMXAqxFBIEB0gvkEluZvLHnwo/PcsAeV2/GLEJWwq2?=
 =?us-ascii?Q?meBMLwgQIYbxtBvMB0Rk3rIs22oULn/4NZnfm4Fx4e/DFtQoOTL3PSNkNF9q?=
 =?us-ascii?Q?ARTfVxr3bP0C7Fc0Cg+yjwogT/Rlc3pgtvUaeiuychLY3N1eV1/p7GgFAIga?=
 =?us-ascii?Q?VNIc7uU3aRvQyqG/W2cmmxuyDsPfzVIvOJ1enewGlrSLYh4vzlRKfKsEPkwT?=
 =?us-ascii?Q?Hpm+0i4di4YL5rCk9vBlnnX3xzi9Txsk9MgnjQn/BjRBzmHGir/5oOXgHv8j?=
 =?us-ascii?Q?hTo0U9wHCw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 38598c9d-28af-422a-8d64-08df551e2a55
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:56.0584
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P+BGhoq9sG4JNQj7+JBYC8I6yQDfhvCQqzy2moZKjbNL/q51/9rsPqRBdXDKIqIziq8E2+LBS9yfOK9KTXKmww5HCPe3XSt2/x8z/Mwoap4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2405
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:27:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252287
Content-Type: text/plain; charset="utf-8"

The patch only edits fontconfig.pc.in, used by the autotools build.
The meson-generated fontconfig.pc is already correct.

Tested: fontconfig.pc and installed files are identical.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../fontconfig/revert-static-pkgconfig.patch  | 28 -------------------
 .../fontconfig/fontconfig_2.18.4.bb           |  4 +--
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 meta/recipes-graphics/fontconfig/fontconfig/revert-stat=
ic-pkgconfig.patch

diff --git a/meta/recipes-graphics/fontconfig/fontconfig/revert-static-pkgc=
onfig.patch b/meta/recipes-graphics/fontconfig/fontconfig/revert-static-pkg=
config.patch
deleted file mode 100644
index 4769b68033d..00000000000
--- a/meta/recipes-graphics/fontconfig/fontconfig/revert-static-pkgconfig.p=
atch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 59bdbbf92ce68c4d6edd4e07375e7f4e03da7e13 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Thu, 23 Apr 2015 20:35:32 -0700
-Subject: [PATCH] fontconfig: Fix pkgconfig file generation to not have
-
-Revert part of http://cgit.freedesktop.org/fontconfig/commit/fontconfig.pc=
.in?id=3D338ffe6b886ad4ba86ff471cb59c4a5e5ffbe408
-We really dont do static linking so its not going to cause issues for us b=
ut as such this is harming us by adding absolute
-paths into -I options into fontconfig.pc which is them prepended with sysr=
oot when read back by cross pkg-config and
-we end up with -I <sysroot>/<sysroot>/usr/include/fontconfig in CFLAGS of =
clients which depend on it. one such example
-is matchbox-panel-2 and it was working fine with gcc < 5 because it tolera=
ted non-existing paths in -I flags but gcc-5
-gently refuses and rightly so.
-
-Upstream-Status: Inappropriate [OE-Specific]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- fontconfig.pc.in | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/fontconfig.pc.in b/fontconfig.pc.in
-index 61b35fb..5bc9bab 100644
---- a/fontconfig.pc.in
-+++ b/fontconfig.pc.in
-@@ -15,4 +15,4 @@ Requires: @PKGCONFIG_REQUIRES@
- Requires.private: @PKGCONFIG_REQUIRES_PRIVATELY@
- Libs: -L${libdir} -lfontconfig
- Libs.private: @ICONV_LIBS@ @PKG_EXPAT_LIBS@
--Cflags: -I${includedir} @ICONV_CFLAGS@ @PKG_EXPAT_CFLAGS@
-+Cflags: -I${includedir}
diff --git a/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb b/meta/r=
ecipes-graphics/fontconfig/fontconfig_2.18.4.bb
index 960edbecc81..df61a233f50 100644
--- a/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb
+++ b/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb
@@ -20,9 +20,7 @@ SECTION =3D "libs"
=20
 DEPENDS =3D "expat freetype zlib gperf-native util-linux"
=20
-SRC_URI =3D "https://gitlab.freedesktop.org/api/v4/projects/890/packages/g=
eneric/fontconfig/${PV}/fontconfig-${PV}.tar.xz \
-           file://revert-static-pkgconfig.patch \
-           "
+SRC_URI =3D "https://gitlab.freedesktop.org/api/v4/projects/890/packages/g=
eneric/fontconfig/${PV}/fontconfig-${PV}.tar.xz"
 SRC_URI[sha256sum] =3D "95013637eff5f81d4871dd16cd098c273264c16d0f9f0b27cc=
43b81b2794bee3"
=20
 UPSTREAM_CHECK_URI =3D "https://gitlab.freedesktop.org/fontconfig/fontconf=
ig/-/tags"
