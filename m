Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.3])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74231.1797252572786843160
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:49:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=NEXO6q+p;
 spf=pass (domain: est.tech, ip: 40.107.162.3, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P0324RGfonBW3MQlVHfxam64sCTbA48dC4wG5n50kS27yGdI4DKCepTk2vlJk49zBjzdlQn8GzGegAbaBjUBKLcsUYotm2zF6oFI2gPsyalSJb9X6zWBQsiFA0VDC7XoegCZ0slXYM+/7BXgLYegg1kD6FT/Vi5qJE9q4npdgcpUffpY59QZjfRFcb4XTX/eVmAVUEJlYLdh0xaaBsvlH3/JfN9u0YyfQpZeKeotAOqf4xya3zxoTH6Qg5J4g3CKRm/sWQLZswBqbFGH3rQW4HP7cEiqq6RcIjPm3rfrIG1dnx8f77LaPEhuUfijIYSStFoEDqhd4SRwOZ1gh3sF7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FA0WqkgMluSJYYaSslyZLruo+8INq4+mVK1MqM58nO0=;
 b=surdBqad1icW0O0b64j2WEkPmKds/Zu85s+iousKzaFe62OA6ljAxq/w+sT04VdS4jxGANePJoplgAqvlCZq9CiNel2o/eT1zzKWx+zOARhRAGgy990fg9Q1SlNLwHKrAlAccOAvTKJdQXdcbB32+xHidqeMJYXfirATViUujbEX/Wkt8bPhIkHnSjdvdopHaGbk4p5DBvYwTOADvxs6gsF188tqyafEPosCK24cxjzsPI5e545i3rClbxCoFw/IpyT8M8tIrcwwl6rkU/WLueSp32qOHwoEGvF2qbiUPjS7uTHXRlzsRqAkbX4/6rXabA0WQfJnpLOyD2tdACnnPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FA0WqkgMluSJYYaSslyZLruo+8INq4+mVK1MqM58nO0=;
 b=NEXO6q+pnrx9AsW2A0wtYaYSyaeXVUIyXVZ8y642PYFgdh/jrsb1f340LYXHFC6bQjXDmbBD+gxnJj4u7BLp/kFGFltzK2txHTIuFwqeP2FyWhT5+hF3EfcRCEyKasgvppgvBROuOEQGPQz/JwCDpBIsvN23H+1oL80lROXHreEtv3cEBN/qJS6K3LXN9NMvDOfYuGIk4Lc/jliDylT7BnWnNIVMHsMhN9pL7t5XFKIWADeodK2NFIychdoDrH09XNwY9IsjmQ6L2ZQXfIbaYuPFd77niRp1dntsm71pthyNgb4pwcvtTSc6J7zMoZVqXwJUnOLDwKDoxNIm0yvPRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB4P189MB2216.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:49:27 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:49:27 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 01/29] e2fsprogs: drop mkdir_p.patch
Date: Mon, 14 Dec 2026 13:48:51 +0100
Message-ID: <20261214124919.96271-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0049.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ac::12) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB4P189MB2216:EE_
X-MS-PublicTrafficType: Email
client-request-id: 02c74a5a-0778-49c1-bf3f-fb15b8a9c061
request-id: 243e38c9-0c4d-4231-13d5-08df59e0b036
X-MS-Office365-Filtering-Correlation-Id: 243e38c9-0c4d-4231-13d5-08df59e0b036
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: DSqsTR4kBbcBvJHshf2DIuX3AUAp+LFD4bd5mCjENmqcoPGi5PRLUhhHfuyhJDO0rgyByYoo5Qt4KkGsivxUFV5lTnxy+MfVH9Q7KYZLA55Tvay8JA+vdEMoXUk9RjnGYd8RtVDs+VDYTx+A51M8+CWeWqGprtNbx9BlFy3eFgPGFfYKUQh0ETpDLcoQcHmC0xXTZqYBXCXksDexBRuPGigNcMKQCPOdiTtDhsGOxW9XaDgN03p1S8laPJT5V/lUewc6ZEBdrRah7c5mUPemLY9fm20NPnsw+hdnMIW8EUQuE49QJZxv8lUqNwd+pU+flgVbsAx+QOEXxWsgF10CDoFUgHUtLzP6c43mdDFe/a5hDH56H9OJFXojVZpURooE656OsZj6JxLQKQ882UTrk8wT8q0IZpefETHSoRA7Vf3frWNMJmAgrkgqVzPdiLgDiWBkI13IhCjNU44PUDbDGXis9+g1bqUtGQ1I5YZNK06Pg9XxjNyagm3GvFBw2B53Gqj1UDA6iHF5yHgKw1C2KNMOk9zhQzVzz6kyql0Fee/MUZX6pg85SpWtnEUWm+11bjUxwn8AMx/zkTeVdIWduESNCSVMWBZQhXdaubEt5T+qasvzDMwyZFE7HJ+f6ffj
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4Mnis9oYgBa8XkC/mhbT7NepiE3WkG7effDdLiM/PWpPP8Dj+8eDZu3lqGJY?=
 =?us-ascii?Q?qTGfDlCH/4wlSoSFeB9uumXot7yFF3NDDE381xUsqORlWT2n3onj3Srat0lG?=
 =?us-ascii?Q?fhF9jNfQb8GFzN+WjU/ijmCPnzEJNYvxMiT786tB2+FGux6fyhM5sKzwuME/?=
 =?us-ascii?Q?d03d3DYUTNbsD+7ohTeBJ1QEGtDsEtk1w1Htw4GVynQbVlHfWaKHb97vyWKl?=
 =?us-ascii?Q?wSIDGgRsLL+HjQ+abyGtuTPpSEBkhi9wornTt22vYgr9z4foVKh/qqH0M5RO?=
 =?us-ascii?Q?VlRWpP1ZNTlhstegpGM7iDgG+X/FdsU1frud8BDsJJiBjYdKM8abPwNR+Y3W?=
 =?us-ascii?Q?Gx4LNvC7D96+ySU05afgrrkZGFu2nCpvcGNNw9bzrQbqELQ0OJJW5tqTTBkw?=
 =?us-ascii?Q?4gMKIOOWjj9ERSGYmpQvHiZoJ9YJ+Pe3TK42uvgyFLPpIr/JSDSxrOIY3INR?=
 =?us-ascii?Q?5LGzffeIQRHg6yesG+C0K9IBseBlFiajOX/o95uQDo7G3+7uxLeyolMsVHZ6?=
 =?us-ascii?Q?YnEy5Rnna7ddmLmr7clHA/gxc4zk/UzFLeOtpGdOv47JtW7Lo7naTRbzaxBA?=
 =?us-ascii?Q?72WhVPh+zjhMUakEMZxsGYGICbuPwOfMW8uEtEbVc0DhRHr705Szn6cL+2yd?=
 =?us-ascii?Q?s5Zs2rS/giKCFl/tUyuNVpuER6aHA5xXONl72vGm3ImrzQPvuYu+tUPsK5Uf?=
 =?us-ascii?Q?PfhzoE8xRkBFwuTyk1cSWudMozM6YYUFVRnmOFmeejgjozmJ1GwaOa13i6WP?=
 =?us-ascii?Q?lR7y+7epPOAOwVCjdi/XVvAqs6+P/haCmuXKih1Z+RpBXuKRs/G+GKBPBLTO?=
 =?us-ascii?Q?Kk5cNUjFRp9mtr5SN2gL27FI9Ozcmb9+eoI5TcFqxYEPKxqV9SVfXOxjKLZi?=
 =?us-ascii?Q?oOBotfTVHL6VBy6GCtEPeUiFp1XUlEyUNLvZk8n00wFepGdahhM4bv5HlDlM?=
 =?us-ascii?Q?CVAkrpwedd6xMnFtvjs1e6s1o+vpBOtIxCgFV7NGVVctglNoLeNyI+70qRnE?=
 =?us-ascii?Q?l48HnJKsAknt6NfUWGsib7jy3ocMTs4MIPzH9Ia90LLc/u27f2XK92l6YI/6?=
 =?us-ascii?Q?11lQuqq4jAnJ4BTkM6rQivjDsymOAfvKsE5R1hU6aGEhHW/9MD/CrTIyfNCl?=
 =?us-ascii?Q?mr7tH6KF69pbH/oph/0XCjdKmApfqxPmVt74t9uOWEmKSUVApdyHaEwHjZbI?=
 =?us-ascii?Q?3UECP5HzdYrM4nKy/dIpc2E+j8fdvaI+2R2bzcd5dspO/t5bzZeII6Qt0w+C?=
 =?us-ascii?Q?wB5EeXBGQ2i97sGffn/IxgBU58V1J9dxR5uk23SqlNT/p8uyVTq/YVzjHSUc?=
 =?us-ascii?Q?PLYXQEJrOojB9eC31ybkT++ZFqqk5ySMpB6wZ+4tLwwDPJ1m9ybWV+rghOtG?=
 =?us-ascii?Q?wSWdPmAS1qMr/vYg3da9KAN3EpRRkqgoLaeNGyCSqht2FN6n64YO82J00ucu?=
 =?us-ascii?Q?4lqHTx2ZAWf/ao3/vxE2mmc/7JD3SaJnscpAvnZY1B5R1a207GwAJz+aTiu5?=
 =?us-ascii?Q?7goNicyBMKAtO7xOm5G3KUk8gXfZ0YfRFpQIty3IIamDxkcp34SfbzzY6FjA?=
 =?us-ascii?Q?ZbZyHNes+X4YNlvC2/06ASdW5DvwzMQSujfzA06FNRuuZWcgvhXgfZ5uyeiY?=
 =?us-ascii?Q?3Ds78e78F28MV+2KhxPO6qdyw2e2FDZD7HXow/jM9Ec93J80RaYmP2nOKpnK?=
 =?us-ascii?Q?mZp1cFVrlkRcNyLwbhwaPM2pq7sUCX5QwfPdhui2Qv4hZezaPTP5cRni6jwb?=
 =?us-ascii?Q?S6XIZnHWmw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 243e38c9-0c4d-4231-13d5-08df59e0b036
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:27.6268
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wmauXjRMN6R1sXI8ezyklXxFJG4a6SPTPm990fHDwYRLsGDey+Nus4WfXRU1Yeu1KsQnxSYTKvUnYCESHRKNi5UC92ARYCpBllWzi2IjqB4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4P189MB2216
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:49:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252767
Content-Type: text/plain; charset="utf-8"

Upstream added the same @mkdir_p@ substitution in 1.46.0 [1]

[1] https://git.kernel.org/pub/scm/fs/ext2/e2fsprogs.git/commit/?id=3D3fb16=
e742420bf0a5bf9f4e0937b1336245a1011

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../e2fsprogs/e2fsprogs/mkdir_p.patch         | 28 -------------------
 .../e2fsprogs/e2fsprogs_1.47.4.bb             |  1 -
 2 files changed, 29 deletions(-)
 delete mode 100644 meta/recipes-devtools/e2fsprogs/e2fsprogs/mkdir_p.patch

diff --git a/meta/recipes-devtools/e2fsprogs/e2fsprogs/mkdir_p.patch b/meta=
/recipes-devtools/e2fsprogs/e2fsprogs/mkdir_p.patch
deleted file mode 100644
index 2dbeba1095f..00000000000
--- a/meta/recipes-devtools/e2fsprogs/e2fsprogs/mkdir_p.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From e143a900199c5bb10b28f3fc8f4d36bbb6ffdd5f Mon Sep 17 00:00:00 2001
-From: Joe Slater <jslater@windriver.com>
-Date: Tue, 7 Mar 2017 14:53:19 -0800
-Subject: [PATCH] e2fsprogs: expand @mkdir_p@
-
-Add AC_SUBST to configure.ac.  @mkdir_p@ is currently
-not expanded so no locale data is written into usr/share/locale.
-
-Upstream-Status: Pending
-
-Signed-off-by: Joe Slater <jslater@windriver.com>
----
- configure.ac | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/configure.ac b/configure.ac
-index 131caef3..ca448d97 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -938,6 +938,8 @@ AC_SUBST(PACKAGE)
- AC_SUBST(VERSION)
-=20
- AM_GNU_GETTEXT([external])
-+dnl @MKDIR_P@ is expanded in AM_GNU_GETTEXT
-+AC_SUBST([mkdir_p],['$(MKDIR_P)'])
- dnl
- dnl End of configuration options
- dnl
diff --git a/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.4.bb b/meta/rec=
ipes-devtools/e2fsprogs/e2fsprogs_1.47.4.bb
index ed396da8a2e..2850196e6c5 100644
--- a/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.4.bb
+++ b/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.4.bb
@@ -3,7 +3,6 @@ require e2fsprogs.inc
 SRC_URI +=3D "file://remove.ldconfig.call.patch \
            file://run-ptest \
            file://ptest.patch \
-           file://mkdir_p.patch \
            file://0001-lib-Fix-parallel-library-build-ordering.patch \
            "
 SRC_URI:append:class-native =3D " \
