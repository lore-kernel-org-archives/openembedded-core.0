Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9787.1797597928077023596
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:45:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=po334Zt0;
 spf=pass (domain: est.tech, ip: 52.101.70.64, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DeWoRB3Ph/2VEm/43qxP5qX+Yl1oQlLsv2l7IYM6N7kXHYGIcYJumcshf8YRotyPPVmOg5IiX2rkehfgaFmtDizfL93w3t4FRHU9YsPh3nYuFMO3UDkb348y1KspcmNNxZTvBH6nyNPPpqBj0612H2eqNRg5wWb7NdK/BR5q1PMTv+1R7i12XQ9RGF294ADHcnEk7dheLTz3JJT76rDQ7asbIezLdLj1IrvXXVOcl/GykfXz65tMbje3CyBPelr7Hs2I8RUScrVYafB3L6BPQG9xw/GcFWl8b0K/dmUnpPQ1ntEB86NAGHEd5bhZFIQNXOQnaiX2+asRZCKc8F6E0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bResE5qTasxHVm3vG9xWZO/n5yujdh83BE6BQ1c4AhM=;
 b=Tlw4P4qHOCc47lKruZmpsAaKXYABIcmL/Ktx1LDxAGCfwuyUMjApAtVnoEMh1uy5B7YudG3DnVnHYpua8eTEqXXf+Gs+YW1a/xJ2uKjc9ISUVlByP/5yY4De080WPn/wtl4Gv+9TG5H9Rp+oEHiUrY6c1JpQdyjXKQwWkYCkdiRENKskqmQSdimP1JQADZ77WDrpQw9KgUDUDvTZ/NYm+PFjaU1PpPVcAXbFRAwobEPOEIjuyDneoN1x/3J3NlkpTwFluXDrNL8UVLq4lY5aH1DuJoopqKJif1+nq3bMc+qMODDK4fkE3Q4qczb6YYyAEaxK3Q0ccDkYJ9SPpoQg/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bResE5qTasxHVm3vG9xWZO/n5yujdh83BE6BQ1c4AhM=;
 b=po334Zt0bxJtgXxdNbLAVCxg27rHVKkSqCKYOY/+jtGguLip7i30rJMp7lEBqYENuLbqZ2Y/IB+VJlHN9C7pXuXgG9HH+0ochISOiexsgXrLyEJ3Co06IIF7LQH+Rn/M6gtdyKGLsl9RqGwA8zw0mMa1SBL0j5kQpX7OacD40ZUR2h0+BlyEFDX4vx1DWswBkK+ri5jFdLcdWCn5ksCb3Jf08HMJjJrFIwbqSAwO+tNuHybnoT0zBjLYe7QYI6z0TJOU6+2++tmgs0BQ2F0WjokQn5UQ/iigHlNv3P13sWYy6Jktwk3t764IhMUG6zD9QotmdVIEZH+QJXSy9hvOEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by BESP189MB885757.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 12:45:24 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:45:24 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 1/8] apr-util: upgrade 1.6.3 -> 1.6.6
Date: Fri, 18 Dec 2026 13:45:11 +0100
Message-ID: <20261218124518.54785-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO6P265CA0023.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ff::9) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|BESP189MB885757:EE_
X-MS-PublicTrafficType: Email
client-request-id: b2c26cc1-88f3-41ce-a97b-6eeb6bb98b1c
request-id: 067aa123-03d7-47ed-c23d-08df5d04c8ac
X-MS-Office365-Filtering-Correlation-Id: 067aa123-03d7-47ed-c23d-08df5d04c8ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261102123227099003|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: SXBfWWLuH7aCnHsoXD8yDiVaUnj3arBhF1WLORk2yJlwOVIs4ZXl0u7rd0ChhU9L/TbGURembaWmFsZrUglw5pil+0Hd3oRm3zOgl7WOBC2DpprGA85byZ6aZRDvw+T4QH1rbxm0r1B5WLxfjlU1eij2IWiOQvJuFc4+REXDWTty+lOjA737n4YA49F9RLwElf1e6D9g2+Kw92sYQbfin/6zxDXcCofLF+of0Ta0nuHAjS3JKRQ1KlSqP09nyA/cXrWiv+lQEQy/3iH8kDbqLWyK1gB4lJ/xt8t62ZqCyTddB8Zr03gGrsD+7LHgTjxnMVXeFR8oQyJs8HtsBMGZsenAMjziO4+A1q8OmDxGdTKMU3q8EPClhlBfuPBSIVDRA5gYS50XTYshNfDO4AkavF4pX/JfeIwTRAkAAV6llNEAGdHPsATmjLQ5FT9kO7iTNU+3+mUjBmG6/xVN0VfO9ax/Y7xY9w1gLDJptzvRm7PrxkgscuDqkf23vhFqb+eYvjDewaHNgJFsI03oSPfFQEQOs+E5rlOrhSjCk3BtlfPX/6T0seWPPk5fa3f46vDpfvLB7dnARQVHWBHhm5Azi9dcgmmNzO1Tz916Ia0DtYYnohLdU3MwfXM8PVV2yJeI
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aO26y7jLJm4BbTIEaZGcOubS2/mS+t4jTb/CMjJ/JuuNHfytVTkjdg0zSFeo?=
 =?us-ascii?Q?w2u2bMHhL7y9V6gY7MXrNTlQPo3Ma8GmoyTWreyc79oLNDCMw7yVbaDGQxHY?=
 =?us-ascii?Q?0FLyeJ/H6feKPgP0p/+8pmJjcUYGWbk2VrSMTNlnf+go6HRH5k2AKbPxoo/H?=
 =?us-ascii?Q?eeBD31VRyPbV+CgyZcWrXMOkCoiRY+cagbWM4HkbQEjMnWars7L6h/UJMqhA?=
 =?us-ascii?Q?JTVrMBoZaomiIymFFwsVD0LYfvJa9UlEZ60LqWxmE2ccdxEwsS+3hh2f4+uq?=
 =?us-ascii?Q?b3hqqs6FBExpRIdx0MOpeNcrtK58/qw6Ey/TqoM5tXE81z2jwxl3U+TvQGpd?=
 =?us-ascii?Q?S1gS/Mdrb7tyf/92whMWP9/gkhn+JMN1+XM60q17mWepMk07jGE365SH5nDx?=
 =?us-ascii?Q?C95Thw4BQYnX2opMdGki17ASB2m0LqqSKzAFda1RsdkBWiDmIDWPXVof0lpg?=
 =?us-ascii?Q?oGaaBffFyJ3XY6VrN2HIZefNVMzR4JdlxXxytTwEZnmCfcalep5RS3JAPbr7?=
 =?us-ascii?Q?W8hQfRZMZpY7u1NbGmRUYOImwMjY5++BwGmIYTKgKtoLarY1hML3ZVk011Cb?=
 =?us-ascii?Q?x7j2Yb7dAL+gwpWWt9WKMuTiG4fgpGbQoOQceeg7jUt8vGs2jphzgndmhCLu?=
 =?us-ascii?Q?uU9uBso7Hhit3gzn3h1A/SMPybsacOZVjYOCxKuyZyklHPm6ZT7bf8/tT2Vn?=
 =?us-ascii?Q?ppaSX1m4znfQ+co+OxS6EQDN4vw3vEy+3nahLoJjTFcgHrg8uHQohHVbRqee?=
 =?us-ascii?Q?m06YPgw1EputYyP4pnUQ90SkwMi5eWQ8+ek/1vgF9H1AgwyTAzJ4pqdi55/c?=
 =?us-ascii?Q?3KNSpgVZeJyyEEwjKDPo6vdpVvCKfQTaLtTH6VxlptWqdXHtI6WSynJCJi3U?=
 =?us-ascii?Q?EbEgAqfEt47yxJdbe+NkTTEGm5AKgu7QR6CLfzi819H+TnQBiiets6dJmVgY?=
 =?us-ascii?Q?es8adAGuYTAsF3l2DmWMGFMY8lb8J2tvLVLR13QbbswlGtpj5I8PSCOtIlWp?=
 =?us-ascii?Q?idbw9nG7HkresXJO76oIwxyHMPszNWzEk0SQZBpnftzZFb8Qq1GWJBhFcmT1?=
 =?us-ascii?Q?kmqZ611pD2sNQLCI3uebI+AEonqoRyp0YjI7XUxQg6GhziO6OKMxwnxEImYH?=
 =?us-ascii?Q?wCUxc0fTepg1numtFWwPiUB3YZQWGQVx+JDQLNDsak+Snhj5xcCXiBbYy9w/?=
 =?us-ascii?Q?pcT1XNwKYAm9u0k6aNNVTD/vmGjf3ATjcBDmcGnhNb89qGvfZ67hF+gdt50I?=
 =?us-ascii?Q?5DZ51mWWn0q1A/BlOc5Pv/zCay8pp8mIJf/TIb4oXIIPzz+uG4WBR2ZmAx0H?=
 =?us-ascii?Q?hPBDnWMgreSrvKyLQ8zCVMscndvxQr+u9vk0AzuQUNGWK4wcLyapGRwzKwCD?=
 =?us-ascii?Q?uMofx22hIXmtlnEQ2ddgZDHMH69UzLvZeEkIB1MbBFnrr/fDRn7Hr1x9xM3x?=
 =?us-ascii?Q?0Ecm9vzH5mwemOthbxI2m6XjgcDWp2oL5wUPc069x1JyI/RnC9vyrVyfTE9Z?=
 =?us-ascii?Q?fzJMGWYpYg6o0L9iMEuWxKvckK4K618Kr9u2aejOTuGrDexpOxbp8Jz0nqVx?=
 =?us-ascii?Q?vwX/RftJsObQ4/Rw7bdorvh4I4+bC8VGQLox4k1xlH5Xtl/FYhGnsEtWNreu?=
 =?us-ascii?Q?CSnf1YdRH5+QUHCAtoGxxYtFzOrxJR0XKcRUw1w8Ib0d26rBcLlZRFaTx1zt?=
 =?us-ascii?Q?Tq+URfShgu+31gaGaaTRemkXTe86n/Rprkk45bLg9GFRsga96uIKwLte4IeG?=
 =?us-ascii?Q?sQXQV8QN6g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 067aa123-03d7-47ed-c23d-08df5d04c8ac
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:45:24.1126
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ww5dLbkdsMSyTza2/oKt2ZPF2ozReqkXdWN2aMRQGZ7MeaT9xSS1N5pRaDznlyQPRj39h7bL4/bGqOJ+hCkfxCgXGbnCQCocKQH3x4fpwa8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESP189MB885757
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:45:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253292
Content-Type: text/plain; charset="utf-8"

Drop patches included in the release:
  - 0001-test_transformation-Check-if-transform-is-supported-.patch
  - CVE-2025-49506.patch
  - CVE-2026-32327-dependent.patch
  - CVE-2026-32327.patch
  - CVE-2026-34501.patch
  - CVE-2026-34502_p1.patch
  - CVE-2026-34502_p2.patch

Drop CVE_STATUS for CVE-2026-34191, which is fixed in 1.6.4.
Refresh remaining patches.

Release information: [1]

Changes with APR-util 1.6.6

  *) Fix crypto/apr_passwd.c compilation errors on older systems. PR 70283.

  *) Fix crashes in apr_crypto_get_block_key_types() with default cmake
     builds on Windows. PR 70260.

Changes with APR-util 1.6.5

  *) Fix oracle DBD compilation errors introduced in 1.6.4. PR 70170.

Changes with APR-util 1.6.4

  *) SECURITY: CVE-2026-34502: Heap buffer overflow in APR memcached client
  *) SECURITY: CVE-2026-34501: Heap buffer overflow in APR redis client
  *) SECURITY: CVE-2026-34191: SQL Injection in apr_dbd_oracle
  *) SECURITY: CVE-2026-32327: apr-util XML stack recursion crash
  *) SECURITY: CVE-2025-49506: apr_password_validate() vulnerable to
     timing attack
  *) apr_brigade: Don't split the final LF in apr_brigade_split_line() to
     avoid producing an empty bucket. PR 64273
  *) apr_brigade: Metadata buckets are now ignored in
     apr_brigade_split_line, apr_brigade_flatten and apr_brigade_to_iovec,
     fixing possible undefined behaviour. PR 68278
  *) apr_crypto_openssl: Compatibility with OpenSSL 3.
  *) apr_crypto_openssl: use OPENSSL_init_crypto() to initialise OpenSSL
     on versions 1.1+.
  *) apr_memcache: Fix name lookup to allow IPv6 as well as IPv4.
  *) configure: Fix Berkeley DB detection with compilers enforcing strict
     C99 compliance. PR 66396.

[1] https://github.com/apache/apr-util/blob/1.6.6/CHANGES

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...ion-Check-if-transform-is-supported-.patch |   37 -
 .../apr/apr-util/CVE-2025-49506.patch         |  310 ---
 .../apr-util/CVE-2026-32327-dependent.patch   |   34 -
 .../apr/apr-util/CVE-2026-32327.patch         | 2162 -----------------
 .../apr/apr-util/CVE-2026-34501.patch         |  128 -
 .../apr/apr-util/CVE-2026-34502_p1.patch      |  106 -
 .../apr/apr-util/CVE-2026-34502_p2.patch      |   38 -
 .../apr/apr-util/configfix.patch              |   20 +-
 .../{apr-util_1.6.3.bb =3D> apr-util_1.6.6.bb}  |   11 +-
 9 files changed, 15 insertions(+), 2831 deletions(-)
 delete mode 100644 meta/recipes-support/apr/apr-util/0001-test_transformat=
ion-Check-if-transform-is-supported-.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2025-49506.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-32327-depend=
ent.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-32327.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-34501.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-34502_p1.pat=
ch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-34502_p2.pat=
ch
 rename meta/recipes-support/apr/{apr-util_1.6.3.bb =3D> apr-util_1.6.6.bb}=
 (86%)

diff --git a/meta/recipes-support/apr/apr-util/0001-test_transformation-Che=
ck-if-transform-is-supported-.patch b/meta/recipes-support/apr/apr-util/000=
1-test_transformation-Check-if-transform-is-supported-.patch
deleted file mode 100644
index 261b78736f..0000000000
--- a/meta/recipes-support/apr/apr-util/0001-test_transformation-Check-if-t=
ransform-is-supported-.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 3a97f58cfb40fc1911bbfd067e8457a472613d75 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Tue, 18 Apr 2023 22:58:00 -0700
-Subject: [PATCH] test_transformation: Check if transform is supported befo=
re
- using it
-
-This helps in excluding these tests on systems where these are not
-available e.g. musl
-
-Upstream-Status: Submitted [https://bz.apache.org/bugzilla/show_bug.cgi?id=
=3D66570]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- test/testxlate.c | 8 ++++++--
- 1 file changed, 6 insertions(+), 2 deletions(-)
-
-diff --git a/test/testxlate.c b/test/testxlate.c
-index 6981eff..de00fa4 100644
---- a/test/testxlate.c
-+++ b/test/testxlate.c
-@@ -116,8 +116,12 @@ static void test_transformation(abts_case *tc, void *=
data)
-     }
-=20
-     /* 4. Transformation using charset aliases */
--    one_test(tc, "UTF-8", "UTF-7", test_utf8, test_utf7, p);
--    one_test(tc, "UTF-7", "UTF-8", test_utf7, test_utf8, p);
-+    if (is_transform_supported(tc, "UTF-8", "UTF-7", p)) {
-+        one_test(tc, "UTF-8", "UTF-7", test_utf8, test_utf7, p);
-+    }
-+    if (is_transform_supported(tc, "UTF-7", "UTF-8", p)) {
-+        one_test(tc, "UTF-7", "UTF-8", test_utf7, test_utf8, p);
-+    }
- }
-=20
- #endif /* APR_HAS_XLATE */
---=20
-2.40.0
-
diff --git a/meta/recipes-support/apr/apr-util/CVE-2025-49506.patch b/meta/=
recipes-support/apr/apr-util/CVE-2025-49506.patch
deleted file mode 100644
index 0ab5cf0648..0000000000
--- a/meta/recipes-support/apr/apr-util/CVE-2025-49506.patch
+++ /dev/null
@@ -1,310 +0,0 @@
-From f77a20761cb15686f8d4de5b5eafc534ae24b19e Mon Sep 17 00:00:00 2001
-From: Eric Covener <covener@apache.org>
-Date: Mon, 3 Aug 2026 12:10:13 +0000
-Subject: [PATCH] Merge r1936804 from aprutil 1.7.x:
-
-use timing safe comparison
-
-Submitted By: ylavic
-Reviewed By: ylavic, rpluem, covener
-
-
-
-
-git-svn-id: https://svn.apache.org/repos/asf/apr/apr-util/branches/1.6.x@1=
936805 13f79535-47bb-0310-9956-ffa450edef68
-
-CVE: CVE-2025-49506
-Upstream-Status: Backport [https://github.com/apache/apr-util/commit/f77a2=
0761cb15686f8d4de5b5eafc534ae24b19e]
-
-(cherry picked from commit f77a20761cb15686f8d4de5b5eafc534ae24b19e)
-Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
----
- crypto/apr_crypto.c |  60 +++++++++++++++++---
- crypto/apr_passwd.c | 135 ++++++++++++++++++++++++++++++++++++++++----
- 2 files changed, 176 insertions(+), 19 deletions(-)
-
-diff --git a/crypto/apr_crypto.c b/crypto/apr_crypto.c
-index 9ba190ef..ca3f0887 100644
---- a/crypto/apr_crypto.c
-+++ b/crypto/apr_crypto.c
-@@ -21,6 +21,7 @@
- #include "apu.h"
- #include "apr_pools.h"
- #include "apr_dso.h"
-+#include "apr_version.h"
- #include "apr_strings.h"
- #include "apr_hash.h"
- #include "apr_thread_mutex.h"
-@@ -173,19 +174,64 @@ APU_DECLARE(apr_status_t) apr_crypto_memzero(void *b=
uffer, apr_size_t size)
-     return APR_SUCCESS;
- }
-=20
-+/* Borrow this from APR-1.8 if not available */
-+#if !APR_VERSION_AT_LEAST(1,8,0)
-+
-+/* A volatile variable which is always zero but allows to block the compi=
ler
-+ * from optimizing or eliding code using it. Volatile forces the compiler=
 to
-+ * emit a memory load for which no value can be assumed, so for instance =
an
-+ * add/sub/xor/or with "optblocker" is a noop that will hide the result t=
o
-+ * the optimizer.
-+ */
-+static volatile const apr_uint32_t optblocker;
-+
-+/* Return whether x is not zero, with no branching controlled by x.
-+ *
-+ * Taken from the cryptoint library (public domain) by D. J. Bernstein,
-+ * which provides timing attacks safe integer operations/primitives.
-+ * Code:
-+ *   https://lib.mceliece.org/libmceliece-20250507/cryptoint/crypto_uint3=
2.h
-+ * Paper:
-+ *   https://cr.yp.to/papers/cryptoint-20250424.pdf
-+ */
-+#if __has_attribute(always_inline)
-+__attribute__((always_inline))
-+#endif
-+static APR_INLINE int test_nonzero_timingsafe(apr_uint32_t x)
-+{
-+    x |=3D -x; /* sets the most significant bit unless x =3D=3D 0 */
-+
-+    /* shift bit 31 (MSB) to bit 0 */
-+    x >>=3D 32-6;      /* keep 6 bits */
-+    x +=3D optblocker; /* lose the optimizer */
-+    x >>=3D 5;         /* keep the (original) MSB only */
-+
-+    /* x is now 0 or 1 */
-+    return x & INT_MAX;
-+}
-+
-+#endif /* !APR_VERSION_AT_LEAST(1,8,0) */
-+
- APU_DECLARE(int) apr_crypto_equals(const void *buf1, const void *buf2,
-                                    apr_size_t size)
- {
--    const unsigned char *p1 =3D buf1;
--    const unsigned char *p2 =3D buf2;
--    unsigned char diff =3D 0;
--    apr_size_t i;
-+#if APR_VERSION_AT_LEAST(1,8,0)
-+    return apr_memeq_timingsafe(buf1, buf2, size);
-+#else
-+    apr_uint32_t diff =3D 0;
-+    volatile apr_size_t count =3D size; /* prevent loop unrolling */
-+    apr_size_t i =3D 0;
-=20
--    for (i =3D 0; i < size; ++i) {
--        diff |=3D p1[i] ^ p2[i];
-+    for (; i < count; ++i) {
-+        const unsigned char c1 =3D ((volatile const unsigned char *)buf1)=
[i];
-+        const unsigned char c2 =3D ((volatile const unsigned char *)buf2)=
[i];
-+
-+        diff |=3D c1 ^ c2; /* sets diff to non-zero whenever c1 !=3D c2 *=
/
-     }
-=20
--    return 1 & ((diff - 1) >> 8);
-+    /* (diff =3D=3D 0) <=3D> (diff !=3D 0) ^ 1 */
-+    return test_nonzero_timingsafe(diff) ^ 1;
-+#endif
- }
-=20
- APU_DECLARE(apr_status_t) apr_crypto_get_driver(
-diff --git a/crypto/apr_passwd.c b/crypto/apr_passwd.c
-index c961de2b..74b5fc17 100644
---- a/crypto/apr_passwd.c
-+++ b/crypto/apr_passwd.c
-@@ -14,6 +14,7 @@
-  * limitations under the License.
-  */
-=20
-+#include "apr_version.h"
- #include "apr_strings.h"
- #include "apr_md5.h"
- #include "apr_lib.h"
-@@ -39,6 +40,111 @@
-=20
- static const char * const apr1_id =3D "$apr1$";
-=20
-+#if APR_VERSION_AT_LEAST(1,8,0)
-+
-+#define streq_timingsafe    apr_streq_timingsafe
-+#define strneq_timingsafe   apr_strneq_timingsafe
-+
-+#else /* borrow code from APR-1.8 if not available */
-+
-+/* A volatile variable which is always zero but allows to block the compi=
ler
-+ * from optimizing or eliding code using it. Volatile forces the compiler=
 to
-+ * emit a memory load for which no value can be assumed, so for instance =
an
-+ * add/sub/xor/or with "optblocker" is a noop that will hide the result t=
o
-+ * the optimizer.
-+ */
-+static volatile const apr_uint32_t optblocker;
-+
-+/* Return whether x is not zero, with no branching controlled by x.
-+ *
-+ * Taken from the cryptoint library (public domain) by D. J. Bernstein,
-+ * which provides timing attacks safe integer operations/primitives.
-+ * Code:
-+ *   https://lib.mceliece.org/libmceliece-20250507/cryptoint/crypto_uint3=
2.h
-+ * Paper:
-+ *   https://cr.yp.to/papers/cryptoint-20250424.pdf
-+ */
-+#if __has_attribute(always_inline)
-+__attribute__((always_inline))
-+#endif
-+static APR_INLINE int test_nonzero_timingsafe(apr_uint32_t x)
-+{
-+    x |=3D -x; /* sets the most significant bit unless x =3D=3D 0 */
-+
-+    /* shift bit 31 (MSB) to bit 0 */
-+    x >>=3D 32-6;      /* keep 6 bits */
-+    x +=3D optblocker; /* lose the optimizer */
-+    x >>=3D 5;         /* keep the (original) MSB only */
-+
-+    /* x is now 0 or 1 */
-+    return x & INT_MAX;
-+}
-+
-+static int streq_timingsafe(const char *sec1, const char *str2)
-+{
-+    apr_uint32_t diff =3D 0;
-+    apr_size_t i1 =3D 0, i2 =3D 0;
-+
-+    for (;; ++i2) {
-+        const unsigned char c1 =3D ((volatile const unsigned char *)sec1)=
[i1];
-+        const unsigned char c2 =3D ((volatile const unsigned char *)str2)=
[i2];
-+
-+        diff |=3D c1 ^ c2; /* sets diff to non-zero whenever c1 !=3D c2 *=
/
-+
-+        /* Not a shortest/longest match because an attacker would usually=
 know
-+         * one of the strings and could then determine the length of the =
other.
-+         * So assume only sec1 and its length are secret and stop the loo=
p at
-+         * the end of str2. If sec1 is shorter than str2 the loop will co=
ntinue
-+         * by comparing the rest of str2 with the trailing NUL byte of se=
c1.
-+         * In any case since the diff above is computed up to and includi=
ng a
-+         * NUL byte, only the same content and length will raise match.
-+         */
-+        if (!c2) {
-+            break;
-+        }
-+
-+        /* Don't go above sec1's NUL byte */
-+        i1 +=3D test_nonzero_timingsafe(c1);
-+    }
-+
-+    /* (diff =3D=3D 0) <=3D> (diff !=3D 0) ^ 1 */
-+    return test_nonzero_timingsafe(diff) ^ 1;
-+}
-+
-+static int strneq_timingsafe(const char *sec1, const char *str2, apr_size=
_t n)
-+{
-+    apr_uint32_t diff =3D 0;
-+    volatile apr_size_t count =3D n; /* prevent loop unrolling */
-+    apr_size_t i1 =3D 0, i2 =3D 0;
-+
-+    for (; i2 < count; ++i2) {
-+        const unsigned char c1 =3D ((volatile const unsigned char *)sec1)=
[i1];
-+        const unsigned char c2 =3D ((volatile const unsigned char *)str2)=
[i2];
-+
-+        diff |=3D c1 ^ c2; /* sets diff to non-zero whenever c1 !=3D c2 *=
/
-+
-+        /* Not a shortest/longest match because an attacker would usually=
 know
-+         * one of the strings and could then determine the length of the =
other.
-+         * So assume only sec1 and its length are secret and stop the loo=
p at
-+         * the end of str2. If sec1 is shorter than str2 the loop will co=
ntinue
-+         * by comparing the rest of str2 with the trailing NUL byte of se=
c1.
-+         * In any case since the diff above is computed up to and includi=
ng a
-+         * NUL byte, only the same content and length will raise match.
-+         */
-+        if (!c2) {
-+            break;
-+        }
-+
-+        /* Don't go above sec1's NUL byte */
-+        i1 +=3D test_nonzero_timingsafe(c1);
-+    }
-+
-+    /* (diff =3D=3D 0) <=3D> (diff !=3D 0) ^ 1 */
-+    return test_nonzero_timingsafe(diff) ^ 1;
-+}
-+
-+#endif /* APR_VERSION_AT_LEAST(1,8,0) */
-+
- #if !defined(WIN32) && !defined(BEOS) && !defined(NETWARE)
- #if defined(APU_CRYPT_THREADSAFE) || !APR_HAS_THREADS || \
-     defined(CRYPT_R_CRYPTD) || defined(CRYPT_R_STRUCT_CRYPT_DATA)
-@@ -86,28 +192,33 @@ APU_DECLARE(apr_status_t) apr_password_validate(const=
 char *passwd,
- #if !CRYPT_MISSING
-     char *crypt_pw;
- #endif
--    if (hash[0] =3D=3D '$'
--        && hash[1] =3D=3D '2'
--        && (hash[2] =3D=3D 'a' || hash[2] =3D=3D 'y')
--        && hash[3] =3D=3D '$') {
-+
-+    if ((strneq_timingsafe(hash, "$2a$", 4) | /* test both */
-+         strneq_timingsafe(hash, "$2y$", 4))) {
-+        /*
-+         * The hash was created using [apr_]bcrypt encoding.
-+         */
-         if (_crypt_blowfish_rn(passwd, hash, sample, sizeof(sample)) =3D=
=3D NULL)
-             return APR_FROM_OS_ERROR(errno);
-     }
--    else if (!strncmp(hash, apr1_id, strlen(apr1_id))) {
-+    else if (strneq_timingsafe(hash, apr1_id, strlen(apr1_id))) {
-         /*
-          * The hash was created using our custom algorithm.
-          */
-         apr_md5_encode(passwd, hash, sample, sizeof(sample));
-     }
--    else if (!strncmp(hash, APR_SHA1PW_ID, APR_SHA1PW_IDLEN)) {
--         apr_sha1_base64(passwd, (int)strlen(passwd), sample);
-+    else if (strneq_timingsafe(hash, APR_SHA1PW_ID, APR_SHA1PW_IDLEN)) {
-+        /*
-+         * The hash is a (naked) SHA1.
-+         */
-+        apr_sha1_base64(passwd, (int)strlen(passwd), sample);
-     }
-     else {
-         /*
-          * It's not our algorithm, so feed it to crypt() if possible.
-          */
- #if CRYPT_MISSING
--        return (strcmp(passwd, hash) =3D=3D 0) ? APR_SUCCESS : APR_EMISMA=
TCH;
-+        return streq_timingsafe(hash, passwd) ? APR_SUCCESS : APR_EMISMAT=
CH;
- #elif defined(CRYPT_R_CRYPTD)
-         apr_status_t rv;
-         CRYPTD *buffer =3D malloc(sizeof(*buffer));
-@@ -118,7 +229,7 @@ APU_DECLARE(apr_status_t) apr_password_validate(const =
char *passwd,
-         if (!crypt_pw)
-             rv =3D APR_EMISMATCH;
-         else
--            rv =3D (strcmp(crypt_pw, hash) =3D=3D 0) ? APR_SUCCESS : APR_=
EMISMATCH;
-+            rv =3D streq_timingsafe(hash, crypt_pw) ? APR_SUCCESS : APR_E=
MISMATCH;
-         free(buffer);
-         return rv;
- #elif defined(CRYPT_R_STRUCT_CRYPT_DATA)
-@@ -149,7 +260,7 @@ APU_DECLARE(apr_status_t) apr_password_validate(const =
char *passwd,
-         if (!crypt_pw)
-             rv =3D APR_EMISMATCH;
-         else
--            rv =3D (strcmp(crypt_pw, hash) =3D=3D 0) ? APR_SUCCESS : APR_=
EMISMATCH;
-+            rv =3D streq_timingsafe(hash, crypt_pw) ? APR_SUCCESS : APR_E=
MISMATCH;
-         free(buffer);
-         return rv;
- #else
-@@ -173,14 +284,14 @@ APU_DECLARE(apr_status_t) apr_password_validate(cons=
t char *passwd,
-                 rv =3D APR_EMISMATCH;
-             }
-             else {
--                rv =3D (strcmp(crypt_pw, hash) =3D=3D 0) ? APR_SUCCESS : =
APR_EMISMATCH;
-+                rv =3D streq_timingsafe(hash, crypt_pw) ? APR_SUCCESS : A=
PR_EMISMATCH;
-             }
-             crypt_mutex_unlock();
-             return rv;
-         }
- #endif
-     }
--    return (strcmp(sample, hash) =3D=3D 0) ? APR_SUCCESS : APR_EMISMATCH;
-+    return streq_timingsafe(hash, sample) ? APR_SUCCESS : APR_EMISMATCH;
- }
-=20
- static const char * const bcrypt_id =3D "$2y$";
diff --git a/meta/recipes-support/apr/apr-util/CVE-2026-32327-dependent.pat=
ch b/meta/recipes-support/apr/apr-util/CVE-2026-32327-dependent.patch
deleted file mode 100644
index c3c570f407..0000000000
--- a/meta/recipes-support/apr/apr-util/CVE-2026-32327-dependent.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From dba5d434dba0547478f411d6fa068766455446ce Mon Sep 17 00:00:00 2001
-From: Joe Orton <jorton@apache.org>
-Date: Tue, 19 Dec 2023 11:20:33 +0000
-Subject: [PATCH] Merge r1914772 from 1.7.x:
-
-* test/testutil.h: Define APR_ASSERT_SUCCESS for compatibility
-  with apr trunk.
-
-
-
-git-svn-id: https://svn.apache.org/repos/asf/apr/apr-util/branches/1.6.x@1=
914774 13f79535-47bb-0310-9956-ffa450edef68
-
-CVE: CVE-2026-32327
-Upstream-Status: Backport [https://github.com/apache/apr-util/commit/dba5d=
434dba0547478f411d6fa068766455446ce]
-
-(cherry picked from commit dba5d434dba0547478f411d6fa068766455446ce)
-Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
----
- test/testutil.h | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/test/testutil.h b/test/testutil.h
-index eaa7e759..4c5e30b8 100644
---- a/test/testutil.h
-+++ b/test/testutil.h
-@@ -40,6 +40,8 @@ extern apr_pool_t *p;
- /* Assert that RV is an APR_SUCCESS value; else fail giving strerror
-  * for RV and CONTEXT message. */
- void apr_assert_success(abts_case* tc, const char *context, apr_status_t =
rv);
-+#define APR_ASSERT_SUCCESS(tc, ctxt, rv) \
-+             apr_assert_success(tc, ctxt, rv)
-=20
- void apr_assert_failure(abts_case* tc, const char *context,
-                         apr_status_t rv, int lineno);
diff --git a/meta/recipes-support/apr/apr-util/CVE-2026-32327.patch b/meta/=
recipes-support/apr/apr-util/CVE-2026-32327.patch
deleted file mode 100644
index a0c4004709..0000000000
--- a/meta/recipes-support/apr/apr-util/CVE-2026-32327.patch
+++ /dev/null
@@ -1,2162 +0,0 @@
-From 414e12e427c89f135d8ee66ab1203feffd3e2bd8 Mon Sep 17 00:00:00 2001
-From: Joe Orton <jorton@apache.org>
-Date: Mon, 3 Aug 2026 12:34:32 +0000
-Subject: [PATCH] Merge r1936807 from 1.7.x:
-
-limit XML processing depth
-
-Submitted By: jorton
-Reviewed By: jorton, jfclere, ivan
-
-
-git-svn-id: https://svn.apache.org/repos/asf/apr/apr-util/branches/1.6.x@1=
936815 13f79535-47bb-0310-9956-ffa450edef68
-
-CVE: CVE-2026-32327
-Upstream-Status: Backport [https://github.com/apache/apr-util/commit/414e1=
2e427c89f135d8ee66ab1203feffd3e2bd8]
-
-(cherry picked from commit 414e12e427c89f135d8ee66ab1203feffd3e2bd8)
-Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
----
- CMakeLists.txt        |    3 +
- test/data/nesting.xml | 2001 +++++++++++++++++++++++++++++++++++++++++
- test/testxml.c        |   32 +
- xml/apr_xml.c         |   21 +-
- 4 files changed, 2056 insertions(+), 1 deletion(-)
- create mode 100644 test/data/nesting.xml
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index fcbfc582..65b9194d 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -288,6 +288,9 @@ IF(APR_BUILD_TESTAPR)
-   EXECUTE_PROCESS(COMMAND ${CMAKE_COMMAND} -E copy_if_different=20
-                   ${PROJECT_SOURCE_DIR}/test/data/billion-laughs.xml
-                   ${PROJECT_BINARY_DIR}/data/billion-laughs.xml)
-+  EXECUTE_PROCESS(COMMAND ${CMAKE_COMMAND} -E copy_if_different=20
-+                  ${PROJECT_SOURCE_DIR}/test/data/nesting.xml
-+                  ${PROJECT_BINARY_DIR}/data/nesting.xml)
-=20
-   IF(TEST_STATIC_LIBS)
-     SET(whichapr    aprutil-1)
-diff --git a/test/data/nesting.xml b/test/data/nesting.xml
-new file mode 100644
-index 00000000..a4efda86
---- /dev/null
-+++ b/test/data/nesting.xml
-@@ -0,0 +1,2001 @@
-+<?xml version=3D"1.0"?>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+<n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-+</n>
-diff --git a/test/testxml.c b/test/testxml.c
-index eed10672..5284f888 100644
---- a/test/testxml.c
-+++ b/test/testxml.c
-@@ -20,6 +20,10 @@
- #include "abts.h"
- #include "testutil.h"
-=20
-+#ifndef APR_XML_MAX_DEPTH
-+#define APR_XML_MAX_DEPTH 256
-+#endif
-+
- static apr_status_t create_dummy_file_error(abts_case *tc, apr_pool_t *p,
-                                             apr_file_t **fd)
- {
-@@ -166,6 +170,33 @@ static void test_billion_laughs(abts_case *tc, void *=
data)
-     apr_file_close(fd);
- }
-=20
-+static void test_nesting_limit(abts_case *tc, void *data)
-+{
-+    apr_file_t *fd;
-+    apr_xml_parser *parser =3D NULL;
-+    apr_xml_doc *doc;
-+    apr_status_t rv;
-+    char errbuf[256], *err;
-+
-+    rv =3D apr_file_open(&fd, "data/nesting.xml",
-+                       APR_FOPEN_READ, 0, p);
-+    APR_ASSERT_SUCCESS(tc, "open nesting.xml", rv);
-+
-+    rv =3D apr_xml_parse_file(p, &parser, &doc, fd, 2000);
-+    ABTS_TRUE(tc, rv !=3D APR_SUCCESS);
-+
-+    if (parser) {
-+        err =3D apr_xml_parser_geterror(parser, errbuf, sizeof errbuf);
-+        ABTS_STR_EQUAL(tc,
-+                       "The maximum element nesting limit "
-+                       "(" APR_STRINGIFY(APR_XML_MAX_DEPTH) ")"
-+                       " was exceeded.",
-+                       err);
-+    }
-+
-+    apr_file_close(fd);
-+}
-+
- static void test_CVE_2009_3720_alpha(abts_case *tc, void *data)
- {
-     apr_xml_parser *xp;
-@@ -198,6 +229,7 @@ abts_suite *testxml(abts_suite *suite)
-=20
-     abts_run_test(suite, test_xml_parser, NULL);
-     abts_run_test(suite, test_billion_laughs, NULL);
-+    abts_run_test(suite, test_nesting_limit, NULL);
-     abts_run_test(suite, test_CVE_2009_3720_alpha, NULL);
-     abts_run_test(suite, test_CVE_2009_3720_beta, NULL);
-=20
-diff --git a/xml/apr_xml.c b/xml/apr_xml.c
-index 2685a9a5..a2535f98 100644
---- a/xml/apr_xml.c
-+++ b/xml/apr_xml.c
-@@ -61,12 +61,19 @@ struct apr_xml_parser {
-     int error;			/* an error has occurred */
- #define APR_XML_ERROR_EXPAT             1
- #define APR_XML_ERROR_PARSE_DONE        2
--/* also: public APR_XML_NS_ERROR_* values (if any) */
-+#define APR_XML_ERROR_DEPTH_LIMIT       3
-=20
-+/* also: public APR_XML_NS_ERROR_* values (if any) */
-+    /** depth of element tree. */
-+    unsigned int depth;
-     XML_Parser xp;              /* the actual (Expat) XML parser */
-     enum XML_Error xp_err;      /* stored Expat error code */
- };
-=20
-+#ifndef APR_XML_MAX_DEPTH
-+#define APR_XML_MAX_DEPTH 256
-+#endif
-+
- /* struct for scoping namespace declarations */
- typedef struct apr_xml_ns_scope {
-     const char *prefix;		/* prefix used for this ns */
-@@ -154,6 +161,11 @@ static void start_handler(void *userdata, const char =
*name, const char **attrs)
-     if (parser->error)
- 	return;
-=20
-+    if (++parser->depth > APR_XML_MAX_DEPTH) {
-+        parser->error =3D APR_XML_ERROR_DEPTH_LIMIT;
-+        return;
-+    }
-+
-     elem =3D apr_pcalloc(parser->p, sizeof(*elem));
-=20
-     /* prep the element */
-@@ -327,6 +339,8 @@ static void end_handler(void *userdata, const char *na=
me)
-     if (parser->error)
- 	return;
-=20
-+    parser->depth--;
-+
-     /* pop up one level */
-     parser->cur_elem =3D parser->cur_elem->parent;
- }
-@@ -499,6 +513,11 @@ APU_DECLARE(char *) apr_xml_parser_geterror(apr_xml_p=
arser *parser,
-                             XML_ErrorString(parser->xp_err), parser->xp_e=
rr);
-         return errbuf;
-=20
-+    case APR_XML_ERROR_DEPTH_LIMIT:
-+        msg =3D "The maximum element nesting limit ("
-+            APR_STRINGIFY(APR_XML_MAX_DEPTH) ") was exceeded.";
-+        break;
-+
-     case APR_XML_ERROR_PARSE_DONE:
-         msg =3D "The parser is not active.";
-         break;
diff --git a/meta/recipes-support/apr/apr-util/CVE-2026-34501.patch b/meta/=
recipes-support/apr/apr-util/CVE-2026-34501.patch
deleted file mode 100644
index 0056e62171..0000000000
--- a/meta/recipes-support/apr/apr-util/CVE-2026-34501.patch
+++ /dev/null
@@ -1,128 +0,0 @@
-From e8f36bd5f1cc1c82bed1ae52d5699a4c610251c2 Mon Sep 17 00:00:00 2001
-From: Eric Covener <covener@apache.org>
-Date: Mon, 3 Aug 2026 12:28:37 +0000
-Subject: [PATCH] Merge r1936809 from aprutil 1.7.x:
-
-Merge r1936808 from apr trunk:
-
-apr_redis error checking
-
-Submitted By: jfclere
-Reviewed By: jfclere, jorton, covener
-
-
-
-
-
-git-svn-id: https://svn.apache.org/repos/asf/apr/apr-util/branches/1.6.x@1=
936810 13f79535-47bb-0310-9956-ffa450edef68
-
-CVE: CVE-2026-34501
-Upstream-Status: Backport [https://github.com/apache/apr-util/commit/e8f36=
bd5f1cc1c82bed1ae52d5699a4c610251c2]
-
-(cherry picked from commit e8f36bd5f1cc1c82bed1ae52d5699a4c610251c2)
-Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
----
- redis/apr_redis.c | 54 +++++++++++++++++++++++++++++++++++++----------
- 1 file changed, 43 insertions(+), 11 deletions(-)
-
-diff --git a/redis/apr_redis.c b/redis/apr_redis.c
-index 8d01fdd6..e7fe2071 100644
---- a/redis/apr_redis.c
-+++ b/redis/apr_redis.c
-@@ -853,26 +853,42 @@ APU_DECLARE(apr_status_t) apr_redis_setex(apr_redis_=
t *rc,
-     return rv;
- }
-=20
-+/* Redis upstream default is 512Mb. This code will try to read the entire
-+ * response into a brigade, and then copy that into a pool, so impose
-+ * some reasonable limit since RAM consumption will be double this.
-+ * https://redis.io/docs/latest/develop/reference/protocol-spec/#bulk-str=
ings
-+ */
-+#ifndef APR_REDIS_MAX_BULK_LEN
-+#define APR_REDIS_MAX_BULK_LEN (64 * 1024 * 1024)
-+#endif
-+
- static apr_status_t grab_bulk_resp(apr_redis_server_t *rs, apr_redis_t *r=
c,
-                                    apr_redis_conn_t *conn, apr_pool_t *p,
-                                    char **baton, apr_size_t *new_length)
- {
--    char *length;
-+    /* conn->buffer contains "$<length>\r\n" */
-+    char *length =3D conn->buffer + 1;
-     char *last;
-     apr_status_t rv;
-     apr_size_t len =3D 0;
-+    long val;
-+
-     *new_length =3D 0;
-+    *baton =3D NULL;
-=20
--    length =3D apr_strtok(conn->buffer + 1, " ", &last);
--    if (length) {
--        len =3D strtol(length, (char **) NULL, 10);
-+    errno =3D 0;
-+    last =3D NULL;
-+    val =3D strtol(length, &last, 10);
-+    if (errno || last =3D=3D NULL || last =3D=3D length || *last !=3D '\r=
'
-+        || val < 0 || val > APR_REDIS_MAX_BULK_LEN) {
-+        rs_bad_conn(rs, conn);
-+        if (rc)
-+            apr_redis_disable_server(rc, rs);
-+        return val > APR_REDIS_MAX_BULK_LEN ? APR_ENOSPC : APR_EGENERAL;
-     }
-+    len =3D (apr_size_t)val;
-=20
--    if (len =3D=3D 0) {
--        *new_length =3D 0;
--        *baton =3D NULL;
--    }
--    else {
-+    if (len) {
-         apr_bucket_brigade *bbb;
-         apr_bucket *e;
-=20
-@@ -907,6 +923,11 @@ static apr_status_t grab_bulk_resp(apr_redis_server_t=
 *rs, apr_redis_t *rc,
-=20
-         conn->bb =3D bbb;
-=20
-+        if (len < 2) {
-+            *baton =3D NULL;
-+            *new_length =3D 0;
-+            return APR_EGENERAL;
-+        }
-         *new_length =3D len - 2;
-         (*baton)[*new_length] =3D '\0';
-     }
-@@ -992,6 +1013,10 @@ APU_DECLARE(apr_status_t) apr_redis_getp(apr_redis_t=
 *rc,
-     }
-     else if (strncmp(RS_TYPE_STRING, conn->buffer, RS_TYPE_STRING_LEN) =
=3D=3D 0) {
-         rv =3D grab_bulk_resp(rs, rc, conn, p, baton, new_length);
-+        if (rv !=3D APR_SUCCESS) {
-+            /* grab_bulk_resp already called rs_bad_conn; do not also rel=
ease */
-+            return rv;
-+        }
-     }
-     else {
-         rv =3D APR_EGENERAL;
-@@ -1172,12 +1197,19 @@ apr_redis_info(apr_redis_server_t *rs, apr_pool_t =
*p, char **baton)
-         return rv;
-     }
-=20
--    if (strncmp(RS_TYPE_STRING, conn->buffer, RS_TYPE_STRING_LEN) =3D=3D =
0) {
-+    if (strncmp(RS_NOT_FOUND_GET, conn->buffer, RS_NOT_FOUND_GET_LEN) =3D=
=3D 0) {
-+        rv =3D APR_NOTFOUND;
-+    }
-+    else if (strncmp(RS_TYPE_STRING, conn->buffer, RS_TYPE_STRING_LEN) =
=3D=3D 0) {
-         apr_size_t nl;
-         rv =3D grab_bulk_resp(rs, NULL, conn, p, baton, &nl);
-+        if (rv !=3D APR_SUCCESS) {
-+            /* grab_bulk_resp already called rs_bad_conn; do not also rel=
ease */
-+            return rv;
-+        }
-     } else {
-         rs_bad_conn(rs, conn);
--        rv =3D APR_EGENERAL;
-+        return APR_EGENERAL;
-     }
-=20
-     rs_release_conn(rs, conn);
diff --git a/meta/recipes-support/apr/apr-util/CVE-2026-34502_p1.patch b/me=
ta/recipes-support/apr/apr-util/CVE-2026-34502_p1.patch
deleted file mode 100644
index d4c6cb39b4..0000000000
--- a/meta/recipes-support/apr/apr-util/CVE-2026-34502_p1.patch
+++ /dev/null
@@ -1,106 +0,0 @@
-From f1c98dd0847c43375daf3789c936685adbc6d872 Mon Sep 17 00:00:00 2001
-From: Eric Covener <covener@apache.org>
-Date: Mon, 3 Aug 2026 12:33:18 +0000
-Subject: [PATCH] Merge r1936812 from aprutil 1.7.x:
-
-Merge r1936811 from apr trunk:
-
-apr_memcache: error checking
-
-Reviewed By: covener, jorton, jfclere
-
-
-
-
-
-git-svn-id: https://svn.apache.org/repos/asf/apr/apr-util/branches/1.6.x@1=
936813 13f79535-47bb-0310-9956-ffa450edef68
-
-CVE: CVE-2026-34502
-Upstream-Status: Backport [https://github.com/apache/apr-util/commit/f1c98=
dd0847c43375daf3789c936685adbc6d872]
-
-(cherry picked from commit f1c98dd0847c43375daf3789c936685adbc6d872)
-Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
----
- memcache/apr_memcache.c | 31 ++++++++++++++++++++++++++++---
- 1 file changed, 28 insertions(+), 3 deletions(-)
-
-diff --git a/memcache/apr_memcache.c b/memcache/apr_memcache.c
-index 2c7bd1de..137be778 100644
---- a/memcache/apr_memcache.c
-+++ b/memcache/apr_memcache.c
-@@ -595,6 +595,11 @@ static apr_status_t get_server_line(apr_memcache_conn=
_t *conn)
-     conn->blen =3D bsize;
-     conn->buffer[bsize] =3D '\0';
-=20
-+    /* Validate CRLF line termination to prevent integer underflow attack=
s */
-+    if (bsize < 2 || conn->buffer[bsize-2] !=3D '\r' || conn->buffer[bsiz=
e-1] !=3D '\n') {
-+        return APR_EGENERAL;
-+    }
-+
-     return apr_brigade_cleanup(conn->tb);
- }
-=20
-@@ -1087,9 +1092,14 @@ apr_memcache_version(apr_memcache_server_t *ms,
-     }
-=20
-     if (strncmp(MS_VERSION, conn->buffer, MS_VERSION_LEN) =3D=3D 0) {
--        *baton =3D apr_pstrmemdup(p, conn->buffer+MS_VERSION_LEN+1,=20
--                                conn->blen - MS_VERSION_LEN - 2);
--        rv =3D APR_SUCCESS;
-+        if (conn->blen < MS_VERSION_LEN + 2) {
-+            rv =3D APR_EGENERAL;
-+        }
-+        else {
-+            *baton =3D apr_pstrmemdup(p, conn->buffer+MS_VERSION_LEN+1,=20
-+                                    conn->blen - MS_VERSION_LEN - 2);
-+            rv =3D APR_SUCCESS;
-+       }=20
-     }
-     else {
-         rv =3D APR_EGENERAL;
-@@ -1555,23 +1565,35 @@ apr_memcache_multgetp(apr_memcache_t *mc,
- static const char *stat_read_string(apr_pool_t *p, char *buf, apr_size_t =
len)
- {
-     /* remove trailing \r\n and null char */
-+    if (len < 2) {
-+        return apr_pstrdup(p, "");
-+    }
-     return apr_pstrmemdup(p, buf, len-2);
- }
-=20
- static apr_uint32_t stat_read_uint32(apr_pool_t *p, char *buf, apr_size_t=
  len)
- {
-+    if (len < 2) {
-+        return 0;
-+    }
-     buf[len-2] =3D '\0';
-     return atoi(buf);
- }
-=20
- static apr_uint64_t stat_read_uint64(apr_pool_t *p, char *buf, apr_size_t=
  len)
- {
-+    if (len < 2) {
-+        return 0;
-+    }
-     buf[len-2] =3D '\0';
-     return apr_atoi64(buf);
- }
-=20
- static apr_time_t stat_read_time(apr_pool_t *p, char *buf, apr_size_t  le=
n)
- {
-+    if (len < 2) {
-+        return 0;
-+    }
-     buf[len-2] =3D '\0';
-     return apr_time_from_sec(atoi(buf));
- }
-@@ -1583,6 +1605,9 @@ static apr_time_t stat_read_rtime(apr_pool_t *p, cha=
r *buf, apr_size_t  len)
-     char *usecs;
-     const char *sep =3D ":.";
-=20
-+    if (len < 2) {
-+        return apr_time_make(0, 0);
-+    }
-     buf[len-2] =3D '\0';
-=20
-     secs =3D apr_strtok(buf, sep, &tok);
diff --git a/meta/recipes-support/apr/apr-util/CVE-2026-34502_p2.patch b/me=
ta/recipes-support/apr/apr-util/CVE-2026-34502_p2.patch
deleted file mode 100644
index 844ad8109d..0000000000
--- a/meta/recipes-support/apr/apr-util/CVE-2026-34502_p2.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From 997c02ce5b9db44083c580e3e47095f5ac4524ae Mon Sep 17 00:00:00 2001
-From: Eric Covener <covener@apache.org>
-Date: Fri, 7 Aug 2026 14:23:29 +0000
-Subject: [PATCH] fix memcache version parsing
-
-partial port of 1936966 from trunk
-
-
-git-svn-id: https://svn.apache.org/repos/asf/apr/apr-util/branches/1.6.x@1=
936975 13f79535-47bb-0310-9956-ffa450edef68
-
-CVE: CVE-2026-34502
-Upstream-Status: Backport [https://github.com/apache/apr-util/commit/997c0=
2ce5b9db44083c580e3e47095f5ac4524ae]
-
-(cherry picked from commit 997c02ce5b9db44083c580e3e47095f5ac4524ae)
-Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
----
- memcache/apr_memcache.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/memcache/apr_memcache.c b/memcache/apr_memcache.c
-index 137be778..74146712 100644
---- a/memcache/apr_memcache.c
-+++ b/memcache/apr_memcache.c
-@@ -1092,12 +1092,12 @@ apr_memcache_version(apr_memcache_server_t *ms,
-     }
-=20
-     if (strncmp(MS_VERSION, conn->buffer, MS_VERSION_LEN) =3D=3D 0) {
--        if (conn->blen < MS_VERSION_LEN + 2) {
-+        if (conn->blen < MS_VERSION_LEN + 4) {
-             rv =3D APR_EGENERAL;
-         }
-         else {
-             *baton =3D apr_pstrmemdup(p, conn->buffer+MS_VERSION_LEN+1,=20
--                                    conn->blen - MS_VERSION_LEN - 2);
-+                                    conn->blen - MS_VERSION_LEN - 3);
-             rv =3D APR_SUCCESS;
-        }=20
-     }
diff --git a/meta/recipes-support/apr/apr-util/configfix.patch b/meta/recip=
es-support/apr/apr-util/configfix.patch
index dbb1148809..5322e73d29 100644
--- a/meta/recipes-support/apr/apr-util/configfix.patch
+++ b/meta/recipes-support/apr/apr-util/configfix.patch
@@ -1,10 +1,18 @@
+From f05a53c7e957b215743359ff787eff3040f51e89 Mon Sep 17 00:00:00 2001
+From: Richard Purdie <rpurdie@linux.intel.com>
+Date: Mon, 12 Jan 2009 17:34:52 +0000
+Subject: [PATCH] apr/apr-util: Fix some other config path gremlins breakin=
g
+
 Upstream-Status: Inappropriate [configuration]
+---
+ apu-config.in | 27 +--------------------------
+ 1 file changed, 1 insertion(+), 26 deletions(-)
=20
-Index: apr-util-1.3.4/apu-config.in
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- apr-util-1.3.4.orig/apu-config.in	2009-01-12 17:08:06.000000000 +0000
-+++ apr-util-1.3.4/apu-config.in	2009-01-12 17:09:00.000000000 +0000
-@@ -134,14 +134,7 @@
+diff --git a/apu-config.in b/apu-config.in
+index 82109e5..12d9fca 100644
+--- a/apu-config.in
++++ b/apu-config.in
+@@ -139,14 +139,7 @@ while test $# -gt 0; do
      exit 0
      ;;
      --includes)
@@ -19,7 +27,7 @@ Index: apr-util-1.3.4/apu-config.in
      ;;
      --ldflags)
      flags=3D"$flags $LDFLAGS"
-@@ -155,28 +148,10 @@
+@@ -160,28 +153,10 @@ while test $# -gt 0; do
      exit 0
      ;;
      --link-ld)
diff --git a/meta/recipes-support/apr/apr-util_1.6.3.bb b/meta/recipes-supp=
ort/apr/apr-util_1.6.6.bb
similarity index 86%
rename from meta/recipes-support/apr/apr-util_1.6.3.bb
rename to meta/recipes-support/apr/apr-util_1.6.6.bb
index f694ae01eb..978656f40b 100644
--- a/meta/recipes-support/apr/apr-util_1.6.3.bb
+++ b/meta/recipes-support/apr/apr-util_1.6.6.bb
@@ -12,17 +12,10 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D158aa0b1efe0=
c12f23d4b007ddb9a5db \
 SRC_URI =3D "${APACHE_MIRROR}/apr/${BPN}-${PV}.tar.gz \
            file://configfix.patch \
            file://configure_fixes.patch \
-	   file://0001-test_transformation-Check-if-transform-is-supported-.patch=
 \
-           file://CVE-2025-49506.patch \
-           file://CVE-2026-32327-dependent.patch \
-           file://CVE-2026-32327.patch \
-		   file://CVE-2026-34501.patch \
-		   file://CVE-2026-34502_p1.patch \
-		   file://CVE-2026-34502_p2.patch \
            file://run-ptest \
            "
=20
-SRC_URI[sha256sum] =3D "2b74d8932703826862ca305b094eef2983c27b39d5c9414442=
e9976a9acf1983"
+SRC_URI[sha256sum] =3D "acd5f38440eda830e40c4fe35c2a6b8119493cfdba9c9d73d9=
85c317beb4e4f8"
=20
 EXTRA_OECONF =3D "--with-apr=3D${STAGING_BINDIR_CROSS}/apr-1-config \
 		--without-odbc \
@@ -104,5 +97,3 @@ do_install_ptest() {
=20
 # Add CVE_PRODUCT to match the NVD CPE product name
 CVE_PRODUCT =3D "apache:apr-util apache:portable_runtime_utility"
-
-CVE_STATUS[CVE-2026-34191] =3D "not-applicable-config: apr_dbd_oracle is n=
ot built because --with-oracle is not enabled"
