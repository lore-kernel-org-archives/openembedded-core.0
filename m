Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.2])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3074.1797543209911974570
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 13:33:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=KlSIkT3Z;
 spf=pass (domain: est.tech, ip: 52.101.66.2, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rjLSCfO4DqiXUbdX84o3xBgsOvoTKhiDh0gAd62K34nUykfRNQ3pEkYTAe6Ryaw7DgEj2exd1da75MFuohhS1ZQBhfkT2vbdZ/H+VksHU1U/yJytzyd4jNRMa1KYO+tUygTkjcMjoFFAnBG8a/II5dWHaOlmX0T2YDZXES8aRdmiy+GrnTmOuOFWwjnw9YsQs1V3j5INeL2tBFOnSySkQqlPqMWNTiHmPSnHJ1movAlLo2uPmmSuqNjHrZLTar0hiAEom2aAWFec+lLOECtES3OUIWURgIhsfq6QPtyDIBMOb2VgysccGouqwyW6bGuBljLUUzB0jiwj5r2liRjjzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8pBqh/shHCMFlLTf/IZuDQi9J54wdZu/i3jAfC/9dDo=;
 b=NDPWYBOJi3Y94Yair6pfL2IwI8GWHyxl1/KKsAxlCjy25DKKSlT0N8eLcEjuyZIEDN2MogVqWnjMNFcgfZWRaQDGhygadf1KEhoIxlO1BjrNgVt7+SXIzSrgjIWWkI4kQwQNO71vX9NYfSHFTR+PzTwiquCyTCotffYEP5cP1L363O+lRGnorvQ6PKeHRENPQl7/CF3s0CJ2FmNX+i2O0YlFCphdP7xVBdVehwaW8MZQ9B8ZkS+SpXoUX4aA+ScVKuk20SF59cPFygO0AtAHSMaU5dkPUUSVlY2MeUVVRbN6fD2zNLDFDinRZKvOTHgPbevqFPda8RdHeVvKbqaO5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8pBqh/shHCMFlLTf/IZuDQi9J54wdZu/i3jAfC/9dDo=;
 b=KlSIkT3ZJAVKZJvNVqubI78TpPh/qpeafb2EGCaDHP5zqlxSZt5N1wsMlSxHXHM1jGCVnTAHd4Gvp7+ZrqIbZMuPSiUzoZvyhVOc9iGPy1LxO/5g7fjW/sUGwFbCNT7jhkUzjkvvXAGOdzkEIafy/hLMvVcd3Ak2OJ0mhF7kFaBqvgV9O1GGIZw9auSwtmKEsnlsDAQbd2LRqp8dWEnh4S7h4gKoqfYvIH0x9YTKltrhwkOn17zFOzUlbhRraf9nafldiCHvoZjrjUjdn2AGyJrlvIfWIs4fgMpK+FjZ2T6uj5UN2q9RgcAYtfXZboLNnofXKCrDM274qivWFBlEyA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from VI0P189MB3116.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:2cd::21)
 by GVXP189MB2818.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 21:33:24 +0000
Received: from VI0P189MB3116.EURP189.PROD.OUTLOOK.COM
 ([fe80::2d33:bb97:b0f8:8167]) by VI0P189MB3116.EURP189.PROD.OUTLOOK.COM
 ([fe80::2d33:bb97:b0f8:8167%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 21:33:24 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] strace: remove unused skip-load.patch
Date: Thu, 17 Dec 2026 22:33:22 +0100
Message-ID: <20261217213322.40858-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8PR04CA0024.eurprd04.prod.outlook.com
 (2603:10a6:10:110::34) To VI0P189MB3116.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:800:2cd::21)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI0P189MB3116:EE_|GVXP189MB2818:EE_
X-MS-PublicTrafficType: Email
client-request-id: d02ec463-3595-4edd-9b91-df6951a6843e
request-id: 493daeef-c9f3-4771-f396-08df5c856161
X-MS-Office365-Filtering-Correlation-Id: 493daeef-c9f3-4771-f396-08df5c856161
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|6133799003|18002099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: KtaKnDmVl0Apw815LakqDs9IjuCp5RPluwRaqjdvOPj9rPikUjKxe0TPWlzmY7H8PljC6lcB+V463sVXII/Bl4jER1r34qg76HW0lqZwXe8x52WEGxUtaWTudD0t6LtPdoRDdX4Rq4oPe6ySWpswlCUG/aUkg9mzJKrTCCtMW3ebutLXkcPg3Ij57SOBHFLwD169W0nL7/BNG9jEMxykIgVjmZ33HT5lz0b3QdDbePqx1ezRq0eiwx+ThG65Hy+qfZR8GTZfUgfQ1mwomqJhg40o7yuhJ8771vxUscKnjvJr0XTnTxkoH4HnWqYdHD+BaItBZgFEC5Z8SdgduKoRFze8VR/bzsaZ9Tig6U8C0UVApfEkFxNqhzmNzk49h1aPsVz6rBh0S8z9H8GD7WveT6worXSBEoQ6JdTju80Ozhi9XAJo52qs1aHBBEVFwtLF4crYlDQhTpWFTFMJYZeHEuXYFrpK+qFboe0lZK6lQQ6FBlwuLF3rgbr8wIR1D7r4H6sMQk1xxsoo63huNjpFdOI1CCPHIZZ6mY5KIOvQjuYUYBaZ/PMfpl7WbksVNmj2xoAKYwFSB6HdepaulNJnkRhAY43PSYuiBHvhi1IcYZQRtMNTA4o0Sz1FE/z0Wly2
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(18002099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rCZfUDVYUQNzSD7qezM2QAHJpHiRcwFWxMUBKyjDYCaDi+tQ7cvp+sRtPTWX?=
 =?us-ascii?Q?UPdLaAd4GQvQ5DWjNJZcaStwpXSA30ltD1kvledPaaa8uA1JF1DSVgcE+Tev?=
 =?us-ascii?Q?y6BdwDL+vq17oJwXqXJaBFY/w7XF6ZksbXvkw+0Km7iUWaEXj1j9l+nJydos?=
 =?us-ascii?Q?MDOXbCH+9pczz/WcOblg32ZSEGzfOBaqB3SMvciZVcsIs3PN9t9+wmmjsI0W?=
 =?us-ascii?Q?/Kg3Exc77SnX9s150LEp9oX39Xc8aiPv099klmwqRNw0rqn9tcTKQ45VFByV?=
 =?us-ascii?Q?8gEVXeNSivuGBtIKlLoBQmO5tj5Ddnu0KHnvyRf5VaaJRZ2CqYa6czn3W/kb?=
 =?us-ascii?Q?GnuuSj6ZSRS9yXPtArC2efBwt0JOrm9hWPSehnIsiNKJkWTCADwNfkNGvUuh?=
 =?us-ascii?Q?mf9v1Lgm4EmnoUj44DpmYX201ayiXHwNudEtIQHAcFV+lVOc1M0WFVpkUgPF?=
 =?us-ascii?Q?aJK7Wf2P4eJPTCazB36Qu5Lglv64EqR2W/uew1fBpmAd6zx+BDAo/8xZstBT?=
 =?us-ascii?Q?r1En2H1izSnNvY1YySDCAv7mTiH68dq+qCcsLCFV75N17zd2Sawap5xg3UPW?=
 =?us-ascii?Q?M0yeWnRgzGM0s14cnGgcp6JYvulYT8xSM+bisoSIJvkYxkbdWkN5fk8zzkiz?=
 =?us-ascii?Q?FG38zfGQYriX0kNUE0PGW7FP+QzXNyeA44mKg5K+xC88GwpXfdf4zLN48DyX?=
 =?us-ascii?Q?5nL9nopCvWN6yhaUfLJIIhZGhk/iqxl66ccHF0P+iqFYIUk/cTughiDuUcyh?=
 =?us-ascii?Q?76fGKDiKenqoheg+08FLnUHF3RbjswjnvCb5Y8n4bQObKKTzVWgnQvPdXz87?=
 =?us-ascii?Q?rKFMalHBcGJUb5AkhRDzEgxXKnkwXm+fKKLxVyaulBaa8WS4Ruw4OZP595lG?=
 =?us-ascii?Q?XVIVBgc+jDSAYUwkF5qXtdSI8FrPWThkIekbIn6sDSIVAvlSqgySJr54Rb7p?=
 =?us-ascii?Q?FjDCgYFz/sNJXt/IfF88ZPIMGZC3ViYrB/mEuoL+h41T6L68sPVg5kwIUDcK?=
 =?us-ascii?Q?qQzKzgao2z4VyFVRY9XLjMzDnmL4AWI8hlq/lKJJOytgEpamXstnNDteCIV0?=
 =?us-ascii?Q?lRH82B9qRlQ1ypN7ucfWnIl0NZvJiX8FNQErgh9jEL3GJWYxQwVShzabaDgo?=
 =?us-ascii?Q?pRt9Gtaxal+w0Actdn6NAddOgd/c60hIV2ZBEvZBlL8f3dzvTsNTF8eqTAXD?=
 =?us-ascii?Q?x/QIx9i9O45mfqDxAt3YBe9X7eI8IVsBlObOqqLiTUhuaH16+hyti1wbbQtw?=
 =?us-ascii?Q?su1h8PQPW2NZJP5RbU3fXJID2nP34ccPnf0rCuGldA+MwFo/1Dtx1u7hr3Qv?=
 =?us-ascii?Q?V6h5ai3/irfhsiDwIE5o7FFoLi3N+yU9S/D5HeM+IwmyDJLWWAACjXEVK6Fn?=
 =?us-ascii?Q?ynn00XxF078YTqFtvGsRaroco8Lq/RS/rlVAJPlHznFXe7MpVCO1QLNJndKz?=
 =?us-ascii?Q?sFbCJPwBoMqnV2TCxLXZ0PV6qvZOUPDHqDSr/i/566aHkg+iYidWvURzho4E?=
 =?us-ascii?Q?YASBedDLo3tDamyxMZ10Kku2bV9fwGaJhKreONEw7sWLaCcw/S2zSo0M5InI?=
 =?us-ascii?Q?945I4+kPX0sX6KHdRN2BKIaus7I5au5yzXhF+CMOEVGcywfJaiX8RTr3+CW6?=
 =?us-ascii?Q?o1xSnIpN5d9b2cZHRnVTs+R0vsNfVXkdhSUrFTt7d1OXPGtRSPJ/sDB2sGix?=
 =?us-ascii?Q?DMSr2PZm+nB2IApoEdNMVnFAfGcoSbGNAK3K5dUbiIPEjgmE6Bp+Bxy/eyuP?=
 =?us-ascii?Q?9RwI1rEYNg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 493daeef-c9f3-4771-f396-08df5c856161
X-MS-Exchange-CrossTenant-AuthSource: VI0P189MB3116.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:33:24.5403
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lJNY6rheFbcQrEkRodEAH9AzQPkhZl07CaJpKzNTKiU9956UrzPaE5ayeRGSsNsYLnN0icm077//TsHSHonC3J1/s7LgRz0kLrXVkOqtokg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP189MB2818
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:33:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253237
Content-Type: text/plain; charset="utf-8"

Missed during [1] PTEST_SKIP_EXECUTABLE adaptations.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3D6a54deee9eb=
472ff3e5f59704811a36a7bb27f26

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../strace/strace/skip-load.patch             | 45 -------------------
 1 file changed, 45 deletions(-)
 delete mode 100644 meta/recipes-devtools/strace/strace/skip-load.patch

diff --git a/meta/recipes-devtools/strace/strace/skip-load.patch b/meta/rec=
ipes-devtools/strace/strace/skip-load.patch
deleted file mode 100644
index d545d0f29e5..00000000000
--- a/meta/recipes-devtools/strace/strace/skip-load.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From 006dffd23c4067b12ca9c9ef3ae6b20138d646de Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@arm.com>
-Date: Sat, 30 Aug 2025 00:47:03 +0200
-Subject: [PATCH] strace: skip a number of load-sensitive tests
-
-Skip tests which are known to be unreliable under load, typically because =
they
-care about timing.
-
-Upstream-Status: Inappropriate
-Signed-off-by: Ross Burton <ross.burton@arm.com>
-Signed-off-by: Osama Abdelkader <osama.abdelkader@gmail.com>
-Signed-off-by: Kris Gavvala <kris.gavvala@windriver.com>
-
----
- tests/delay.test    | 1 +
- tests/strace-r.test | 1 +
- 2 files changed, 2 insertions(+)
-
-diff --git a/tests/delay.test b/tests/delay.test
-index f74e27f..1510c76 100755
---- a/tests/delay.test
-+++ b/tests/delay.test
-@@ -9,6 +9,7 @@
-=20
- . "${srcdir=3D.}/init.sh"
-=20
-+skip_ "Test not reliable under load"
- while read -r denter dexit denter_us dexit_us; do
- 	[ -n "$denter" ] || continue
-=20
-diff --git a/tests/strace-r.test b/tests/strace-r.test
-index a85558d..9ae9677 100755
---- a/tests/strace-r.test
-+++ b/tests/strace-r.test
-@@ -9,6 +9,7 @@
-=20
- . "${srcdir=3D.}/init.sh"
-=20
-+skip_ "Test not reliable under load"
- r_opt=3D"${1:--r}"
-=20
- run_prog ../sleep-timing 0 "$TIMING_FILE"
---=20
-2.43.0
-
