Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9413.1796395046902552785
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 06:37:27 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=RYFVTCj8;
 spf=pass (domain: est.tech, ip: 40.107.159.48, mailfrom: anders.heimer@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k0MXUwE8eJOy7A2PUPPurbgtTFPs8C1kLI/Ff+Jvk9ch7kBJrIJsRttZc6PD22ApymYa5LDYbskFrT8hB8DOCtrZ2+uLw6WIaIi7E2GKCY9Ev5b3SMo04SYHUugxzLNQalAVdFlhzwdHyHtnFCrvAxJ9uMQuPCqwW74vMIBBpg9E2ppEWM2lL0SVAwRPYCDsVUYYKgU38khcp76Ex0LRkS/VB7WdAopgIM/ooqMw6qRH41QW7jM6z88hWYgTKj+kgPnSBbLJr3wq4nHG09d476IPxcV9HUjn6O4WBASJSmIByVHq+hx7ILuE2cH7gSgM/aGtSoc6lnUvVs3TL6ZmWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=07Q9tWs4FEOnF44/ih7ajNR+YQh4W3SkEsERpDduGgE=;
 b=D7al3ijsX0jDkCEluf4rmQsK+mms/ov9VN+g70K8JDlJPsgkDSp5+kSIExhSVYG1g454DhS414Bq+lRFifOQslDWg/9lNVnKWJkicrKxThZGEX0OKMTIs4p4S0Ru70t4hJsyLRiiIWtQ5VpOob1rI6lZyOhe3OAmto0TR0UC68u4Iks4aD/c8HU17ZzSiP3b1hdZXVrbcO/KOgH55zgvMdvFHWhNSeGt1lw1IZOXMseb7q4UeshxX3Ei6aW/yiRses2E4dniiXOOxKoAwI4b7Sxygbt5clxTNa7W5hk1+Ed04cPhFYCduJEI60Uh8kHokXyU/yAoYkZ/ll15pVLTdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=07Q9tWs4FEOnF44/ih7ajNR+YQh4W3SkEsERpDduGgE=;
 b=RYFVTCj82oUN3c+JYmpfI5o1NDAYDCiHgaifrxOcUhqj8KfNPDvNeGP/P7Lhi4Ayaqb5mgrntPvH2LpZ0oxEZRZdsWaeTnbqrVWbvbgilyKvKEZ1TrKJrfW2A+eZ/2jjvHxJ436nZBI2gh32c5Q31nZrfEAgR7hRgCmL1r4bHMiMac62Mu8pObneWYy3uWX9FoK5DRD/CR078BJ2yeBUC9VE4xrvlVS8FRYlhtvBGihHOBvVuTu8zePY4j9N4uBrFY0dNUzPpNRPC3jWblxiyAIoY4nK32zV20QNiyvx8Hu/73K8vOfoyXj1tnqbNTfSIuf6LYVsyR75lbbP89Hz3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from PAXP189MB1776.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:138::10)
 by VE1P189MB0895.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:160::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:37:21 +0000
Received: from PAXP189MB1776.EURP189.PROD.OUTLOOK.COM
 ([fe80::53aa:751:3d59:b6b7]) by PAXP189MB1776.EURP189.PROD.OUTLOOK.COM
 ([fe80::53aa:751:3d59:b6b7%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:37:21 +0000
From: Anders Heimer <anders.heimer@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Anders Heimer <anders.heimer@est.tech>,
	Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH] ca-certificates: upgrade 20261123 -> 20261130
Date: Fri,  4 Dec 2026 15:37:16 +0100
Message-ID: <20261204143716.3629266-1-anders.heimer@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: GV2PEPF0004682F.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::327) To PAXP189MB1776.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:138::10)
Return-Path: anders.heimer@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAXP189MB1776:EE_|VE1P189MB0895:EE_
X-MS-Office365-Filtering-Correlation-Id: f5426dfe-98f7-449d-d4f9-08df52141a8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261009223027099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|56012099006|11063799006|10067099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info: fAxjwyG3yXa5unACFFCCZJhz1ysgoBo3frGoByjsv1+mFsGNRm2K0eo4ufLUS35hVqqNHq5FeIAiufvF466Rcbx1iIo86rqi3s2sVNLVfgEr+T3b+rmWzv3UPRmmDeDmairOVZxhO9ZZh0b0uJp8eyW6AA/DWi0+iCRwkXaQMo1T65J+FvQqgTvK8UqiOjkM5IUwUY/jULqLSKELWRYjMIUGg4EsNZtuuBqfyWcfrka05GN9hw4bhP1oO2q3rBp5U6tmZ38DvvSjBgQyxWoX7CRRcHivcxQsXRb260aQoR8erCXcZV8WfiUFbg9yD/0iInDowGcQSI/A8t6ZBYYV5bHSc7tZvbW509C4Dta1JYc3fYNABa+AMjkATwPUQQfGSM94It5X6CTb7bJ5abhaaZfTxt5XzyK18uGIOgeXyz9g9Q0lce17gOUTrMzvHVuxffpIQeVNj4LQ01b8FBnyxMFPTjcUIM/hLw4ZZ+RaxKwDHx6JBPfdhBIkvj4ymYfNfe9eCufr3gOmUKrhnhd2p0vmHXqW+C345vjnUWHgLweBQVZlUEm+be2F8N5lWGBv/0gjFQQJ/TrqWLqQiAeOa8rjUbwDeDWaaqMwGvJ8L8O6Zh/frsE2DPz0uRI6aKP9
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXP189MB1776.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261009223027099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(56012099006)(11063799006)(10067099003)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5LXU4uF+XzMSaGz/z1IpzMXOGETbv6d6/wi4BROLX7z2dvfmviB5Cvcm30l2?=
 =?us-ascii?Q?AVgoYHefWsaUNJkrH0A6fQ4M3V0KDnFfygk/zOhm6Q4Yoo8mjEMTF2TilY+g?=
 =?us-ascii?Q?B8rAZCrQBbIlUezRkkHlUUN0oiBuxGbDvkj0XE05iJJdJy7IRQAf1Hz5DIS5?=
 =?us-ascii?Q?9OITcY32qCRPOhMWaBdOCLDDK9yePHTsmnS1iWddgh3ly0jqZKAyOMNlOcnb?=
 =?us-ascii?Q?/7WfzErbOXMFMXJTJsMQTUJhnTpGyFXQYDfjGshjBEfBdF/LMzsvWahcftMH?=
 =?us-ascii?Q?mEvh6IhEIUiN5dxJY+MbJbjufb7CsEg4za1ItIFjOTpgZCiDHfffI7lQ7jYE?=
 =?us-ascii?Q?WcPpPNOLoGNuMkm/qfhptKzy9KGds6d69qqx8UVAuaVplTNHNjSW1151yu8W?=
 =?us-ascii?Q?LFV2aD2alHSrL+fKuYlqX25O6lDXVLTXVtK5Goy1He3HtRLS9enDNyXcFCfD?=
 =?us-ascii?Q?Vs12bMNOxvR10LhgGoocX3fWAkkufe7t5d88Lw1iX8lmPDcOWO2JIYM2fx+7?=
 =?us-ascii?Q?Ie8fxivg7QrxdeUOeJKPkEvQw6Pxcyy895jL/2LGvipu/hSYL7wFjnpxYO0Q?=
 =?us-ascii?Q?A0aqgZ577rNmJ+VLkTIkjJchb3DcaeZbrZ3/wcJhIoHWnYkIfVso6aU/XW4p?=
 =?us-ascii?Q?d8/Dgqo/uzn6iDUaKRdDkJyoW71fM4ffMF44AyQ8LP9Tw5DnQTdwd6MK4RMV?=
 =?us-ascii?Q?fzIaWaq7qoLQe8spZHmbiSOj6RP3SUtedABeKFjcVSC1uP0vRDTkzjzE/ykH?=
 =?us-ascii?Q?DuAlwyqqtVRDMc55MYQEIbtq3CJEmL6CUZs+iV6tLrjSoD35ZmwEbXzZb8E1?=
 =?us-ascii?Q?VTJzDbhwuEjzPGc9jK5KQuwTeYslNy4ihRLcILL0tgfx/0sY3cl18yfrlexR?=
 =?us-ascii?Q?ZYKxA0JiGrK02/uGIqrxmIAM/wz6CRwI5IVm71eg+RacgLzCZIf/i9oKdJ3x?=
 =?us-ascii?Q?xMQcNNKyFimBzrB3xzpgEXyAVT0r8lTL9LIip047FbIV2w34tvjeZbM8ixBq?=
 =?us-ascii?Q?bKWlGEXNRxV0nizsx9J29SPpZF76tIuSnFUGdiEdaRmhEei7FA/oQH5PhKrK?=
 =?us-ascii?Q?YGwJP0KQHWgfeUyTY7+Im651/dnmyoP2FmyRJSs6Mv+TH3yhb502JQZLKPVk?=
 =?us-ascii?Q?Fxt86zioIAWfWEMICsxiu/XNGBsIpF+taiTlIde8aKBxv2kUNnS3XVyNCz2p?=
 =?us-ascii?Q?QyN+2zqIxeTWmAIc16A1oL9VWzb1gz/ep963g0xVkHayjmwinKAMV1r1Kc5u?=
 =?us-ascii?Q?uLQbH7izeuKwNae7xhl0Uupo/CDwXrBYT9yo936+aMqQkSTQY5OwcfzgRX4J?=
 =?us-ascii?Q?WWu5KVd+6UMH6wAUl15km+rLLlnb5Sb7Jr+jXOrHc0i/KRe0IPrzmSAST+xd?=
 =?us-ascii?Q?kRiHqid8CSyWR0dyxkdXJtYcyZnhtGljpZ3Zpe8GoIk+L/TpKq/kPCFCimKN?=
 =?us-ascii?Q?nM7CumeOlaytLbYDUQL0267Dq6FfUihB8Yog4VXJ64leJNd5c5hhwKcCa2wO?=
 =?us-ascii?Q?GNfvoIbjOVCAMcVbyLJhtIPxiEJlC2i1Dw1rFHlbYaXorOV/U/LfASlcVoEP?=
 =?us-ascii?Q?CBb82g+8WvmDb0i9f1S90u4mBvJTxzTLMEkjDnri5MH3BfssXlEjohVL8C4i?=
 =?us-ascii?Q?lFuV17LiElKD5ZyQJotJ5yrpVu+b4KwdvG7YmAgbGgPrrp9FqcL67c10PtaR?=
 =?us-ascii?Q?3PuDUHyzPHkMLzkqh/IMSpUJhqc7PgzD4V+3bIYPlXSrPn26Z24EPZx/6s82?=
 =?us-ascii?Q?a4BHDVGq6Q=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f5426dfe-98f7-449d-d4f9-08df52141a8d
X-MS-Exchange-CrossTenant-AuthSource: PAXP189MB1776.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:37:20.9831
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jt8RY0TXDVYgvg0fSZhmm4qIZx6PaaxcDl89HJH7eec1BWt+6OC94MiE4FkfACtZnDgEliDMjPKYv01Sl24smw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1P189MB0895
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 14:37:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251997
Content-Type: text/plain; charset="utf-8"

Upstream added --fresh to each hook call during a fresh update.
Refresh the run-parts patch to keep the invocation compatible with
busybox.

Source: debian/changelog
https://metadata.ftp-master.debian.org/changelogs/main/c/ca-certificates/ca=
-certificates_20261130_changelog

ca-certificates (20261130) unstable; urgency=3Dmedium

* update-ca-certificates: Pass --fresh option to the hook scripts.
  (Closes: #866670)
* Add Breaks against ca-certificates-java (<< 20210218) that didn't use
  triggers in its jks-keystore hook script.
* Do not skip hooks during postinst configure otherwise the certificate
  updates will be lost.  (Closes: #1069251)
* Always run update-ca-certificates --fresh on configure, so hook
  consumers (e.g. the ca-certificates-java keystore) that missed earlier
  updates get resynced.

Reviewed-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Anders Heimer <anders.heimer@est.tech>
---
 ...certificates-don-t-use-Debianisms-in-run-p.patch | 13 +++++++++----
 ...ates_20261123.bb =3D> ca-certificates_20261130.bb} |  2 +-
 2 files changed, 10 insertions(+), 5 deletions(-)
 rename meta/recipes-support/ca-certificates/{ca-certificates_20261123.bb =
=3D> ca-certificates_20261130.bb} (97%)

diff --git a/meta/recipes-support/ca-certificates/ca-certificates/0001-upda=
te-ca-certificates-don-t-use-Debianisms-in-run-p.patch b/meta/recipes-suppo=
rt/ca-certificates/ca-certificates/0001-update-ca-certificates-don-t-use-De=
bianisms-in-run-p.patch
index 23335fbf59..b71f676085 100644
--- a/meta/recipes-support/ca-certificates/ca-certificates/0001-update-ca-c=
ertificates-don-t-use-Debianisms-in-run-p.patch
+++ b/meta/recipes-support/ca-certificates/ca-certificates/0001-update-ca-c=
ertificates-don-t-use-Debianisms-in-run-p.patch
@@ -1,4 +1,4 @@
-From c8d73c5ebc095a9f5d06d841461dc1701d0cf4c5 Mon Sep 17 00:00:00 2001
+From f00708940a2348d4088e59e1caa4f292e5b07d21 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Mon, 6 Jul 2015 15:19:41 +0100
 Subject: [PATCH] ca-certificates: remove Debianism in run-parts invocation
@@ -22,17 +22,22 @@ Signed-off-by: Maciej Borzecki <maciej.borzecki@rndity.=
com>
  1 file changed, 1 insertion(+), 3 deletions(-)
=20
 diff --git a/sbin/update-ca-certificates b/sbin/update-ca-certificates
-index 91d8024..1e737b9 100755
+index 16daace..5016bfa 100755
 --- a/sbin/update-ca-certificates
 +++ b/sbin/update-ca-certificates
-@@ -210,9 +210,7 @@ if [ -d "$HOOKSDIR" ]
+@@ -211,14 +211,12 @@ if [ -d "$HOOKSDIR" ]
  then
 =20
    echo "Running hooks in $HOOKSDIR..."
 -  VERBOSE_ARG=3D
 -  [ "$verbose" =3D 0 ] || VERBOSE_ARG=3D"--verbose"
+   FRESH_ARG=3D
+   [ "$fresh" =3D 0 ] || FRESH_ARG=3D"--fresh"
+   # removed certificates must come after added certificates because the -=
d
+   # option first adds *all* certificates and afterwards removes again
+   # those explicitly disabled in ca-certificates.conf
 -  eval run-parts "$VERBOSE_ARG" --test -- "$HOOKSDIR" | while read -r hoo=
k
 +  eval run-parts --test "$HOOKSDIR" | while read -r hook
    do
      ( cat "$ADDED"
-       cat "$REMOVED" ) | "$hook" || echo "E: $hook exited with code $?."
+       cat "$REMOVED" ) | "$hook" $FRESH_ARG || echo "E: $hook exited with=
 code $?."
diff --git a/meta/recipes-support/ca-certificates/ca-certificates_20261123.=
bb b/meta/recipes-support/ca-certificates/ca-certificates_20261130.bb
similarity index 97%
rename from meta/recipes-support/ca-certificates/ca-certificates_20261123.b=
b
rename to meta/recipes-support/ca-certificates/ca-certificates_20261130.bb
index fbbc504274..079d4d833b 100644
--- a/meta/recipes-support/ca-certificates/ca-certificates_20261123.bb
+++ b/meta/recipes-support/ca-certificates/ca-certificates_20261130.bb
@@ -14,7 +14,7 @@ DEPENDS:class-nativesdk =3D "openssl-native"
 # Need rehash from openssl and run-parts from debianutils
 PACKAGE_WRITE_DEPS +=3D "openssl-native debianutils-native"
=20
-SRC_URI[sha256sum] =3D "ca7c16b757f342d34248874edf40e15a85d6dcf221b7e2ef2f=
e026e4fa4c6a51"
+SRC_URI[sha256sum] =3D "d469c8dd18e7a86ea8eb2a6ec15b7febdcc7aaf97793dcb63b=
4ceecb3e9a6e20"
 SRC_URI =3D "${DEBIAN_MIRROR}/main/c/ca-certificates/${BPN}_${PV}.tar.xz \
            file://0001-update-ca-certificates-don-t-use-Debianisms-in-run-=
p.patch \
            file://0003-update-ca-certificates-use-relative-symlinks-from-E=
T.patch \
