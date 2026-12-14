Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74275.1797252693705608123
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=kmQWpLCr;
 spf=pass (domain: est.tech, ip: 52.101.72.28, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YhfXFd4tQJANwF9bQJ9eHwKvIZGhH6+ggAHH4Flleuaqo3754dVQwJoT+mmtaQrhecYG5oi0cdLH5Oj4q54+f67tevMTVJHLf0VWwAwzMU49eMSD6OCgs2SSFZHBOpkUyTdOJUH+zMd+wofDojloeGs1+rr+jOUSY881/j99sYV2PV0bhsRcEuw6aZrReypfOB5iPKACPIAYFs86iabSyogugKFVf0p3szPziiW/4J2FFNidJKNFJdNIZfhCyad4Q7dZFwhN//8b6PvleSGkUz/lM4n1qL9niBm0a0IvoTiiWL2FO5R3WK+YbjhvH5n/OFmtshWChyLQvgo/T2NnsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GZSS55xSKmC0ijv8gAL4gPQMlwNe7y9BWfji1LkCgio=;
 b=XJ9k9Q4l4obSm/VofIHZtmDt9EE3z7MrSor6jxS1aleqLTKfT5aRiWK9MOQhcBR7/Ee1M3S0xrwLFY5X9htVjbf4LPOpH0ZVUpwF1I9wyRNI2wUktTxA9XFJjP8F/QtEyKm7KCsIvLJbpzdPQu6lEiXN85+BapVRk8LZsYDaK/Kn0Cmc55leim2Q79qexZMbDZWPi/1k1vDGHCw+lfEd95RLHZ+pnz6NiXZK9jVul2YUmHi62AO+ijzgwagqvF8Ec+Nxd9pDikO2+iwVD2Mf48wugZgEqSTNwY4lQ+6sik76H/4Z9ZRCGDiBVv1ALrJtEfwmxdVb8MpsDH9r7g8n8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GZSS55xSKmC0ijv8gAL4gPQMlwNe7y9BWfji1LkCgio=;
 b=kmQWpLCrZm2EFN1/uuOmc3KwYyiHbEp/w6wLGDe11tL+BwkAcDEU5mvWR3cgH/3UQoX5/EembbnUP9pTShA75IbvmFcxmXZVJJYp8CH0GWk6F0x152ykHGMYhN64g8YSDuIR4aum3UcVt/xq9wyZPBsG44fjQP+v6uYNzPDorwtAr1idHrttrJhhM39S12ivkr8PPZRRdS4HXA0hx3lZHU7AYshfR4GHs2h0wEMi5I+5MK06CGMo2oGicIks9flV2U8MrlYHpGg3KarNUhE8gPNcmW/eHpAgdVLK4wExR6eVgRojyGfLaP2a+S12TlrF8hRKPeHcAJbNKkhfx4UX1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2201.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:21 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:21 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 08/29] gstreamer1.0-plugins-base: drop viv-fb config.h patch
Date: Mon, 14 Dec 2026 13:48:58 +0100
Message-ID: <20261214124919.96271-9-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0039.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ac::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2201:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1aea918a-3235-4b35-8acc-96a145dabc37
request-id: ca46f55b-abe8-478c-bcec-08df59e0b73c
X-MS-Office365-Filtering-Correlation-Id: ca46f55b-abe8-478c-bcec-08df59e0b73c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261102130727099003|261009223027099003|6133799003|12006099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: EHv/255ZTx9K48ecNf48zmiMu5LITZOEgaqv2ysfsYoyLInWiuE8MgXdl0wQfZptU2RpacC75clxn+jqvMYe1eD8luSAltNkbJJ7m6iBWXQXM1y0p24rE56IBaMCBI+rCSNoz9H94QPZUAtII3oyPvvrkO89Msd+2kOJ/nrDFl3H71ZshuEkTt4vMnM6lOq9VqrrTQW88+Pp52ti9hfkaFVY3PM8z1TTQkYB7GmnhQBgNm6RxFvJZrX2AO89fYXdMAFSviqc87I0Y8RrJemCdgSNEtPj2ejyd0XLC1MVbxD245RcHd7j3l8iQQxiHnAkZjSk0sVtckK25vBRIMs645cmCMkzJkQAtHgQR00wB009keaaRX/ZQmMBpbJThu1pudYQvZoxwvIw4/Dyl3KgDJgETBnupkkp5YTiW3iyq7GoPJtDdeeQS9aOF6ofHw24b/m0bwhOqRjy9OAvs+FD1fCHYEvdUi4gUt1V8gL6cAsXC6WvnXHf86YJDmXm6V53tGNdebotOKIOGMzmeN1+yREaKVXFOaYvuiyZ8Cl2t82llUHafCZqZf9h8/xlitKVwokPz7lW966yta2Q2HD9cTR4Z7PUJBfaIGHCiuaVB6HtgZ3mKbPCWkB8Cr7FdqGW
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261102130727099003)(261009223027099003)(6133799003)(12006099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pEGKC6weXoQE1J1SwJIjwYPB2WJqDvAd4xE+2O3v7PSJf6s0W3T3kKm2dJ1k?=
 =?us-ascii?Q?kxPL74nojMm94TIbSe3nnV78Uhfm2Iw3EHre73OxlE48xjj8w8kidyh3cZWT?=
 =?us-ascii?Q?wANSnFu13hrHjlZzpSSPxEEqdYtzBIyNHV0ELYh6FoD6HkJA5rnWK5yD48fR?=
 =?us-ascii?Q?abHu/qGEJ5Ov8dULITXGQNVz1RHMq02LSzvg8Y1fB5lbcWkd9ppgOAF7ebpF?=
 =?us-ascii?Q?9KN+EPWkMftmjvI7885vvkDs5fzMAX7wmRhkNgDgdz9SENkJRewnY1V68zf4?=
 =?us-ascii?Q?OO49JhdQzZ9i4uTGzMKIcpK6JQxYPjrooSl5DSqBUIBH6XJQ6VSVSPXsV09H?=
 =?us-ascii?Q?Iixi4LzqdL7X9mAmW7rvittQuDmAKaxsQRJeOTCFp+YtNO3ZZFvYY1pwA9IA?=
 =?us-ascii?Q?TN+HxCt84jskxCq2zo8Ik/b+onJ0VYQ8EZwbG+NJxxWx1sgRj4VzXoE3CjpW?=
 =?us-ascii?Q?9qYMLgvuOJ4dLBQMdup8fQgTpb04xVbM+lfczsptho4i0xtT1KLe9Vh21VCW?=
 =?us-ascii?Q?BbTj+ow8WkMjRD/c4wIMs3M8mRh7T+wFaoiyiRoxTnJV+m4b8SyVqX9jLG59?=
 =?us-ascii?Q?9lKymiUAuvrFOOCGKZLK7rw8zIcNIytLwbd0V6mgFv85NTvkGCRLx8ECw0Vm?=
 =?us-ascii?Q?ilo5367gdQOEdvPe03S/W8J7dGw4vQXip9A/cV3IvWJqzA3HCDNHhxh0lyd0?=
 =?us-ascii?Q?DZ+EnbntR2ZHr4lL4YGDkuZm0h6XiPg6+UspetymXf1X0ytlr/oYA5/AGY08?=
 =?us-ascii?Q?7JhwZDImI+4SsqEKhp8nv5DYaVz0L/aTUkXSRpcxZjVY54jH/K9b09ysTcm3?=
 =?us-ascii?Q?ezF+sacLq3SqP45Mj++tiyw7SDY/PdowK8TlrwspvQvWefx2qzz6LdKas500?=
 =?us-ascii?Q?F5RuPzE8QPaxSjyt8m2PVJUaH8xdAQuT24KxQQ1+qbtJyRti7Qgjm2vN4tg7?=
 =?us-ascii?Q?qKmtSXwNTAMd8kKW4gnKBkS1S+5AWrwmnlHDxAUBY1BqocNp6tiJOQsqxm0j?=
 =?us-ascii?Q?qwWa3xP/3HXzxVn0CG/pQdkk1rkIl1fX73xBdFm8YiwTgW0rmuvlBfvFoyN7?=
 =?us-ascii?Q?1lHDidm8l75OekU12zDGkr9VTUjSLJIJSRQ4EhceyOhNOpHNTkHx/S8bK0g0?=
 =?us-ascii?Q?uW89cHBvMSOX4GZjspjrbOM3XjQLEslfLux/bmuVyIg6Tm5RgXLA3CcyruOH?=
 =?us-ascii?Q?DzrMUI3cyxTono5WdInBVRN43lAJnCcPwT6cgRYy/sB02APAWCbeIznj5h4L?=
 =?us-ascii?Q?hs3a4ZZOEcYG6+7MLL93Xy6sEdU3zNjax7N7rISaLYh1cZl1RTMI+GBOB01p?=
 =?us-ascii?Q?DCbUtKDzyY0KjpSSw4YyYgtqe4W5GwgbMITwh416QAZgxnWAOs7Wg+AJBlg9?=
 =?us-ascii?Q?vM+2HsqhUXZAxvVK6WoGI/V+qKqov7T8xe+MfcMKDjlpHzxHvIlZb0dZC53p?=
 =?us-ascii?Q?FzKPL592WJQGHmYgKACsLSLiUcrSi9a5tyJHJLUIfq+d+NBRV65mH69P5a4u?=
 =?us-ascii?Q?7w24KNu6wmkuaVFQVRNDD7pCQzdlz1CcBB8S+bepEfkaq63xv/+cH6tCyLv8?=
 =?us-ascii?Q?CuqFGwlaKwqLZymqCUd07ZUor3mNcYg6d9ppRfSZ6DNXy/P0WIRTcvMYjzVb?=
 =?us-ascii?Q?Hu+fEUkb05krdr/n4PFpAuSz92DBknKXS8BEAjqDkoU0wdffpoO55yPGq0OP?=
 =?us-ascii?Q?2WAuCmU88YLmud5WgrK0/LGFxNLVw6WOMzWku02if6sBDjR0eFqpkVXlRjzu?=
 =?us-ascii?Q?XIrXrnu1Ag=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ca46f55b-abe8-478c-bcec-08df59e0b73c
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:39.3256
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kghOf1sQcXBbKMY4k1KVsVeVobKYqeSSshSrVPsnYlxBiTtw4Wbu/QaKnMuC4z5NM4SHi9IyHooJ79RL670wMe88l3InWh00CG8IiNOVnvo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2201
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252792
Content-Type: text/plain; charset="utf-8"

Drop 0003-viv-fb-Make-sure-config.h-is-included.patch. Upstream fixed
the same viv-fb build break by including config.h in the viv-fb
sources [1], and GST_API_EXPORT now comes from gstconfig.h [2].

[1] https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/2ea98270b46=
b59ef80f11cabda5a3143f37b31e4
[2] https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/cd78cbac861=
0f0b72d60f97aca2382365694b158

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...iv-fb-Make-sure-config.h-is-included.patch | 29 -------------------
 .../gstreamer1.0-plugins-base_1.28.9.bb       |  1 -
 2 files changed, 30 deletions(-)
 delete mode 100644 meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-=
base/0003-viv-fb-Make-sure-config.h-is-included.patch

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/00=
03-viv-fb-Make-sure-config.h-is-included.patch b/meta/recipes-multimedia/gs=
treamer/gstreamer1.0-plugins-base/0003-viv-fb-Make-sure-config.h-is-include=
d.patch
deleted file mode 100644
index 9348c20e3bc..00000000000
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/0003-viv-=
fb-Make-sure-config.h-is-included.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 2d6669e7163322cccafd1ea0a6fae2eb7939b2f0 Mon Sep 17 00:00:00 2001
-From: Carlos Rafael Giani <crg7475@mailbox.org>
-Date: Tue, 21 May 2019 14:01:11 +0200
-Subject: [PATCH] viv-fb: Make sure config.h is included
-
-This prevents build errors due to missing GST_API_* symbols
-
-Upstream-Status: Pending
-
-Signed-off-by: Carlos Rafael Giani <crg7475@mailbox.org>
----
- gst-libs/gst/gl/gl-prelude.h | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/gst-libs/gst/gl/gl-prelude.h b/gst-libs/gst/gl/gl-prelude.h
-index 85fca5a..946c729 100644
---- a/gst-libs/gst/gl/gl-prelude.h
-+++ b/gst-libs/gst/gl/gl-prelude.h
-@@ -22,6 +22,10 @@
- #ifndef __GST_GL_PRELUDE_H__
- #define __GST_GL_PRELUDE_H__
-=20
-+#ifdef HAVE_CONFIG_H
-+#include "config.h"
-+#endif
-+
- #include <gst/gst.h>
-=20
- #ifdef BUILDING_GST_GL
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.=
28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.=
9.bb
index 66d1c0c0caf..c3f48ba777f 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.28.9.bb
@@ -8,7 +8,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D69333daa044cb77e=
486cc36129f7a770"
=20
 SRC_URI =3D "https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-pl=
ugins-base-${PV}.tar.xz \
            file://0001-ENGR00312515-get-caps-from-src-pad-when-query-caps.=
patch \
-           file://0003-viv-fb-Make-sure-config.h-is-included.patch \
            file://0002-ssaparse-enhance-SSA-text-lines-parsing.patch \
            "
 SRC_URI[sha256sum] =3D "c1fda668b520e6aef763c0eb962c032c9fe52bce322e8b00c6=
9b4e9e847bddc1"
