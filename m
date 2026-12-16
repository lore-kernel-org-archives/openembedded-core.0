Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5518.1797404693140380197
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 23:04:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=cGY1j9fM;
 spf=pass (domain: est.tech, ip: 40.107.130.44, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dkd0GPLe0/FVQsdXU1VFMg5SJN/4LA+7HkpyqDE4MJyYVpUkLH+1Wbm16gYC5UpIKuik4fhmo/CrtCI+l03Uoog2yL+Kqi3W0N+NBibtrYNwQLnOBYY9AXlUGl99CHbDO5DsgPBUW97aY0ulqoxyIkL9CuEClvwKgjPiDpnh4rTjdqpKtI8sDH6hrhatgLCg4OeEg9LCXwpNTR6tFdWEj5l1eE0JhjoJeeamKTxxI8lCBHRxHmnPxvxbxGhEg+J21JpCixvrUqba7DJwqbFzy1MrrhSroCmLpBTYX0UrH9HASHxcd8dc/iyzmpQQCIPWAxCbRdgKcpVxoleJp0Ca4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SYyHxPkWVlXxt5NSG4ajkAnN9pw8fsJAV3+57/D8Ahw=;
 b=gBrdigHodiXQO7AK7Q9KRAFdwHJPfdppcqa9EdTRdfWsFpB2mBQiL/e3Ehq35XsjefKFR5xFRGk90mTAOe09gfA8eLdDWGYZQodVdNRYTkRjCialEXKE9nWuvuElJyBIGJUCKlvgN8sBZORkGAMKG5ktbeAeWaiWu42NtwJG/wDcR0+JsYzGi1o2nKZGJt/47Wq5jOjpde4JqwA4q/eBLhNeWF9kRsyCPyds/eKXLfg2AM9hhuJvC9XlDVdNcEHPXEk+/2Uuk9YCM7DXeTDHRiNvLxU+CKJedakGdJUlR94MNYIE+NJeqZvGHcQc4xDBHWLzJV8apI22e0mChkXZNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SYyHxPkWVlXxt5NSG4ajkAnN9pw8fsJAV3+57/D8Ahw=;
 b=cGY1j9fM03TsiaXVb9/k2FMHydGfzO4584MEbM770b9BnIakRsmETqdNFSS8vW5yDxLcQvWj8nNSq9p1Ji8A+N5n0bnoXeDw5EmTTOSjcaR7IijiSrQi+DXRvWo0aCGwhqteELj/yDzBjHqThJYqaeqgeC585nSdMOE0tMALj7FeNlpkY6RIf4rim5A39sLPDy6dG6DKMGnbGcN2DID6UElnry8mxgl41FIqyml3htz8Se+HKmxuAv+6PW71cw0J0N7vTLVdW+sTSYepd64McWASbZRJ2em5kljMe6e4TS+hXNDWj1OnllOsKBRgN3r6DC8snv7O1FEvv37iXM3ukg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PA3P189MB3185.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 07:04:49 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 07:04:49 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/3] boost: use pch=off instead of patching boost.math
Date: Wed, 16 Dec 2026 08:04:43 +0100
Message-ID: <20261216070443.17004-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261216070443.17004-1-jaipaul.cheernam@est.tech>
References: <20261216070443.17004-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0210.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::24) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PA3P189MB3185:EE_
X-MS-PublicTrafficType: Email
client-request-id: a46ac429-e4c2-44e6-9f65-613f268e375c
request-id: 9777a7a8-de8e-4ca7-37c3-08df5b42df72
X-MS-Office365-Filtering-Correlation-Id: 9777a7a8-de8e-4ca7-37c3-08df5b42df72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: Lbf3iavMY4cqITFPc6Z7BoUU+J5td406gWwx7KoYvnVZocSIqYOBpu/r8fg34ssXpRLRH5BvK6qwNO4XDlVnmsjOk7CUrBElVs1LEwE7Lelj/EUS79sA712Mt1KdHpYA2Rghihp5+v2hSiyxJjXecLqSeDEjBxhnuyPTLFp00u8U6EgrlGjvCz8b/Qsa65uY1gTuwDWhmbn2l32X6xqCpGziwxTU4Fd+MOwf7LY2bfeeg+jzABDIzFpjzGnhHSoLP8gcKv4bOaiYmvimR0tgTsmLVLO9phaN7JACScyNo0JxgAJePX4UvRu+5x2/WtqAhz9X51ti1H3DEz9M3bfohNXqvG1VknXcQBY9qi3UUU6jZj7nVrI2/ZMMlwEDcK4NiSwbUvx3QBp7reh9k7IV0RTZQ98ubKq8EfEqyL/kidFl6iW7+LNaJpfn0jmtENRkOqLSgY+UKehtQJnqmPG7n0qVRWSZFBbCDM+WvwgDIB273sULhrG6jlIPfhcws5VeNmceux/k8NknDkaaDsD80lSnoeUmnmDpKm3lRt7JC47AJOY+yaNWqRSPWNGYcTftkOPfOnrzaZSKiZpvbd8Jlbff5cUl25fRSSGwD5VOD0Mu4DVTUtaKipKVSE32oNBM
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8ydJKUzNmqZfUP69ojIAku2akRXav77dbqputmBLSN3HoTLMQ92dRyEjOYGM?=
 =?us-ascii?Q?q9DwHeYshvk+UAKDbS9wYmy3uUtluhtcioI0+VRuSGpNp5X9c3my9b0oket9?=
 =?us-ascii?Q?xGzIFvVkTom+d4YEiAeleRcvaqJDie49mZtUI6LESnfXA7unXfOK5JrY4cJq?=
 =?us-ascii?Q?7BJ0EbyvglG405Z3UPm0fgNMSsZVs1p3PneTMdJsDXR6IrvcEit1xlx3/MPA?=
 =?us-ascii?Q?TNi026TeVd0cLh4QqjDzEwkFNf2Tk1IH0wOb2LqgCchD6ECdmlnKLc9x5SGj?=
 =?us-ascii?Q?ENH6YBLeHiepvos37YNOKut59qIi9jsl+F5AoVPGGXuVQWwWLk0cYJgugdwS?=
 =?us-ascii?Q?ctFIHUlV/8GKyvW8QWrKzbPLJKdTIv9LnxsmD3SCjfKyIB3bf//0/ol14svy?=
 =?us-ascii?Q?lAMYy5x6VwSkWJzN8WaFuGP8giYucxnZWHMCi3zy+FhFcbm/dnmL5hdwFyAP?=
 =?us-ascii?Q?rjfDMpBarqrbC/y2Msm9JLjAlvQLHFShflNTvK6uZa6EIV9dCFAFatFejgAQ?=
 =?us-ascii?Q?UNMI0u9m1atlrTdj8EsZdxx3mzHSViVs8HMioI7izgfbgPRDyPIJBZf9V/P/?=
 =?us-ascii?Q?g/zblNMxrxqUrG8V8YqFnlDWdLSNPvfnpeIYvZwRLpyQwC09znSceg/0fZnV?=
 =?us-ascii?Q?UBej//P/5K9WinlF0OQ+br+IuTf17dr4+IRmsVhvk3TehCqL2OMaoe375VOK?=
 =?us-ascii?Q?2lHOBSNkgyIGsfjbm5fFLjSuSTRSCZRjv0hMJu4LW9XeedoBirvvDMMRiYO1?=
 =?us-ascii?Q?454pacVhx5BiPIl9Ysa6IDtajds/P8r4TSxHg916QWnCZdYomKSfD/Kfzh4/?=
 =?us-ascii?Q?san2tCBvq1ub6IqErnVhXEv7wphkMz26ovEikKS9ofT7ob6ZXbnFgbOcDt5H?=
 =?us-ascii?Q?EfldcIXysParw8cbmdQQ1NsSI1iuxViwUKSge2u8IsAcXE3GjUxHhZoCW7zi?=
 =?us-ascii?Q?71vwtwvhLzs7k3DMjZi7lMlaxaucIyO1ZHP1+nX2M/XU/4hdrGIS8kVBLgCJ?=
 =?us-ascii?Q?msJXrspjHZS0AiG4pa6LlTETMCtOPGbrlCGqe0sA92gdMmQ4HZcgWXDlz4Sx?=
 =?us-ascii?Q?TyaYxLVPCh/j9AFbJM8EJP0g2CqxS9wMSbGBFSc7u2RhfxjBWAPoTYdqFlKa?=
 =?us-ascii?Q?JZ2XcLHM6mR7GFjIcgvpPvwpfNcgs9wLXbtIa7VO58mEpHkzF0qyGVacQsA8?=
 =?us-ascii?Q?vH9jmRBgnwmpsLxX6GM+GokFSZOvVASN33Xs/ltZAOt2AAwMmfUDIpTXrm3b?=
 =?us-ascii?Q?mUZB5sX60knmQ2zXeqkz6E9FSitBbgVn5sW/cmdKHk8Cw8gKfa7TqPbkZMLi?=
 =?us-ascii?Q?/q8nHvDILODATT9CwJ3YiVagIRqUWuttwXREQwDj9Uq4oyF2xsCMk7Hab2Oq?=
 =?us-ascii?Q?9yoep4fV67xdQeOktR5LIJevzusXMoWvr/05CaL+YfJt1BZpi/hYn9oFBIIf?=
 =?us-ascii?Q?zwWfElrJX43UMOvNA6RmuIUCldYhtd4s57w+pjDsaipNUdTcGrLdCoY8QWNv?=
 =?us-ascii?Q?2k3PVra76gqW/Yyew7hQ8/A1dkRww4CSUo2DNssUo/ewOcI0+WsunrZKiq0t?=
 =?us-ascii?Q?7mMblv+P1nECvRvyNFjK1E+pO4wv+dV2IQF7x82v6WWVlQXm8bALjb30jGeJ?=
 =?us-ascii?Q?lfmw5hVFuRkVH0XH6o2dZ1VLQT3x8MrwhdMjLGut1x/eZVcFRR5LXuEZjRtG?=
 =?us-ascii?Q?OJNKtCQgQ/DuhkOiMDL2gmmKLWR7yJfWDSNzQZB+Rrx944n8Lw8JTmnAuuNV?=
 =?us-ascii?Q?gymIvLMCFQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9777a7a8-de8e-4ca7-37c3-08df5b42df72
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:04:48.6763
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SMHFErm7u6TN35IcIsHL0Uq7CmcJsOFCs5pa5rr2ckNGh0ozFIanwO9udAKcwVkqpxvJfNBt16ADZYSKJQstJNsD+KI3ATTz8IM+OjpC+2M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3P189MB3185
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 07:04:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253062
Content-Type: text/plain; charset="utf-8"

Replace boost-math-disable-pch-for-gcc.patch [1] with the b2 pch=3Doff
option, as recommended upstream [2].

[1] https://svn.boost.org/trac10/ticket/12477
[2] https://github.com/boostorg/math/issues/619

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/boost/boost.inc          |  2 ++
 .../boost-math-disable-pch-for-gcc.patch      | 28 -------------------
 meta/recipes-support/boost/boost_1.93.0.bb    |  3 +-
 3 files changed, 3 insertions(+), 30 deletions(-)
 delete mode 100644 meta/recipes-support/boost/boost/boost-math-disable-pch=
-for-gcc.patch

diff --git a/meta/recipes-support/boost/boost.inc b/meta/recipes-support/bo=
ost/boost.inc
index 3467f89b9bc..1f5c07bf910 100644
--- a/meta/recipes-support/boost/boost.inc
+++ b/meta/recipes-support/boost/boost.inc
@@ -147,12 +147,14 @@ BJAM_TOOLS   =3D "--ignore-site-config \
 		"
=20
 # use PARALLEL_MAKE to speed up the build
+# pch=3Doff: precompiled headers break cross builds
 BOOST_PARALLEL_MAKE =3D "${@oe.utils.parallel_make_argument(d, '-j%d')}"
 BJAM_OPTS    =3D '${BOOST_PARALLEL_MAKE} -d+2 -q \
 		${BJAM_TOOLS} \
 		-sBOOST_BUILD_USER_CONFIG=3D${WORKDIR}/user-config.jam \
 		${PACKAGECONFIG_CONFARGS} \
 		--build-dir=3D${B} \
+		pch=3Doff \
 		${BJAM_EXTRA}'
=20
 # Native compilation of bzip2 isn't working
diff --git a/meta/recipes-support/boost/boost/boost-math-disable-pch-for-gc=
c.patch b/meta/recipes-support/boost/boost/boost-math-disable-pch-for-gcc.p=
atch
deleted file mode 100644
index 5491bfb48fc..00000000000
--- a/meta/recipes-support/boost/boost/boost-math-disable-pch-for-gcc.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 082dbac20546eb462385b4758a90ea15b8b3b483 Mon Sep 17 00:00:00 2001
-From: Jackie Huang <jackie.huang@windriver.com>
-Date: Fri, 23 Sep 2016 01:04:50 -0700
-Subject: [PATCH] boost-math: disable pch for gcc
-
-Upstream-Status: Inappropriate [*]
-
-* It's a work around for a defect when build in parallel:
-https://svn.boost.org/trac/boost/ticket/12477
-
-Signed-off-by: Jackie Huang <jackie.huang@windriver.com>
----
- libs/math/build/Jamfile.v2 | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/libs/math/build/Jamfile.v2 b/libs/math/build/Jamfile.v2
-index 80c99384d..38461c25f 100644
---- a/libs/math/build/Jamfile.v2
-+++ b/libs/math/build/Jamfile.v2
-@@ -15,7 +15,7 @@ project
-       <toolset>intel-win:<linkflags>-nologo
-       #<toolset>intel-linux:<pch>off
-       <toolset>intel-darwin:<pch>off
--      <toolset>gcc,<target-os>windows:<pch>off
-+      <toolset>gcc:<pch>off
-       #<toolset>gcc:<cxxflags>-fvisibility=3Dhidden
-       <toolset>intel-linux:<cxxflags>-fvisibility=3Dhidden
-       #<toolset>sun:<cxxflags>-xldscope=3Dhidden
diff --git a/meta/recipes-support/boost/boost_1.93.0.bb b/meta/recipes-supp=
ort/boost/boost_1.93.0.bb
index df87d99d25b..7dfce61cadb 100644
--- a/meta/recipes-support/boost/boost_1.93.0.bb
+++ b/meta/recipes-support/boost/boost_1.93.0.bb
@@ -1,8 +1,7 @@
 require boost-${PV}.inc
 require boost.inc
=20
-SRC_URI +=3D "file://boost-math-disable-pch-for-gcc.patch \
-           file://0001-Don-t-set-up-arch-instruction-set-flags-we-do-that-=
o.patch \
+SRC_URI +=3D "file://0001-Don-t-set-up-arch-instruction-set-flags-we-do-th=
at-o.patch \
            file://0001-dont-setup-compiler-flags-m32-m64.patch \
            file://0001-Avoid-initializing-character-variable-from-NULL.pat=
ch \
            "
