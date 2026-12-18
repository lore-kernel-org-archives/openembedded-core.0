Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.33])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6625.1797583223683130485
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 00:40:24 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=jdEroAOO;
 spf=pass (domain: est.tech, ip: 40.107.130.33, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lXvQRcb+ggOsY2s467P8uafDN0eQTU8kxH3dkpHaM5Nabo9kmUxVkVr1cMQyY+aJxho8KqD1xXfZ/CGJ6o/cjaOGktspqAD4tnOefljSdM/BYADwryvXZ47dovuww3J04AF81OiBUsRcN61SX+MH0tVj3pL7URNSmP8EWfNW492ExbEtlhY6HQFrDpUjLYvSQ9gfRheIF4xvz+3Ve/NGuQZMh8+TUOqsptEah9NaOs2fqDrLE1s1Tfsg9s6oCODBScHYVVXWMBTvEItGhcEnewAxW0+c5mMBJCZMRYunnkTSIvMz/HF8BEDVnv6229KdVNrVDdoUyzqySBlWVsANpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+U6WZDnZyi/QS4t07T6JsrRn2wXwKrofadRBQiuqcLU=;
 b=VuOk9ceQ6F+qe/tEDpKWykLrUrlgI/FRkDgTzzce2qz7hsfQwAEfzWtFBhbornrwCIkZjYtMJ9heVt3irHODZw6WQh0n7StgWsklgVZMvBCmgS/IRwAxFB18+eijuEQQV4jfr6ZPBXdndaP5almF4e4sDhpOKVa0eOyqBBvTKMzOI2yoz3xLmCX/fXhIO+oFXHlx4XWWbnsw6zuC18WZtWxj0fJwgsRB2JpUu1Fb+CPKNkpy/jgiVdqoEtK81e71JoY+KKDT3G7FiDxs2vXO0ldvPAZOZL87PB1rL/ZCjhKNzh7LLTg42SPhAnQnPTvYnNf8xgsxVpN3p0JAL2H79Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+U6WZDnZyi/QS4t07T6JsrRn2wXwKrofadRBQiuqcLU=;
 b=jdEroAOOE2sks0xSurBJvlzhxtRZWdwkiLP5VOokhvRE//hj5a9MMP+xtkU8dllSgY/axkiHbl+qXdVmcMBtfQ9ThCHA+8WMwfK3JnQY2qrTfYnMP6hn77qUnxpQ1BlwV19JeFcHtEWqM6GbwWc0kVEHsh68V5Xh/Uw3PFHjnS0aWXzyKMrdKTOT010iC6E0lCfPLsfV9+27+HOrjIindQpeIbaP7mJp3qXqyMlg6hWqe0Qe06rZTfyOgZ1cKoxvCSb4OroJXSkalC0zwFP7J2XQKeoGm/t1PLfs+RoPDRQMhrl7GfmVc8jTBRwJunDxE4mRvAufE82A3iMoKgWLZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by MMZP189MB169318.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 08:40:17 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 08:40:17 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] maintainers.inc: Assign libarchive
Date: Fri, 18 Dec 2026 09:40:15 +0100
Message-ID: <20261218084015.51136-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0127.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c6::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|MMZP189MB169318:EE_
X-MS-PublicTrafficType: Email
client-request-id: 03ad36b1-7533-48a3-8113-ca921fb8069e
request-id: ad3d5128-6490-4255-cf30-08df5ce28ae2
X-MS-Office365-Filtering-Correlation-Id: ad3d5128-6490-4255-cf30-08df5ce28ae2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|261009223027099003|18002099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: S+AYwqtiSfyk1kmV+N6Dl5zvN8tj0PV6GCe+dY1Y7V6/zh61LIGOjtR5hdRQyHZt2r+neygLkA7IX2KmkrT4Xac6XFeV/Wkw7jowcFFSUyCvTbAmWjnTyWttSyzoKsQtFSeuHfcHMFHumb3skA9Yi88KezhK7BJP1IaIVYmXPxckapWRjmq7IO/6gCWmbH3rCAJ3QsAVmr0GuCHz+EdlGsTlojQTSabTyooi8i6qalxtsIOiHhKAx1HZwdxkgAITlPh/2+OKfBv0pyvjXpSz4wJiBK1Srh3XZ/f6hG39CX8u5vkh/WU5V696G+yLS1Jw1W8iNqiXVMm1JWzFELbtz+SdLGBBWM7T7KVwP80oGUfmWDrEIj5sZjjE85CO95XLbdQVb0uucCIVmQmdeZqP2WklHVxGeDbOrEt2J/KaVkM89mgYS1eiWCykHtyCpZdDV5uJPYxlzbq+ZlwbWgnsmmjKkru9KKmJhJVg4yvy5ySt/uME3tGtS7xn8hKYkUo4Itt+ppAkB1SK5Z8f6fssF9HBO/uRauIKETxnO8F5eUNiju96kuEuYn9fWRHzt8VbrxWaACxM/KYq7o/UEEijTK/qdR8c1X+q9eDbiCD0Q1uf3WdsgXR6KIY/5ab4U6Phy2Lpi3HzNCRpdlsPgq7FJdChmncFKiMi9ctn9qMUG4E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(261009223027099003)(18002099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?j6kAcMpuOKrqdgCfihadyR82W0Y2EjwzYoc+IDoqwlR2zZDtpeIdVSQOllWG?=
 =?us-ascii?Q?aeNWNc7UtpyIfvvOIsge0iPNR8NCSo9h702l/74mq5HytfvX4QRAB+UJ1Zok?=
 =?us-ascii?Q?HzVbHj66tgADDPno615Vb0plISMFtl1+ckOu+yCWpkAkX1yjS6A/DyzArXY/?=
 =?us-ascii?Q?SneWIFbydqbq47WyW//XeTH0kUGJEIUhhgaI2ie8QdrV/3+GgC6nOhJvx51p?=
 =?us-ascii?Q?S/lUYV/oy2NxXUu3AUw8Jj/OdnZLytUOyHooZhDYquU+oAF9Rh2uZKBMt20o?=
 =?us-ascii?Q?LU/4YeC1N8bRU03ZNA4SiPCle3oZKwi1dej7fEGujheaP8jtXbthrSB9qMS7?=
 =?us-ascii?Q?KoEwPrKK0PavCg2aghKfPnjpP7+HcEMleFGhCDbROHSLMlU3akO8HnKhMItF?=
 =?us-ascii?Q?aFpJVeZhbZg/ETl8tHBSveg6vnUmkNhPJD3+e6EX0uXgelX11FBRdS1hhKPM?=
 =?us-ascii?Q?ZZt/ggRml9ImDb7l9TIaoPsHpIXkI81JhE6epOLhRYu4vZlLgZmZTeIX1UgV?=
 =?us-ascii?Q?rhR4orpabWbz/xd7MKrabOiEip6yArCxYGnLOn2HCPOYuBTyrznZJ/HsNu4F?=
 =?us-ascii?Q?EaJyfEiHvyjMGdqvJjwjc0S2ZK2RfxmA1WO8l/ALTcDt7s+HIfBbQC/3uv3b?=
 =?us-ascii?Q?SsLtYDL73b440q3IyePJ4kBjpFLL8xHm65tkGr7+k6A83/lvz2MEL20oUXVZ?=
 =?us-ascii?Q?y5k3tZHT7QrNzGJ/INsfpUzP0IeY7o/gn5Xv/+Gpy7/bbtpOiddKFUIartQc?=
 =?us-ascii?Q?TZ7AlvP8LAevz0go0ajSvW6eRAersswgk9i35JxQx+zH6NQP8qBJy2v+fB8o?=
 =?us-ascii?Q?YFF04hH53O5RB6UaET/p+CsQp9ih9ZXVzi4hJ1a3UlQJ70oySBnGCkFhUdGb?=
 =?us-ascii?Q?qSF4tvunyAujPjSrMGnYfqiKWy9wlIaw4rwoZPdwyWM3Ax/KU2JLN/Zh15lw?=
 =?us-ascii?Q?Ee4Cowe8QFfur2bsgZb1xMNDX1vQtRyRCFUHde2L7RdnliJp80VzcqbK0nfM?=
 =?us-ascii?Q?a21kt8cpkMv54Xau5dT+HtZJw3rQJi+VjTPfqg9yRZAzwJB5bWx//mWo3//E?=
 =?us-ascii?Q?QRhXo8kWkMBDqstmN42AJc4v82yoAjP2pZWzeSaxB4CBO864SvXPZt5GKi1Z?=
 =?us-ascii?Q?tjS4ygDf33093fQfmGpaNzgympygBOZOez1751Xx0JeE0GThaQKNeFMTIqME?=
 =?us-ascii?Q?0+RXnmf++1BkrKhgJ8HeFA3GGpAYu/Q+WuHUmRtPCzkdVv/fPB+nuX6mYN6f?=
 =?us-ascii?Q?tQtC9/81ChEUFUviSjxDtkahxw/zxU5JZZjixkwXmzdOKoKS9oOOdMgj0JkU?=
 =?us-ascii?Q?73o+LD+naRhRdkNBwi2f5mGSn/YsAJESr4l+d+aDbaPu3x3mH4QIXVtQOrlW?=
 =?us-ascii?Q?G8BJ/a8uibTzC/EOuSBbSGm+PFS5BYZY7q/0fb55YYg+nTKcinmxK4injKUq?=
 =?us-ascii?Q?8T5IlsKIJecGn5RT9F6FFUAYZuYM19z0UhNSoZ4Znd+/x2+M1lZZUwDXs9Uy?=
 =?us-ascii?Q?sl/qpbq65rrxyHubDHrZjt1489Mq4YRSBc8HSIpPaoitTmq7GpEk4ILBGIat?=
 =?us-ascii?Q?cyeWw7YU9tXS0SvbQaQLNQ6xq4Rv0X6l2dpclg8w8QgUh6DlGplMZlp2EYiY?=
 =?us-ascii?Q?dlcTBBdcecqx7yFgXWXeuAQEA5vtuFm7r+9V49Zk1XhgDt6Mdu4nMVNWznnS?=
 =?us-ascii?Q?o3T+iGByrN3YSs0+ZCFjiX0teBFenYF4YyfP1grIQv+G1OKTMg4bpHYCiZ3c?=
 =?us-ascii?Q?U/Sf/S1WCEQcv+eExbxGcPIuaWTGLgA=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ad3d5128-6490-4255-cf30-08df5ce28ae2
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:40:17.4304
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TjrFcQJYRcVTsciQ5hbDSO4/AboMrQvFSE2uZ6WCzTLGpoR9rJLbulYTYZOaIffqZEC9bCMNmfAWPG8bMXFpRIinZNauLvD/D6HrAymA9Jw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZP189MB169318
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 08:40:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253268

Volunteer to maintain libarchive

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/conf/distro/include/maintainers.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/in=
clude/maintainers.inc
index bed0b893d5..f2e60f6942 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -318,7 +318,7 @@ RECIPE_MAINTAINER:pn-less =3D "Sumanth Gavini <sumanth.=
gavini@windriver.com>"
 RECIPE_MAINTAINER:pn-libacpi =3D "Unassigned <unassigned@yoctoproject.org>=
"
 RECIPE_MAINTAINER:pn-libadwaita =3D "Simone Wei=C3=9F <simone.p.weiss@post=
eo.com>"
 RECIPE_MAINTAINER:pn-libaio =3D "Unassigned <unassigned@yoctoproject.org>"
-RECIPE_MAINTAINER:pn-libarchive =3D "Unassigned <unassigned@yoctoproject.o=
rg>"
+RECIPE_MAINTAINER:pn-libarchive =3D "Jaipaul Cheernam <jaipaul.cheernam@es=
t.tech>"
 RECIPE_MAINTAINER:pn-libassuan =3D "Unassigned <unassigned@yoctoproject.or=
g>"
 RECIPE_MAINTAINER:pn-libatomic-ops =3D "Unassigned <unassigned@yoctoprojec=
t.org>"
 RECIPE_MAINTAINER:pn-libbsd =3D "Kusuma Dirisala <kusuma.dirisala@windrive=
r.com>"
