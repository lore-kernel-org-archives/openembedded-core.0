Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.21])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33275.1796209424552935469
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:03:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=fysai2FW;
 spf=pass (domain: est.tech, ip: 40.107.162.21, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tXhgCaMx8QZtL6CpYJS1k5K/1zLnSM4/KoHlrpaS5fscPeQK28sfWRFey4exCRInqDh1khEimjOxoRiZ5KrCTIl/YTxICJz9esbWlPGhGASHpZDy3M/bqQm0BOrFiqVZt+fIxCN1xrD9EAi2KLl/MvuIBZ70cDmozmUE0rsLApyCmHvOvrcbXikvS9zgZw7IgmweJlBJTlAS/Lr1iDrAdA5Lwcd+pxILJ7OE7Ab2cb6w0FMCZc+wIEVu6M5GSRy1qb7I6xJ5Kf+vjbcKDcrH7I45ztCzlsvzWyXzk2FAqbjHW2Q698NQ3SwSbfbCnPI6c58XjGe0IPiZZXIQ744E7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YtBajgU2zjZswhh5fLD7QDUNCORYlcysjgtvvO+7lyc=;
 b=wp/3Z5bRUSOeZK9uKwXjlbRoAONGN0QZhboOXP7M/0SX34kwdRxFbrI3cFFcTS+isEnp/cFoY78sZM0fO17f+BB6C1hP/ZkH3Ca7ZyBowBTQZ8zvZDB6IvQTzyJmSaQVuXrGw6g3XgMZUxY3xOBweIrXk0yZe7NadbhIqdbPUwZzuSpxeYfKozXeghit/OpUxoW4ElSnmk4jV7NvpYIbMWF6LTYjTYOjsxiJKCSlxFevW4qijUjlHbgXJuz+is890ky6hpDaUCshQw/ISf7OAXOkEm/b+elUJudQ/YgDhnH+vRys1mtT8MR/ok6DwKpMppKn+mocyw790Hi5i5/mjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YtBajgU2zjZswhh5fLD7QDUNCORYlcysjgtvvO+7lyc=;
 b=fysai2FW1XJUozRL73QNAf1mllwJ5XUTzJh+UGsVwO0OVmjy1JduCXsrnbo0QBoYqrBAgGiLaxuDYonSUEjenJ5N/d5EQtmpS6CLVsVYgZ1yZldRaOhHks1JiJiBsbai6EheJbBasefMKPZ+RrRNmzekilI+0U5GyG2FTYUe9CaWZmEmECvN6k9pPsQvxTV722uxRfecSYCUTtxsFXej6DJTp76O2GcZh6hBY0nw4nEvotw98W+S8PqZe+1KcWspiqVLByyUjZWqAlfzO/CjL+QHW8mD0gzRVCqmHb//hTMeQLP5MxVSugPAhjVndhPjjkvdhVL8BBFVF6J4+dLQrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7PPF4745BC5FB.EURP189.PROD.OUTLOOK.COM (2603:10a6:20f:fff1::690) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 11:03:41 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:03:41 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/3] webkitgtk: upgrade 2.54.3 -> 2.54.4
Date: Wed,  2 Dec 2026 12:03:36 +0100
Message-ID: <20261202110337.65021-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
References: <20261202110337.65021-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0082.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:190::15) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7PPF4745BC5FB:EE_
X-MS-Office365-Filtering-Correlation-Id: 39ed38c1-1419-40c3-eddd-08df5063ec9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|260925021911599003|11063799006|260925022911599003|260925021311599003|56012099006|261021121427099003|261009221727099003|261009220027099003|261022105027099003|261009223327099003|261026121527099003|261026140227099003|261009221227099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|261021123027099003|12006099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 92E6jHCCkR8qE8BOMiwCF6PJb1Z8UPMkJsX6rbBNDRDNX7dGv+g9qPjPQgkC+ln1PIkdPe8DptFlGsV6YoDNKbRiAJsWEqRIbynXCTpKB8wk+LkoE9SjmDeOF59hIsdseEFAJ6H05UyrI7PFr+DT6/aPygbw9lxx10gAT7eOd+6qF9wEuV4sBhv0eRvKboTvUJmXJ+srAGVbxZEirC/ivZNkqSW/Ctbi4jb+RD0cJWhA62eVlC332xCazQ4k4pmc/wxxaRK+OarffqDitpQ4o8+N4wJzTI/1lDqgt4S1nEdGLnulAZWGj6tkIsp2p1eO7ajuGcYVUnT6DkWu40ySCsuDBA9QXN15fSKpZW9iZfLnHGs5YFtQqCBD/+K4kWh2J4j+5x8R1xtgdK99vs/rqmhVzwtNk9p8MOditYKv0AbwROaslbukfi56qxchMzZKt1S1mnMr2flKSMDxwEobOblCm4HEJlgVFxo5XE4fHEVo8PpvfLqHaIhUQ7fhHN7sLiRchdIdd8CdCLD+rN4oLMeKCz4aV4zAl5qXMl1juds5Nj+5ccq3jpd2KeZ/BBt5mIQVHgdDw58FlQVJzlPGUU/PVywtDpTW1hyhQsQ8WkaCu4UUJpAuUi3bLPgBpaZt
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(260925021911599003)(11063799006)(260925022911599003)(260925021311599003)(56012099006)(261021121427099003)(261009221727099003)(261009220027099003)(261022105027099003)(261009223327099003)(261026121527099003)(261026140227099003)(261009221227099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021123027099003)(12006099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QjbIdPf4cfu2PIyl7X4+oPV292qR78oaf/OJfrGNY1iYVaDwOUfnDAdJA4Of?=
 =?us-ascii?Q?TyCeb9LTZo14gk3HRVOEchiu+1aGUihLpAa6//EK/fVfrzVXiRvcFX6Fzg0G?=
 =?us-ascii?Q?UJT+El4TmHbVNKJCE5/X+UtrUR4qz4wXRZZUWibqMMB3wXfI+TWjg+zdsJUh?=
 =?us-ascii?Q?bmchiLqwUYsKm9Pg099Xsl6F9ISZ8oTiTkdzRdR7ojE+QTULXLtFYTYDz2G3?=
 =?us-ascii?Q?0Qqqyvc/rp+qqqb81S4D0HIKE6E2Qy9ERFbUUMtkL8fY6ZmVo0axclBi8Pxw?=
 =?us-ascii?Q?oCBkSTw5ZWFiKShs9aaPasVh8yhN0EhIqkwSCJUb8Bi2KncPYMUlYEH3Ff27?=
 =?us-ascii?Q?YICVj4lxsgfiu7GgacMm4o+UxBZMqYSXhxZoi1d5EkM6Mx0oRk9c05lEUMBO?=
 =?us-ascii?Q?+rWXXwTil0FEshXwmuYIQOli/3KWztmersOJUO9Ocb4AAfswWNTM604Brle4?=
 =?us-ascii?Q?Z5TjLeWXa13R7Te0EC8oQCFx6vY3lo9WEDorvBOKK4/X136IHqyEHoBTDymM?=
 =?us-ascii?Q?rATQjD4ggiGRfQNp3jq5xC9g9HAtNcDgWC5xPJD3Hu/z5ytnCztlTC8GPMdu?=
 =?us-ascii?Q?SGS2xBQ4xYZPt28jPGe4VmMyXK0ZDfQcbqb8djGil0g4PKBmkzIfzEBtJmNt?=
 =?us-ascii?Q?s99GHzWZbiVc3s18Y490Gl6HaRnPZVrDCxABprFWNK9xhG4Ic39M8/eHiyiU?=
 =?us-ascii?Q?Rw1/48g8RfdPRSsMXIwDMLXW7vTt/9EZ7Fpcwtcbnvnb9lb+b6DE3Q7UHQze?=
 =?us-ascii?Q?temvzeRRHAM+p00QYyI7jQum+qqf3np3bp1QGGzUNweaBJr4hi4tsU960ig5?=
 =?us-ascii?Q?70nXaeKzX69j4q4vPpRZC8bET/Yaj55Ggfo93aNlz4K5xeqwKYCL0uS7oAhb?=
 =?us-ascii?Q?u8S38Sqn5BoHLqDQoyDO15FK8WeiAC2xhErABFz5gFsDU8vfKjc60/6wsOFM?=
 =?us-ascii?Q?lPeqKtGG2bRD5GQXNPRWlFFD/tkxDTips25t7+PpFyUVXYBmLZ3oEyoINNkz?=
 =?us-ascii?Q?9wgoF0keZ5CRmBcdNg1+Kt4xkApvT3xjiJRBd8+FpcmWgL+1m1DymGRquE3C?=
 =?us-ascii?Q?pe6IvWrPvE7ghjXSuguBQ/XA13KKpJmLcvkOjakfcSrWdI63cgEhW8UorsYU?=
 =?us-ascii?Q?MMVBBHii2Q4Twj6K6yKPXw6/DU8csvefYNM90Oz7MOkih75/IUsPkTLQ8xpb?=
 =?us-ascii?Q?u5D7mAkfyKJwDSgZcIC47Vh6c2z0CeLYf/kEL39F9KJjD5IcexQiKpFVI1XT?=
 =?us-ascii?Q?IAHFUIgNUg/sQAu3rAxkCfC/WyIhE692Xuat7UgdJxd11NKjiRF54+N2pRFb?=
 =?us-ascii?Q?LcwhhOeyNk2hXruqDVFwsQqB6f5YjWP1R4sx2ks+MqgzWWii2eQ/rHfoRUwL?=
 =?us-ascii?Q?jq7PDkr3OwFJh+YQ1B/n8lC7MlpiJ/ZNSnN4rymyg+niRL9IYLbgDReXAbr/?=
 =?us-ascii?Q?njYM4CRIBOrKZDHCVrqJb3NpkNSEDchrqrj7Mzxp8wcEOtYVK9OzLAaVbHAz?=
 =?us-ascii?Q?9LcbmVn6tudi/hv/jS7tOkkZMhTHAoMASKxNn9FlKuSoqwm45kjf4SezHAaG?=
 =?us-ascii?Q?3IX1TztsWVm8kPPNqidYKo5ThqEO9gc3tPi+rsZM88696oGtOB9Dj/i4Lad9?=
 =?us-ascii?Q?dMTKEQ8xqhgflwtgL/oD4VWfRHSEzvFb5oATfJOjIT0YMSk4e8cGLOJudMAN?=
 =?us-ascii?Q?RR0qm8TW2rSGGf+ivFziggN5cqReXhKWhvwbEXE0yuhc3smggffB0mz1PyhM?=
 =?us-ascii?Q?q8JZGLYz+g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 39ed38c1-1419-40c3-eddd-08df5063ec9b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:03:41.3370
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M3lhqVSVw05z7crR42iopEyOlDlGa7qUwidhK1MkjLtRqIEaeNBbd+9Z9s81rEXsYbrNkcMHFRRYddniaIwhGlw9fLhJCuZzA2vgq6Szs9o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPF4745BC5FB
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:03:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251813
Content-Type: text/plain; charset="utf-8"

ReleaseInfo: https://webkitgtk.org/2026/12/02/webkitgtk2.54.4-released.html

- Handle setting the GTK_INPUT_HINT_NO_SPELLCHECK when the spell checking i=
nput hint is not set for input elements.
- Ensure that the on-screen keyboard is correctly requested when using GTK =
4.14 and newer.
- Improve memory usage when reading WebSocket incoming data blobs into Arra=
yBuffer.
- Improve handling of critical memory pressure conditions.
- Workaround GL/EGL fence file descriptor leak in certain versions of the N=
vidia proprietary GPU driver.
- Fix fullscreen video playback in Reddit and potentially other video sites=
.
- Fix gamepad input not delivered when web views are mapped and visible, bu=
t not focused.
- Fix the build with release logging disabled.
- Fix the build when using the bundled libsysprof-capture library.
- Fix several crashes and rendering issues.

Thanks to all the contributors who made possible this release.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...CMake-Add-a-variable-to-control-macro-__PAS_ALWAYS_I.patch | 2 +-
 ...FindGObjectIntrospection.cmake-prefix-variables-obta.patch | 4 ++--
 ...Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch | 2 +-
 ...libpas-Do-not-include-stdatomic.h-from-C-translation.patch | 2 +-
 meta/recipes-sato/webkit/webkitgtk/fix-ftbfs-riscv64.patch    | 2 +-
 meta/recipes-sato/webkit/webkitgtk/reproducibility.patch      | 2 +-
 meta/recipes-sato/webkit/webkitgtk/sys_futex.patch            | 2 +-
 meta/recipes-sato/webkit/webkitgtk/t6-not-declared.patch      | 2 +-
 .../webkit/{webkitgtk_2.54.3.bb =3D> webkitgtk_2.54.4.bb}       | 2 +-
 9 files changed, 10 insertions(+), 10 deletions(-)
 rename meta/recipes-sato/webkit/{webkitgtk_2.54.3.bb =3D> webkitgtk_2.54.4=
.bb} (99%)

diff --git a/meta/recipes-sato/webkit/webkitgtk/0001-CMake-Add-a-variable-t=
o-control-macro-__PAS_ALWAYS_I.patch b/meta/recipes-sato/webkit/webkitgtk/0=
001-CMake-Add-a-variable-to-control-macro-__PAS_ALWAYS_I.patch
index 5e1fb8b265..05c8d9230b 100644
--- a/meta/recipes-sato/webkit/webkitgtk/0001-CMake-Add-a-variable-to-contr=
ol-macro-__PAS_ALWAYS_I.patch
+++ b/meta/recipes-sato/webkit/webkitgtk/0001-CMake-Add-a-variable-to-contr=
ol-macro-__PAS_ALWAYS_I.patch
@@ -1,4 +1,4 @@
-From 73f7316ee08a5369555e3e631d48ba6a5a01cf9e Mon Sep 17 00:00:00 2001
+From 300097c392fa478be2ec694d044046ff16bea708 Mon Sep 17 00:00:00 2001
 From: Kai Kang <kai.kang@windriver.com>
 Date: Fri, 11 Aug 2023 14:20:48 +0800
 Subject: [PATCH] Add a variable to control macro
diff --git a/meta/recipes-sato/webkit/webkitgtk/0001-FindGObjectIntrospecti=
on.cmake-prefix-variables-obta.patch b/meta/recipes-sato/webkit/webkitgtk/0=
001-FindGObjectIntrospection.cmake-prefix-variables-obta.patch
index 5a9be94836..9fea8c8a31 100644
--- a/meta/recipes-sato/webkit/webkitgtk/0001-FindGObjectIntrospection.cmak=
e-prefix-variables-obta.patch
+++ b/meta/recipes-sato/webkit/webkitgtk/0001-FindGObjectIntrospection.cmak=
e-prefix-variables-obta.patch
@@ -1,4 +1,4 @@
-From 773c76b7f22c213fd8b67dc6952c3c715973ee4d Mon Sep 17 00:00:00 2001
+From b0db2ca47becfc7599df07f6bb1909e4cd4c2e80 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Tue, 27 Oct 2015 16:02:19 +0200
 Subject: [PATCH] FindGObjectIntrospection.cmake: prefix variables obtained
@@ -14,7 +14,7 @@ Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
  1 file changed, 3 insertions(+)
=20
 diff --git a/Source/cmake/FindGI.cmake b/Source/cmake/FindGI.cmake
-index a8a56fdd..572ca99c 100644
+index d7f8ccad..7c7fe3d6 100644
 --- a/Source/cmake/FindGI.cmake
 +++ b/Source/cmake/FindGI.cmake
 @@ -72,6 +72,9 @@ if (PKG_CONFIG_FOUND)
diff --git a/meta/recipes-sato/webkit/webkitgtk/0001-Source-cmake-FindGLib.=
cmake-do-not-set-include-dirs-.patch b/meta/recipes-sato/webkit/webkitgtk/0=
001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch
index cabdd3dab1..b8cf04d73e 100644
--- a/meta/recipes-sato/webkit/webkitgtk/0001-Source-cmake-FindGLib.cmake-d=
o-not-set-include-dirs-.patch
+++ b/meta/recipes-sato/webkit/webkitgtk/0001-Source-cmake-FindGLib.cmake-d=
o-not-set-include-dirs-.patch
@@ -1,4 +1,4 @@
-From f4361f879eefd480197ba0210d102c2100a4c24b Mon Sep 17 00:00:00 2001
+From 9add97ffa82581602dc3b9d9433328f8a35b515a Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Sun, 21 Jun 2026 22:57:24 +0200
 Subject: [PATCH] Source/cmake/FindGLib.cmake: do not set include dirs from
diff --git a/meta/recipes-sato/webkit/webkitgtk/0001-libpas-Do-not-include-=
stdatomic.h-from-C-translation.patch b/meta/recipes-sato/webkit/webkitgtk/0=
001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch
index ef962bd742..c806ea67a2 100644
--- a/meta/recipes-sato/webkit/webkitgtk/0001-libpas-Do-not-include-stdatom=
ic.h-from-C-translation.patch
+++ b/meta/recipes-sato/webkit/webkitgtk/0001-libpas-Do-not-include-stdatom=
ic.h-from-C-translation.patch
@@ -1,4 +1,4 @@
-From ed10e504c0a627769973d3078548bbd54ed750f9 Mon Sep 17 00:00:00 2001
+From dd939ef6600b629a0de01470fc65f4a324801855 Mon Sep 17 00:00:00 2001
 From: Pablo Saavedra <psaavedra@igalia.com>
 Date: Thu, 17 Sep 2026 12:05:38 +0200
 Subject: [PATCH] Do not include <stdatomic.h> from C++ translation units
diff --git a/meta/recipes-sato/webkit/webkitgtk/fix-ftbfs-riscv64.patch b/m=
eta/recipes-sato/webkit/webkitgtk/fix-ftbfs-riscv64.patch
index 5d1687f039..03e636084e 100644
--- a/meta/recipes-sato/webkit/webkitgtk/fix-ftbfs-riscv64.patch
+++ b/meta/recipes-sato/webkit/webkitgtk/fix-ftbfs-riscv64.patch
@@ -1,4 +1,4 @@
-From c9ef6dd13cbdc16b1ba50757451d631f572c723d Mon Sep 17 00:00:00 2001
+From 16c5c34bd5d20c4d9019a7d561142610801fb0e1 Mon Sep 17 00:00:00 2001
 From: Alberto Garcia <berto@igalia.com>
 Date: Fri, 19 Dec 2025 10:10:41 +0000
 Subject: [PATCH] Use WTF_CPU_UNKNOWN when building for riscv64
diff --git a/meta/recipes-sato/webkit/webkitgtk/reproducibility.patch b/met=
a/recipes-sato/webkit/webkitgtk/reproducibility.patch
index 9ca40a0ad3..441496bfa7 100644
--- a/meta/recipes-sato/webkit/webkitgtk/reproducibility.patch
+++ b/meta/recipes-sato/webkit/webkitgtk/reproducibility.patch
@@ -1,4 +1,4 @@
-From f0c2db534b2807465a36f6e23011dad9cf711da3 Mon Sep 17 00:00:00 2001
+From cf08f81cf2d9600b639aa1a9d8dd93864621655e Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Mon, 3 Jan 2022 14:18:34 +0000
 Subject: [PATCH] webkitgtk: Add reproducibility fix
diff --git a/meta/recipes-sato/webkit/webkitgtk/sys_futex.patch b/meta/reci=
pes-sato/webkit/webkitgtk/sys_futex.patch
index decd5d0d5c..4880b66641 100644
--- a/meta/recipes-sato/webkit/webkitgtk/sys_futex.patch
+++ b/meta/recipes-sato/webkit/webkitgtk/sys_futex.patch
@@ -1,4 +1,4 @@
-From d537da81bbec0c05e10525c0a29e0af9128c0ce4 Mon Sep 17 00:00:00 2001
+From b1076542e96e20e7069bab7220f484dfe194697e Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Wed, 18 Dec 2024 20:24:22 -0800
 Subject: [PATCH] Fix build on newer 32bit architectures with only 64bit ti=
me_t
diff --git a/meta/recipes-sato/webkit/webkitgtk/t6-not-declared.patch b/met=
a/recipes-sato/webkit/webkitgtk/t6-not-declared.patch
index 2a59f3b2d9..ac14c80fbb 100644
--- a/meta/recipes-sato/webkit/webkitgtk/t6-not-declared.patch
+++ b/meta/recipes-sato/webkit/webkitgtk/t6-not-declared.patch
@@ -1,4 +1,4 @@
-From 668ee03b07f9d64b1e7eaefba6c74ed1975f7b7c Mon Sep 17 00:00:00 2001
+From 4e4f6a74006774c31915a855986b820b781944a5 Mon Sep 17 00:00:00 2001
 From: Michael Catanzaro <mcatanzaro@redhat.com>
 Date: Mon, 5 Feb 2024 11:00:49 -0600
 Subject: [PATCH] =3D?UTF-8?q?LowLevelInterpreter.cpp:339:21:=3D20error:=3D=
20?=3D
diff --git a/meta/recipes-sato/webkit/webkitgtk_2.54.3.bb b/meta/recipes-sa=
to/webkit/webkitgtk_2.54.4.bb
similarity index 99%
rename from meta/recipes-sato/webkit/webkitgtk_2.54.3.bb
rename to meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
index 59f864a44f..66cd1f4ec9 100644
--- a/meta/recipes-sato/webkit/webkitgtk_2.54.3.bb
+++ b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
@@ -19,7 +19,7 @@ SRC_URI =3D "https://www.webkitgtk.org/releases/${BPN}-${=
PV}.tar.xz \
            file://0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs=
-.patch \
            file://0001-libpas-Do-not-include-stdatomic.h-from-C-translatio=
n.patch \
            "
-SRC_URI[sha256sum] =3D "2779c1b46f88762e8400650271ba14452dc4e30b3705998155=
2d8b562b7d0862"
+SRC_URI[sha256sum] =3D "de57254e61b024d60f2a17455c7bcee50722a118f2b623afa0=
ad42ad1d2c0b6d"
=20
 inherit cmake pkgconfig gobject-introspection perlnative features_check up=
stream-version-is-even gi-docgen
=20
