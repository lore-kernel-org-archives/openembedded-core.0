Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.57])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16001.1796649802627857922
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=GJW52s0K;
 spf=pass (domain: est.tech, ip: 52.101.65.57, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=weaQcBs9fblZMRDfdGMuvnEdQuZnwaRjdn4OPAM2t9c71UPXwEKftAzWtSKaLUbgzQNOUwgANLfYNPqXOnq0aXwMjkNyk/EaZrqCbC71ORAjwnsDHRmrUrHmoWM7+VKSq+cUHVRNVigMIEQ2qFwsmPlxGlwodJT/U1U60CT4knogMsHhdgJCr0WD1p94jVe9tHrLyx9Lxje5F5Ai80ix8oqTyPF2rsiEchkKf4si918/QpNt66BYVZFyxTkFPlUTAnVDWiXKtcrM0vHhuenFCkNLk99Y6UpOlK7XzRV9g3eomT62KPBoyDEC7r9i2m61nrHLwt/MyQbaLUsUNgzGkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5yQ3Xk7714AsIQeGMS3dvkgYahhRocmn8qkHClyUs28=;
 b=DLo/1SxTyzKQqgBLk8jdn/8aemWRyoPHvGtACEcQkzlAN4onyN4ouWUem+g5DzT51FUPV4HNupcnOTNu66osvFL9oYGG2J9Kkr5grOiJZpqxDmk/X9ItyHyep7egPBHMH5X1GCrg1hfymtY0YANlwUXucqLsNd2/VrBUUMlpzncIce7azdiWjRlmar1jAzoj/PHv8auYusLR0e1U84jG/dsI/vaqN4HMeHd2CDazMPm6fi7Hanwtqwt9XgOTGifxsR4vXMG4IqWmPdMauSgG/NRpA6VdvonlkNdhx60j3Ls0wMz5P29hZlR2YVpsm0Pufzp/FvpQGe/CLq3INGoPkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5yQ3Xk7714AsIQeGMS3dvkgYahhRocmn8qkHClyUs28=;
 b=GJW52s0KxHFoYK2B0dutW+XRbnAS5iGmjfmB28NIug7s7aXv6raRfp1UCOWyu5zHf15WpN7NASQ1c4zEK0LwgH32Z0VCkRWpy1jG0G1GV1wcYTluF2m1nDIl5jJuiyjIWq3IAZJwOUYloy7Sxp9NpjXzlY8WhsRPA7NDVTv8SsgFAYhRIp0ouU7EkFUP5lw7kS5CRd/w4nLlt2gB/DS6JC3qL8UASiwSI47iwBUJtkI+UHy40NSVXPjWVcOFDBJe6YeUKI0BVoAVCKvecxByLWreHnliLJtRnldX9JBR9PsSgv54DpP9SsIWT3hbAUGoRUAd6zywbUwbKRJkKUoTDA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB2675.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 13:23:17 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:17 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 8/8] libtasn1: drop obsolete help2man patch
Date: Mon,  7 Dec 2026 14:23:01 +0100
Message-ID: <20261207132301.12424-9-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
References: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0511.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::12) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB2675:EE_
X-MS-PublicTrafficType: Email
client-request-id: 50375831-0e57-485c-a750-b2e7bf82d8c2
request-id: f77afeee-88d9-487a-0292-08df54654009
X-MS-Office365-Filtering-Correlation-Id: f77afeee-88d9-487a-0292-08df54654009
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: lqkvsWfO26K/A/y9mUK2LdboF5OYPMLctOLZHVbrqI1qUV+S4voz9Qv35wQVxGldA1KmslnyHexpXMS8VetFc0e5neRPD1SoR7t89W6KH8hnjoSVC54+qkf/0bjPng+71rNCrc+zcWOYCPnoQThrCtH8wVtCPrqF0L5CSy4dgqpb1pJ7cEt0R6km47/G8frl5EmSKgDdMPaET7OAOyELPzNyJBrAOUA4Q+eo72PVTuz/No3+Hp+Gk/qqLyBEyS8Ihdvd8dmjqWmA+9DsQ/xaykkXkIiEbGPh0nMC7GSNBKdeMXbkm24O/ihVSGw97G7CfVUjrCFIAIgOa93i0YIWWa0RIgbc3rEYp4Wgoz2y7hfG0oTKETQSxm3GKfp77e6jeLoKwPp9k7Vq+YreWW/N/K070TRGQEFl4wKxKcoCpK7AYe7KhFkhFe4UOGVDZ5yqo4Xq9aqGvFXTlltB4J4Z1ku3diqbe9Ss2m3a7Mi+K18SynipYZE4TY+xTDFvd5gomcgjs+cHsjbM0G3xDekcsnu+X08HGZhmwNWZ6ZiXGEVZTDK9Ie2ljQhOSM21U/zhSmtu03/4eJ2tv8hlGkpwPG4UyK8OnI2w46S/9oClK/7utq9dSTaS6trJ9GbCx58aujEVZeFs1JCW/lDK73M5mQWNvIbGm4eaND9XZUusU0w=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+HPIKKYKjmcc80XkuUkWx7LlRI+k0XRTImQxaNV5ayuQ0iQszoq5xOFY34CH?=
 =?us-ascii?Q?skWplsJPdJl8dl9g4XTQrzCU1I8oQ5FbWEpwtCVqHW85VL2l6pPfU5n9950r?=
 =?us-ascii?Q?iiSVh/oyTV1FSElp0ywyrSv747Mf2nQvK7hqIjV4PmNAgWMIc0zu3+bZIvRt?=
 =?us-ascii?Q?6Z62JWsl1ah/2ononTqtvShREXPmzl3l7pfbC/HuiKFZNNlL1yl05jXL+Kef?=
 =?us-ascii?Q?Sx1MQ3UZ7gLjfLaCpyA/F5aseHRTv8jBVXNPqcpXQo0OKgRnVBLp+3i8QMFz?=
 =?us-ascii?Q?8tsL4LddMfelgBFJlhqFN2KR1vGJcB8HQzixVRPtXSSeU68ig0vFfXMORBiM?=
 =?us-ascii?Q?wduYDXEOBKAnDkmLBn1NAfyX2IsLEVZ4eD5X8rl7K+ZaohWgtENcxPEsR/dM?=
 =?us-ascii?Q?uLc9qioiOcLy+qSpZiAsXKxazt4MZ8+vAuV/YogFxWJmGAnIJx+7hCYNEgLh?=
 =?us-ascii?Q?27j04CZ9hwKJvdIYJ+UDVXut4249TCQKai/P1xzVkc5/hZjHEX/EoaFiUNwq?=
 =?us-ascii?Q?h65uibhNyXcQnkhWrOvmiVb6SxE3jlDQ/3JF0muOtUSUqZFeYTsvIs9dv2JH?=
 =?us-ascii?Q?eNwU0JxIgQ1OsXjaH38kUdDY+U++YJVgha8iMmoJBq7Fcv2qd2dlvlCPcdWY?=
 =?us-ascii?Q?fxsWnREHusbZB0VjnaOcqDoqcankHNcE9XFAY4HvUEoCVdyCQRWe/HWJ9P0w?=
 =?us-ascii?Q?0gODxD9WGgAgIBoZKavX5og5ZI4W2qBzWz6uUTRF0IN7x25ObTcYtAoYK9/5?=
 =?us-ascii?Q?4kHIfZLL/HbymFDadaNgZfKH7PW30uzE/oC+JYcVZccBmYCr1V1KkI3rL++f?=
 =?us-ascii?Q?0PxNsXQSMqZNkahC8IqxXMK40q0HMSUDTmCQpfEuE6n54ChmZfL4xrP2l2Zi?=
 =?us-ascii?Q?mKiyNtvuaUqPxlbI4SwZkBMLoqrN1tvQv8rMIlkrZfUwbjNQJiKYD+QY1//w?=
 =?us-ascii?Q?ItChsXtbm/QLiiKWNQ1qH0TdzB5BT/LsghTstFx2mfsKfK5IQ1lFCwxcfauy?=
 =?us-ascii?Q?Xm2eN8SDuhQ+BkAD4Ft+V6Peray1wMLflbxG2cv1dD4wJ2J87fpZoi/zR0y0?=
 =?us-ascii?Q?oTzcvF0uJfMNLp9+Mve/S1QGs0em7xY6kX3ADzycy2QihKbB+1piLn6gMFEV?=
 =?us-ascii?Q?rF6j8/NoaVVNXuoTc8kL+VaXFpDEoZT5ULevIju/uwCPdFVKYAMCowfFHbsq?=
 =?us-ascii?Q?ERaNAmrRi4Baz2xSQzqIEJ5aIXYU6WHc9/bQJSaU2Sc7g67a340dTtkle/EY?=
 =?us-ascii?Q?aDtze+PyiXLRG8eH3MPcK0kGF3zOuV2D8PSEh9HHI8dBO3Z2Lyr4J/hwt9oB?=
 =?us-ascii?Q?ejM/TnL2emxPCsiDTbqesFu92kiJHIwwPFS4DfKhSDqCSU3lOh5+0OAU5MDx?=
 =?us-ascii?Q?xGi6btbXKGTHRSPCKsjKHtAluYD4iK/trvg3q+f2yYfgI/8Gj8QzukA6a42H?=
 =?us-ascii?Q?o+5TutQRUSbV3Ls231ZtMAEZsrd12bIgbgm+Lq/B0OKs5E4bacmrnNl6ZDpB?=
 =?us-ascii?Q?Fer9W6XqAhQROz5TcTDUzdC9DuM/NyhGwaYDv3Mu+232Ir+OqRzAXU71zFJe?=
 =?us-ascii?Q?iB4sF/u005m/YBfmjvZrv3uvx3vYseJU+WT+Qx+1B2TKNDbnqQl70nqsOLD6?=
 =?us-ascii?Q?SahDs8+kxzkQuyKW7yxK9ffOfZfZrz+iZ0YE5ko1Tg3UmbWl1NZ2s+oj27Y8?=
 =?us-ascii?Q?oAwHh7NE+FPaBrVee2/7IuSpLJd8PMiG5Ih+vWSQY3YIm9n8QKU4CSuWGG4x?=
 =?us-ascii?Q?jcN7G0qAyF7pTeRiZgQ9kZInqp2RQRQ=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f77afeee-88d9-487a-0292-08df54654009
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:15.4298
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QqIl4Y/KVt8Uu/rQHwU1FYkrkDoN0X9ltqdURkKbfy1VJ6I+PCfw6bgVFFoHm+wGmyS2EbJ5k98LYAkjKLTBqAOhVNsgeSyeWOzMDAos55Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2675
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252206
Content-Type: text/plain; charset="utf-8"

The tarball ships prebuilt tool man pages, so help2man is not needed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../libtasn1/dont-depend-on-help2man.patch    | 26 -------------------
 .../recipes-support/gnutls/libtasn1_4.21.0.bb |  4 +--
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 meta/recipes-support/gnutls/libtasn1/dont-depend-on-hel=
p2man.patch

diff --git a/meta/recipes-support/gnutls/libtasn1/dont-depend-on-help2man.p=
atch b/meta/recipes-support/gnutls/libtasn1/dont-depend-on-help2man.patch
deleted file mode 100644
index 216d636793..0000000000
--- a/meta/recipes-support/gnutls/libtasn1/dont-depend-on-help2man.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 629fc6427710e48b78f8b1f300dd698fe898cfd4 Mon Sep 17 00:00:00 2001
-From: Marko Lindqvist <cazfi74@gmail.com>
-Date: Mon, 7 Jan 2013 01:49:40 +0200
-Subject: [PATCH] libtasn1: remove help2man dependency
-
-Upstream-Status: Inappropriate
-
-Signed-off-by: Marko Lindqvist <cazfi74@gmail.com>
-
----
- doc/Makefile.am | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/doc/Makefile.am b/doc/Makefile.am
-index a0171a5..8aa4d3d 100644
---- a/doc/Makefile.am
-+++ b/doc/Makefile.am
-@@ -28,7 +28,7 @@ libtasn1_TEXINFOS +=3D asn1Coding-help.texi asn1Decoding=
-help.texi asn1Parser-help
-=20
- AM_MAKEINFOHTMLFLAGS =3D --no-split $(AM_MAKEINFOFLAGS)
-=20
--dist_man_MANS =3D $(gdoc_MANS) asn1Parser.1 asn1Coding.1 asn1Decoding.1
-+dist_man_MANS =3D $(gdoc_MANS)
-=20
- HELP2MAN_OPTS =3D --info-page libtasn1
-=20
diff --git a/meta/recipes-support/gnutls/libtasn1_4.21.0.bb b/meta/recipes-=
support/gnutls/libtasn1_4.21.0.bb
index ed568464fa..277f913eb2 100644
--- a/meta/recipes-support/gnutls/libtasn1_4.21.0.bb
+++ b/meta/recipes-support/gnutls/libtasn1_4.21.0.bb
@@ -9,9 +9,7 @@ LICENSE:${PN} =3D "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D1ebbd3e34237af26da5dc08a4e44046=
4 \
                     file://COPYING.LESSERv2;md5=3D4bf661c1e3793e55c8d1051b=
c5e0ae21"
=20
-SRC_URI =3D "${GNU_MIRROR}/libtasn1/libtasn1-${PV}.tar.gz \
-           file://dont-depend-on-help2man.patch \
-           "
+SRC_URI =3D "${GNU_MIRROR}/libtasn1/libtasn1-${PV}.tar.gz"
=20
 DEPENDS =3D "bison-native"
=20
