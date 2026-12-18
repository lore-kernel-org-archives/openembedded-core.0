Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6022.1797579077403311686
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 23:31:17 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=fBr2/Z9A;
 spf=pass (domain: est.tech, ip: 52.101.70.56, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mgQfk7aznszn1+V6K935co2nxeaJS/IOUlLO8OCvp7nZPLLzQf6Oe+x/nH8NU7MLNAaukcCO7MCrSOVg5M9rg48i4RypGE4tKKFSov2NKvJ4zNGweZWYngMz0i0P6C6Qmoe2MgmDBTTs+cFK5P4rzBDaZ5NH7Ay2GLHyJgxpTvWvAj4SHS9SFdr+QB/0jzfKr3hKKZkQy7UQLUtLfYt7uED57MPr77rVv3UqlJUOmWwiJamzLXj2LvRRmCi7fTYpyu5n98CufpgEnbvxZ4UPhNBqGIzSpLjwfEUsFGP/dlYQipA7PBlBg82qF8/0oNhug/8rOITxvFM2lBq2XAlDAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uWyelDqvjqn3jBrIfzQrtVbf+43PEqORP1qd9pXaCm0=;
 b=kc8Qv3amA5Lt7KZZ45OsLA5TkkHMvgsLaACDsRsUyu9AWcGpJu/JDpZbjo9ItHiSvMcamwOKlcWQcFBpC8FUxi3+AT9HA6NohmvUDX5jiYyVVS4JbR/gdOphBfNiVX5HN/WXOINwKBawQCf1LKfhXh8T6E4KAfOBoaUUZR7wGvnvgdNCsZ2oMWb1QatwyXrENH1T7DwRRKkyF98vQvQSDSJcMIlhKIbk1CW30wzyirhQoG7wQvgZYcPYuIH/GdzmFr1Dvn5dhOtzVt+8f0Z8qYrLaqdQHBlSsxkdIKoRi4odmyfVVnivVR8FniXZktGfp42bPPFXGGSg4afRFumgww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uWyelDqvjqn3jBrIfzQrtVbf+43PEqORP1qd9pXaCm0=;
 b=fBr2/Z9AZgQIgS2jIHTSP7IElW6JUpidZovONi6WWT4swhRVsDVfKLL0vHONsiN3Mktrj3X+rW02vOp0Wnh4LOalZRPQaLh9ttYiNtacPYwoZDRWrdiKbXWqFS2aSHjojxXIKVG7rDA9AzcWEk7TR6q4WWXtH8wdSXyIit7nDiZ+ntvwrSwSD4BbjF65iTXc1a9B0jUivXqMYCqJsp6gYUa5gh48bg/q3/V8wp2Sss5aFNuANAVaiWCnD4anCg4Jb9ZF3Kgxz3EWKueRtcqBdDZ/HthRfc0EUFsCP6ru125z1nrDh5YD67fdV+fe9Hwd4jwWYTWQ8jPs/qyy9XVbZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by MMZP189MB381878.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 07:31:10 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 07:31:10 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] libgcrypt: drop -lpthread test patches
Date: Fri, 18 Dec 2026 08:31:05 +0100
Message-ID: <20261218073105.50167-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218073105.50167-1-jaipaul.cheernam@est.tech>
References: <20261218073105.50167-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0632.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:294::22) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|MMZP189MB381878:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7bbc7e11-5e39-45f4-b488-dba552296df4
request-id: 17acf92b-3ec3-446b-a282-08df5cd8e33d
X-MS-Office365-Filtering-Correlation-Id: 17acf92b-3ec3-446b-a282-08df5cd8e33d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261026121527099003|261022115727099003|261022075727099003|261021123027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: IfMMXLnwp00jNIEBwnsC04fakviiBSQeO4sFRBxcTkQSAccDxhCyagO7Mm56sXo/aotGDw0A6hPlDQTc9CNSRzCp6mYQeiFeT51Zpazpcf/dq/v6K6A/csFBkP4GkorZb75D4RiyvePavhnNGQ6aEF9ICHi6PFrQoE8xgAAQr1xPUnjKVHowojgfHESK0tVFhuvsznp6w+gxuhNAvI29slRm5AQlv3KpCv2UxFwcXIFsxBWsVbBzCBKX0gfK2Xi3kUwQDvoZCI7Va4sb5pwP33nJK+jVMz7ZY42R2XNpe3jdhBR5LcWGpSvveK/Pb1wBWyxMzuXWMTYU60pS2D56gxXWgRsWz8cGWINFbWCuRDuvrLvfu2t+dQ80fLmIG6XD4WbIIFH2Zp0ziDvg1i/tksqIPszNhG4RPELThRuJF8vZ3ZfgywSColCJYZL00CppY/U3+bVc4N2nG3qWmhZtbYH47RdBFhuspOwAgNhbxM6JmS2B7dnhJ9sMLI1bbnWX/f+TUZIVwfARmiZpF3aq82pt1KwjkxebUH1ougFH79WiEvyHpcTtIoxozPlDskj174uXY8OJ+iNgRUiu4rTot0xCGkKhfs/u8dCxEHpSdZqeSXcavUXglLvHYmNTtbXo
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021123027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+D5rCPEFjN2qnYbHU90O4xYo/ZUVLJafvvnA3aJeoYF2sJrDZZp4UnydPJJL?=
 =?us-ascii?Q?A0FxQ3eNx5Sa7DtgeG676UPSDlNh+YrWnRxMUjqqxaP7VflXbEooeRjvQmNM?=
 =?us-ascii?Q?A5SPuDxT54ikhyASYlwm8WWd2MrGgO2JdYYGCt7Nups/3LeLdoMYP9iq9wVP?=
 =?us-ascii?Q?qbADNjifj0+g02BnOn2RnwTX3f2rYvM9nX3BRtBAGt/SsIJlSE/2ee1eEts3?=
 =?us-ascii?Q?j7UIOSnRa+Aa9PnpgSxsr/ZSW3A+T04ttxVu+obW/Dn9B03Sez4+bEX7mFca?=
 =?us-ascii?Q?vGSpwmk/BHGrlSxDXblocMIb2kZGkUTgC2lHLRulTlz3ZuqZXQWBP3yr3P/v?=
 =?us-ascii?Q?CXz2/rsAFqK3WnxqJjkSUaFyVhV8K3EVCGIvvv1LS3d3e/4/IR2wbOXLFMeU?=
 =?us-ascii?Q?8TFu2JvtFt1GHxIHE7m5bSx5HiZq46d2QWmvvRksVS3q/pfTg17DB4CGR31u?=
 =?us-ascii?Q?Jjkte4bMvb2bWOfpzapCNpv+aXa7bgAF84ZYDn25XhCx8kNCttlaWlxX+nXO?=
 =?us-ascii?Q?hEQpz/m2bGTeNvVFgdGrcPYg9u8x5L0aU1iPOIi5MZZ4Y+OKLiScgQPfRfPt?=
 =?us-ascii?Q?V3YmU8A4QH88QJfLwXb1hRxoh5bV7JnjYtCDGbOpTGd2T373rRsiQJEx0kjA?=
 =?us-ascii?Q?vmauuhctUuVEvLlcp5lwPCJ06lv/1IDYGQnnT/QvL+mii1Mvi78Hyyqkn4N+?=
 =?us-ascii?Q?OXgIspbEUUOXD03THnq5G8ti8nhtL/3oZJT0wGR0PqrninKTHWypFnCfbZX1?=
 =?us-ascii?Q?dkI9bxBbA5Aa0j38fNQR5cF2o+J1/iWEShvRR5PTtvCk8YlV7EfGk5j1mfzV?=
 =?us-ascii?Q?89rQoR0PtdWvZmvSEZG4fjfhkQmx7XMAbHjs9ZhejTBNP6K4OdOUIvwAa0hL?=
 =?us-ascii?Q?XYaPEyu/dp29qmIFZQ0fmpGRG5UYIGl1/DXYlt5SfJjpqk43mUjY8rj3qhUy?=
 =?us-ascii?Q?1VHpR3A9k3VwVeWmdzr3K6PAu9IIzSSjCGFZ/Jn1olNJ2FHTH/fIDAAU9tj8?=
 =?us-ascii?Q?ZdvBt9Z/2octE0Xbh9N6LUNRfDxJdg+/Oezybec1oVkgAxnFzRMJxQT5qV57?=
 =?us-ascii?Q?a4zxRfEcEmtNAlZFEBqd9eoxWigxm3wcvSXQRuxAxwdEQDHwG8RKErg8rQ/P?=
 =?us-ascii?Q?/1LRd6LQkR3Lf4/+ZbqqrS/vnMdtx005ohvRV0CfzSQmFo3UcBnvQN5+fFcw?=
 =?us-ascii?Q?lKcjGA5O3zT8w+5N3CS2QOx2ay8P3YmLkEVuEcfagwl141wbm342uIwiHZQo?=
 =?us-ascii?Q?ODPsrebeutY58FS/08M+gRc4yKHPv6Dp9p+A6Jpmc/TBSNe0ucF4VTL63BtP?=
 =?us-ascii?Q?k0EIzaMbAmsEEgwFyY+7dirj3UxDudnPEQZEk8/9pEdiMalpFG6i4cc2vhVZ?=
 =?us-ascii?Q?3bCv69AZwPiCRpJ15wDaNfi0Yz82v59hpsdYOu4NR9b3KtJKr3OvHLlvQfJZ?=
 =?us-ascii?Q?VzG/LrzXj6vf6wZEON5kCdJEymUpTyeAqUQnrfzbL/0rQbqiH3jEo0yXzQsM?=
 =?us-ascii?Q?jhbEw4ZR08T4wP0paJ4ORjmu8Z62omXqhRd/JACVwfEmuzXy3sreNp2C75e3?=
 =?us-ascii?Q?AIBdKbVBFY/TYBMAUatM3QLYf8x0Afuu8zdtuQYmw+L2GBBmrJEvbiib44o7?=
 =?us-ascii?Q?5YS6b9CpfqyqkXhfeu4zdg3lsEBqcJIzYoAABNgs1lztyS1o2LgubL/wxgwN?=
 =?us-ascii?Q?/pLge8ZM4V07N1FsdGIArKm9UEeTHXVD8UeAcl/Ncz36ogcAl32Hgu5brSRE?=
 =?us-ascii?Q?zRwR6/HBtQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 17acf92b-3ec3-446b-a282-08df5cd8e33d
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:31:10.6876
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gRu6C+FX1ZYHbsVW3uugWW9KVI7Lz8azqDJGGMlI5sVCEFvr7GHgXFfSNW21nAeuIku70DOE5sGCJgRpQwiUMVN8vYCNim6bT29iBRGoZ/U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZP189MB381878
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:31:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253265
Content-Type: text/plain; charset="utf-8"

Drop:
- 0004-tests-Makefile.am-fix-undefined-reference-to-pthread.patch
- 0001-tests-Fix-link-errors-for-t-thread-local.patch

Both add -lpthread to the threaded tests, which is only needed when
pthread is not part of libc. It is part of libc since glibc 2.34, and
always on musl.

Built for glibc, musl, native and nativesdk.
core-image-ptest-libgcrypt: 34 passed, 3 skipped, 0 failed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...s-Fix-link-errors-for-t-thread-local.patch | 35 ------------------
 ...m-fix-undefined-reference-to-pthread.patch | 37 -------------------
 .../libgcrypt/libgcrypt_1.12.5.bb             |  2 -
 3 files changed, 74 deletions(-)
 delete mode 100644 meta/recipes-support/libgcrypt/files/0001-tests-Fix-lin=
k-errors-for-t-thread-local.patch
 delete mode 100644 meta/recipes-support/libgcrypt/files/0004-tests-Makefil=
e.am-fix-undefined-reference-to-pthread.patch

diff --git a/meta/recipes-support/libgcrypt/files/0001-tests-Fix-link-error=
s-for-t-thread-local.patch b/meta/recipes-support/libgcrypt/files/0001-test=
s-Fix-link-errors-for-t-thread-local.patch
deleted file mode 100644
index 51d310317ae..00000000000
--- a/meta/recipes-support/libgcrypt/files/0001-tests-Fix-link-errors-for-t=
-thread-local.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 322faef0418e345d012b9fd6d0bc2b2e3655621a Mon Sep 17 00:00:00 2001
-From: Collin Funk <collin.funk1@gmail.com>
-Date: Wed, 27 Aug 2025 11:49:06 +0800
-Subject: [PATCH] tests: Fix link errors for t-thread-local.
-
-On platforms where pthread_create is not in libc t-thread-local fails to
-link.  Issue found on NetBSD 10.0.
-* tests/Makefile.am (t_thread_local_LDADD): Add $(standard_ldadd),
-$(GPG_ERROR_MT_LIBS), and @LDADD_FOR_TESTS_KLUDGE@.
-(t_thread_local_CFLAGS): Add $(GPG_ERROR_MT_CFLAGS).
-
---
-
-Upstream-Status: Backport [793eda7b258a562757b51c96044b103b638f1a63]
-GnuPG-bug-id: 7634
-Signed-off-by: Collin Funk <collin.funk1@gmail.com>
-Signed-off-by: Hiago De Franco <hiago.franco@toradex.com>
-Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
----
- tests/Makefile.am | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 3baaf48..cc2fd6b 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -103,7 +103,7 @@ testapi_LDADD =3D $(standard_ldadd) @LDADD_FOR_TESTS_K=
LUDGE@
- t_lock_LDADD =3D $(standard_ldadd) $(GPG_ERROR_MT_LIBS) @LDADD_FOR_TESTS_=
KLUDGE@
- t_lock_CFLAGS =3D $(GPG_ERROR_MT_CFLAGS) -lpthread
- t_thread_local_LDADD =3D $(standard_ldadd) $(GPG_ERROR_MT_LIBS) @LDADD_FO=
R_TESTS_KLUDGE@
--t_thread_local_CFLAGS =3D $(GPG_ERROR_MT_CFLAGS)
-+t_thread_local_CFLAGS =3D $(GPG_ERROR_MT_CFLAGS) -lpthread
- testdrv_LDADD =3D $(LDADD_FOR_TESTS_KLUDGE)
- t_cipher_internal_CPPFLAGS =3D $(AM_CPPFLAGS) -I$(top_srcdir)/cipher
- t_sntrup761_CPPFLAGS =3D $(AM_CPPFLAGS) -I$(top_srcdir)/cipher
diff --git a/meta/recipes-support/libgcrypt/files/0004-tests-Makefile.am-fi=
x-undefined-reference-to-pthread.patch b/meta/recipes-support/libgcrypt/fil=
es/0004-tests-Makefile.am-fix-undefined-reference-to-pthread.patch
deleted file mode 100644
index cd63c5486ec..00000000000
--- a/meta/recipes-support/libgcrypt/files/0004-tests-Makefile.am-fix-undef=
ined-reference-to-pthread.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 7394a5bf89760822515ea5b153c83f6d90ef95ab Mon Sep 17 00:00:00 2001
-From: Hongxu Jia <hongxu.jia@windriver.com>
-Date: Wed, 27 Aug 2025 11:46:17 +0800
-Subject: [PATCH] tests/Makefile.am: fix undefined reference to
- `pthread_create'
-
-Add missing '-lpthread' to CFLAGS
-
-Upstream-Status: Pending
-
-Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
----
- tests/Makefile.am | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 8c468b4..3baaf48 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -101,7 +101,7 @@ t_mpi_bit_LDADD =3D $(standard_ldadd) @LDADD_FOR_TESTS=
_KLUDGE@
- t_secmem_LDADD =3D $(standard_ldadd) @LDADD_FOR_TESTS_KLUDGE@
- testapi_LDADD =3D $(standard_ldadd) @LDADD_FOR_TESTS_KLUDGE@
- t_lock_LDADD =3D $(standard_ldadd) $(GPG_ERROR_MT_LIBS) @LDADD_FOR_TESTS_=
KLUDGE@
--t_lock_CFLAGS =3D $(GPG_ERROR_MT_CFLAGS)
-+t_lock_CFLAGS =3D $(GPG_ERROR_MT_CFLAGS) -lpthread
- t_thread_local_LDADD =3D $(standard_ldadd) $(GPG_ERROR_MT_LIBS) @LDADD_FO=
R_TESTS_KLUDGE@
- t_thread_local_CFLAGS =3D $(GPG_ERROR_MT_CFLAGS)
- testdrv_LDADD =3D $(LDADD_FOR_TESTS_KLUDGE)
-@@ -125,7 +125,7 @@ else
- xtestsuite_libs =3D ../src/.libs/libgcrypt.so*
- xtestsuite_driver =3D testdrv
- t_kdf_LDADD =3D $(standard_ldadd) $(GPG_ERROR_MT_LIBS) @LDADD_FOR_TESTS_K=
LUDGE@
--t_kdf_CFLAGS =3D $(GPG_ERROR_MT_CFLAGS)
-+t_kdf_CFLAGS =3D $(GPG_ERROR_MT_CFLAGS) -lpthread
- endif
-=20
- # xcheck uses our new testdrv instead of the automake test runner.
diff --git a/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb b/meta/reci=
pes-support/libgcrypt/libgcrypt_1.12.5.bb
index 632f706a25b..7cc462e7972 100644
--- a/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
+++ b/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
@@ -20,8 +20,6 @@ DEPENDS =3D "libgpg-error"
 UPSTREAM_CHECK_URI =3D "https://gnupg.org/download/index.html"
 SRC_URI =3D "${GNUPG_MIRROR}/libgcrypt/libgcrypt-${PV}.tar.bz2 \
            file://0001-libgcrypt-fix-m4-file-for-oe-core.patch \
-           file://0004-tests-Makefile.am-fix-undefined-reference-to-pthrea=
d.patch \
-           file://0001-tests-Fix-link-errors-for-t-thread-local.patch \
            file://no-native-gpg-error.patch \
            file://run-ptest \
            "
