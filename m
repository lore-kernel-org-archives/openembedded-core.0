Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10247.1796729198710035179
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=f+VXwRXb;
 spf=pass (domain: est.tech, ip: 40.107.159.70, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a3xvx3pR0bQWshuOeEWWXP+lD8c2jjh+jKnwY++jHWXcspOCPIP//uE5Pj4d3zdmVI2ebKx12UAyLggNMPv7zhpXhJqJECNwEB5s0ejz3vSHLXOfn6DcGarphFqXWi8b0dX6exOdU5AzkYqSswvu+db2sj/qJeQLXp1wI0igzPo86qx1IuYikh1BmccvP406EkW6HA3MiXYvH5fbdAvTTRN1oLbPwpG2TI3E8hQBy18K63wY00e/EEttCmrQUeDmzcKoeSit5dl4nqDIpgQ8tOnI1MaSR277GfK1msYxaTgZkkDPhH6Y9a571Mb2/EiUipx53KgRUt8a7LnD0lW1hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D1Gjyb5ynm1Qo50MVOTblwR2jGKu0iFjYuFcBpCUvNg=;
 b=crtyoDKb7IsurbyIHAPz/XvYe9lwV9xe4cUXilPV0+mWwyS84fvZxEk/c9+k/ViR1vDldp8M8nsxCXQYOdWNpclxaRwYJ7grGb8UrjWv3EfZO9u8gMrDQax9pZZjFCGOQpScINeJpJiw+ncj/miPODEkcMGU46PtqGBU4klMKx9r+P6tQnN3ODUJVKegc2E6s555uoi5o3Q7xzOsevq5FZG0U//a4w55DM6x86fQQStJ/HpVHdWR5niyD4lbO49f3Ph8xrFl6U5yFSHmK6IsESi2iDgqp62ZR16yLsUQBLCxyuf/MK092zu2Tl8IiYYuN4LrzHd9p7/mjuVH70b8jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D1Gjyb5ynm1Qo50MVOTblwR2jGKu0iFjYuFcBpCUvNg=;
 b=f+VXwRXbXZd6IHqsTtl9UeoHa1aacFT4BG24uiKLXE58BcDrLEj1OI0Zle1RHi55oEBSFFSt4CZmpZ8AP/jl9ZEt++HlUdhq1v36RTCCIZuGMrnu9xImu5NoNaHb6C/D/LvdBLmCXwPU7YJ1sdTjaPEj2IiN7rbVn7i6yMGowNTtJGtKi4LFlaU+oh8cbfvkRriCQPMHzeaTCXpCPym30wnRbBoFDoexLUxjgCdOda7isSIZUWNvHR6a0hu+F1Add+8lDeBLM5r8vUVnC9PZoJPfXDJI8sMGPP4QL6w33zK0ZcVC2ScZHMZlV0hVBhPfu91SpNNu2ARj58QwaJ3GAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU2P189MB2568.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:34 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:34 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 16/30] python3-dbusmock: upgrade 0.38.1 -> 0.38.2
Date: Tue,  8 Dec 2026 12:25:46 +0100
Message-ID: <20261208112600.18869-17-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8PR06CA0045.eurprd06.prod.outlook.com
 (2603:10a6:10:120::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU2P189MB2568:EE_
X-MS-PublicTrafficType: Email
client-request-id: 486968d7-1955-4a14-bc8e-a0affd3c6db6
request-id: b6604cdd-7638-4cdc-3c42-08df551e1d8f
X-MS-Office365-Filtering-Correlation-Id: b6604cdd-7638-4cdc-3c42-08df551e1d8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: 4v6CiPU+V2hO4z5tFTo9leZ/C5nmF6CL1YBTentC/EEjkzdzcx1oKJKA1E2ZzAz19rW1LJnbUZ+oBJFbIRpwV9tlw3GpAABFIMcE7epybU4JeKTXkI3kMCoix9AHe58wPWgM2naQ+Dz2eBp9/98Y1iN1JTcW65kxOYYsMMtMyxuymz3/xFIB1y8DJLCJ9Gkuz9IsvSOP6HhJa1BTPO7IIUoB7dX6jxW+zLxmq1ayfUWC41qmSDYok9ATVN2NljQkrjC61FAUmb5wouYNBU7kl2CMSrt4lasGZ/GdJWHXEwxBzKJBX9wU4DT3rYh68BggeWQc6RKX1c7L7/M2H6d5Tw9rdg7nU9MUlxGIn8Yv3AUJJw5sSmWK6sM6wOKqjzEpewOurTz/mEiWa8xiCeeiQtsBg0YoUcshcpZs/sylEWsAsncl0qyI/+lxn0Vk9XYNFA+Y5nlKU/Ju7Xzsito3RxqWat0vjEDiZsZOfb89+jw51+HYY8UZW47HO/sXVzRCqvLJQS+OQecSoaoVhuVlJgviuukiElMheNttMAHbf9pa1ZfZNf/KuxMCwk0jJDCc8wbNwI9EiAFDzC3zb1TpMBrqFMvgeFcGID2S1LTMy44=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7YKm9DLCVA7Od4FStD9wMNDu89hB4IPUL28N9C6dToffG74+7mzPKrO7Bhfz?=
 =?us-ascii?Q?2KEUfF0DueWsNJqOsnzzHvkSURzQasRSQmKOVQMZFx1flPjuHxyZZDaQttKT?=
 =?us-ascii?Q?0vW31dOalztLrPu7Y5yP4Y2SKBMgYDhhfQrHRzxjFr8JW+f88j8D/qaL6oIW?=
 =?us-ascii?Q?CLzy5kkVTuoMvzBoyEc6GjXDny/4ZPoBw6LYsZ1Fhc6DTGTgDIrD20PBN198?=
 =?us-ascii?Q?1yZFTvFG/YXJPKpwFnNvfun1kXntD8gW8LR/M/65gZQ5N+ztZgrSJPT+wBlJ?=
 =?us-ascii?Q?iHXcMyDoSAVyqL+H+6CCYYvM4mBFycWBodQODPnjI94TvHttSSnztlxeVUzb?=
 =?us-ascii?Q?Xweq97eDdFUmqPGtxS1MGyeJXeRNolaOOdiNiTLJ4P10eGpQxOfu+TvrzRlu?=
 =?us-ascii?Q?EN3+6gz61QJU+TBmBUuVJFbdJjxBTxKd+oOxoPYX9tR2vzUCYkN/dtUT4dKh?=
 =?us-ascii?Q?2Lp5nSMW0vac8FCS9JeE/WI8adqCR5JIEfxa9Otb4Pe9BhWubO46GZblCw26?=
 =?us-ascii?Q?1EF0iCs+UOeI5oeq5G5cTe0149z8R74GUFJvuGuj39oOtKbe02GWOgo42lMm?=
 =?us-ascii?Q?bkgwBg9FiTE8cpHY25PBRWaljPR94Bh5dzPJY9cEdHaCbH16rbiZktOAWoT2?=
 =?us-ascii?Q?4aMHkCMwI/vDx1RTUIkyIp5kwMDTa5bYAlh+8ysdMJ/YQLKK7MlzWk7NFb1Q?=
 =?us-ascii?Q?jCcDDyh8gPKhvZyE6Yfp8wazbMlJRAjr7Mmzl8QE6OBNtaPBA/5sWm/xRkyU?=
 =?us-ascii?Q?1c2ids4raRqyfUcGITmxlNLVBc+7EkbVnod9fV3aYfHXoIl0gxDwtXpYQSIW?=
 =?us-ascii?Q?ZLBgCybrw8js/7JZPHE5FA7fNVoyEu9jhr3aCr0huMhMK4l9z4kvR2rEuwjW?=
 =?us-ascii?Q?CNJsOnWjuMM99vZUO3XBcmvtIAhcvE/tGywPX7Ly4WJTD1TlMjAekUeXoSnR?=
 =?us-ascii?Q?2KPO50eRm+ZDsmqByEsukXCoJksrk2ZufxGasCEjtRfpwGiEl5l4/uhUADFg?=
 =?us-ascii?Q?1582S12kBfDHGcnCEoiK/rz5Lj9m/kO3u3lp9Ytd6a3MU2zIB3qyKd4y5728?=
 =?us-ascii?Q?pRs+co7QSwhakTpdb5el0MUtc0eZw1bm+d+A5rH9/i58hL7uigUcITLbY2Hw?=
 =?us-ascii?Q?R1o0YrPm9DwVck1fMr9j0xi/DwhaTNsJ4c4cqNNT8gwYrOTtYcgqoL5c0052?=
 =?us-ascii?Q?EbnmpQmUU7B5SwEVek/miFG6PkkUg+JteK1+eEXvDG2YVLE6JOH8sPgu65jt?=
 =?us-ascii?Q?MBxRQJN4U+dxj8nvvCETYuFYdt6qimFqw/UeiLRcFGYzXDE8lY4B6Dr02QBy?=
 =?us-ascii?Q?THTuMaK3Taq90gwGvOMc7fNG6WOP07a/yx/3SDwkezs5RDimFmtlk8AFLL2Z?=
 =?us-ascii?Q?1+VC+ODl6KRe5SkyX32TiVtuKYyxc/7lwu2ebb4vETce7BbbCAZkKFDQnUu+?=
 =?us-ascii?Q?HuiEbswQAbAzFJfb3BB29m67ngOXJKWCzc/4QBgxGFRmtbAB2YGU426pzA36?=
 =?us-ascii?Q?ShjmN4l54fYuIvRpxS8KC3g0VbfISXOeslPaDF2slUj38Qtv6V/leoxOaUe0?=
 =?us-ascii?Q?cMzwtHgr77AOnwwROjrVAR/WmeZL9yUhZ1VVGC4PEa1ATOJO9LK2Z7nFaNI4?=
 =?us-ascii?Q?xlXlfVZjLtNsk2Bkn9dmee4PSaOr1E9hW2OogLfv1bOHsJLoGCbA2iGY7Wrf?=
 =?us-ascii?Q?tZ/EHSFb5COeCYH9XUdlzbJ7zO4oezNEUfiJxIxMegHx30mLAZI2WSwzch2H?=
 =?us-ascii?Q?0Ojiz+mNGA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: b6604cdd-7638-4cdc-3c42-08df551e1d8f
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:34.4883
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6Vif+FPd0bJKdNGc1cfvJrI4f4rqWiEwAaX9vhiipdafssG/ekcHTQyzcPb7aYQc6xMg7E6UmYdNYCfBzTm2mUHagjXbzKwv/iyMEEl1d9o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2P189MB2568
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252275
Content-Type: text/plain; charset="utf-8"

ReleaseInfo: https://github.com/martinpitt/python-dbusmock/releases/tag/0.3=
8.2

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../{python3-dbusmock_0.38.1.bb =3D> python3-dbusmock_0.38.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-dbusmock_0.38.1.bb =3D> pytho=
n3-dbusmock_0.38.2.bb} (88%)

diff --git a/meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb b/meta=
/recipes-devtools/python/python3-dbusmock_0.38.2.bb
similarity index 88%
rename from meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb
rename to meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
index 4b6dc0a3fea..dc9d9c8664e 100644
--- a/meta/recipes-devtools/python/python3-dbusmock_0.38.1.bb
+++ b/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE =3D "https://pypi.org/project/python-dbusmock/"
 LICENSE =3D "GPL-3.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3De6a600fd5e1d9cbde2d983680233ad0=
2"
=20
-SRC_URI[sha256sum] =3D "221b65e1c2e48de9fd11bf7e8c165adaf91648f49a11f390d0=
86a498386f2984"
+SRC_URI[sha256sum] =3D "f98644bd0fab8cc542156fdc45b7f72f6c32cd59df2df6ef7c=
2ea5cf503b400e"
=20
 PYPI_PACKAGE =3D "python-dbusmock"
=20
