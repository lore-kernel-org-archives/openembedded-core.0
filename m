Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.66])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74297.1797252574531426309
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:49:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=kaFEsYL6;
 spf=pass (domain: est.tech, ip: 52.101.83.66, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kcj3KYttzXxI/Qd/EBhx+ZcxkiPOxnJWGzj/YB8kEfDUGXBBThExnkosh69IsTqfRkEQHlvEYnSLRyN1w7IMML5U0SYnHD2Xqe9eVqvw5wYDYYapN8Ayc3UKZzmXx9g/C1eLlSjYDucHxxvSDtu4L5v+NAaP2zOT4cY9XcfMWniJeB78Ok+Nc45B29St1YePmqkLik3iqGGgjRnFSNrQpEonDe73j7UCKuIgbxd8y06zv2oUXGpwopjuxDsYGMJ6wKtLkJJ1EF+7DiC6x5uxyuM602HT4AMjdI0x1HrWA+WI88DeYqDA+yaMvUkXBEsBGw7c/7WNf+dIiG+6Myijuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NviHmW8MeSOh7eaQLiO7Ki6VGaoCZBTIovg7BkUag8w=;
 b=IlF2/WI9DiUg7LoyGJmde+Y6go91f3vYoQIz2cbaWRrprUG1AgXUUbkl2KsR7DWGepbwz8RRiQfncOoNq1TBA+WgGGDhkZnbO6XrpaeJNmtQfV+c6flr+W3DM1bUiobcmQQ2AVKZIFub6YnQ53VczZuynUDF09A1Nl+sY/uywqnRp4EeEaEDQ132JHQHD7JqF9B1hdZrxox1vYI8pxdMZWo1GsP9Cy+CWWvE1pq/zhxTqlZ9cAk5UMzcEp8LscsHhGomtG+8yX7b7NXlRD6mPC/nYBPlVrA/uQS5g5yJJoOxzT+FobShybuyrJ567k/qvDJB9i/kkxa8OhvbjXL67Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NviHmW8MeSOh7eaQLiO7Ki6VGaoCZBTIovg7BkUag8w=;
 b=kaFEsYL6QRoY0JroIenYb76XnqXcEjwfe4ZEZuhpHUdnu6asSL6mx+ANpxcv5cR+CoSb9PnLiY4exW4VNGn1aBiAwdOtguz0/nAEGs/RXbxR2uUH2vhezCn6XghiQSYbEJX6Uo/mU2qoOxVsEIyTKM8Rj/nrhbWhTN6Xg7S7XeRyScV6vYTiDuXAWtrwgH4HyCD32jPlhQs1dYV4EvrI4n8NQ6DKEU3xy9qGsr4BT8wB2D9hvfXtWQWvvr4Nzyo51uvA7nFWV2qWtDe5CmbVB42fw+2o33BN0DWOLjrUrTCb9iIPtrnGA1DKsvPjWLiKG4jEeDOvrXgmG3l6onBtRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB4P189MB2485.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:49:29 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:49:29 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 02/29] gnupg: drop 0001-Woverride-init-is-not-needed-with-gcc-9.patch
Date: Mon, 14 Dec 2026 13:48:52 +0100
Message-ID: <20261214124919.96271-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LN2PEPF0002024E.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::53b) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB4P189MB2485:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8123cfeb-51ed-4699-af46-7c7590e4ce73
request-id: 791be3f8-7443-4b1a-df7d-08df59e0b156
X-MS-Office365-Filtering-Correlation-Id: 791be3f8-7443-4b1a-df7d-08df59e0b156
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ut2qycX1QyhHydkImXkaA4xy3x2qeX7mjXw5oU6dSg3ua5eok2AceUOBXrby5n1olZcQiXUMtIpwcH83IxA5HXx1AV5ktoGY/coqPXOg0ecO9zogs6PSEPQB6NH5Pjbic0JWNygeVtS2yOl/xWCijprpAr91R6fdkiYMT/GX0tw5naa/uym3x7o146TFhzgBihPhtHjQR6Y29uQsPq/WI/gy40w//Vk0dCK/jBoDxOJ3EDS6aDvC/BiSD8ov1bZyBvkG3UukYcyG5qfEdqucPuIDpMYvrIOXUVoyrhg3GrZn0XbeMBcWSOi9kmD23stwbiH/qBtgOlCFMaS8TzKWNO3V25Z+qtK33dTRQ9SMXJrhYgvTl+BqOfNLJQFayndpukk1lENWOAY6iH6VkECUpG9CxDIuVfjU1OowRnLizKHXdWDgbgNZEPBmCy59rRcQZ2Lvfm+CIB05k+0s5K66cQBmRVPHpEp9dRfTlTcYmXfArQom+azVbnLjghaRJ645PbWjjZ8nfxrAGCyzgGxieMv9XqtWr53Vabe7Drsskq5b++QPAV23uFMrtegrm+aZq0ReWYDvaVlnVfVDfgV0uHQr4ax7+9shIXfZUJiI1bcSzHn2GVoRObAcRa7wZjvr
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?X8p1JXN8zuh8apyPVv3LkZVYqXB18n6guJeIfL7jexaDLzLmr38aL6czqu+s?=
 =?us-ascii?Q?daGcr+fgGk/0qZYyKIXvgcisewigSwxmcfZTEN2R10U6OfjgJqnvjg2R3vCD?=
 =?us-ascii?Q?QAm5jjAI35oc8syISBZNE+SAzrVl6mrjNJmDhXm8LPEgZcqNYsc+zT3fEjh3?=
 =?us-ascii?Q?2McNZn9VXJrzZ4TWu1gCTNLgKKgLVoDLjuOFdQJ2vRaGKdoHAqVOehBobwlm?=
 =?us-ascii?Q?WpPGY6x350vqsWRTg4kUdpopWbsewhxyTHVDhkmZiG1BvLm6CudG+crqkTkt?=
 =?us-ascii?Q?NPotOZ39tiV0f6MXIN8fTvWqfiP9aGBkxt4DdW2M4VWGs9o3qzP8JonfoMN1?=
 =?us-ascii?Q?PyqdbuoV2noBZNSisJEjMUhcAcaa2hSA/ufj52aa43Jpm3aXivKqZSEsTnVA?=
 =?us-ascii?Q?Ujkm6kk0hHfW2abB44cnh/gTmxgMxB0+RVW3hThwSEaknEEPwHBA5H9owQO5?=
 =?us-ascii?Q?adGkuqGPCyPhVuvyehlVfveuLVPE1d15A8zV5ynK50xCFVZPbEcncQNi1Hho?=
 =?us-ascii?Q?pWeS24CFYJEY18eHIrqIl8C5p2PDztE6MfqkOkPDH4HETKC8nJQ6rtSJqtiS?=
 =?us-ascii?Q?JsCnTYQsb9QUmSIo24N1kS5M+n9Vyv9SBHPrraFVV80oObkjWm+dfHXd7m+Q?=
 =?us-ascii?Q?DECXjt8TESPlto8xoy0FpXzdFxgGWCnRWk50rT+ksMiqw7EbuPlPl0IfUibc?=
 =?us-ascii?Q?bp6r/LDD83ihnq20MVm5crHJQjQYmf3iwTnHBw6H3v3mTr8rd31xjh3xNoEu?=
 =?us-ascii?Q?jbFpH8E0uK8K6eO/TkYzLadTCMlOK2nM12cYfF9nmiI4bnC1oG71aL5/LFb2?=
 =?us-ascii?Q?TtzZw0fCBqZ6i5hNkphxPEbJrYn5dYYdFq9Zpl2MMSNO9pdUlTqr6Qbkrz4z?=
 =?us-ascii?Q?+5E6RBa9udJSJzq5v83DCH3lrbQyO735+Nz165GUroiea5nW58ggxALfUS2H?=
 =?us-ascii?Q?cpU3VZ7qpnk9WQVi/Chafvjj/90U+YTz6QPAEsPLuIw/iVyiJyX7+lGyJ6nF?=
 =?us-ascii?Q?0U7u7H3+kLXhvSw5+xpRBviOP+sBcrtpzeK3+t5F0wFcgp5tLUw+Lv5DW7c/?=
 =?us-ascii?Q?milNjw4cfUvnGlNZO7pOo259yNmj6I+mUKAWrwhjR2EYgT9uA/AF8dIRX0nc?=
 =?us-ascii?Q?0dB0rSvDc/BemKWf/SARm+gwooFHdwZg21ckmcjvs8WNbf7XM29ltVw0E0U3?=
 =?us-ascii?Q?3ytS/Pc+qbyYw3xJcdav/O8ph05iCne6i7XjW88A4jMw5VLof90vBrJJ9DC9?=
 =?us-ascii?Q?BdBxCG+zFUG8GIfO6Vft08XOODfUP5EDBp+m//obdZ5UJuNgG7nyiNsr86mP?=
 =?us-ascii?Q?Fa2iz4k5y4s7k7+Rt5demtn5XqObsXEodxIj+ODYkbdOMURccON592LXcDKQ?=
 =?us-ascii?Q?eRRsHxyFD0Ng7nLrDSUDGYpm9AYHamCF+L2HXCsU4jWKUldj9w1wHR2cwBlV?=
 =?us-ascii?Q?ieuc5g1Uc2kAE7Kmd804rZAGunUbpv4UBLqssKXHskgcaCLJKmnDtPSuJJ15?=
 =?us-ascii?Q?kzgbyHZ01psRN2uWlvnipNaSjHeK7g672Pyw80JGnfIQftaximJip3iXS7yU?=
 =?us-ascii?Q?brGi5tUuAoBhqmLZrsQl+d1A9M1egkx+cR3vYa58J+d0WJ/VlZdcJkx80Y6N?=
 =?us-ascii?Q?bD7djndEDzKVGvfaRoWbC9tqorV2Me6yH/WDNxVeHPtpH9nOfgvm0KWp393z?=
 =?us-ascii?Q?zHKLxb48sqKwNO1o1vJlZXZ+rv2en7peN9YXDlgZ69LQfldJr69thvV4qtJc?=
 =?us-ascii?Q?bvkAkYxI5A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 791be3f8-7443-4b1a-df7d-08df59e0b156
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:29.4609
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xglPgriThXK50cZw4SAgbDeNuaCUsz37jShO7KObxD1N/1/JoJ/9wxH48J7q2RFXJbzySyR6JjoxzRFCMG7Hu3X0+R8/kmIw1KqBov6awoI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4P189MB2485
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:49:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252768
Content-Type: text/plain; charset="utf-8"

dns_quietinit() macro was removed upstream in 2.3.0 [1],
making the GCC 9 workaround unnecessary.

[1] https://github.com/gpg/gnupg/commit/371ae25f8f6f2d1ac030bf984bca479393a=
5ed43

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...erride-init-is-not-needed-with-gcc-9.patch | 31 -------------------
 meta/recipes-support/gnupg/gnupg_2.5.24.bb    |  1 -
 2 files changed, 32 deletions(-)
 delete mode 100644 meta/recipes-support/gnupg/gnupg/0001-Woverride-init-is=
-not-needed-with-gcc-9.patch

diff --git a/meta/recipes-support/gnupg/gnupg/0001-Woverride-init-is-not-ne=
eded-with-gcc-9.patch b/meta/recipes-support/gnupg/gnupg/0001-Woverride-ini=
t-is-not-needed-with-gcc-9.patch
deleted file mode 100644
index 4d6e364a65c..00000000000
--- a/meta/recipes-support/gnupg/gnupg/0001-Woverride-init-is-not-needed-wi=
th-gcc-9.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From abe388c8f38df7cd2f0641f17c6f872dd847c330 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Thu, 20 Dec 2018 17:37:48 -0800
-Subject: [PATCH] Woverride-init is not needed with gcc 9
-
-Fixes
-| ../../gnupg-2.2.12/dirmngr/dns.h:525:16: error: lvalue required as
-unary '&' operand                                                 |
-525 |  dns_rr_i_init(&dns_quietinit((struct dns_rr_i){ 0, __VA_ARGS__
-}), (P))
-
-Upstream-Status: Pending
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- dirmngr/dns.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/dirmngr/dns.h b/dirmngr/dns.h
-index 1f647e1..334acb6 100644
---- a/dirmngr/dns.h
-+++ b/dirmngr/dns.h
-@@ -139,7 +139,7 @@ DNS_PUBLIC int *dns_debug_p(void);
- #define DNS_PRAGMA_QUIET _Pragma("clang diagnostic ignored \"-Winitialize=
r-overrides\"")
- #define DNS_PRAGMA_POP _Pragma("clang diagnostic pop")
-=20
--#elif (__GNUC__ =3D=3D 4 && __GNUC_MINOR__ >=3D 6) || __GNUC__ > 4
-+#elif (__GNUC__ =3D=3D 4 && __GNUC_MINOR__ >=3D 6) || (__GNUC__ > 4 && __=
GNUC__ < 9)
- #define DNS_PRAGMA_PUSH _Pragma("GCC diagnostic push")
- #define DNS_PRAGMA_QUIET _Pragma("GCC diagnostic ignored \"-Woverride-ini=
t\"")
- #define DNS_PRAGMA_POP _Pragma("GCC diagnostic pop")
diff --git a/meta/recipes-support/gnupg/gnupg_2.5.24.bb b/meta/recipes-supp=
ort/gnupg/gnupg_2.5.24.bb
index 3e562250d70..f6f0ad855e1 100644
--- a/meta/recipes-support/gnupg/gnupg_2.5.24.bb
+++ b/meta/recipes-support/gnupg/gnupg_2.5.24.bb
@@ -19,7 +19,6 @@ require drop-unknown-suffix.inc
 UPSTREAM_CHECK_URI =3D "https://gnupg.org/ftp/gcrypt/gnupg/"
 SRC_URI =3D "${GNUPG_MIRROR}/${BPN}/${BPN}-${PV}.tar.bz2 \
            file://0002-use-pkgconfig-instead-of-npth-config.patch \
-           file://0001-Woverride-init-is-not-needed-with-gcc-9.patch \
            "
 SRC_URI:append:class-native =3D " file://0001-configure.ac-use-a-custom-va=
lue-for-the-location-of-.patch \
                                 file://relocate.patch"
