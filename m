Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74298.1797252576568479997
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:49:36 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=zj9YRV9m;
 spf=pass (domain: est.tech, ip: 40.107.162.39, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U2nQC7S7LsFS/oXvEZ3W7EZCxAL6GEqqnI9XCtEjLkij8kL+l3nf5dTl04SeNKLy80iUPO85QpXtg2UPWYj74JhGOPgT6wZ5bY7mHpKl+D1RktmMweSQ7IoA/KHqj/cgK0ahSYQQzun4IZH9jXfQdvL6xTNCzfGITN5RL/d7QZI0X9dE2BvtjpzFGXKSbcf5D3mrxhqdb1xii9pUTzqS6cqIVMuQHY5Zqq3X3rMDKrTikh+e2jFinGdvj/oCCd0232aSc/LQpmw1uzaGsq3Gb074mXUnWHDISYstQT2/eGnVl1aaoL/rGjXymp/OgJX3c6w8wYVsggY2LFXumSpo5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A2srpe9ig6yklwkVPz1paIkp9Q9sfv0fv7wDbYUmiS8=;
 b=oKeVDOQXrTDNQd1XyoBiLKoV9iTNnGj06DsFDN5ZaP4SKRiqmfvN3X7n99eW8kZf5Q/0oFBt2W16p55wAZSAd0HpaCIqy60ID6DcaFUxgrO1be6TPCHDg93gRb35I0nKggE8b5jHTvfQ9nKLwAN+T+4v0kPplkvjTwxNNNCGa2z2vCIakqzWiCPBLt+NkZuLO3EKSUPYFvLd+i2ch1YjCJsbrHxSfylbHZcJ4tnhlsJ7ObPvgFXvn/ssZygMbDIVYSipzdVvJntJ7+b4ApFi8waihbu3SYOjQrrPS5iZohNSpBdvZSRyPKVc4DwFaiXStRqtFR+9HCO94ifzirfa6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A2srpe9ig6yklwkVPz1paIkp9Q9sfv0fv7wDbYUmiS8=;
 b=zj9YRV9mku52es9ZTlufBJEv6UAZSXbzeqJwXejs8y6h9/wweCotmsjou2MHBu9Uu7N6fGJKF9k1kHh2kQvOTZ2moXTvub4pzmXMFr0nM9OtbVG+n+V5MQBTgZEeIyGl9wfo6/n10H10+L8xSz/ZLert4PShFepa/bUAlQqyXpsTL+DfwuF9H8Ewpzzt//RZZxwabtQbnCf8PU26+dfS2QSJDegNgDnofGUpBAi808EYKOtUwnuMPU7ca5b3zQXXXg95sa97oS9UR8rToulCnfNimmdzHstXZCjBR/l5wil6Pu3Whd2l3KGCmwP311iuE+7arSBT835T8ys3u36V6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PR3P189MB1097.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:49:33 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:49:32 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 04/29] libxt: drop libxt_fix_for_x32.patch
Date: Mon, 14 Dec 2026 13:48:54 +0100
Message-ID: <20261214124919.96271-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0042.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ac::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PR3P189MB1097:EE_
X-MS-PublicTrafficType: Email
client-request-id: 76e9046e-17f4-49db-bc67-33aa5fa4fa03
request-id: 9f912f7f-ccbf-4e74-1f0d-08df59e0b368
X-MS-Office365-Filtering-Correlation-Id: 9f912f7f-ccbf-4e74-1f0d-08df59e0b368
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|18002099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: ZR7KrGmi3xvrh+4CqORCsF0VVyhpcG1Q4KW7EH94elocs8fZJF/ZSwcSAY7HsTwajiylOaLGL5xJEBl+6RxgUByPrbKzYql1idQBilS4cZRhbdb5hGhzdCVCG4MlbcO1SxVvoJznzVYKof1/2FSVqhxIiCrnYPcBH8/yS326zgUo/eyzVO19L1EXnywgiWdJN3yiG7W8Qifgrz7W5Rq8B5cUaJytwBvoGaKFu2/7flIpmHmYIIiRyzCNA3lBLpomWxZmlu1FndfFpY+xcF2eW5w0aJppRztL872uajWZ/3eCTIiwsUgBvtJ37EaopXaLaq5YC9jaGXm3QDOEqAFhXBnTyWtbeLl1htVUKefqer1hwOGt/K0wEg4LESFuSShH1hnB4EbvvQpzsQK5oipC29tfmETS6EE5IvsY1CLUPZBTrGGB2mMm0REypuSZBjdPl4Y3FeKtboAeovXRkxgWjjyQnlZCOtIj6wQcV2FJI2ySZyADiQxYB9XkdlaqfLTpbvlVp0+gm1ypxadhYMTcmBOQfaltRLQ1O1oiOpI5+nUMSvDj4th7IxBQkfXHn1h+8NlvpvybbLTxxo4EZDNrGuiKUoOsKGlBldjJIRA5PsoA0b9BbqisboM0dyRsxPcX
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(18002099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MLoT6yyrFFqqsSxHS2M3Y7vtww8Q5gtNwW3a9LPZVxRsfDkP1gFICiNWR2ka?=
 =?us-ascii?Q?Hh1xDluch84jvffVF7mwclo63Sc3J0f0EKhSvEY+VcIrCua3Xyhn6Ja6VzDX?=
 =?us-ascii?Q?lfdzMtasPo2xwaGVV1S1X1nugW8m7AcItLdWcHgWxxUF7TwTGi2SypyrfhbW?=
 =?us-ascii?Q?l1Cf5aA8zWchiLqG4ulIr3oluqDDbTJP1C8BJj0rVMixHyZDx7yKk+jnIyWi?=
 =?us-ascii?Q?2HI7C34frZH6eF5oelOY3o9goZTuxtSX+SCami5J/3eyXLGTDgySONV2a6XL?=
 =?us-ascii?Q?OWt5vO6+QUpIoGP+/yfRWHaRF0GJ/bdI+2xtBQeJjNeIMrI5yWkWb+DhPy/g?=
 =?us-ascii?Q?0or/yyI13itBAJQlEv8CjoO4jWhInY+M43iPN8S6MoA0f1WD5N+UwSBg8ZQp?=
 =?us-ascii?Q?ts7b5rSFbIarnhehtBAFw5JC8qzKYIu4+yXf+3HLI3hSr4MkCn4Wa5qnAwcP?=
 =?us-ascii?Q?lkwI8mhb2mROoISaH+fzg2EZWL1oveexqhCH/+YY4yCD6XORZQY2rfSnG2jv?=
 =?us-ascii?Q?PHUrREaezkegs6iPf3s+GdBp2fLNYo0ZISYPwqj1wUJt298LHJtq+jDlLH1h?=
 =?us-ascii?Q?X2f67W32KMaWuJwMybsSdb0H8LzZD9CN8GHOoiPd6eviG7JmLj/TWWEHaFJc?=
 =?us-ascii?Q?hoMlXVHSXQiN4z6ICL8bqDcEHJ80AoeNMA6OEDXE4Afv+NiDT0xxzRhwv39+?=
 =?us-ascii?Q?u94a841uKPGap8UuKLHwZ0NLa8uNnVc/MKJi8Ybz81qePD632yxW2sV/q/BS?=
 =?us-ascii?Q?RHuCvrzIxIRiFUW1HRIi0cIC6ndJVjqUVyw4y8FtHGkzkK2n+uBmNmQgmG9v?=
 =?us-ascii?Q?NNUjDxsXOTwOzjnFXc2xwV558VvnqoUcsLkem6qiFCVTp+xcbph8GbhbQrDM?=
 =?us-ascii?Q?kZ4Kapgy0Wnp89INt91XqEJO6nyG1Iu8t2sNpIA7dsaa+HHAJNo8HeszqPAy?=
 =?us-ascii?Q?K2dlFBJ8jYeGFVhYjYKjts1GDDL4+oPJWM+5BHy/TFbCoRDw9uv0w9Uki5sc?=
 =?us-ascii?Q?B1GKImbsOcdCfJ6agm56o5vnNq4iBbo+j96A+6SSeEGAUNUuluAI9ZwAXROD?=
 =?us-ascii?Q?c9hoebla0FC0gan9h2nTPW8bSWoVUj2ru6LNhg+Lm3rt1vNoi5h8jFg02xb0?=
 =?us-ascii?Q?duQ8CkDz3Wd3O/FQuFBVVXrjuK0UUVawjFh5s0f9GWGQjnXT+NqCzjHcayL2?=
 =?us-ascii?Q?Rjp5VX393+FLZF1IUZm2KkcbhDaQqZsSGpUuKqiN1ahqrBoNavD6jWxANOc/?=
 =?us-ascii?Q?BsZHO+WbcDklOzKcT1mevHL9Tz1nZjNzjEh9u8GHXyEZE1Ao4v144d15YYzF?=
 =?us-ascii?Q?QkcHY4wl3wUwYYzPwf+ETnwmb69ypV9N5lN3LUlW6Qv8dIIxNrwoRkx7DWRK?=
 =?us-ascii?Q?z5AutEKmARm8RTrXBCSFmtGaz8te1BRPW8dn4tVaSyWFwET/ELNgzpn3hBXw?=
 =?us-ascii?Q?oVksD+Q8PDUID07qkXFfAIbC4h9pXs59yKeLllnfkWBuJ44wyJlCfDOzmtTR?=
 =?us-ascii?Q?5e6hWFhrVL+pCaMO2B5NjFhuaYyWfrt0bzjkh62jL0aKK/cEy15TtQFT6Ij+?=
 =?us-ascii?Q?hvi4ZIMAH3ebEmVOwZoE3+GGTj/PvtTKT181kXJv7tDApRckH+etoetQiJEK?=
 =?us-ascii?Q?dXzsBfklct9A/WYoYR8lwIQT7nfLG0iLQjMtCuChChyUzWPs2y4h2TVml1W3?=
 =?us-ascii?Q?by3HE9epS+tE388cAOsANdW6O86fIj++jaxId5Mc76aFNzwCnZv4djLvKBEB?=
 =?us-ascii?Q?Ubq1+e6GmQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f912f7f-ccbf-4e74-1f0d-08df59e0b368
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:32.9097
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hFpuW5tl9E9BzDUExhan5PlYO4kxQmbSVzx7ZAku+2tqurbmGyt17Hy5qv4KFKE9esBIX5cq1h9cS9GDRVbhej88wzY3YW7ggG28bPYxE2s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P189MB1097
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:49:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252769
Content-Type: text/plain; charset="utf-8"

Upstream defines LONG64 using SIZEOF_LONG since 1.3.0 [1],
making the patch obsolete with gcc and clang.

Verification: LONG64 remains unset on x32 and set on x86-64 with
gcc and clang, with and without the patch.

On qemux86-64 (glibc), only Xtos.h changes to match upstream.

[1] https://gitlab.freedesktop.org/xorg/lib/libxt/-/commit/4a1cacfb1a21b258=
3809451089d115fc8a23133e

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../xorg-lib/libxt/libxt_fix_for_x32.patch    | 28 -------------------
 meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb |  2 --
 2 files changed, 30 deletions(-)
 delete mode 100644 meta/recipes-graphics/xorg-lib/libxt/libxt_fix_for_x32.=
patch

diff --git a/meta/recipes-graphics/xorg-lib/libxt/libxt_fix_for_x32.patch b=
/meta/recipes-graphics/xorg-lib/libxt/libxt_fix_for_x32.patch
deleted file mode 100644
index 79ae929d08f..00000000000
--- a/meta/recipes-graphics/xorg-lib/libxt/libxt_fix_for_x32.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From c2916117aa09b7110ab1883e4295330ca7675e88 Mon Sep 17 00:00:00 2001
-From: Nitin A Kamble <nitin.a.kamble@intel.com>
-Date: Fri, 2 Dec 2011 12:20:05 -0800
-Subject: [PATCH] libxt: fix compilatoin with x32 toolchain
-
-Upstream-Status: Pending
-
-This fixes compilation with x32 toolchain.
-
-Received this patch from H.J. Lu <hjl.tools@gmail.com>
-Signed-off-by: Nitin A Kamble <nitin.a.kamble@intel.com> 2011/12/1
----
- include/X11/Xtos.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/include/X11/Xtos.h b/include/X11/Xtos.h
-index 599dbe2..1686063 100644
---- a/include/X11/Xtos.h
-+++ b/include/X11/Xtos.h
-@@ -63,7 +63,7 @@ SOFTWARE.
-     defined(__sparc64__) || \
-     defined(__s390x__) || \
-     (defined(__hppa__) && defined(__LP64__)) || \
--    defined(__amd64__) || defined(amd64) || \
-+    defined(__amd64__) || defined(amd64) && defined(__LP64__)) || \
-     defined(__powerpc64__))
- #define LONG64
- #endif
diff --git a/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb b/meta/recipes-g=
raphics/xorg-lib/libxt_1.3.1.bb
index 5503605e7ef..9ad46b71e61 100644
--- a/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb
+++ b/meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb
@@ -23,8 +23,6 @@ PE =3D "1"
 XORG_PN =3D "libXt"
 XORG_EXT =3D "tar.xz"
=20
-SRC_URI +=3D "file://libxt_fix_for_x32.patch"
-
 SRC_URI[sha256sum] =3D "e0a774b33324f4d4c05b199ea45050f87206586d81655f8bef=
4dba434d931288"
=20
 BBCLASSEXTEND =3D "native nativesdk"
