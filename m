Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.57])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74328.1797252667044674413
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=wpcViOP6;
 spf=pass (domain: est.tech, ip: 52.101.83.57, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dEQ109wrR697FadUYZR832RPqNinUCirh3UAtI7uv9lTZV50kSTBcxigWOvHBGzs950HoKK6f1G6tOdYC65gfl+hqZbD4VJhG+8OPfXUzzHEKwKBschQSxZPf+MohfjOpiY2mNtmZihtnjzDN+H0vOrkRVoT4y0eldiOnd0VMSKn0RC0yCOeBXXuvh7BX6fGPKsb1h42dkBnWHI/TQDwx4+poZJeq+Fi55iAbf73uxSL+++tnIWhpjsG51EqgBZD/NEDYv0CWQDiTuzUlByvAZbynPKEIElQgjlFLGN/M0blv78sXsOKnSNygMWMipGhrK911Vdezj7dv/OWYQz+zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sXpS3rbpI8IrCZPJCwbTarvRkMIBihYLMzwBbod9A/s=;
 b=uLcs7GZlawiyFxbdb4hhI0a+4TPWDwdk7PvbH0Wnp3VZbZCeO2PlZ0KvlG2Bi1cBoeUzbhICDZl/DGe8bM/5zvwtTXWOGgwyqscJN4NVorCYz015G6ztYcOStGlGkQ6R4mMyoG168tFHVMffFTdTdZad7ijLjuyrwpVQlyvkEA9KKFJuT8bdxfH4SzbHwdNAxg+b+TATg4McAvRElC8uuFX4Xd7u27Dxqwm3ACZY5M2xkhuQ+agG9ql8GJ0e6OgURFHFteZeVYPAHR7TcaAq+dhkcX9mE53mZOa7DI9L0iR5KCKlm75p1v1oN+yf+YxcF8YkKO093aHWaKcDl4Taag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sXpS3rbpI8IrCZPJCwbTarvRkMIBihYLMzwBbod9A/s=;
 b=wpcViOP62lC/ZzZXtNVjRXF1LmvPIZIG1URr+n31AOnqSa+FhVKvV2tXBdxcLFKWhOetAdMR37siv0bVz9MxoNztYqUBcN8V0DBMQWHDxBBvr1u+6D7HLZ1RgbOsnyKg2s7V/743Zu2Vr4+xho59FoL+jSIeyClSdKdo4bCFSh/rJl+Bo7scBb/+Hor5sAwEV2ArbsLI6Q5mTQfLto0NnkLsU2SKWmxwrAprK5ejVZpFYknlPMyh97ppggClspMRfNUksTDjeishPo7ceNiAKelOPblQTVcmpG0LQF32r7yL1600iXI75FadGHUv/jZ74cZ3yXzt/FXVFgIM3h4oZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB3285.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:51:02 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:51:02 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 29/29] nettle: replace openssl header check patch with cache variables
Date: Mon, 14 Dec 2026 13:49:19 +0100
Message-ID: <20261214124919.96271-30-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0128.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:193::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB3285:EE_
X-MS-PublicTrafficType: Email
client-request-id: 14ccdd18-207d-4811-a6c2-695287010576
request-id: cfb66e38-0eff-4c97-e1c4-08df59e0d493
X-MS-Office365-Filtering-Correlation-Id: cfb66e38-0eff-4c97-e1c4-08df59e0d493
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: lNvvN0dWCG+nm1z5ryIUtB/Xn+d80qebsKPyra3yeSQNsuXpXKrKqZ8JaD1ArZj9MvL/BIYL7UoSISzDM/3b9rkcC4FGR76XKaZGMes66cIoHytANr0SCw9bjO+ilIQ1gbSAi48oxz4mtIup5HKbhIqxVkf3DSb2fv1ohHdj/g6hdeVNuV+NH6R6l2scg1YnLu6bMDMn9KYw/LyZ5aNBI8f+WamBt5zUioEVkViabKO4l2ahoXhiDchP81KirTkliZ+logZ8Xz9z6OvhCVaCG8jJ+DDVIaYpaVLjFgjuNfxuu0v75hggNt6fUu5CfcoFyGyhgcOqfNxXW2stxlpclrGv1XzZWd0gps2Npjo0Zc1wadeN5X/dA6ZRF8y1q6GV25+a9bXfu6bHhRxx/QcvC19sGIbPYVafhGu2d7TyQC1HK29+yQcF7Q9ukxbKBgqGEOrM2fl5VSxptHRskNe8Wns/+nLefFisSj9/NqAh0nLxM9f8alXtiTtz2QIaqxZeq6tomHbzNCjLrp5DOvb0I2YSW84ErlGGBc+RgsKcHnycLas/z9P1HggUqOZZ31vjhSj/VShY6N0u9nYGJkY3kFil07f7tnmXP01CwY3yx8oHoIdZOeCr19sKUmas1nZ/5+IVhaPha194pI4r4Ma3ECsCNiRSFyj26LBQyu6Rf8I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?L0H8CuE+4f6JWxuhnIIxbLkw0pCy9WCunyR1GENG3wsKD94X1vFUZLmIN67o?=
 =?us-ascii?Q?//V1UbazTK5dlvFv9rDcc3Vm3sFrP0bk3cfTcxunv2Bvw/wgrVwLiJ72Wt/p?=
 =?us-ascii?Q?Cxc34GfJFNrKuokeA/xzStbpnHwxzIEHMflomrBJ88X8NFfFVwzCqVvL3mOQ?=
 =?us-ascii?Q?I2yg63drENB1RA1nhT6HxiZxpP2qSevxk3WchdPjTfJCegTwGftYtnM5zpq5?=
 =?us-ascii?Q?L+zk/CTr8LRuoOZeBCek8wl59+9du/6EWNns5tyu1I+YxO1barstdpDS9A3C?=
 =?us-ascii?Q?ff5CE/LhMRLzOzZ6cySERXvuJ/2Pq9EibsB4aE6CJ5vUb0qgGeOCmTi0MOEC?=
 =?us-ascii?Q?gsieLZpz9I9iOifEO8Jc7Q+8C/eQWRkmDH/ifay9yy3ZQeP1lzGKbXuMmk09?=
 =?us-ascii?Q?SC76I4jsZVbx9/gdcMLQWIHXcmcgLoL1lRrbUuguDQoJjjAyu+JC2gywYmdt?=
 =?us-ascii?Q?uQIHAm5usMxGd4AiGI/KV5k1W54FBEWMozkSUXBkHU0un8rqdoIBSlJ9+ynr?=
 =?us-ascii?Q?apel9a/NVcqepG9LNt2oHSOI2BUdl3lykcoSBDIYuPmoYff2VMLmIluo7ePx?=
 =?us-ascii?Q?PF/qCQvNiaCqUn+WWLSe873FHLJscUxzEmqwvODE0lvxRIQzekPNDckVSjeB?=
 =?us-ascii?Q?OBcbb/SNA6AhQgEm4CDjvIg8iTFlSR+BY09jw3NvUDoMHRXKOHuzRmJV3hTi?=
 =?us-ascii?Q?ZKWX3anhTdnYI0GKKaSUDgcfCtMknVXO9uDccR//0E/HNqjskr7hWEBsTkAL?=
 =?us-ascii?Q?GQOv8u2pR1MXrD9nJoZWdHM3IvwlUPXOaf12G/h/K8kS1m7AJuOqifsiM8Lh?=
 =?us-ascii?Q?gI+w6B9cndd2IxKa3eHQC9jcX/OnFFWkeVpmDYLy4U2bWhNhXWjM7bZ5NGZs?=
 =?us-ascii?Q?mLmg7mOnLKssinswNWRQo0o7wt+0PbfEKCGjqcRNEZ6GStCB+tELs40m235Z?=
 =?us-ascii?Q?1IlN/HTVbHQY/hQuLOWpEPWCED4ai691Ti/w7urpflm8v4ENwMngCYkbRpeq?=
 =?us-ascii?Q?0EWJJTa+PeiPSP64atKnDCQVgqYfw2f6aAAhqtxYUW+XUksUUmlOjeJSSs4b?=
 =?us-ascii?Q?+Q/FSScuDhQoZgZ1m4So9vLgiRJhe2WcfAiNGB82xtL+ahsBNRrgSPdAlNHa?=
 =?us-ascii?Q?3Zr/OYFHivqb9ylL2GfOBM/38yx2Cly91/mptW1j7Xv9F6lPiOei54gDwch4?=
 =?us-ascii?Q?PJVB5MWSyQSXNCl9NKVAXeyoD475BlD+A0SGMu+8dPxSNEgrnYcwy0jjox3p?=
 =?us-ascii?Q?9TBaLG9OpFaeMnYJ0AaTEQNM20ibnavuF812i2+qaSec3at0vD3+VbtgUBon?=
 =?us-ascii?Q?/Q+3VE+H/Nd6s4qfc9GDMXM6qva6FmZ+Zn+IC9cG+g3Qp1aKFjxamfeeOK1v?=
 =?us-ascii?Q?lz9taXxpFl0uEqr42B2OX9xlukKGhLrC6F2OXPFn8qeNzgZk/Ey8Rr75V1jt?=
 =?us-ascii?Q?/wJG40Lw/oG2MUjfiNGLDXyDSWJSXw+cUkEoSJgSLdch7urHd/m1/1zqpjzQ?=
 =?us-ascii?Q?G67HibdzfAykS2lKNJInm6yK6f38VZvxX53OcNbyteLMAKt2ocdrDwk0sZrg?=
 =?us-ascii?Q?oyah3WrwxQyH/bq1VgyO6F2Ss/Qurn0WP5OH0EAb00NtvVBHhymS+uB0MBOP?=
 =?us-ascii?Q?LGbSya+LmQAjtRE3ERSjsIeTMs618eV9/0yG36VI/Bo7tSPSV8Yr1i0zJ+G6?=
 =?us-ascii?Q?UyeWev1YADw/plHxCA08zzT0ZwN5kLiddmuOG3FVR7Fr5S3B/2qt9vU8KCXe?=
 =?us-ascii?Q?eHE+uzL1aw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: cfb66e38-0eff-4c97-e1c4-08df59e0d493
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:28.5770
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f80YbspsCaa54Wtxk30ix9+PedEtDifO/lvB1jvHH44GovEFwf7qtpLptg8iNqo4nZ8Y5562TkVskg4NYJDzr50ntSRKE+tBBWTcUPGy2Ys=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3285
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252790
Content-Type: text/plain; charset="utf-8"

Patch is to stops configure from detecting openssl headers when openssl is =
disabled.
Without it, nettle-native picks up the build host's openssl headers
into config.h. Set the header cache variables to "no" instead.

Verified the build without patches for target, native and
nativesdk (x86-64 glibc).

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...der-files-of-openssl-only-if-enable_.patch | 43 -------------------
 meta/recipes-support/nettle/nettle_4.0.bb     |  4 +-
 2 files changed, 3 insertions(+), 44 deletions(-)
 delete mode 100644 meta/recipes-support/nettle/nettle/check-header-files-o=
f-openssl-only-if-enable_.patch

diff --git a/meta/recipes-support/nettle/nettle/check-header-files-of-opens=
sl-only-if-enable_.patch b/meta/recipes-support/nettle/nettle/check-header-=
files-of-openssl-only-if-enable_.patch
deleted file mode 100644
index f4c77506f33..00000000000
--- a/meta/recipes-support/nettle/nettle/check-header-files-of-openssl-only=
-if-enable_.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From 009724a1811298d11183d7432e1a82b92c95e083 Mon Sep 17 00:00:00 2001
-From: Haiqing Bai <Haiqing.Bai@windriver.com>
-Date: Fri, 9 Dec 2016 15:23:17 +0800
-Subject: [PATCH] nettle: check header files of openssl only if
- 'enable_openssl=3Dyes'.
-
-The original configure script checks openssl header files to generate
-config.h even if 'enable_openssl' is not set to yes, this made inconsisten=
t
-building for nettle.
-
-Upstream-Status: Pending
-Signed-off-by: Haiqing Bai <Haiqing.Bai@windriver.com>
-
-refactored for 3.4. pending not in as of 3.4
-
-Signed-off-by: Armin Kuster <akuster@mvista.com>
-
-Refactor for 3.10.
-
-Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
----
- configure.ac | 8 +++++---
- 1 file changed, 5 insertions(+), 3 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index af017d8..9294e24 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -177,9 +177,11 @@ AC_TYPE_SIZE_T
- AC_CHECK_SIZEOF(long)
- AC_CHECK_SIZEOF(size_t)
-=20
--AC_CHECK_HEADERS([openssl/evp.h openssl/ec.h openssl/rsa.h],,
--[enable_openssl=3Dno
-- break])
-+if test "x$enable_openssl" =3D "xyes"; then
-+  AC_CHECK_HEADERS([openssl/evp.h openssl/ec.h openssl/rsa.h],,
-+  [enable_openssl=3Dno
-+   break])
-+fi
-=20
- # For use by the testsuite
- AC_CHECK_HEADERS([valgrind/memcheck.h])
diff --git a/meta/recipes-support/nettle/nettle_4.0.bb b/meta/recipes-suppo=
rt/nettle/nettle_4.0.bb
index 1b5bb181618..2cd276f8d5a 100644
--- a/meta/recipes-support/nettle/nettle_4.0.bb
+++ b/meta/recipes-support/nettle/nettle_4.0.bb
@@ -17,7 +17,6 @@ DEPENDS +=3D "gmp"
=20
 SRC_URI =3D "${GNU_MIRROR}/${BPN}/${BP}.tar.gz \
            file://run-ptest \
-           file://check-header-files-of-openssl-only-if-enable_.patch \
            "
=20
 SRC_URI[sha256sum] =3D "3addbc00da01846b232fb3bc453538ea5468da43033f21bb34=
5cb1e9073f5094"
@@ -27,6 +26,9 @@ UPSTREAM_CHECK_REGEX =3D "nettle-(?P<pver>\d+(\.\d+)+)\.t=
ar"
 inherit autotools ptest multilib_header lib_package
=20
 EXTRA_OECONF =3D "--disable-openssl --enable-ld-version-script"
+# configure checks for the OpenSSL headers even with --disable-openssl,
+# so don't let native builds pick them up from the build host
+CACHED_CONFIGUREVARS +=3D "ac_cv_header_openssl_evp_h=3Dno ac_cv_header_op=
enssl_ec_h=3Dno ac_cv_header_openssl_rsa_h=3Dno"
=20
 EXTRA_OECONF:append:armv7a =3D "${@bb.utils.contains("TUNE_FEATURES","neon=
",""," --disable-arm-neon --disable-fat",d)}"
 EXTRA_OECONF:append:armv7ve =3D "${@bb.utils.contains("TUNE_FEATURES","neo=
n",""," --disable-arm-neon --disable-fat",d)}"
