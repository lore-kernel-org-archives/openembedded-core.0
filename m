Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.2])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74314.1797252649134847149
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=VBBI1veZ;
 spf=pass (domain: est.tech, ip: 52.101.66.2, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j/MMCXzRJDICT0GDeOjJhQ3EqJL68TLGosYwfOh5jNNHsmFirTLAzQPFtSGr3XOSSqO8gJCZJgk569tYlo0XOhirFlvfDnNbasXYqF3gIjOTtvd2KybKq1p2M39sBtPuwdQa2mhAhfiUu9X9W1HXrO87m4AsFiqXWUcX6jZewYuCewdHG855sR5XcjsHOsYGmho3W9UlJSTG59xGsX8SCroIxln4/kyrvTzaMLVp5ApiQZSLmcncBW/OFtXMaLcICsIypCbsvDmki6iELl8gWcPM7UG3lEhEcLT8xhI0A9JF3OfXypCsyqS6tg2IEjRTM3SgAPhBaXJiMvoVipuFNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ppd2S40K5gwtf4YPk8D3ARbph1On2Hq0nF64o33eKxU=;
 b=rnOxkI9fXzjKFScsLtmqKn7twBDocvcLOO5Qf4FI4RoYEFyTZYqz58D7b/XSp51OKc7uzVhxSszc4pA4+PI/ASCyM1x3DF3/9iTloVsjq2w1iOJLLrAfi+us/W68g57i945Pe8NXuy4O2z9Vlm4VYOT/AbnZMKgMLD+sdB0XlYyJCPRFj0s4NPnMz9a6o2glTz8e0H9tZvQwa11/LYre4VetJUIpsDdDoekPHzAEN7v21jWtBJCE6YgcfDtGsFimzcJg+r3ebk6KKvx27VOlerdUkwKNAM3MUXdx/MFff6ZI9Xw2meHRH5xLc8IKbiTQtCBeyGGxYPchloViCIn4Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ppd2S40K5gwtf4YPk8D3ARbph1On2Hq0nF64o33eKxU=;
 b=VBBI1veZbbbVhzWdZpbmh6m8OLFl0FV2bItw/9QMN0THNABoENlvyIMeGHyRWOcWsKOokrdCxKcp/5LMPoTv++eg3qsRMQnIG2zUXxawfb+3UHDS8Q2VkAxqErn6WAqElJ1jaUGONiVYnntbhHHk9C9Cl3Lyn8TDHpd7yquQEz1qqyAlkob5AN+S6a9E+mIfFIYinG9fjG8KgEk6WA2xOqFxnomdbYm1lG6vcc/U+3Swu5JVRhZyRVtWyFoxCdVAPkmHuu0Nzcjl+XXqp6T7Ze6g/cTVNJnbjwo6pwmuJe12e3oIty0ksVY41niHpdZ5EdkLW6tpXNh8ssyn3xGO1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2091.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:46 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:46 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 12/29] util-linux: drop display_testname_for_subtest.patch
Date: Mon, 14 Dec 2026 13:49:02 +0100
Message-ID: <20261214124919.96271-13-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0203.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:318::17) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2091:EE_
X-MS-PublicTrafficType: Email
client-request-id: bd58459f-5959-44e3-9822-f2733c362b73
request-id: 994c2a02-d42e-46d9-f1f0-08df59e0befe
X-MS-Office365-Filtering-Correlation-Id: 994c2a02-d42e-46d9-f1f0-08df59e0befe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: spWnMnMzRRBcju53ItsFO902PTbeI7D9PiPq7+bh64SF/qpe9YTburN6kdPNaAe1y49Xif7bB/gZLSDQt+SxnZWVC6h/L0jCy7qJ6wVa7k82e/VOGzAyOai/DLba9gpwQhTjflj7EIUJ0zTmfI9BRF1zewM8eMm6zBhIllSW9k1vZFPf3B4h/A/VSNX87wziHBwklAVQLAEQnbne6PDHrosShSJT2SYkRCPk1rUr0uvPUYdTN8Py0ZYgK2WpvVEQdrqad2f6nbctmhw3Hwru6U4t3QCT6OyJXX069C/l5HD57bkMp9wCbT/+1V/sOHWq9qNRI6J3NHTm7cXxYuHp/2cksSt7eXw2ByJEJ167oPGXi7xyg/2N0Ij2wOOr/PCjbxKDqsoADZLbiF+fmoIg6hBCA7B2lNFoNNCVcR3bYB9+4rlznoGpuKvYrOQ3JkStwCOuurba6ZpObvxeUwMxYRWMcr1ad7P9py1Zo1YEY1ehjTLYmKqoSbk0IlT3MfMCxQINFvXxeAMY6ynf9sZ3hl0CUYl+yQScvnGxa+SrAGt2y6A52D5bcOd4pJPjrevroCmFk1J7acpyFVyn7jeNT6fQ0ZAHG4X7hpEcYo0PyKk+cAyggZXUdySpo9w/MCwAi/7/cUKVFf00mAKs4I5lCzV2MuT8/qwOQuQEQ1Jcyd8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?foVLpDhVZqJ9gMpx2kV/s1XIBQYmDHw92RnFjK+L6g/Na4fpZUivbU5A88a3?=
 =?us-ascii?Q?oFVMSyuIBvizHSb/k8d8YgW/cjvjGa7I0NZ1lYBN+LJFF+57+KFFz4AJeYBo?=
 =?us-ascii?Q?hAJG8r9KfXW1GpC2OzaA5r6VYOqPPn8kJZIvF8/DAuocvhMmgNHV2uet8yWs?=
 =?us-ascii?Q?cnwg15OM5lkHY64GQ9UKasRN6hAMoradnZLEZCgPzS71BDL32hGYSOsRXQGk?=
 =?us-ascii?Q?OJFAshTUXpOuDfpwc1tnzj/jpv5JjUOz4jx+1yMRo96Xrgtof7JsYNhSCJ4X?=
 =?us-ascii?Q?c/AKOrfDAYkMZac197ImyD5KONeWGNE8Qrp9lrwMeBP4jRagwqmvY9snJyTY?=
 =?us-ascii?Q?DMLc5XINUWplBkoAXBwpWSw7d3TgnM0s/uSkx5z3G2LlctfZmWUJ+q1JXo19?=
 =?us-ascii?Q?eEQCzPlQR2jIG3DDnCYiOUbFuNbiDiqPYrOM74l67pOEMz6SBw4jKZdRDZ6q?=
 =?us-ascii?Q?qchroE7+SxYfTVO618xbVomY6vMkFMku/DGFWnEdlf8qCAkkbIhnp5+t+/T2?=
 =?us-ascii?Q?7Ie9I3hpnOHR0KQavPH/HotAm3uW3JJlawTYh9IAmIM1vHwiXeKe5BqKqUng?=
 =?us-ascii?Q?7FeHpOYbO+hIxSY0Ks3WEfNOKmOaoVEg1KMB7HTchRelFrZFOeHV0a8ATPvO?=
 =?us-ascii?Q?rwKussnVgg+D0mqi51KTUAffWL9mKn9JCF7dQUQuXwfTiwHNYU8KsqgnuBic?=
 =?us-ascii?Q?tnhuGSX9GLEzVQg3khb+hqhd4LT6MytgxzsVEkJ9iQ2vC5l4jCsk9r706CYq?=
 =?us-ascii?Q?QBwt1DyC446dipeGu6opyUY+3JD+00pLS8pTtc/KHFLk3oak6AT6JImR90xZ?=
 =?us-ascii?Q?6u347IgnhoB3tJ6zqzqIzNEb9ixS1ciT+XPGmYcT22m+u13Q51svhVRnoLR9?=
 =?us-ascii?Q?N5ObeJ9PTOkFhKhy3KhSKiMY8DDcHyzgzAhJFTotiL4IXnow/YwiNngJwbQE?=
 =?us-ascii?Q?jkBraJ2/8V0YAtSw1xueQ2f0K5vXNJb357yoi4psD9RrIp3uXMkdR7ltO1f3?=
 =?us-ascii?Q?hAuRDXTySM1DvizpzNHR1GZvIdf8kLZAUzDndVvf4je5PsY9Z2vNQY0Jv1Vw?=
 =?us-ascii?Q?MsJNeRKy9VSZZvLLJ5Ls259QXJssTZcWKu6//p6gvnHRRGgHXQs+nPR01b4+?=
 =?us-ascii?Q?yHJJItQPM7vEH0LlowiakS9L/NTbZ3RSe1tashWVfSGW3FZi4q9RkvfsDone?=
 =?us-ascii?Q?z1sk/dx/rygmX9zo21Ro496s1glfVE7Mc3bmt2+E2uSOSoNccD+At/B8Gi9P?=
 =?us-ascii?Q?wBPo9axqmT7LYq7dFyO1/gtQ9mwwrhHiSiq/My3zqw6nDjzGmEgRSrStj25D?=
 =?us-ascii?Q?/Lo6NmTuTzyB9UBpvO3yOFINs06TtaupCjMVB1kb4e+cOJxyc/BKQe1u+31H?=
 =?us-ascii?Q?yrX97Pa9tPfAyNVrOs7hMetwqcNB0qAeIIRTFEpmY0Cg7BD+iWsqFUFrHrQ6?=
 =?us-ascii?Q?rJGw6sF1Ftrqa8BNFJjcxkkkhO0L3KLYPqnDX/rqp1MzRJwaqMQ5lVJzLeW/?=
 =?us-ascii?Q?0FUTYRkUZj3OdxzsA8Qr4slwmTaIphUCsUP5/jUUJt87LLx+Mp2wEot8Vyb5?=
 =?us-ascii?Q?ix2p8eFyWgxJKxQUoqqByP5GH9k+8Ce6Z/JzrRXg6TwK79hzF5T0yU5xlJQf?=
 =?us-ascii?Q?kNYwxdnzIMFuWPxYAMvunxZEY8gtC57IuUv0IV1IIWpdet/eON6NaeLIQ2A7?=
 =?us-ascii?Q?upDuCbcb53lg0OPOF8kq9B6i/76ieSiBRw2/cEgvQwqFcb42JPc2WUTd4Gn4?=
 =?us-ascii?Q?UFfN5IfSLA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 994c2a02-d42e-46d9-f1f0-08df59e0befe
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:52.3511
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M/LK7EATzuS7wPZKebs/HL0alGJgjKrLnOJnBkxnAgddx/b/6IheB16eR1CP/ccHX/vRjFbc9cj8VjKFMuNSNdrWXSR6eCUM2Ri/VvEvFTo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2091
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252776
Content-Type: text/plain; charset="utf-8"

The patch only changes test output without --parsable, but
run-ptest always runs tests/run.sh --parsable.

ptest summary qemux86-64 (glibc):
with patches     PASS 1302  SKIP 55  FAIL 0
without patches  PASS 1302  SKIP 55  FAIL 0

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-core/util-linux/util-linux.inc   |  1 -
 .../display_testname_for_subtest.patch        | 24 -------------------
 2 files changed, 25 deletions(-)
 delete mode 100644 meta/recipes-core/util-linux/util-linux/display_testnam=
e_for_subtest.patch

diff --git a/meta/recipes-core/util-linux/util-linux.inc b/meta/recipes-cor=
e/util-linux/util-linux.inc
index d65cc36da68..56dccd53a6d 100644
--- a/meta/recipes-core/util-linux/util-linux.inc
+++ b/meta/recipes-core/util-linux/util-linux.inc
@@ -14,7 +14,6 @@ SRC_URI =3D "${KERNELORG_MIRROR}/linux/utils/util-linux/v=
${MAJOR_VERSION}/util-lin
            file://runuser-l.pamd \
            file://ptest.patch \
            file://run-ptest \
-           file://display_testname_for_subtest.patch \
            file://0001-tests-script-Disable-size-option-test.patch \
            file://0006-tests-lsfd-accept-rw-mode-for-mmap-ed-packet-socket=
-.patch \
            file://0001-tests-flock-increase-wait-for-flock-child-timeout.p=
atch \
diff --git a/meta/recipes-core/util-linux/util-linux/display_testname_for_s=
ubtest.patch b/meta/recipes-core/util-linux/util-linux/display_testname_for=
_subtest.patch
deleted file mode 100644
index a1b2614a73e..00000000000
--- a/meta/recipes-core/util-linux/util-linux/display_testname_for_subtest.=
patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 588b121774df964e98e3443185defbc155ed009f Mon Sep 17 00:00:00 2001
-From: Tudor Florea <tudor.florea@enea.com>
-Date: Thu, 3 Dec 2015 04:08:00 +0100
-Subject: [PATCH] Display testname for subtest
-
-Signed-off-by: Tudor Florea <tudor.florea@enea.com>
-Upstream-Status: Pending
----
- tests/functions.sh | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/functions.sh b/tests/functions.sh
-index f92520a..c32005c 100644
---- a/tests/functions.sh
-+++ b/tests/functions.sh
-@@ -455,7 +455,7 @@ function ts_init_subtest {
-=20
- 	if [ "$TS_PARSABLE" !=3D "yes" ]; then
- 		[ $TS_NSUBTESTS -eq 1 ] && echo
--		printf "%16s: %-27s ..." "" "$TS_SUBNAME"
-+		printf "%13s: %-30s ..." "$TS_COMPONENT" "$TS_SUBNAME"
- 	fi
- }
-=20
