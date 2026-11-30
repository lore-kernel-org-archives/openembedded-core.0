Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.24])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31524.1796042334518463466
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 04:38:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=jsVKaapi;
 spf=pass (domain: est.tech, ip: 40.107.159.24, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hK7JKRxdi27H2srQ7UC9iSdab1ii8MLr8Uqm6LH7JQ3ZyiV8R6qlj2MSRGtEvIPjhy6RAyEA3FQKvSMNECwS0ZDlKfZtk2N4vXp3hHmTrRZEzYG4G5GgBSLW/je77oXIuD+vgzQKNj/wgmNJ7Q6P+DEGL2wCmrRCwE85Rc8w0ZtQ5bE/4t1r7MZERX4EfjfqYLA/WPFZJ4u7pNU8KjNnxCvZeliZ+JKTP7H7+WA49JOc20eKnMPVMMAm6bdE+xleF+pfrnDG/sLlFVlOiOXYtjuFz82Lo9HFtYmhJYQki2+jbVHtzbuEmVh7fGE9vDZ24oW9ebIt6KrQPbdOSmGrdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sTGLMYGS2udKinVVXOP4vrIdwwJokmeG6SgoXZThthw=;
 b=gLLJGCXBhVoEUPzKAkbw7sYBvzJXOSaPLRfLmxh/JeAvMwbjTFXfl//ob5ZkZzWQqAfr6tK2AX6KBcSrNtmPjhUswzPyTDhkJSU85n0V3MOdGIhbLDrILll5LuWQVyt4UDUKHu3/xftIPxlUahcqV2sXpJy9JvLwGLhn3KF4Ah7J7FzX9gL5XGgCwnAyNPyh82kUjNWfd68Iqn11MMLc0pMM6q5OzTyvRbeVkhjFQl+z5YNpyQsToUeIO7HIcf1jBo1CK+9kfnWXM7EC/N20EZ4ZbGxOXVgokkz1gmj/fgtASSuKyrnXqKfPCgfkx6SPN7zVziS76tGUiIap0/Z4Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sTGLMYGS2udKinVVXOP4vrIdwwJokmeG6SgoXZThthw=;
 b=jsVKaapiEofeR0KHj0Vi+1pu/3pXztAd5oPGQqxPfn0pUL69tU5VVJocX1cCoE7PS+SnLDQPXbPoTKG+f3w1FRrhQrPiEPNeDgRyI4H6n3AwloRzQ8WssMsm8XyM2HNp14XLxSzNb9p3OqAiyK5INzjrwEkiRtnNDu3Xkrf1EP0nhWeDS3TuPm6UpwtcEA9DL7KHyhS2V5ujSet5BAQzQVkQFNDYiTZGH0mo9cXLdBX4RzyI6ToBU5rHV6zEmXZxu+QdQLAci5Q5RlO3jGeBInTdkpIOULiu4xFTKAMkz5MD3WRBWeVHvr4Nj/f8d4aA7Wq/DkMxt19CCNdsotnd1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0809.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:38:50 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:38:50 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/5] github-releases: anchor default UPSTREAM_CHECK_REGEX
Date: Mon, 30 Nov 2026 13:38:38 +0100
Message-ID: <20261130123838.40497-6-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
References: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8PR06CA0056.eurprd06.prod.outlook.com
 (2603:10a6:10:120::30) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0809:EE_
X-MS-Office365-Filtering-Correlation-Id: 643b0fac-6639-4473-11d7-08df4edee280
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|12006099003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: xht36orRvCaeksksyX5vPmqLxxKEMx2YjXxQ70JES0En+vf4E+EO78Ly5XHM5my3+zbGAlyFn7Cysux4ixySX01ntv4E1Lreq4YKsuhIis/HHxVpebhZ+8Bd3w54HCX0nzw6S4qWSWIaYJqLDE70j3USO5WVADW27i7p5FTAMUmifpFY41hjIfmsiuGeCOG4dKF7/lnO3R9J468V/3f0051w7EhiB+cJ9dtNmtr91E3Yc1Ddb0WQuBcXm9MKpJE0Vic1YKWL3cejS0Vi/gquU+BIkTQvaDfge1+1kWpdUsTOiWrRMZb4DMg7DNTz3gSrtgWgPR3SzH9yo1tRwQWu2lq8ivLczKjPNmgg1qcbhkWlq3Imt0ZAlhtVPg9KMQGBFJvJUuPQoP8ueELT5TnBHlNiZftLXOxm8IclX2Tdg2Tzfo4gfsbEYsDGLh1O543dCJVkpflmHadiPTM3IMWmBKGNNVo315vD/pmwXn2urGy3ciHxoGthNyoZATVyu3xeHuBlSyfp6CDJrWEM/n0KF8VMlYwxF3N0ive2e4VbT8UIXYfEqka+gF+Nr+JTG6H851e6yNMqT8WJ4dn1QfNVtjoQN/Fjz8KliQtx6wPe+X9vj37vT1xbMtqFQdntFw5z
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(12006099003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9F9beha4FpjRCsd2a8+teDJK2pHe/UTxafXZSKY045LrVmRe4uoIOAJyiCRl?=
 =?us-ascii?Q?2r2dSZkHb5Ce1Gv3kVHheoQHyiUQ3rUj1EXFd7CyxmNcCtpOS3Fkyv2i8Hlu?=
 =?us-ascii?Q?Oe/hXTcLOfwyVTQgY5XwLlR5MgkDTdazeNSnfeiTwTZq5u+67tyLQ82VR0P1?=
 =?us-ascii?Q?sKpGUDn/8dbHEKfhglMYNJ37u7X2E7Xz6nwvWwGwcNG+Uas/IviWuWIxD3m3?=
 =?us-ascii?Q?GOHAmqsw83FaNtM8LRCQWTyx/mtv9MZA65mrw8m3Mp958DVFY4Z+yTiav4c8?=
 =?us-ascii?Q?UWKB+B03S2w5jrcbsg6ttMIoDU/Cu2KDxW9n7tFxPLeP2ujgSPXhiG8dz8VP?=
 =?us-ascii?Q?fzhld6eLGRPoA/ScbExLtjzUq6OBGEWl9QTe6ih5mISHJp6t/5O7a1eETeQR?=
 =?us-ascii?Q?CixBpBDSwl1NmeRLxkAKtfc9+WI1rGVjKr2hXFftZNn0wzr+05SvjI6FbtgR?=
 =?us-ascii?Q?ANmAasRr5wiJqVzwIMXI3ZxHQoSLUFiSS7Xu2BHx/aysG5E4+vZgzkqSrcbk?=
 =?us-ascii?Q?b3icfhkAiEuM69xJ53cSPJPUQL01ILBXy2Ue2mp4X5Gnn6JBwrl2zNYzLuDd?=
 =?us-ascii?Q?Zz6BBoGvDK494O7kqkQQW1YgEqoWZVIoDBUxP4xnw0emN0hDSTx8NgYM1u+6?=
 =?us-ascii?Q?q/nUKNzgbxDbDyIPtQvcpvz4xDXCnFsTXnS3Lnca7r8bjRbzzLZuPbzUWrY9?=
 =?us-ascii?Q?t/uKKBCllKu98b2lXnIEyDVqhuE1gyKtM4677Q9Fa+8OaoJBTQC7Yz6CqAEm?=
 =?us-ascii?Q?Rn0Uff8Ad0cOsGaSV36rN9iGob6AWxmpP5FqTX5fPDqHpBtqKD3zwWsUN//Q?=
 =?us-ascii?Q?EeoPlE1yrv7FET/5PzJg6f1SUex072+NLb9UkQlnX/p6r5Q3x41U6ijIN5yo?=
 =?us-ascii?Q?lXJ9Za+52w2qT2/lNOug/Vgfbhs9vhce3eRCniXCVCFBGD/tQdQgl058JAKj?=
 =?us-ascii?Q?XBu0q2M5L7G3Zhn58QeFKm0CUiF9e9lU8jdrm88l+63s7T+At4m3n8GyvVKw?=
 =?us-ascii?Q?ekZEIw6kd/GzmXLxTWa77I/YN/IVf6jVyAblRo3LhFr/E/48XtdBWk5+Anlv?=
 =?us-ascii?Q?FaAw4l8hkCfz3USOYPyuh3ZHHehPXNXpw1QOxTQJEzUwXNgd7D1fOjN1gIiN?=
 =?us-ascii?Q?ZAFFvbazWbF15hXm+bTKTaO6MqwMKgv2AjB+z4sKdphkbYpmb0yTv04ShNLs?=
 =?us-ascii?Q?tos4HFWK+C4u25aCyTKgL7suHWUcE+ht607YFap9VMaMYsSaiYe+GmRAlJXU?=
 =?us-ascii?Q?xbo8X2UqKJ0Zb3UyjYgVzaxeaYxvtVtISYpluZI1JthMIXbIJr1cr9ZOHvwH?=
 =?us-ascii?Q?iSx68NPXCN0gK0MxxziwBN15MosPELu2Go6j+LkcHByWgKCg8DHKZ8ceUuwy?=
 =?us-ascii?Q?QsN7TtSprCPnvcr6LfDXMTF6ZH+/wirdmEVvA7VDzK7wjEbPXnxbkrlynb2F?=
 =?us-ascii?Q?zgr1K7Rnn0EClW+dLSwZ64oIohuNLguySNtvPRpHVYgvyi9JusLoCTrK9ADP?=
 =?us-ascii?Q?60+lg6VXugbKU4h/uvj+PYyg1jzvqLNf58p+/5SpAUW0xWbJgyo96FR2Semv?=
 =?us-ascii?Q?4Ga29TbfR4HaGqtVwlpazgabk4fayqN/IBLlhjT5LtUvZgaaTQmMzzYj2Iuh?=
 =?us-ascii?Q?bmqamOtKT5lMCGlHYGKvdmlepVE3tXjq6yMQ1v7WlYHUF/4JySb2tidHHglS?=
 =?us-ascii?Q?HU1L5/FIfSJrQqyE2kuCkGNWygzors5d+Fnpndm61scfElc4ySxJr7M9QoZg?=
 =?us-ascii?Q?6zf7Zo4IKw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 643b0fac-6639-4473-11d7-08df4edee280
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:38:50.1337
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RWFDWiUJEUDIjuqsBvK9R+3a5ECz/vh2Rj/piljDgawrgx4ko9JkthCEHxfQzinLeRY9lSvLMTvx6eC19qSYWJjfeMeQISDIoJiCS1gIU54=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0809
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 12:38:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251595
Content-Type: text/plain; charset="utf-8"

Example: libunwind released only rc candidate and current regex matches it.
https://github.com/libunwind/libunwind/releases/tag/v1.10.0-rc1

without change:
devtool check-upgrade-status -a libunwind
.....
libunwind                 1.8.3           1.10.0          Bruce Ashfield <b=
ruce.ashfield@gmail.com>

with change:
devtool check-upgrade-status -a libunwind
.....
libunwind                 1.8.3           MATCH           Bruce Ashfield <b=
ruce.ashfield@gmail.com>

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/classes-recipe/github-releases.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-recipe/github-releases.bbclass b/meta/classes-rec=
ipe/github-releases.bbclass
index ed83b83731..2e620cc3c0 100644
--- a/meta/classes-recipe/github-releases.bbclass
+++ b/meta/classes-recipe/github-releases.bbclass
@@ -1,3 +1,3 @@
 GITHUB_BASE_URI ?=3D "https://github.com/${BPN}/${BPN}/releases/"
 UPSTREAM_CHECK_URI ?=3D "${GITHUB_BASE_URI}"
-UPSTREAM_CHECK_REGEX ?=3D "releases/tag/v?(?P<pver>\d+(\.\d+)+)"
+UPSTREAM_CHECK_REGEX ?=3D "releases/tag/v?(?P<pver>\d+(\.\d+)+)$"
