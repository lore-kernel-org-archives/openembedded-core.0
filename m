Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.62])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10413.1796729175110948259
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:15 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=zIcwuqDo;
 spf=pass (domain: est.tech, ip: 40.107.130.62, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z8VuqtlwpJa0bdKs1mwcy2T20FdEOy0N/S72J38nZMSkuvZArxVLMrikXw1chgW8OYkBAh/+qf1u7mXCs7ZKZZuQEBybDaxXckK6THwQiB9qN2Jk2rtLO7c8CU3CmrgMBL+6ng7YWWKxBKmpPBsAFV/hcOdVvvaMAuFP3ilvFrfG8xEksPKncuXE01eSCRn3CdfwOIyn++oTCWp6v/TpetTe9jRihoS/S1suNYvEQoFcwEf7tU8XVmtvP9i9XeHAtGNouIx0uYyZ0uNWPEP4x39XqMILTDnZs+slXCn+Q2u9xQIRV0dYyntC+A0rk+sMZ+L9t5K4jyHgAPvawJYQtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TDHUcINaKQO/dxxsND9HwdDMaY9Xh2McNuI7Q9AVcmY=;
 b=E5s99DDSEvOE6Uo7M/XRgoS5Zb/bq4WSLYw/i+25o/qDWsAKvz8cFfwV06jjg3ftN+3in6Ck/jdxVb9XEL65nvgtj2WPevOIiz/X+TWGo2kiCxl3u8BT1dvKOX8tFzzbvDrPfpzXRuTTxQtx7D4BSOATw8RVbmW0KzDx0v/i9Q8sQ8iTK+HvEnevgGJPRteK7W66oqFy7C8Osp8NVnlGpTWURqlA+nOTQn1T9CRirtxr0Vm8F2EnqbS+XJr/A5Z7Vg/mEWo0aTN6lfzOiagEVwEHqWwi/KKnH6l7gAXxb8WR2SzFzG62nDHqn54996lMXrubRH2GWaRNKvt3pAkWkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TDHUcINaKQO/dxxsND9HwdDMaY9Xh2McNuI7Q9AVcmY=;
 b=zIcwuqDoH7UsZLEOGZKDOU9wHC6Dfn63cL8qrpFR4drUJ+LKUD0fY4Brj7dFXQzmIAsSEuBJi0qxfno23Tjf5cU15SQe9k3BX9wLmGChR1aTYlaYtI7/9WYbOCMLYp0o9QLL3QY2L8gDPSNPYG6y9IQnhzVeRyhUsDsss0CAJgj/f7GwP/CwPSP2fZ+lnMi045t6KM8dVBX+a64SMiw0fkGDXUImEs8N2gPrBXd+jZHYnDSU4ElKJEgCyY9GCWGh7SUvljhDUuppYcfbvOS//UJpn0wDe+nzBdp/DIzk+KdSJMi3b+lAGNoKy94O8j4SW3FJ4vD1Q8OrqbXcJtPZ9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PA2P189MB2636.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:10 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:08 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 03/30] sqlite3: upgrade 3.54.1 -> 3.55.0
Date: Tue,  8 Dec 2026 12:25:33 +0100
Message-ID: <20261208112600.18869-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB9PR01CA0018.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::23) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PA2P189MB2636:EE_
X-MS-PublicTrafficType: Email
client-request-id: 41415625-1bc5-433d-be0c-384bdc92c341
request-id: b83237c3-c38c-4cdd-fc3f-08df551e0e2f
X-MS-Office365-Filtering-Correlation-Id: b83237c3-c38c-4cdd-fc3f-08df551e0e2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|260925022911599003|260925021911599003|56012099006|260925021311599003|10067099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|12006099003|11063799006;
X-Microsoft-Antispam-Message-Info: 0zLhuQoPDY6yW6/2wQBbWzAkIPpIHbD8HvJxfCHvnFQIHj6svvbse5tCDrP/U998qhMTtafh4HnZSOMrLBRYAOsAp1qrFcFk4ArEEikTWVCn5hyKsNGwx68SNPWrkeBrt2mbBDvlulu1q802kPlQrpNGNP+DQohr9YR//YVBVkkdJVlzrK3jn75xe5X2fUi1HAlvWuLIkq9k8KI//1FlxXPF24yPczYkhcQRxtIOb7qCmDd5GdBKU27wCUKy4F8eplTPz0VqMAuT/X/yda9uoKUuFD274frfzLzHieuB4k3avku5MsVLfHzhx6YPDsFnnhmTiz06Z69C1knhPn+aBg7tTL7Zrytbd2x1K5TySBT9pWSfGXgHmK0fWMIeGOSPnWcO4lMGVIQWnc+JDF0kS3zioqLE24UJzxUaHWz5mA6S8EtZ50R+s0drpDi6g+t8emCIDJY5VbM6yFMYNR8mkycImCLTXEC76EJhDVABYV02OWQnlpm/zbBDzamz5tAtSdrUczyRVZtwPQL3hzvjxoC3eFBhZ43Q5oXKuJpzOWs4KHE5QcM+KznN5WMAyXtWxTgmMMA6X5aGrVPnToWd2zguAOpEWHSJ5jauMmTHM4Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(56012099006)(260925021311599003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(12006099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NZkyUCuPrMHqUQcZjfi6l3511MzheaWss7U7J5JXwI30qS1zos6DhxOs23Oq?=
 =?us-ascii?Q?MCzNuotlO/bOweRWv9PMIPlQSiW52V2urMsV+FchPgfGbFYAypSC8wWWYN/3?=
 =?us-ascii?Q?FsucrPFG4uYtHXvx+QM+YyvQonS0RTq4CuDMPJ6GE1PW8+S/j4cKrJgA+ZFg?=
 =?us-ascii?Q?+OWD5qwyt/R6tROq8uZ4DO6JeZ+lIGhZJmM7LgiFOUMuo7aHq765UYRxPU5N?=
 =?us-ascii?Q?Mj3q6jKSenob20Q66ytBSNo9WoOvUfmTsZjK5sIcCy9DsEy05bslTKn8UQ7h?=
 =?us-ascii?Q?zEoRKKkYJ6LJCW5W7hyWzaLTVdq8ck/7JqMhMucS9HJjoyc7QYD9QxuKNN9D?=
 =?us-ascii?Q?jObrMwGnsJ+2RtsBjagLfz6Gg6F+8ti4qtNBp5WPOqu/qVRymRhS0nBY/GkI?=
 =?us-ascii?Q?Cq0QLRiyaChqNsIeuLQBkNDIy7gVrE1pw7LVsgLd8VbeyevfyXpuyCFWUcL1?=
 =?us-ascii?Q?usTpdvy2c6V5OV3P00w4mHDx4olqlDvaYZbGmqdvBdzbrw7kldOr35IsLPTY?=
 =?us-ascii?Q?K0NKzpZaIdBQfMWpuoiy/l7ZylynJHa/vXdM0xfMlG9wOmM7rWgNjyZoVHH8?=
 =?us-ascii?Q?ApbkVvJ1jddTiUDvqwupVqD1EUZIcF0dpiJIRwXMP/+xxnhRENCHe/BJZaVO?=
 =?us-ascii?Q?d9GQ49xMJsSWPSMlRhq9HON1MPhLsVv8TXoBuGjfDpBBTIVT0+sZBKOL7s7f?=
 =?us-ascii?Q?1yTDhmyjCJgDxGMEFLzYJ1QzoA3fhs9SfXBHqw2i/rO+7wL9djzj1MTy4iY+?=
 =?us-ascii?Q?fSQeJzLj0sUWTk0PSaBz1/2wBdoq0pFoizEKwfKNpWTIvFnBzTIvS7WxN9jy?=
 =?us-ascii?Q?BB5qRfuqg963aTpUStP+5mlOFJdRV3317ej768BfU39taRVT9/z6u92H/coD?=
 =?us-ascii?Q?TUV6bjE8Kx0L3hE1UJHXcaid5Ts0+F+sKTKf7QBKIjgek3Uxne06GXOyIaIT?=
 =?us-ascii?Q?BcwSifv+REzPpId2jkqf2k/jnGJ6uQznKcsqnMOS4U+CtTk9R9pPwPZGY/zb?=
 =?us-ascii?Q?/e2ml5mJ3Uqil0ci1pO9hplzW1V5dd5wtWFQek1fKJVAEGXA0u5ObARQD9Ac?=
 =?us-ascii?Q?ocB4uGMZFIyGTdGXMDriNz65vShtGGlNv23/ywSt1nYm+cgtuCWkPljkXGcK?=
 =?us-ascii?Q?BobvVY0Hx8GDi0Dz2b8+y5I5KmYnrGoG0KCQt2Q90p1LpzzGPW0rQ5EerY8D?=
 =?us-ascii?Q?813iHX5UJYzKm2ECbmh/sSHT9eq9N/5Kje/1rzLDURFdF0xUzsygMUU5HIOM?=
 =?us-ascii?Q?cjNCbpsdCypVOaDzU9QFTa47odeKIvBRkFQvJ2U7g+cEp7CMEIq5QxtKLhl6?=
 =?us-ascii?Q?oOPBKBDPN1jkPW4u+7cevmpGcPd1wxFdMTM7vV5qCv99ELhNwA13O96RgfMu?=
 =?us-ascii?Q?CjqDUXoyOqrVDo5UCdehIg0/eY6gymLJ9/XWcVIdiNx+oUYz6KBK4g/Zcbbv?=
 =?us-ascii?Q?eiTKHgIQ6p2TefeX0wIVdqqCdBzCMvqGMBgrxPQpi4QmYPna4wnBv79DQ5po?=
 =?us-ascii?Q?ZV5p8LVn5jRX1Sh18vaDOJbAHwTHDH19Gy2lrjFQ5JJmf5Iv7mtRH0yxq5Ff?=
 =?us-ascii?Q?JPK8d7pIIx+NYk3UdepdLs/1OmCCyRZNqHOhdevxUTTFKHO6cHvnwrqYanjC?=
 =?us-ascii?Q?iEMFFOnA2fDfATc6g/JpWwsmmLIDUiAaB/rmgXjAcjVlkWYExvO1cypR9VWP?=
 =?us-ascii?Q?uJNC4nR5pq5in/LMc45CD6ZAoB0X1Svg6h9ymbRGbP9rAqK7La1FgAIJBsBK?=
 =?us-ascii?Q?X8ev4RzJZw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: b83237c3-c38c-4cdd-fc3f-08df551e0e2f
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:08.9081
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b0uwp+QdscfIuT0EODKytxQfkLQabHCoH/tSH3IFA5jVtlxKZX99YCgMp8H9ymDuZ2+znWLSgEn9ruRXveX/wlOrApBUjP42dmzHtMytMJY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2P189MB2636
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252261
Content-Type: text/plain; charset="utf-8"

Add PACKAGECONFIG for the new --enable-rbu option (off by default).

ReleaseInfo: https://www.sqlite.org/releaselog/3_55_0.html

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../sqlite/sqlite3/0001-Add-option-to-disable-zlib.patch  | 8 ++++----
 .../sqlite/{sqlite3_3.54.1.bb =3D> sqlite3_3.55.0.bb}       | 3 ++-
 2 files changed, 6 insertions(+), 5 deletions(-)
 rename meta/recipes-support/sqlite/{sqlite3_3.54.1.bb =3D> sqlite3_3.55.0.=
bb} (96%)

diff --git a/meta/recipes-support/sqlite/sqlite3/0001-Add-option-to-disable=
-zlib.patch b/meta/recipes-support/sqlite/sqlite3/0001-Add-option-to-disabl=
e-zlib.patch
index 1aba204f6c4..623b1210854 100644
--- a/meta/recipes-support/sqlite/sqlite3/0001-Add-option-to-disable-zlib.p=
atch
+++ b/meta/recipes-support/sqlite/sqlite3/0001-Add-option-to-disable-zlib.p=
atch
@@ -1,4 +1,4 @@
-From 0e78981daf571069e1361592919a1140e895816c Mon Sep 17 00:00:00 2001
+From 8df48558fe48906d1553a3195caef3f461cec09e Mon Sep 17 00:00:00 2001
 From: Peter Marko <peter.marko@siemens.com>
 Date: Sun, 12 Oct 2025 23:32:46 +0200
 Subject: [PATCH] Add option to disable zlib
@@ -29,10 +29,10 @@ Upstream-Status: Inappropriate [oe-specific]
  1 file changed, 9 insertions(+), 1 deletion(-)
=20
 diff --git a/autosetup/sqlite-config.tcl b/autosetup/sqlite-config.tcl
-index 17c1315..940171c 100644
+index d2f07c2..ca98ecb 100644
 --- a/autosetup/sqlite-config.tcl
 +++ b/autosetup/sqlite-config.tcl
-@@ -292,6 +292,14 @@ proc sqlite-configure {buildMode configScript} {
+@@ -293,6 +293,14 @@ proc sqlite-configure {buildMode configScript} {
        }
      }
 =20
@@ -47,7 +47,7 @@ index 17c1315..940171c 100644
      # Options for ICU: International Components for Unicode
      icu {
        {*} {
-@@ -679,7 +687,7 @@ proc sqlite-check-common-system-deps {} {
+@@ -680,7 +688,7 @@ proc sqlite-check-common-system-deps {} {
      string.h strings.h \
      inttypes.h
 =20
diff --git a/meta/recipes-support/sqlite/sqlite3_3.54.1.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.55.0.bb
similarity index 96%
rename from meta/recipes-support/sqlite/sqlite3_3.54.1.bb
rename to meta/recipes-support/sqlite/sqlite3_3.55.0.bb
index af8158ed2d4..3d56ea9e124 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.54.1.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
@@ -22,7 +22,7 @@ B =3D "${WORKDIR}/build"
 SRC_URI =3D "http://www.sqlite.org/2026/sqlite-autoconf-${SQLITE_PV}.tar.g=
z"
 SRC_URI +=3D "file://0001-Add-option-to-disable-zlib.patch"
=20
-SRC_URI[sha256sum] =3D "926ef8d3eab93fbf6e06011901273eec076b25594a4e1cdadd=
50c987f4f6d64e"
+SRC_URI[sha256sum] =3D "1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6b=
fba9dfa74049e8"
=20
 UPSTREAM_CHECK_URI =3D "http://www.sqlite.org/"
 UPSTREAM_CHECK_REGEX =3D "releaselog/(?P<pver>(\d+[\.\-_]*)+)\.html"
@@ -39,6 +39,7 @@ PACKAGECONFIG[fts3] =3D "--enable-fts3,--disable-fts3"
 PACKAGECONFIG[fts4] =3D "--enable-fts4,--disable-fts4"
 PACKAGECONFIG[fts5] =3D "--enable-fts5,--disable-fts5"
 PACKAGECONFIG[rtree] =3D "--enable-rtree,--disable-rtree"
+PACKAGECONFIG[rbu] =3D "--enable-rbu,--disable-rbu"
 PACKAGECONFIG[session] =3D "--enable-session,--disable-session"
 PACKAGECONFIG[zlib] =3D "--enable-zlib,--disable-zlib,zlib"
 PACKAGECONFIG[dyn_ext] =3D "--enable-load-extension,--disable-load-extensi=
on"
