Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.37])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74321.1797252659708802341
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:00 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=jYt5czhJ;
 spf=pass (domain: est.tech, ip: 52.101.84.37, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CcAhcp6VeWhJWaqMK5ZFTT9QJfx5jzBmwzcuQDKzEC0MQzEJxyx5QoAsBoW8H5+QNm1UVBgLc2T2UUFVPNc+WEBHIcyctIv8YZrscjtLaAq7LXTRpDBK67O1CKTFY5V2uSthepj/OnuLnYpPWrAxdv+HPcvt+3f4hRQVYyCbGRx4aHLcVBwjnpaZ8ectZAQbv/yCjjR5M4jRIfyhR/zMeGCMPDus9gO841ZpcYCBgMBtV8b6215IE4yy2dRykthj95TIkBxxQZvEDaqXvOxFl5qoqkmfjp6slngSUMV9VFJhHw02kussxRzLGYPgn10ewbwaGd/7bikSNCAJ4YmKBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6E9FPjBgekPMg91kl5S4p8qT8GFoz+AaS2Ufui1xtxw=;
 b=ms02uAiz8a2EfABlXNugx2xq1pkU0KU9BUtC0ZBtFFgTe1ZzJTqdHSg1hgnDmhx/rojH5XkXTPPc1vkSz5/IEtV2/albBHzxN4O/AdH08ip3uhkMmBqKr8F+xdh0n9BRUrROIyu3QZHiyGfY0k0qMLuTrDjFjj2455Xx6Sg0dMngjD/rA3bUVl2Bf+/c9Pvfy+AVAYy3vixCxBb/HAD9GL+fXdJD0Bo2+aISgZQN0TSueMGDz4aYi7PXBk6oypOaDwE01/IeO5Ki/qZKyaSIxX7S1oXjA4EJWYAbaEEdwlXjZ/sOwD3vaD+AdZ01z30XK0ffx8Ijb6h1NEubp5eDQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6E9FPjBgekPMg91kl5S4p8qT8GFoz+AaS2Ufui1xtxw=;
 b=jYt5czhJYcaERq4VYC2/Jh6SH2g8cRxB4OhCkgXs3zCAV3u6mAZ477wOcWUEDadvZ6eBHD9flO8nSO7COLoDqZBduZlNcuu76h7RxW+rK2Rxxfpwkvhxss4PTeS4sJmJqDu0YYYq9NueAxmJSl49xmdyT++7oeY3G0XxeX8FhqLJVXlGbm/OJzASMEsYKXbvPAEWTtomBwFiZd/+rRq2XZRUb6y/5FfAFPjl0LhU1wnlcWBnsAaIV6Ykk9koVpUPS0PHGesVNf+N87CW1nyK7ZgrcBxd9W0IOrV3Cr3+b5dTPrtivB+KQfPpv9uN2qt21Qd60iaQ6OFhOC2A7YW3pQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM8P189MB3143.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:57 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:57 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 19/29] bluez5: drop buildtests patch
Date: Mon, 14 Dec 2026 13:49:09 +0100
Message-ID: <20261214124919.96271-20-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0250.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::21) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM8P189MB3143:EE_
X-MS-PublicTrafficType: Email
client-request-id: 41e99f5f-269c-4303-a06c-9437adfe0244
request-id: 39a077bd-281e-41e8-3324-08df59e0c99a
X-MS-Office365-Filtering-Correlation-Id: 39a077bd-281e-41e8-3324-08df59e0c99a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|22082099003|18002099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ENac17u3fR0FoD0vIpdHLGuZWGoXEkbsT+lgVslivztta4HDn1y7AjTG21+atCiqX/T5eHFcGzW+oqP189EuUQi4ZXWr4Cu46WQsHHZ5qXUGQqMi+cnkLShMyCe8sAEAdGZY3CgIhdccN3rZ3R8sdtDBCVCD7E7BjxeNZDHXcO/H3bhj/oI7q0RzCjXoCtaLq4rVMFLgR3VWSXfkIyEImZeZZGHyR5yN9P0pTOKZloJgC585zqmnsKhh1s3vC1ISFqNvqlfWnuPL4ftFPvR5O9tLctemzpVWGuTHsqy0bs/6rEvMiRsS92tZgz7HYjmorLezdQREGa+Q/JtRkpyAsjG0znvWGks8y60bQbnM9xih5S5F/DyUaGO7JxfxalMy3QvsoyDWA9tjlZ9pAgYeP0EIgXlmR0r01r0W6ZvA6tzTChmz6HdplXwYtDqQcPzO9hazGofI6q8xyrRKBIdkqp/P42qZeP/dJy9qqrbaeuJtYXpP8nk68ZrJ0VWLp0rEnY/y1aDjdwe4VSaxPgrbghZglLfeWWkZXqpbsbnOvAgWKm26zLVMyvBYs0xs7LQom/QGHLqviAkZt+YVk/lcqg+PDF2dg/l/9YpaGtozPzxwslcMxZH7V0mvASg+bmHh+W5h9YrNkcYLEWBcKmkC+c7YFb2YTXgFPV8DnLj38/M=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rpsNuqAp6jdppGYW+5P6DpB3QsZoYkrVKY+OEF212OJgwYKKaM3zEUuBjbMC?=
 =?us-ascii?Q?qpm3OQ19JNmlfd6O8ZhezL6Au7TE9SuENZUh2j5R7K7IGGqdlLOKMwg3blI/?=
 =?us-ascii?Q?rBUKbK9Qg7ANnUngcuQx83T/KIht9CRcareg0QxFURYDhENcvezCWi5sg0mo?=
 =?us-ascii?Q?patYp345AE/anYpyP8FnoO33zAE/PLLZmY/JgO0VBmOFkm/fhy5j00lImGOb?=
 =?us-ascii?Q?ET5NIEQHKeJLT7ReZvTkJ5pYlRNe8gQEJ5BoS6h/9X4oE5AT6gtTS96ILQlO?=
 =?us-ascii?Q?OOWoII7jSHp6E/6LBAT88O1lpLAgCs2E1I5cuPKtMGwzavv5kFVZcOPahhZm?=
 =?us-ascii?Q?Ae8R+L+Eao2cQ8fECzUa0tYn4DmauMjpc0SJCCwvCX9lw8+AQ2Qzil/K6z8w?=
 =?us-ascii?Q?332IrEz0ByBxplvfBLYjm2YG8v+6QSuyYN3PCvbUalyKDertzG/zsiPrCnJl?=
 =?us-ascii?Q?uhlNl/Z37NcPbrxitxFswvt74ujNwXPa04fKPvkIh59XTCzdE/wqVLi9wd9v?=
 =?us-ascii?Q?2RrzaYEJB04mEaHTn1bgmfkmfqsigOnPsoUAwwpR9wC7C2+ExwKwH7HuFsBo?=
 =?us-ascii?Q?UicktxWqfmUSojXSbnzXgRzwJ6AqSUFWm05vJtHI6WOxC6J07y+iQZ4QMj5j?=
 =?us-ascii?Q?tNInpitY095DhOTlLqXp+Ft3KvAMArjPArVSIq5P6VPBgAyA/G9PtvKQ4Rfl?=
 =?us-ascii?Q?GbHUVGIX5FCzbODtSna6H1liMNxjZKdmNw2XeeIn0FplqUscZwF4dyKeKxYk?=
 =?us-ascii?Q?s8g54xxQsQrrFFOAGEArm6dvgp+GbFnVZcdMbKgzSlSrbhnHJMMwkXAiyNVL?=
 =?us-ascii?Q?zHJfe3VYl31pqC7W6JaRW3nyvHryxFZ55vVx4vNv+4/t2RYAAUq7qdM5Jui7?=
 =?us-ascii?Q?rDQUAQhjg1HEoOOmcSpdGmYH6EAEIfXFE0FIZJc07SZWBKNVO6aySgscNj3J?=
 =?us-ascii?Q?eiwkIF7NehqON0+Yeh14Eh5YBbH0FM+K9fJ8eWjhtDrHVQ7YVXhSQUI6jbKR?=
 =?us-ascii?Q?k5tWUmPdWth7HiTqZvaPiJHKeC8UceAsPXIz+8dE+NiZs5Gz+4SgGRy8ntP5?=
 =?us-ascii?Q?qr4KNVgOWB0ogxx7ChTLuX+RjNDR0l14KCSjaF1jNLqgwcFYDkkY2qwV5dRZ?=
 =?us-ascii?Q?gn8f7VkCnpw/JeX/ny+ieuECHfImKdtjBuZZ/scUwNYunaJk5Cqi/QTfn/Vl?=
 =?us-ascii?Q?7kU5e4PQZDnbwhGWCiI5J8UlARLAVl/zK8QWkfDA7pR54QrK7A0G00/PZ1XP?=
 =?us-ascii?Q?afVCV62kX1LEjiiTfh1nxdvbNxoMj5Sg9HwC/lzWQFggVXdoQ8/rvkC267n/?=
 =?us-ascii?Q?EL5iSSdUdkjO/rEv5ocjM4VWgVs2GdhQRr1RrAJBIwvFHkfB1pgH5eQxPHFk?=
 =?us-ascii?Q?ia4IFn86IzC5CcQmxGRtVhp2APCw7GCHxf9J8DLG8CywjzhKLurOQNrJXvXf?=
 =?us-ascii?Q?FIx36P4Fjqu+l/DQ5kPDKRrGYWXFrIsT40utpNI1PkDqYpKiDb8ItnBtxCMp?=
 =?us-ascii?Q?KHH7Ss2pcv7IQmGtftNvDOunr97GlIi/gj3HgMBF31nnuqUmQt26KTKKw7q9?=
 =?us-ascii?Q?7SLR0UKH9I2ElLi6YcXVfLdXSDMur0brPUByemXw0DcIAd9uGn5LA5O43MEu?=
 =?us-ascii?Q?W6+jv7dgLJi4tzQwnjFx9t786lpa8j9SzyP556d2V9g438yjfuhpfBW961ib?=
 =?us-ascii?Q?eM9m4gVL4ToOoJL0Rkaf1KCXz7VQZBpW10eZMTvZDA5cLAbP8eJhBDY3gNO4?=
 =?us-ascii?Q?whQyp3eAwQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 39a077bd-281e-41e8-3324-08df59e0c99a
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:10.1860
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PBpJDByujNCdGk8pajeqPFe3ruZRU0rMECDemRIFVKaoFgpYFH0cm8VokOzrXodVZgoPZSVmrfRIL5cjZvRuZLWiZ8y9eOdRBnGhReaubwc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB3143
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252780
Content-Type: text/plain; charset="utf-8"

Build TESTS with makefile-getvar instead of the patch buildtests target.

Verified with core-image-ptest-bluez5.
All 40 tests passed
DURATION: 22

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-connectivity/bluez5/bluez5.inc   |  3 +--
 ...et-for-building-tests-without-runnin.patch | 25 -------------------
 2 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-tests-add-=
a-target-for-building-tests-without-runnin.patch

diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-con=
nectivity/bluez5/bluez5.inc
index 5339ec753b7..f05047f3c73 100644
--- a/meta/recipes-connectivity/bluez5/bluez5.inc
+++ b/meta/recipes-connectivity/bluez5/bluez5.inc
@@ -63,7 +63,6 @@ PACKAGECONFIG[manpages] =3D "--enable-manpages,--disable-=
manpages,python3-docutils
 SRC_URI =3D "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
            file://init \
            file://run-ptest \
-           file://0001-tests-add-a-target-for-building-tests-without-runni=
n.patch \
            file://0001-avdtp-Fix-use-after-free-in-connection_lost.patch \
            "
 S =3D "${UNPACKDIR}/bluez-${PV}"
@@ -149,7 +148,7 @@ INITSCRIPT_PACKAGES =3D "${PN}"
 INITSCRIPT_NAME:${PN} =3D "bluetooth"
=20
 do_compile_ptest() {
-	oe_runmake buildtests
+	oe_runmake $(makefile-getvar ${B}/Makefile TESTS)
 }
=20
 do_install_ptest() {
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-tests-add-a-targe=
t-for-building-tests-without-runnin.patch b/meta/recipes-connectivity/bluez=
5/bluez5/0001-tests-add-a-target-for-building-tests-without-runnin.patch
deleted file mode 100644
index 266b216d2e7..00000000000
--- a/meta/recipes-connectivity/bluez5/bluez5/0001-tests-add-a-target-for-b=
uilding-tests-without-runnin.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 67e885ad913ebc0a5224ec1ed09f2ed98eac8122 Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex.kanavin@gmail.com>
-Date: Fri, 1 Apr 2016 17:07:34 +0300
-Subject: [PATCH] tests: add a target for building tests without running th=
em
-
-Upstream-Status: Inappropriate [oe specific]
-Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
----
- Makefile.am | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/Makefile.am b/Makefile.am
-index 37302ed..7efff21 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -892,6 +892,9 @@ if FUNCTIONAL_TESTING
- check: check-functional
- endif
-=20
-+# This allows building tests without running them
-+buildtests: $(TESTS)
-+
- if DBUS_RUN_SESSION
- AM_TESTS_ENVIRONMENT +=3D dbus-run-session --
- endif
