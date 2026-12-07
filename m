Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.57])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15858.1796649796965058153
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:19 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Gd9BmWBp;
 spf=pass (domain: est.tech, ip: 52.101.83.57, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r/AM5oOjXJTDgHXE62G6wMJMwSqDY4vuTrlE/pEHp/S3HJwIu3y31KjS3OaYKWngrHayMU/0Xw0yYhc53XdftqDVZ1tmnWv/zy0SFWMkuTYWW0L2Hnd/k5fnin4kJXQAg6DoQFyc7QgbswWiM+gGonK577Pf8JcIu9zQeTnOPzT4yBiPIMUFAuyyrfT3kTYwcXG5bhyYKBr/vMvKROL7oNPYhQMK4g6196XlmxCDGQbY8qpAdhs4L/OmMTQrMR/dxlp2m2y50v7TEZLet9wchP+EEuW0BaPZxQNYkn/wvd6NepxeuI1qxfzvI/8HbzczUXRLEuvMd/BNWXAskHCsFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UyhcKtrrL3noGaDFCQIGv9S8g3RHmuND0Mtr7PW6pbs=;
 b=a2FfNCqjlmUCqkZtR62th1G8qtQttn+VTQXjLWJr9iCEv3HY37Uqkvcc3Svn2GKL8fqGQHpM5m31xbYLUZDRAqZQ82ipKfS0cDkpeGMLPPoG6z5jJNncDmf+gyob/UmCWT7alC/LcZtL3nWVwSEjELVPLqQ1kCouDQWb5d3d319Hd8TDwXOMWjYcOdXHHwnFZKzjZyyBM7rdbXPLAn8nnmQcbDy9yaOS/TmhvNzSdPXt0pylFuEQmzuauWg7YKmCixVKGyFiDLmGI8KXeR9ObMsImDzgqqMCBcQU/1qmsdFZJu4OaSPWbdMt1unMOrenLMLwxnaWG48ZrQkZrfJOnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UyhcKtrrL3noGaDFCQIGv9S8g3RHmuND0Mtr7PW6pbs=;
 b=Gd9BmWBp7qQQD9TB7qRjBbOHAxY468ndYMz9WzVv49D1dF3XndOa1F5NuaZh7vwDUvk/p87gFbzc7BuWywNqeZtsVza9ZYI4FmWRyaZc+a3lRP8IN1Qp+kq+1GE3vTKTWlYVUIsIaMF7yBJ+VqgPINgUyBTdgDsUpkjCUPTGirTOy0XMBa14dlfCQEGfseJnbbG19DUIPUB7j8h4xpqouv438nsyNm+DkotltXlvtHWB15n4JHoAKaGC0BDK12V6cVqBTRKfl6v85alMk21QFblwEWR5kOCBxrwq1kfQecQ7Rd8SqmmOufUdOMoaRz8euj2k83AA/IDDAs4X2V0pdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7P189MB0916.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 13:23:12 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:12 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/8] libx11: drop disable_tests.patch
Date: Mon,  7 Dec 2026 14:22:57 +0100
Message-ID: <20261207132301.12424-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
References: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0519.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::6) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7P189MB0916:EE_
X-MS-PublicTrafficType: Email
client-request-id: b5ed50dc-7b19-402e-87ab-344a816ff748
request-id: 8a426914-883b-4b2e-002c-08df54653c25
X-MS-Office365-Filtering-Correlation-Id: 8a426914-883b-4b2e-002c-08df54653c25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: lEip3nurMZAHZYBNE5FVN/HcGz3l+BDnPk4U6fRK3t+Diyh2v2G5IlCcDRIElH31d5o++zg5Af32YiCMGHhn5wTt67tup/QeA8wgdJs93jmHu1HPda60q2270fXRSFE0oxBENSB7/MdB5zJKR1ApOu38UT+KJksVuzqUOYRO0IPV3CV8vrX0CIu4G/kqMft5+jJq2z848Ao8Ee0id+EmLcexIIXZzwKXOlkfLap4z1DYfiquA3Z/6UoLLUuSDW1OKdLc+yEcBwoIGXPOmS9TFQo02ByCfJbHhlclGHZ4YU+Fhr6SQL2DM+xYGkwyVWVZEO52UVCIgzHgnQQwv5IJeeP7ta+txQVt7XQZhdRTBvf+F8j0HChMwwzxalPtjvWR6bgQfxg48+Pl/+U5JJrOByoClKFSxkNF2dDNo13My8cDuP5OUE9AQhNsJHdoG7iQ8vA/NVxcl1ROczlhEos8Vg3oytG3vtzjkRXPy6AJgLPnOOGw0f/E4mfut4pLblc0TmYRWLZ1WEPoqEhg/jlivVXKEXvET4FULFItbAbOistYtbHTTVZ0kNvjkXYHHGT02YLyS12cAsHI4aT4aVAu2levmS5il5mPA8uvcRL65xfHepBTDaVvjPlj0qFa9l9rhZbMbZ+F33z8TlxyDFOXI5Htp+KWUHwRICm22/yrD4s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/OLsxNbO3JofFKNcwhjirz66nNdIu7YVEU5J+1o9w0coL+ckGY0cXLo1YuwP?=
 =?us-ascii?Q?Y0ughpCUXoJMhRmnUlbA5dQ3MBMYffNTuCX1VdkIgGxf+BKjtFxbZDLkRtPS?=
 =?us-ascii?Q?AwXy7y7rzNIbpr+L4GkbvptYJ26j9lrfr5MpQk1XNZFVuGWVOYTCK4gGOd0J?=
 =?us-ascii?Q?E8ysVznGWosqz/PLe08iuVVau6liPoyK9uNHKmbD9Zxia6IDLTiQE31H5xSE?=
 =?us-ascii?Q?exDMRvcpQ3QIUCzeIzoppH22PU9hZqS4CxVwdb71nkyF5JIdu5LgUsMjV61L?=
 =?us-ascii?Q?W6DxNBaXmrCkb5lVEg3kluTZcerVgzCQPdePelJT13hFf7fdefm80MwxIwHZ?=
 =?us-ascii?Q?mCSoW+5tcXhKWRtx6UmxmTv34K8wDM8ALuJzpdrbMzzjCFfCMTUivs8rxTuq?=
 =?us-ascii?Q?etEhuWjloZDuVQlnFMQp9z3iDm4DdPNAPJmnZFHuq6yTnFn1+Qrw0o1m4+ND?=
 =?us-ascii?Q?0LYTwDghAuPzoxHKere6DDYcD3CLtTMb1igFSmFkIxnSi+mHUMLsU91LSPML?=
 =?us-ascii?Q?N20ZghiHIXSXE09g/3t/s10faUhWUus6ncHOrKPmyqmF+D0UeJm0dLEKTC2k?=
 =?us-ascii?Q?cGP4jKBSxJVNkfj73wvw130geCU+BvONXtiLzNrxUP/WRsMMa3OVH3Su/rDE?=
 =?us-ascii?Q?37QdkherFd0VcKyylJRVbwXh4fS25S9SfwgEAXiiXTOR6mjdXsAzpO+W6ddG?=
 =?us-ascii?Q?U67ussNG0T0oj9qBQRPKeZWzBATocomshICTUS2H4V+JqIbdQBFyVbzBlvEH?=
 =?us-ascii?Q?C/ydWr2VE2t+gIhs4HR9EphXijtfiL1ah6oLH1Ue97Ig0sZ13ury0LeCzXce?=
 =?us-ascii?Q?mabHS6o9hXNAU8k1uyqkETQJ7KczUdFb/qZTrnEKvtzwurPcuZXVJlRsVLVF?=
 =?us-ascii?Q?tOevsTjz0ATTCMJoNq6PDiubWMpoMVBURVT49y9wGwAE8z3DSR0mCVytJTq0?=
 =?us-ascii?Q?aN+wkXQ/RPsL8hEelZ6mqcDtEcCd/ibvbHI57VNewxIHuUPtRkYSLpLd0RsI?=
 =?us-ascii?Q?qjU8RY8XjSIcsx9kv7QY40/Ll4trDl+S2p99baXPVt2ZVeZuDk8p9P63e+t6?=
 =?us-ascii?Q?DQpsOG95nYacy4wvRwV4+gqpgskkedb6F9g70qinCKT/9x0Y6htyV8SzpYVN?=
 =?us-ascii?Q?GuPDDhF7+zCOB+N+zWTg2EvRBlj6Bvhibe81BynFVRXAXyM/CzBPeEKTuPlN?=
 =?us-ascii?Q?xXFy/Ff2E6bAji0zgRXQGMgur0Sl9ndzsZbu+/IqKazJOZYbVzFQ6RUzluJp?=
 =?us-ascii?Q?cZIxRVl42iUKU9heru7LGUI+JV89k9kys6bVJb1J7E/T7cMjkBd1S9FMJ9dP?=
 =?us-ascii?Q?zbjR5IvRfLUXZ+8I947vHo4i2zgIauxm8JbvqzEeNHzRAT6ZIuVp032kh0+u?=
 =?us-ascii?Q?wmpJ4vtoXqnK2hsUXKczg2A9TsOvHV9C2RVo3ma7iZ3INaos4QgX2YAO+zBq?=
 =?us-ascii?Q?I+NUyQB9fwNHyzme8ChWHhzXLt6oRPk1+hr0jiHHQWKxxjWCNG6yn2q5xkkY?=
 =?us-ascii?Q?NDilwqlPf7GP4PuL4V3TViqy9Msr8au2Sc7bPlCdWXRLhfrvoZeKNTi5LbZX?=
 =?us-ascii?Q?LI/4W4loVlFXpgCHxXxuFOApa1GMnv4Z/DOscYghOgtICgBa2/JZYHFGLitX?=
 =?us-ascii?Q?4Ol/bqr1S1YBr7TiTccSK2fZBxdp3PC48LdsQl3jQaje8xMJiy/BnSoCQGRw?=
 =?us-ascii?Q?Ya6niF5dJMU6BbAkRAUQnnXH5DhEOoCM5MfEwIEkdun50U54Q9iykxxdXeEm?=
 =?us-ascii?Q?bjtFYk5hjiNUgXp2HvdTV1YZefShXXA=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a426914-883b-4b2e-002c-08df54653c25
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:08.8935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Xb5Ymt2jZ/YOSJekfEIT3ww2k0ZuKS11n/QjiPa1Te8TsXRkaJXuM2XbtIdbV/0w5aBSwmIP9X84PunP9ylF57GavXRcT3myvap/uTRHhk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB0916
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252202
Content-Type: text/plain; charset="utf-8"

The patch was added to work around an automake-1.13 issue.
Since the tests are not run during the build, it is no longer needed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../xorg-lib/libx11/disable_tests.patch       | 32 -------------------
 .../xorg-lib/libx11_1.8.14.bb                 |  2 --
 2 files changed, 34 deletions(-)
 delete mode 100644 meta/recipes-graphics/xorg-lib/libx11/disable_tests.pat=
ch

diff --git a/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch b/me=
ta/recipes-graphics/xorg-lib/libx11/disable_tests.patch
deleted file mode 100644
index 6d358b1f43..0000000000
--- a/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 26c415e836439d2212cea437e11cfb6396436fbc Mon Sep 17 00:00:00 2001
-From: Marko Lindqvist <cazfi74@gmail.com>
-Date: Tue, 8 Jan 2013 09:16:37 +0200
-Subject: [PATCH] libx11: disable tests
-
-Upstream-Status: Inappropriate [disable feature]
-
-Signed-off-by: Marko Lindqvist <cazfi74@gmail.com>
-
-Update for 1.6.1
-
-Signed-off-by: Kai Kang <kai.kang@windriver.com>
----
- nls/Makefile.am | 5 -----
- 1 file changed, 5 deletions(-)
-
-diff --git a/nls/Makefile.am b/nls/Makefile.am
-index 7eda58e..4d4050b 100644
---- a/nls/Makefile.am
-+++ b/nls/Makefile.am
-@@ -36,11 +36,6 @@ locale.dir: locale.dir.pre
-         < locale.dir.l1 > locale.dir.l2
- 	cat locale.dir.l2 locale.dir.l1 > locale.dir
-=20
--if HAVE_PERL
--LOG_COMPILER =3D $(PERL)
--TESTS =3D compose-check.pl
--endif HAVE_PERL
--
-=20
- # Per-locale data files
-=20
diff --git a/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb b/meta/recipes=
-graphics/xorg-lib/libx11_1.8.14.bb
index 5e35bda3c5..3f02ffd246 100644
--- a/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
+++ b/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
@@ -21,8 +21,6 @@ PE =3D "1"
=20
 XORG_PN =3D "libX11"
=20
-SRC_URI +=3D "file://disable_tests.patch"
-
 SRC_URI[sha256sum] =3D "bbc78c46217174655c2b32b138ad119f3ac15f50808b4d0b3a=
2677a4b1afc950"
=20
 inherit gettext
