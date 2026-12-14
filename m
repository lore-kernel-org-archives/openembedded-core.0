Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.7])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74317.1797252652089366492
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=GkBT+kl8;
 spf=pass (domain: est.tech, ip: 52.101.84.7, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HIZXATddeXVeiDZOApKGWRRb9ewukvpkgeSq6YfCXhKucJ9AJ4Bh3nCL0s98LwRGkvwYI8gMkAIbh94wemn6QYUf0SHMHrDkQmIiD4JEf9zcRI5uSyxdPj9UFiL/+AWdpIXTfxvs5250EQ1OryUGZhq9GmRwWlAlpAXnCW69pbKnJq3sMzvqwGUxNJic7DYl0o0OlcdN+a6OTeiyfJOVYX+rllQkNw20DSadgrxrVpIZW0g0bMTzs4xw0C1PbbsibcjYTym2UeWRaihAJ9dcTeqB3gesKtzBSrFnDB+m2q0o/xbHmIYDXabH1qrPiUbnrZsKgEISrC6VsxLegXwztQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+irlCWTNVpOBUpOsXjsjHMgm7HPmi7n0sPVZ8n45sjk=;
 b=DXUpsYhRglDg4ZF2G5E+UgI5EkBFP53V8CBp74/i4RKPWDxY0JcBxxfu7NNbATScryBu/sqpzDsEXl8UsduW16yELd1oRE+ygmWE3Wga1cDz5wlQYleExVoLohGOGTqLi+9d22rLwziuBROXkVL7AjK8UU0+0NOsT497yHx4ReKjncgZoJ8QSFv1AXBMzc0hEJYCi5G6rs2URZZKNtsjEY5hOMQM80KqFwsmhDLZS/8ukgE5QDKNHlnCajWmfzfoOhY3FO6a05YgS79MgI5xoW1P6chFPXIukdikUugd0Fazg1DoomCDzR00/aBy/0Tf9OSSwI3jJvDKDyyKRvFlAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+irlCWTNVpOBUpOsXjsjHMgm7HPmi7n0sPVZ8n45sjk=;
 b=GkBT+kl8GGANx+7sL6l/+OvlscFYeeetpQxVY6KkZBWIHuy0vzYbJDn0q3d7HmtzjarLMfceJIgqW1PnbDaIwQOIUvEiTunNZp3FRFKK5kkBTsANkhptKnOpBV2BKFQDifjPbnHFx25Vb6QqfSXjxmuA8JcDVdSYtDyoynHtmHkjGQkrv0K8urU9G+yn9X4L5CZRx3d13TL89pKWo9vHQqjaiNSoAzwyZPBnLJHBY1Izx5cYh+Nand6BSTLWU/f7D7fe9SwOXYswSqyB40TvX4ByrT8d64DNz48suNVY2qZWe1HuKBcXXFY3u6aaRX4Db0HAF9x95ttCGJLPCQDvWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV4P189MB3631.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:47 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:46 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>,
	Khem Raj <raj.khem@gmail.com>
Subject: [PATCH 14/29] clang: drop compiler-rt Simplify-cross-compilation patch
Date: Mon, 14 Dec 2026 13:49:04 +0100
Message-ID: <20261214124919.96271-15-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0245.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV4P189MB3631:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1997e946-db3e-4501-93f5-164006904aac
request-id: ee13ab5e-000e-43ed-29df-08df59e0c145
X-MS-Office365-Filtering-Correlation-Id: ee13ab5e-000e-43ed-29df-08df59e0c145
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261022113327099003|22082099003|18002099003|3023799007|56012099006|261009223027099003|261028144727099003|261102124527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7cReo8Y19W+0VBR83fcKnK2woExzp9Smv0K9Xet6PLVGz7+8LRIxGqCi62hYndiLVRmcSZID8pk6//2GB3z/aCR9TxLvBrG11d2v6FfwKl/gMDfwPr/0bgJNL8vs7OeR2xSLVcDzO5Br57nJwQf21fLm7EwSXeo9RW+2QuLXGOE1HTjXU60ZEHeyOZ3lpYnbRdNcXNYl7TftxFFdW0HCsAW/4WenY2k+CdEwneEzqY0m667FwUDshHIQLGpPpEHU/nFSPZg0aFWWp4EPjLiPrSpbKJo4Hip4Zpug13E+OqMe9cp7+FR8ZrUcwGeI7/64RRXI/yX1zdjiGFfMcMof5/0YJgZMolrQrDbghMHI/yQfP3If/AUlnvp+7zcBlJd5UmM9eh6Misxm7HhsAcTiaPAQeKk+VRkTetyBIZVxbowOilH0jxste6zqprm3xsofrKRngv2qhVPrEoZyNSKiVymP6V899C2m9xDriwDRRU1+nVTeT0Flq1jt3uFBJd517wprPpTpR9jBhCUYFCxWBi+eKs+9eD+qK0gIKipH2MnW+ce6zOXfcOcM0ivid1nRh8FZk7m+1FSoYtODCEBTpy0K15iewHwYxYNwvwlWKEDAfpInSwb8judWp6xCWEP/
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022113327099003)(22082099003)(18002099003)(3023799007)(56012099006)(261009223027099003)(261028144727099003)(261102124527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0lkjenYGW0VfVuIh1qObiX9Xm9vtTantjSxyksFide318k37o2f4m25b9WJ7?=
 =?us-ascii?Q?t5BcDy89mVmf3vP/UPPCTLJ2Yo4J6MCRlTfbeIvXupmfIVILuokAYLnJOFFx?=
 =?us-ascii?Q?+pKEeQGPUbdOVhtp1vPPGVN1UJvph+1GJPsLJr/9WOIE7MTIg6YF9qRvUz6u?=
 =?us-ascii?Q?ggVJgm1Yf8Jpm4mV5QdhOlP/u+DRJEBhH4dOt2SGt8Bn1f0fPcskCbakxcCt?=
 =?us-ascii?Q?sv4yUyb22LjVmhs6dy+3SVQ8fNfUGQVsWm9eqYm+nKj615qpmadMPBOar9yM?=
 =?us-ascii?Q?teHdDHIhQXBZrWHryd5ge6g1hCNkjNGR6gaUnassxAQq0Wn9R+un5WWIy6wE?=
 =?us-ascii?Q?o8ej2NxqqSgoTU/ZnHiLji1t8CrZV44njBfweROA/zirsR9lRtWFg+T/4uhn?=
 =?us-ascii?Q?neLUniYwLfGLBRcOGhKl+lHQlH3b6kfZGfLaDYmAHvozz7j/9CwvZLpwDhvV?=
 =?us-ascii?Q?S655bbi1vNwMvVsvVqxctiFy1iBaYuM8OaXDYRomfcCf+yA7QPWiTR7658/n?=
 =?us-ascii?Q?m28L+noggOBvHBYj4R3C9hIu7VwJTmyEvqhDmdSIu5fgcvhtVnEWd4B5aZ66?=
 =?us-ascii?Q?vlaayUsoKj8wuGopx8nq+wbZTTyAa/EmeHFGbZtNoc0YMC1rLO2Af95ppWDU?=
 =?us-ascii?Q?wCqZXsNqtdG8H1gYeH2zoXDrZcvzXIa37KpeVbkiAllfOakq8qaRsT1t1XuS?=
 =?us-ascii?Q?S7vNl6qZGHHpEL28yzW/HnclIy4gOt/1oJ8JX3L4O7SZNK9V3Ed/85+R8aqg?=
 =?us-ascii?Q?Z2JS/vlB6lzbMF+IIs1e596R0zl7/QLnsKRVpw+lOTsH68H/g6rig9iXJFh1?=
 =?us-ascii?Q?37VEJxzLcH+NVc/3g8K2AzJQbSHof3JtLm+uEIs2RhkPOvZxusAcSuzuD3+J?=
 =?us-ascii?Q?3PeBJNgBxbhM85EcniBRVrKFSHSHsa8ummy3VpHpGZh+UEa3u4BMeEUv6nZt?=
 =?us-ascii?Q?GAq3cnjTlQ3sUxFQuRH+SoC+Efu0Ew9Tq/N/yecBYyiweytJcgJLUEOArarz?=
 =?us-ascii?Q?0GFMHO/cHziFcszN77f6DMWBHSFdbZAqtW2Sab0OjG0BMhQ6VODToylsBq5a?=
 =?us-ascii?Q?48bvKoZEVwOYoprHVWPy8ZOetfzLX/GaZGLaPymi+unNMPckqNJOros6XDYs?=
 =?us-ascii?Q?QC8UoMeG5HVb/h6HfnAiIocK9Twn7db7UFj+4nZRICntzOMd+J/QYK/AMnWR?=
 =?us-ascii?Q?MIzFHC+QSJrx/98R0R+rUVIhMaCeR0j7jfPgt99ugWwDv+dAStqlEpUhk/I+?=
 =?us-ascii?Q?1zZy0X/91gm5cpr05ZN/WY3WoJ7QYAypNVFaWmIdE19Wh5aX3rmprrzk7yYA?=
 =?us-ascii?Q?CIJlZebzQwpRSvMPbgBYugMFlTIg/fcVv15hI6eHqXRw1U5d5HJD8h64enbc?=
 =?us-ascii?Q?rntmgF/4r5hsiKaF9ILFE/ryYuoCIG8DMqsZ3K3zy7TaIyVsROYvfDxJED+y?=
 =?us-ascii?Q?CYklv3TF8JXnnSXFYqlhihqc3riy3ocY4XqGHC8p0Rhpl4BOcui3RuRJorVK?=
 =?us-ascii?Q?iGTKJJHspCcp3chbwJxc1yET9DZ0snWezw8Oiy4FZb7RMfxbdmiCal2tzk4V?=
 =?us-ascii?Q?N/9MCW6jqaqEhqbJ3IgbgpoZQID/MbTEfU4igo6+1GlUm2VsxRzkCh02OmWT?=
 =?us-ascii?Q?ToEhJNzaTzfIEKDOw0Co8+ofzvV6QG3/oO9Cj2NCxrNNMhXeEAwi+RC58U0H?=
 =?us-ascii?Q?NnlUVzGbR4IOlSDqtkvAFaxx+bMmDWTAXopz/wKfZQxcHKhxgWOsBDlkJ0an?=
 =?us-ascii?Q?2Yq1mnpnLw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ee13ab5e-000e-43ed-29df-08df59e0c145
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:56.1321
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CUTciS8h6guHJSCujh7X2kPyOJpPsxCFOR7WdQwNBvGDW8So4c7GJLCp47lPS+Terx3woqREO0pBOIONfdQjAJ17PwE11TxG94nQVfy8rtg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4P189MB3631
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252779
Content-Type: text/plain; charset="utf-8"

The patch only changes code used when compiler-rt is built on its
own. compiler-rt [1] and compiler-rt-sanitizers [2] are now built from
runtimes, so that code is never used.

Verified builds on target, native and nativesdk builds.
compiler-rt-sanitizers-native was not checked, as the test host lacks
32-bit kernel headers.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3Ded02230e3bb=
a030b227e3af0c5438d00800d3457
[2] https://git.openembedded.org/openembedded-core/commit/?id=3D5be09b4e9d3=
0b165325ed6e7432c5ec914a4408b

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...lify-cross-compilation.-Don-t-use-na.patch | 44 -------------------
 meta/recipes-devtools/clang/common.inc        |  1 -
 2 files changed, 45 deletions(-)
 delete mode 100644 meta/recipes-devtools/clang/clang/0001-compiler-rt-Simp=
lify-cross-compilation.-Don-t-use-na.patch

diff --git a/meta/recipes-devtools/clang/clang/0001-compiler-rt-Simplify-cr=
oss-compilation.-Don-t-use-na.patch b/meta/recipes-devtools/clang/clang/000=
1-compiler-rt-Simplify-cross-compilation.-Don-t-use-na.patch
deleted file mode 100644
index 4684fff493e..00000000000
--- a/meta/recipes-devtools/clang/clang/0001-compiler-rt-Simplify-cross-com=
pilation.-Don-t-use-na.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 09798ecb4d4c7f1372e7538666bf9c5199f7ab04 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Thu, 19 May 2016 23:11:45 -0700
-Subject: [PATCH] compiler-rt: Simplify cross-compilation. Don't use
- native-compiled llvm-config.
-
-    Note: AddLLVM.cmake does not expose the LLVM source directory.
-    So if you want to run the test suite, you need to either:
-
-    1) set LLVM_MAIN_SRC_DIR explicitly (to find lit.py)
-    2) change AddLLVM.cmake to point to an installed 'lit'.
-    3) add_subdirectory(compiler-rt/test) from clang instead of compiler-r=
t.
-
-https://us.codeaurora.org/patches/quic/llvm/50683/compiler-rt-cross-compil=
ation.patch
-
-Upstream-Status: Pending
-Signed-off-by: Greg Fitzgerald <gregf@codeaurora.org>
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- compiler-rt/CMakeLists.txt | 11 ++++++++++-
- 1 file changed, 10 insertions(+), 1 deletion(-)
-
-diff --git a/compiler-rt/CMakeLists.txt b/compiler-rt/CMakeLists.txt
-index d720b86..60ac56f 100644
---- a/compiler-rt/CMakeLists.txt
-+++ b/compiler-rt/CMakeLists.txt
-@@ -125,7 +125,16 @@ if (COMPILER_RT_STANDALONE_BUILD)
-   set(CMAKE_CXX_EXTENSIONS NO)
-=20
-   if (NOT LLVM_RUNTIMES_BUILD)
--    load_llvm_config()
-+    find_package(LLVM REQUIRED)
-+    list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")
-+
-+    # Variables that AddLLVM.cmake depends on (included by AddCompilerRT)
-+    set(LLVM_TOOLS_BINARY_DIR "${LLVM_INSTALL_PREFIX}/bin")
-+    set(LLVM_LIBRARY_DIR "${LLVM_INSTALL_PREFIX}/lib")
-+
-+    set(LLVM_LIBRARY_OUTPUT_INTDIR
-+      ${CMAKE_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX})
-+
-   endif()
-   if (TARGET intrinsics_gen)
-     # Loading the llvm config causes this target to be imported so place =
it
diff --git a/meta/recipes-devtools/clang/common.inc b/meta/recipes-devtools=
/clang/common.inc
index 0b5bae2fcea..ed3236e170b 100644
--- a/meta/recipes-devtools/clang/common.inc
+++ b/meta/recipes-devtools/clang/common.inc
@@ -21,7 +21,6 @@ SRC_URI[sha256sum] =3D "dad1251bcc0b96000c6dc68097b571b7d=
e9794cb77c30c0adbd35d297d
=20
 SRC_URI =3D "\
     ${BASEURI} \
-    file://0001-compiler-rt-Simplify-cross-compilation.-Don-t-use-na.patch=
 \
     file://0002-llvm-allow-env-override-of-exe-and-libdir-path.patch \
     file://0003-clang-driver-Check-sysroot-for-ldso-path.patch \
     file://0005-clang-Prepend-trailing-to-sysroot.patch \
