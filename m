Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9279.1796127078219381863
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:11:19 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=L47S/+2g;
 spf=pass (domain: est.tech, ip: 52.101.69.22, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cfh8AVcjbaeFYSDTVVd/pt4a8nsiDW51bwOI5RekGsfdoZK2eD3nslkrk/d1dqtofjUT3cMVeQlVcbjEfKI/xyq1u5wxWYkjCQqcEcOQapn030GzgxwBEbzszaHFsgG5dMQ/IYUbYn0qrKEmRHnz9hRdreFHEEPJ+fwoFGYMsrW2pUs9cc0JeBr83y7nHsg7QtXOBFcqOoR//7j0f6Zs209AmbI4fPHJ7r4AoPUD6a7g1WoZN8I2F1GuTw+obwBp8gi+2G2ck/ykPBH+Zn0j1JKMxoFGBX5EUuhW9aifsTKhaRsC0fz9XR37Jlvd8mBSeeDR6NAf70hsxwmTQsq4hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VNcIjWL965N1c4ox+ZS6EG7QtXoV8mxv+GB7RgP6iag=;
 b=EnjVly21sMC01G35Du27z8r0zYqr/NFvJM5icsizfw/fbiVX1mJlJNXRJTgGkYbpvl1LgSmoEfMB81tM8ZXsqZrtvtgj4mjpeYd/qX1zSaNdOeXUF+7LBISeBko6PVED/qFIn/itsbSWEZnZ022MtTJ356Wxvt0RJPwIw58mkR2bAgOgamf7TBdGfHZtmd49Cim24O5Ejl9ShayOEHvN+5rk51bykZSH08XtW5xnhBBVv88D4Uo8T9Ftow3gTljMjr2cAsh3Vo7/U7LpXsSmKHaZmEXRzdFghSknI/z62gpon381JnpShuKuWYHyaLyizcVytMG7l99upfU1xSQUsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VNcIjWL965N1c4ox+ZS6EG7QtXoV8mxv+GB7RgP6iag=;
 b=L47S/+2glLHzx7077pTbcbDj/zBVuflNO2bE1nu/WPlJGGUsMbf+9qLbeKfY4QglXOda5v0gHRKhSkPzn8D1f0xu71e1gNFmFS5QSei2w6+gWupLAOiYHpHz8N1wqNnLCd7HtTTidXEmUDxCykqpPl8GHQlPgcWFieHd3pg11GLbhHdRMUYZrDmwlCKfb9Ho0W/ar4sVcdCmTRJce3iWgg5UKpKEdvLNpqWCOcRtB3npKwC5N5EXnA7zXqhC7w+RUu6+WvWKZyrnWz0TiUg6QGs2Ie6D/+syGJ+9/kTzK/GKzHo80hQTp37mxSjKyK09Camy6IpQMnVv+fLyCihJXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:11:11 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:11:10 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/7] dhcpcd: upgrade 10.5.2 -> 10.5.3
Date: Tue,  1 Dec 2026 13:11:00 +0100
Message-ID: <20261201121106.51697-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0039.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:468::17) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P189MB2535:EE_
X-MS-Office365-Filtering-Correlation-Id: ffe31d6b-b4cb-471a-0e70-08df4fa42fec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|10067099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|11063799006|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: rITug/2nvpxkTy+iFLtuom1x2XdotyhFah3sR6EMF7oPXpn5j5E2Bg6AiqT+LRUA+audJWewDEZOQ45cnFoYLbCdxJY60cxNsUuo87XM9ozCJFb+FrGUDpnq2hO77/Tz6RofkMwYUa2Yg6EhzCeYNGkGVwK9RqF4wODiGxiC2rTUF2Ss/RGw7R6RthmwYf6uiEpdkY2y3WPp/igaShTG9yMVyrSquqh1sSyeDFm9YaYm7NzHjkbAaBNnel5AGkI1D/3uIlR+1zEAdwstq070dnUyOmhhuS8CJQDbWx/AfxDXf57U992PXLLnFhPvkN8JYINGaZM0DmcKOTl6TPUQlbkm1uQsqzfmqQtYuUchBIAcP5FRCf9scMHRR8pMeu7pErtoacxfFTk2f1zRl/EQpLz//ay5BlL75cjxbJlEPxsNbHp3QbpaAD908ZU3AtTjHe25ae2ThpYk5APRRq7cY+d6qT42NmGmndUQ7ksAqnSy4XwVxMKG21m9MQDJpHLReYhinbTew76SQgDnJ6shU3ZQBXE5Sb4Z5u8v1K+k8dIFbUJ89lD7ANMzZg98DykMED9V+kUIcTSNA8dueIBWQIyod4lJSPpXNnJm0nFI1ZIK8tqSDJFQAbpJ90RKMeh9gAENh1GAqs0OHXIwScJIh1fvdf76hQfRwOLfLim6ruk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(10067099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XScglvzv8710ASlpcyszDVdouq6DxFmxqkdwLmAl+H73LovdrcF5sjniggUO?=
 =?us-ascii?Q?JK3l76Sv33u+ZbhvVE8ts4rBwRo9LNWeyenY9/iC+GEJLyPKGYW9IDF+Zb3A?=
 =?us-ascii?Q?+qplDVEXO65zOSnjISPhd4g5pwf/uwQsHthI4jMbv3XqEOFhAsURtSaRHnC7?=
 =?us-ascii?Q?pFLxx8UE2mqWPNoBZLqhtqBdtFfcY7ytBw5IsC1NbXCaqVyQ2FznRHbwtrxK?=
 =?us-ascii?Q?3poWIFp65+dkejhKkq2ya3KHIaYLgKmmhUJzVyhQK5GZpcoDIPR0SoHoDuPi?=
 =?us-ascii?Q?C+TzJ5YIn1BARLhK7Bp0P+tbvJT7+myPE1pvHOv3xRNevUd2gwZwk9qI3EsT?=
 =?us-ascii?Q?89kYFya5eiRcg/nwWozTfPYV22OeyFFn7iX+u/PDuKJsQpyxVLi1LZ5zCUy+?=
 =?us-ascii?Q?/dq7jNAHUSHBC56zKU13Ed6Om0JNezKNJ1K2/b8U2RGo4WZDlwG9A8IczkH0?=
 =?us-ascii?Q?XAmWjuGx1HACqBXT8ZfG9dhGby7kyA5fFlhsDnlxhp0XLbR0cu0SJcii0VKt?=
 =?us-ascii?Q?zjgrGzTWee9nEXwNWrWYmcw3y4CLRP/kgAamxEjLX/3kWxc8hK5lk298+CSa?=
 =?us-ascii?Q?86kvz6Xbtym59z0IJ46fQKA4oI5bTB4hNgPBOdt6RTuFM41AHJHH6sJHmmne?=
 =?us-ascii?Q?fszMBopvutf7prS3bii+ozTp1S86q4Wfli9y4gcwXTXGNQp+vhdHcBuvWrMk?=
 =?us-ascii?Q?pSdb5aS5cL15X0nfUsIwgNrUNICdqO4gFunVjm6iu6wNQ//LUqqt/cvVchT8?=
 =?us-ascii?Q?oOgoZ6i8DhxjHY8XEGVdRLY6y1iFjUfoAQvEajToYWaDlQ5lhWgFw0Bk2GeJ?=
 =?us-ascii?Q?bAfP1HETlxHUTHTkgXSdhimVzLoNeBBuJl8HZ42bB0G+mb7q98aHg4bfZrDL?=
 =?us-ascii?Q?SEek4Kfg6xwcgmDpj1Tnfl/6Y7RIhDaQ4ZSkuAUJq8JUTia8k1SigvZMF6H7?=
 =?us-ascii?Q?EdiKUreXf7HWmHTLldgMTDrDKJxWIC6rOKEhX/62pgXBc8h4El/dYDt2xkFu?=
 =?us-ascii?Q?w5mQvuJO1REeRWTkAyNtxx/2U8CkbmVmCYJkrqgSCC5dFH4I5AKRpgPO+N3A?=
 =?us-ascii?Q?N4lPkwKqw9v8Y9xXSl04ReQzneOe/QhqUhNxgB6PyFgwIHsbFqdv2xvwcOGr?=
 =?us-ascii?Q?T11dnSTjRyzE6DnAWwfRELX4KvN6l1CBf+1GdUjJpzqFi6LnAZocbeDDZ5+M?=
 =?us-ascii?Q?Ds3IsGvwZyJQUxP1ovdNyoK5Dq8yISkvEUmuviuGJ7khsyWEqNL5TKQPE0BN?=
 =?us-ascii?Q?UujRXzmiySJ605eQuoMb1/OtXHUJzzAK3TKxB8QHxPmNxNHxc8eouQGWJKhK?=
 =?us-ascii?Q?zwNrgBcxQqPME3RM3kcQJEmpYQ+NysAhjjpvXzlMdu8A6w596wBUjkhF8YqF?=
 =?us-ascii?Q?QaOs3Jn6JUNY6dowUnoSVkjQhG0FLeJTAXCSfa4uZhSf/R0ISugVW4UYEuhS?=
 =?us-ascii?Q?qbv2QMyvUiA8MVYm5hukLUZLSWyjWtTLqQvVU3dIf7VcvfqJ3o3esYLlGd+7?=
 =?us-ascii?Q?I6LwD7rER4p/ZhQMn3ijt3kKAiSw6/PZ4hDzP/7JZtNB0zIvIURKQOne6gR7?=
 =?us-ascii?Q?g0Hi6vq+o8lFgaFjckDc2+zvv0pQAFHltLzY60vVS3yDl2jubpvLJUPVtjr2?=
 =?us-ascii?Q?7Jg+t52Y+cBRTjZFmSyvfHf7n14wiaFvcY0KI9kFqPL/atDAFlTUkY+PmJ1T?=
 =?us-ascii?Q?/eN1ctNaQUS/miVZ4ppdBkgX09m3Gld9AdNCAqgkPrAe+2pwXB+nTrlCXoW0?=
 =?us-ascii?Q?XTaIEP+lgA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ffe31d6b-b4cb-471a-0e70-08df4fa42fec
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:11:10.8478
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tftZ74fsGxziKQK1Px41oFf+wSMcv2rPDd2eHTFfrTehqFWYKTVJfoOLEpgI8185r/AYg8gFHzI0Dmj1QVvYeW70WLJKcXs71EE2dj7e/0o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P189MB2535
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:11:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251715
Content-Type: text/plain; charset="utf-8"

ReleaseNotes: https://github.com/NetworkConfiguration/dhcpcd/releases/tag/v=
10.5.3

Release dhcpcd-10.5.3
Fix 64-bit type casting and truncation issues
Improve DHCPv6 release condition checks
Filter route messages for tables dhcpcd ignores, so foreign-table churn can=
't
overflow netlink

privsep: add TCGETS2 used by glibc >=3D 2.42
privsep: close stdout and stderr when daemonising
privsep: avoid hangup on invalid control messages
auth: Fix potential Reconfigure Key Leak and misc improvements
auth: fix serial number arithmetic for replay detection
dev: handle an empty udev receive queue
BOOTP: Ensure vendor is always zero padded if needed
DHCP: Improve IP/UDP validation for raw messages
DHCP: in dhcp_handlebootp, check that the bootp struct fits
privsep: Allow accept4(2) through SECCOMP on s390x
if-options: fix NULL dereference on missing variable name
DHCP6: Fix DAD decline check in dhcp6_dadcallback
privsep: Check path separator on DBDIR and RUNDIR access
privsep: Fix daemonising broken by RLIMIT_NOFILE of 0
dhcpcd: size the escaped-SSID buffers for the worst case
ipv6nd: a zero Router Lifetime must not expire Route Information routes
ND: Don't reject messages if we are just removing options

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../dhcpcd/{dhcpcd_10.5.2.bb =3D> dhcpcd_10.5.3.bb}           | 2 +-
 ...-resolv.conf-improve-the-sitation-of-working-with-.patch | 2 +-
 ...1-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch | 2 +-
 .../0001-remove-INCLUDEDIR-to-prevent-build-issues.patch    | 6 +++---
 4 files changed, 6 insertions(+), 6 deletions(-)
 rename meta/recipes-connectivity/dhcpcd/{dhcpcd_10.5.2.bb =3D> dhcpcd_10.5=
.3.bb} (97%)

diff --git a/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.2.bb b/meta/recip=
es-connectivity/dhcpcd/dhcpcd_10.5.3.bb
similarity index 97%
rename from meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.2.bb
rename to meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
index d8017693e7..7ff3bfd2fe 100644
--- a/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.2.bb
+++ b/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
@@ -17,7 +17,7 @@ SRC_URI =3D "git://github.com/NetworkConfiguration/dhcpcd=
;protocol=3Dhttps;branch=3Dma
            file://0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.pa=
tch \
            "
=20
-SRCREV =3D "7c50b51a142ca5e8cbbf8f65cd8111d6f200608a"
+SRCREV =3D "3d62ba74108e0c84d54c3c7b2b7d34ef7c86d321"
=20
 # Doesn't use automake so we can't do out-of-tree builds
 inherit pkgconfig autotools-brokensep systemd useradd
diff --git a/meta/recipes-connectivity/dhcpcd/files/0001-20-resolv.conf-imp=
rove-the-sitation-of-working-with-.patch b/meta/recipes-connectivity/dhcpcd=
/files/0001-20-resolv.conf-improve-the-sitation-of-working-with-.patch
index e5483c747d..4503b3caac 100644
--- a/meta/recipes-connectivity/dhcpcd/files/0001-20-resolv.conf-improve-th=
e-sitation-of-working-with-.patch
+++ b/meta/recipes-connectivity/dhcpcd/files/0001-20-resolv.conf-improve-th=
e-sitation-of-working-with-.patch
@@ -1,4 +1,4 @@
-From 5f9b3c4aa7965cf9edf7d6adc8626f50462ad979 Mon Sep 17 00:00:00 2001
+From 3c236ba2887a4fdea9531d03425cbc303d00f69e Mon Sep 17 00:00:00 2001
 From: Chen Qi <Qi.Chen@windriver.com>
 Date: Wed, 9 Nov 2022 16:33:18 +0800
 Subject: [PATCH] 20-resolv.conf: improve the sitation of working with syst=
emd
diff --git a/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-confl=
ict-error-when-enable-multilib.patch b/meta/recipes-connectivity/dhcpcd/fil=
es/0001-dhcpcd.8-Fix-conflict-error-when-enable-multilib.patch
index 17d5685334..5ff772ff14 100644
--- a/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-conflict-err=
or-when-enable-multilib.patch
+++ b/meta/recipes-connectivity/dhcpcd/files/0001-dhcpcd.8-Fix-conflict-err=
or-when-enable-multilib.patch
@@ -1,4 +1,4 @@
-From e9b462a5b3fe875effc05a246948533da1c5baaf Mon Sep 17 00:00:00 2001
+From b5c1b4f2ecc0831c4ddb36dce09d86582e36a168 Mon Sep 17 00:00:00 2001
 From: Lei Maohui <leimaohui@fujitsu.com>
 Date: Fri, 10 Mar 2023 03:48:46 +0000
 Subject: [PATCH] dhcpcd.8: Fix conflict error when enable multilib.
diff --git a/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-=
to-prevent-build-issues.patch b/meta/recipes-connectivity/dhcpcd/files/0001=
-remove-INCLUDEDIR-to-prevent-build-issues.patch
index ed412c3d94..e794a45c33 100644
--- a/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-to-prev=
ent-build-issues.patch
+++ b/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-to-prev=
ent-build-issues.patch
@@ -1,4 +1,4 @@
-From ab9ae52e0b7cf53266c99fd00d23d9c2f9cb308e Mon Sep 17 00:00:00 2001
+From 02a0719e8e025ac2e922dcc48060137c9795cc3b Mon Sep 17 00:00:00 2001
 From: Stefano Cappa <stefano.cappa.ks89@gmail.com>
 Date: Sun, 13 Jan 2019 01:50:52 +0100
 Subject: [PATCH] remove INCLUDEDIR to prevent build issues
@@ -11,7 +11,7 @@ Signed-off-by: Stefano Cappa <stefano.cappa.ks89@gmail.co=
m>
  1 file changed, 5 deletions(-)
=20
 diff --git a/configure b/configure
-index 43a40a7d..71707073 100755
+index e90c30b6..2cae67f1 100755
 --- a/configure
 +++ b/configure
 @@ -29,7 +29,6 @@ BUILD=3D
@@ -30,7 +30,7 @@ index 43a40a7d..71707073 100755
  	CC) CC=3D$var;;
  	CPPFLAGS) CPPFLAGS=3D$var;;
  	PKG_CONFIG) PKG_CONFIG=3D$var;;
-@@ -356,9 +354,6 @@ if [ -n "$CPPFLAGS" ]; then
+@@ -358,9 +356,6 @@ if [ -n "$CPPFLAGS" ]; then
  	echo "CPPFLAGS=3D" >>$CONFIG_MK
  	echo "CPPFLAGS+=3D	$CPPFLAGS" >>$CONFIG_MK
  fi
