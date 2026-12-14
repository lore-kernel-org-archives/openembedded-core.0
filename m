Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.25])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74252.1797252623972740119
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:24 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=OYJnOo5o;
 spf=pass (domain: est.tech, ip: 52.101.65.25, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LUAa16/pfzxv1gVAsDTgQqys2UszQ04d7JKn/rcpnnnIaqrE5fFizVdhG4AkEM7t5eICgMiqMspqhEWTiHDkK4wj3dXcCP+ozDX7nGJEbfZTrE/t4yaqqWF01rWIVGEs3egWZ8AFEu2GZrkIlfw1Q7MNAd3rALQyXYL7yU6jcfFL7KZ+m/24l/rxKuGb6KeKeUEbT8bd2PAnzhzbAo0vUA3vPdADoSNPjbt6FT17cSGJyrnVV49cPKmbCJcObL9l1RkIfF4CIctE8KS385MRmUPFdS4TCqI3y2UIRvntWwGoUqRlByNaOiPmEpk2Mf0ZXqMgGuQdQ+RR0UvV8TqC/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xbkJwu/f/fWuC+tX7PZrWbv2YjW+sgj6+xbcepidzP4=;
 b=PV5XD1o6EVE7hY0sxDf6cCpfJPqAD90cjC+tljdIZt3oAijdxskbFf+rBM38e1tsnv5ufTWk9ax7/7w/griCezQiRHvmFEvOpi3QELC4ct1wB65uFJrb7uGHOsk4zR0dwbLZWLIrKBRC/Van0PLpdv8OfpkKN88IAxPs5xRXvDidYE9K21YzQOHRWh3Ivx/BogAgCWIcmXbVR8/2iGm1bXGfcECQF4iS7NVDH5HgZdM41goL2qMBIi8SDjc+2USTJy43OAcDQMkPNvTekOU8fhywspCWF3xegSp3za0dWfRpnW3tBIHtbtnRJqtYhfxYStccxsThKPjbAeVZqU2vlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xbkJwu/f/fWuC+tX7PZrWbv2YjW+sgj6+xbcepidzP4=;
 b=OYJnOo5oxD/TUs/r2/xMyg+K+ZF+k/zFx0rsaQZ3PbtvkhqvtUEy7elAv7ZM+OaenJDYQuF/pSY/Eh/2N2VeN4+147t+rZKyPJbs2xkB43oW2PuYWuM5YuvgWupQNyrGTzKEp2FoXAoSCFoc1MY7O0SX85YlN6QGN6rwyMWmse+cPH2/toIA1Y0EhaoCCW+vGq9LwvcA3TYPplXf3/PvO/IjkEGHx8K1elSFUxVuTjMh8oIUU4iCc+OmusBq0GyvEGzpH4mjUfVFoliaepRkwPoKQOR9w7ZikXZHxecOC74k7jQPUvZH/lAAxC3NnayXlNPUo/rVj2q8ywU9VmKv8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV2P189MB2209.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:18 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:18 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 06/29] mtools: drop clang_UNUSED.patch
Date: Mon, 14 Dec 2026 13:48:56 +0100
Message-ID: <20261214124919.96271-7-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0050.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ac::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV2P189MB2209:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3d1ab67f-696e-4fe4-be38-c9fcff35bce6
request-id: 9be1bad5-ff55-4e58-5b7f-08df59e0b545
X-MS-Office365-Filtering-Correlation-Id: 9be1bad5-ff55-4e58-5b7f-08df59e0b545
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: lUA6/HI3HIcOkO7CNgTxhWhqIDrAkq/uvNvkbZjXbnmusiBF1nspJcg2tONs9oggjd2010SvtgbZg73kEfWdJ3w9vszZmt7sS8NZxKZgJoAxkM/xOGfpx/DYmR2d5r0PhnWNTfBWux5bwBB1UCEoTSkPC3+fFJZYiT0oqMHJiQw3doFCD6hZz9gZ4x+DHritwcdS2Zmw2a8DW+KuHM3kqio2DIbsrL9xt8P+bi7mOWOUR0RJy7mwqRP6PDhO38WgV/gnpR3tBBFrt3cEds1ce5D2oL2VjTydgMsQmei6GTrucbkJsxbYkDCa68f6pz0NV2gU0G3Pa+4uxcclr+mHIQNA3gxsDB01BcJEeqP1k5X3LZxJJGz2zIh7B8ZAEOU7Kr6+3BIpYJNhbkHaZcaZUOX3QOtUidt6QduIzX6bM+ht9rPlGZ+/s5hUbEs0sEXvgjmNu0RQmM8MojFOjUZZSmUuL4IgIJvd1H7LI+Z9My5tZ4cuTXwIBsMcULRFW7rQRkDJdKTzNxxmg7G2sdawXjWu914h1l/Yjv3hWoOwwVGKLUiUAlOe0ksCegSSOVXpA7/y5dj4x1+nbIYvu2f7vBCuWTrKmASbyYo9xrULqNeMaXRhpmm0+fbdyJjmvDuWOAISgevUu79DHuarwPpB9PSLiIAC8YGPaUnuqChnA7g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FL7l3a7gyTEEW2mqE+Ofu9iVqGJ9qPlWBNLyKDc8EchSstb9fOtQR2RFHZZy?=
 =?us-ascii?Q?uk5k7lQxR6lZvZEI4092eV8R6ddchvE4k1ZU22ohVRKHawO0ErF043RLXeUq?=
 =?us-ascii?Q?K2Vs1vKqQv3F1l8YClT6yrgB5P4oRW/OKi1SSh6kUgHhF7twIqZtBycymroU?=
 =?us-ascii?Q?kzAMq6TWEmN3twjBvYHX0SLvw5XReEHlrv9EvVDaXpsKMwIi1W9rzuGi/pF4?=
 =?us-ascii?Q?JicEhrNPj6qopGGCmGBs7CdIupcyY51u/rdRZYSjGesTMGgLZIdV3PmpUltz?=
 =?us-ascii?Q?FWCPVGEcWKVV2zlAgQmTisRuhJSLBwTSOQGyFALuvTnxjtXKJt/3gK4PMcwX?=
 =?us-ascii?Q?63rEjvSDt+ao/zF6ffoLp1OJAUHfNZEZJmBXJsExftXayAFpoccMPsB80b+8?=
 =?us-ascii?Q?XHHuh/asT7OTfftll5ywltqmm8J5jUNpiComzQ9YlWJDq2iK2bXGIf9FPOvN?=
 =?us-ascii?Q?TAn32FBehQfHiClFYUneIYpYimNWwnYUhtVjU02Js1q7R1DOH4HXx/e5P3qU?=
 =?us-ascii?Q?sCo0DWYMNcGpOWcbZ04+IIbHMjfgDCm5AZxpDc887flvLKUXwurEiwXQswT9?=
 =?us-ascii?Q?kOT8W7wUwletBxBy2+EYdiueqG/QDWb+3dg8tHWIa7Xoh4VLVCNrfyTdFx2I?=
 =?us-ascii?Q?mE8Wc9OLS/x8m+g35XjJjvCUXKyVbSKzSpdxacSm1xmfliz64GX7RiWMAV6A?=
 =?us-ascii?Q?YEHNZWSJ0KYJ45T6YPzuEuV03hXf+OPePI0Nk9NeKcQz28siQv/Ox9lhOOpP?=
 =?us-ascii?Q?4f4ebcFONZUyWKF7a6bwUMttyj6I7g65TspmlBkMFSjZWfn5awDJxZDo2K9Z?=
 =?us-ascii?Q?VvmdvEqVu3JYcSkHhGleszwnh4GUVla7cACiyafIoPyv0XdnwYQL2QS0SZNa?=
 =?us-ascii?Q?8KQ0aNnGccqQFkdgVGGXnwXmE0q3Q4McWTf6w/NXE/TeAayqSZIX+HlO664i?=
 =?us-ascii?Q?XKjfjwgYxzg6gj6QGCwfAbP6LKM0+n+XHc6MgKXrKVQPiVWYz3hLQ7+4NvE7?=
 =?us-ascii?Q?eozg1QC6YNxORw60JRSup9x+W0VwqtwSSSlosUoO9NL8KXQEkJWfcxLd1Mn8?=
 =?us-ascii?Q?ENmV2GEu9HPU5eOwucIV+aYxASQjSdAyzVoiG/cx+zDT/1VAJJTX7QpUqa9i?=
 =?us-ascii?Q?M+BD98ycppXgkm8rJXiTVS7/pvi7MfP53biNZNnYN38i0g17Ue08tDYLTtIY?=
 =?us-ascii?Q?PYtdeqz0/x0uKLm3j7sH0XbqjPFEJZsXaGxdayOwbt1l33Mx0N8zjlZjiMvs?=
 =?us-ascii?Q?88tnr1NKJOaEbJC6F+UWc7WUO4JPqXfMzjMR+4E7Iuys9t4HRHSit9tHBr6S?=
 =?us-ascii?Q?CplYObnykk5jBr6RfMkZwJ/nL+TcRfIdJg+dGreuIvPu/uPFsk5+ve9+fJaB?=
 =?us-ascii?Q?KZpgrllCfj04TEx+ZQ5XwySaLe322ow5SZ/CrI+IKfUAZaocwXsOaalVITMD?=
 =?us-ascii?Q?IyydwRN5kfI4ybl+vFBQ2IN6nlsSnTxcPwsgCYyRe49qyeF+74DtEdIpO5Sr?=
 =?us-ascii?Q?KmOkhwsKwgzm0UTLPD8jmWFyTT3Pd+c2G/1TyV1t4xgs1n1/FfWNnKHo25et?=
 =?us-ascii?Q?JtcNvn+bzP3BfpZeUS+6BpqLIH67r9YmjEndbBSqFjdmpCR+B+JstctfEFGr?=
 =?us-ascii?Q?ll0DwpQ8PRE43itjcrOCgMk1PjNHtNkMYU0TiPfnu6/tU4kziOAE+JWtzUV2?=
 =?us-ascii?Q?72/1YLDqqioF4FZUncWbuvWafWnMsG36DyBApH0vTDlrzfcoMO2fOGfA26ug?=
 =?us-ascii?Q?zjnvmia9Kw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9be1bad5-ff55-4e58-5b7f-08df59e0b545
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:36.0306
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DI8g3kO+DAStC4d7kwVGGs6jAVei6Ucxa+I+6T2LDPxtuS+gD3kgXx6C0lnYiRuQAikGOECprJBQLLnVVTxk85HDwYkaI0CFIkSGbxAn+pI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2209
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252771
Content-Type: text/plain; charset="utf-8"

UNUSED() macro which patch disables for clang is no longer used;
mtools uses UNUSEDP.

Unpatched 4.0.50 builds with clang without warnings

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../mtools/mtools/clang_UNUSED.patch          | 24 -------------------
 meta/recipes-devtools/mtools/mtools_4.0.50.bb |  1 -
 2 files changed, 25 deletions(-)
 delete mode 100644 meta/recipes-devtools/mtools/mtools/clang_UNUSED.patch

diff --git a/meta/recipes-devtools/mtools/mtools/clang_UNUSED.patch b/meta/=
recipes-devtools/mtools/mtools/clang_UNUSED.patch
deleted file mode 100644
index 3b975d5c40a..00000000000
--- a/meta/recipes-devtools/mtools/mtools/clang_UNUSED.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 1e420800695fce8af0f2c93d3485646d0f50e93a Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Wed, 19 Sep 2018 11:55:41 -0700
-Subject: [PATCH] Undefine UNUSED macros with clang
-
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- sysincludes.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/sysincludes.h b/sysincludes.h
-index 272b316..49ee5ae 100644
---- a/sysincludes.h
-+++ b/sysincludes.h
-@@ -98,7 +98,7 @@ ac_cv_func_setpgrp_void=3Dyes ../mtools/configure --buil=
d=3Di386-linux-gnu --host=3Di3
- #if defined __GNUC__ && defined __STDC__
- /* gcc -traditional doesn't have PACKED, UNUSED and NORETURN */
- # define PACKED __attribute__ ((packed))
--# if __GNUC__ =3D=3D 2 && __GNUC_MINOR__ > 6 || __GNUC__ >=3D 3
-+# if (__GNUC__ =3D=3D 2 && __GNUC_MINOR__ > 6 || __GNUC__ >=3D 3) && !def=
ined(__clang__)
- /* gcc 2.6.3 doesn't have "unused" */		/* mool */
- #  define UNUSED(x) x __attribute__ ((unused));x
- #  define UNUSEDP __attribute__ ((unused))
diff --git a/meta/recipes-devtools/mtools/mtools_4.0.50.bb b/meta/recipes-d=
evtools/mtools/mtools_4.0.50.bb
index 0e3b754f1d2..8e322a06080 100644
--- a/meta/recipes-devtools/mtools/mtools_4.0.50.bb
+++ b/meta/recipes-devtools/mtools/mtools_4.0.50.bb
@@ -28,7 +28,6 @@ SRC_URI[sha256sum] =3D "f3a58e6cfc2634b03c240442548e3b001=
03692357afc28e1e7104744dd
=20
 SRC_URI =3D "${GNU_MIRROR}/mtools/mtools-${PV}.tar.bz2 \
            file://mtools-makeinfo.patch \
-           file://clang_UNUSED.patch \
            "
=20
 SRC_URI:append:class-native =3D " file://disable-hardcoded-configs.patch"
