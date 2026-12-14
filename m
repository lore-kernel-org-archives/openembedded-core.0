Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74326.1797252663981783420
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:04 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=c/5P2tdG;
 spf=pass (domain: est.tech, ip: 52.101.84.43, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BLjItWifx/vnQ09LzJ9e3TTxmPFBm0RfEgLnorca9YrOUjKIcBj+l/kicrXj7hdm3XfCw/+tnVXPcNAmWObdPYQ7bQYuMsPp70uESf1Qy/Dj0JQ1pbutJsdda0Dr5I6uavRbLRNGO7Q/LOFFhmOGP18pG70A1z3F+upaZT1VXCDX5drHWYV8qSDBqLN8OK1acvZucwPy3YK/YKwzQy2ACNEdK3or0J/5VOhvRcbqlvdLxF6uHeC/Za99Q/8PWXh2kimufMx5y2y2OKyEeBhQr9zN47EfMfkitfoe+LqLqwtGd2xhQbXS//zckfQQgEuh/ODsqMMftNfMASv+BHYmuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AuYqVTcZe7fYOr/HxQiQ4HoBmnnZVDaYcgl98wJ2CjM=;
 b=cloxhAbjQjfVlyWyes7Dn4PB7rb0+ozDqtCo+ysjy5iI49CBQnNY5dyJh5YcwUvnfoSWYXKIXSuqJt4mHTeSd1fW4v/ZGpoRcx/ENBnyuq0L3vqZWquGvoXXsoH1bLQJioy3/zE9HjfEWYh6zauahsau3rJg2IUADgGG21fnPxHC90YwwUktbdpFfXHwPbIxssOq+cboONVjQo0ePr5D592hiB45gVjObQf4H2DFM4LA8yyKuwcQv+7jEYGxmVoWJ+ti7DJnZCEgWYfBHpori3AMbktKCp5qbuAK6QJ9L7BG7TdNdcE1tjnN9HA2hKKfjLWa8zhu8oA/Uadk8izktg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AuYqVTcZe7fYOr/HxQiQ4HoBmnnZVDaYcgl98wJ2CjM=;
 b=c/5P2tdGRsCdY6eQFV0lSyqMLSratRRHI4O08Qj92ETLZHB4La7xzm4rXnJjYX2cyAZzoJyrmlBmHxL1210466dGDK5oPXtLUbkPhQjB5VLEBQ41xTAZmMU/xMpog6FEpC3YkvNGW4I2t73A8N9yhFId8Dn9BlHiH0fDJot3BNrRNTn7jfmTgSawFCfS4tlQDyEPPqJafleVD0SxVHVVZ27KIij0A3+VJefKEr9o9CKiosmqwgOLXgWUHzGENABUQGtKB6nWU9YZMpe9HSGSV7/hZr01ilaqcyRhDc0OisiKkEv/hIltIDTSNSaL77NMtvqZcoMWktqaQHVj5s66LQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PA1P189MB3532.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:51:00 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:51:00 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 25/29] net-tools: drop Add_missing_headers.patch
Date: Mon, 14 Dec 2026 13:49:15 +0100
Message-ID: <20261214124919.96271-26-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0034.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::21) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PA1P189MB3532:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8d07900a-9dd6-4886-b2c6-49434920e247
request-id: 1dffc8f3-8a7e-4082-9185-08df59e0d069
X-MS-Office365-Filtering-Correlation-Id: 1dffc8f3-8a7e-4082-9185-08df59e0d069
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 1GAJrOkWD1jJgW//H/znK0MCaP0bBz19xGIjRC8t3hZ77AMSTU0/QlMb3yC5vf6YYHul8zFLmK870gktm4hfraTSjjFqzFKZQncdBVfbjE9rkaQLv0y6v150tlnvZDJ7uuYeaQbG6RWLoUijZm1Wwt/f0lepS81JahVU2wZcjqBKh6sNwJiCLCIhsWznDnp0EV/c7r5u2tHo3DXt3/UOW4QqCD+6RAeR+P9CYUd5uPcofzOM+YW9hXA/OdS29v/uHwdaMHEtrxlyIbRJUi8WrwpO+v015F8NqsoUpr31dT1KGC7gNk4WGsn6Hko0Hk5mJC2tKfL0qYu5ksOllZq6YJzONIVHsfVASj8orNyrAXlG7desf8DDwzTGDKncvQT+F3T6TlX6o4/rDtpx9RtSOqpWVKOANhyiZkpRSJbpL2V/M9avvDvhv6/vWGrsisdDlW3b+jaD8cmpDArei9YR/7pPFdEs3BZ+XYsbsBiRo3ibf+MnmbY0chtRsKehTlPMKwKxPaXYBCDN6v4Ytk+Raw5wjUSvPfLqjuznLIhgO1Y4hXCwgrq2XycwRvH8BgPBmYc1vyNeLkcwvFSipHb1KGGvI2DGsc5VmSDWhCfJT070W+mtArYOKe2B6aqQ1rxnxV1vk59EtVVeaOQuwBQLGtN/ZLxsB1VlqvTFPkZ1zio=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QALP9ACAI54LtJKpDpozofFQQrVmIy6S5vkdfIuJZ4WtJQN2rQuV/v0PaKf7?=
 =?us-ascii?Q?DN7I7IcUfEEDvkeP9uCd6elCRzRe5NYq64pfoE2fMxodisTSwTmR4p40FfHQ?=
 =?us-ascii?Q?zIq9aGlfGiPSly+2Qo28emR2jNcTO3/sjsq9w3HycXVC9ysNINxrwkUITvnR?=
 =?us-ascii?Q?flZk8nTCm5nMdYr9CNvaJqIlPq5IcIimCUVokvh23Uog0Z+LH27dLotYRYMK?=
 =?us-ascii?Q?P3c0/qn/cN88GDmtNelVDtesD+HwkJUY64+JQ0FNiBElBaJNjxmZtV7WEWdw?=
 =?us-ascii?Q?XP2gBttnCVJL3MHB5KhXgjFRPS3ggXRuRG797c20LjCxtD+LAVf+itqxiJV2?=
 =?us-ascii?Q?jlzkAEPPDCIC3qwCwUaus0PjQXz5B31xgzxXGerEGPJoHb1IiRodXUtKneq3?=
 =?us-ascii?Q?M6B+O66jOhdySkuIjdOS3WKEYQe2uEjZO8LETmaTSFdq5WgpEb0jUAKyclQv?=
 =?us-ascii?Q?nUu7krbiRZs49eoidD6gLD1alXtzW+OF/hZriLWhfVi4ylGrZGd6GW9vAKv7?=
 =?us-ascii?Q?FsNcJb8KVXNKqkhPkldKjjXgMfmaeSMLcJE8MJ5t4wDkqoAaeVTW0tukzZ36?=
 =?us-ascii?Q?TvRUwBG7dNIrO6SqVioDcmwi+1tFwGeiy+CvpPTzxovOZRoBEERNI/npFJg/?=
 =?us-ascii?Q?8VY1xEbrHc0ufFo7iSJqot0LKGtNLgUEH9lslckL1rVGQqajNzSXINItqizS?=
 =?us-ascii?Q?k48XBTkWllh3Sj6KWMT3nA5DejLzAHsh3Kr6Tb8jdH003tF/eZU3UhU63Lre?=
 =?us-ascii?Q?h34LYQ2vB4coVTREhJKr4O/AzyjtqRL0QknWeUcf1w5xVDwr2BTq+N8w6ORY?=
 =?us-ascii?Q?+PEpJT5xuyfPlKAjA3m9nsntL5OS6Vk/f2jDog4vprYnJXT3Gl/S1awtV8xZ?=
 =?us-ascii?Q?63+QcMLw5LN/93fgQGfXnrlBXFElxsMs3qTP0y6xvYba7g02K4b/vFYoeiZ+?=
 =?us-ascii?Q?ZhdgS6dgyTDcyr+vaA9Ve+8o00NSFUERHfqcZsSojCUJOKNG50XzxbgCLDNm?=
 =?us-ascii?Q?BpqjI3HYbIH/etGBEPNWC62RjFRapgY/2VL2dSlDHna9zA4FsuawYZl/4FjR?=
 =?us-ascii?Q?T1kFczYxTz/2JJE4Tg0WpQwnBuYoWSp6w07AkF9B9mD/ptTDVFt0/oX0FhjH?=
 =?us-ascii?Q?TaTaWXWYy+Gbz51CYjw/3WHqXTmYHj1VFUcdhDyR0W3cG5W9f0MwU6lN2fH0?=
 =?us-ascii?Q?ZB9HeuVGjyZ9uhLcQmZoZZ1R/yE7QAmcYCfjtzQ9THOJrVv3kjir7KbYQiuy?=
 =?us-ascii?Q?EydNLNrKc0Qkkb3nESnCeJ5NZ80Q3DlFxDH0uKlIPgr/DCTY08o+Kp1BZwy3?=
 =?us-ascii?Q?99Y8zvg7SlAS4KEuo94RG0hQdXTULIBzGTqsHw1YZrr5KycCqOLhUqVAAy1U?=
 =?us-ascii?Q?HzD74+24z2QALBNXZPL1B7Ortu+IY7Fa6RZzEzo32/0UgtC6fYU7Ado7lagw?=
 =?us-ascii?Q?tJIWwLIEPQ2wl7x3hP5lCWZYnqN1vLss2ti246psShEoAlVYShcuizbEpAIv?=
 =?us-ascii?Q?W7fJhYMsNloog0auMzYeNzFfHpGkHM3mApMPmI3WQP2flbAeL6xhmJBlT+wk?=
 =?us-ascii?Q?JFOTRaFChMq5Gzs9WCRLCVIvKmRT1YVTAQ10/lfu46B8ZMu/hht2PZwZfWjx?=
 =?us-ascii?Q?sa+cUxaPhWoAWC1sNu/6NLujE+Pn3DJGMR46uvbKKMGeGy8WXhSv1mBjeBfA?=
 =?us-ascii?Q?WsmP2zKgo9JRcetUcf72wzz8uw6a3OnCBzeydQ9RUgNjU2jZvGFbcAeBG+Jo?=
 =?us-ascii?Q?SGzK3SFyGg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1dffc8f3-8a7e-4082-9185-08df59e0d069
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:21.5124
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EUvlNxwyslaXIpJBIx76MsN0L+cJgzTDcO+9J+AmJ5mNG4Y9PHtjXPIk94FSIZpUfkh5mbOFGXvjfewlE4l8zioc0+55VgskrUcQQh0pIfM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3532
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252786
Content-Type: text/plain; charset="utf-8"

build is success without patch on glibc and musl, netstat.c no longer needs=
 it.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../net-tools/net-tools/Add_missing_headers.patch | 15 ---------------
 meta/recipes-extended/net-tools/net-tools_2.10.bb |  1 -
 2 files changed, 16 deletions(-)
 delete mode 100644 meta/recipes-extended/net-tools/net-tools/Add_missing_h=
eaders.patch

diff --git a/meta/recipes-extended/net-tools/net-tools/Add_missing_headers.=
patch b/meta/recipes-extended/net-tools/net-tools/Add_missing_headers.patch
deleted file mode 100644
index f15d3654c75..00000000000
--- a/meta/recipes-extended/net-tools/net-tools/Add_missing_headers.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Description: Add missing headers
-
-Upstream-Status: Pending
-Signed-off-by: Martin Jansa <Martin.Jansa@gmail.com>
-
---- a/netstat.c
-+++ b/netstat.c
-@@ -88,6 +88,7 @@
- #include <sys/stat.h>
- #include <net/if.h>
- #include <dirent.h>
-+#include <sys/types.h>
-=20
- #include "net-support.h"
- #include "pathnames.h"
diff --git a/meta/recipes-extended/net-tools/net-tools_2.10.bb b/meta/recip=
es-extended/net-tools/net-tools_2.10.bb
index a3c3d2920c7..ea2c12ccf1d 100644
--- a/meta/recipes-extended/net-tools/net-tools_2.10.bb
+++ b/meta/recipes-extended/net-tools/net-tools_2.10.bb
@@ -10,7 +10,6 @@ SRCREV =3D "80d7b95067f1f22fece9537dea6dff53081f4886"
 SRC_URI =3D "git://git.code.sf.net/p/net-tools/code;protocol=3Dhttps;branc=
h=3Dmaster;tag=3Dv${PV} \
     file://net-tools-config.h \
     file://net-tools-config.make \
-    file://Add_missing_headers.patch \
     file://CVE-2025-46836-01.patch \
     file://CVE-2025-46836-02.patch \
 "
