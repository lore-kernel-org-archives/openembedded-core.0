Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10430.1796729207578639975
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=xgFVGc/f;
 spf=pass (domain: est.tech, ip: 52.101.70.4, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CJir6oHkhU7ufr/IFaw4a2cjgrL0vDfQIkai8gLk41h8Mn+IJDZWJUiPkojtd/E02PnBX27GVNmQ5CJSfHSz412oF6sM20APlQ0W/6v6CGgO79BWWFf7YTzK6Fe8YmaYV0ssU8vTAut+vCX0XtWboT8mtYJryUDg6BJ0ivF9XwPopn5NGbhrjMKvCBZWAxDIo+jz49GCuL+tQv2eQDKWTOfYHYsL1bBI41wbJ54Zvc0LS5NniB4q0TlZS0J0gKDGWAHwf+tiLB3WoNXP7U/bsYlsiaWztbSYqPRtXi3Mh2G39bwGXiOccZVVhtFozhXmvp9BbT9mKHN9Ohm2hkwt4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qa0peAbdirV2d8GLVmDJ012AS24xnjzHKvor41Y3xLI=;
 b=X+qTV7QNXX5KjYlGAogO/Jbhcrc530bJxfP4KTO87Y1a8hbzoU4/uTIrB6n2P8DjhcufCf/bNtU/p37cQCG8CGY6ZzFGdinxafH/Y/H/Q4F6YKCO+awpV+HwSSvPBe3BZdOTv/ZNvD7I5P/Yke1KyM9lIE2alKOgNDYHE+fUlJQnSbAUbySSZ2ZbYkxP+rV+rs5HaAw+EpzuDdYPwDytQSxSGcGcSKDvVflUlls77SwOA7veWBKfj2F0XogIyl3BaePnvKao0E+4YHJWxioKpqVHCXAU8jWa7bcT3+wn1H+lBOhtgSirzl76jwqvM0ygh35r8fIgqVU6BJjExGtOdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qa0peAbdirV2d8GLVmDJ012AS24xnjzHKvor41Y3xLI=;
 b=xgFVGc/fOQaWFrQaPoWBc3XIL7XnF8VKERQ8LZdG8f+BTZNrS3VYMv9f9iYT+HH9pE6WX4mleYDsvCWrk3fLRDQSvD2brHO9RxgaRRxBaWuKSmrC2dMjtLdwO+B9LjGJRGN9t/vLURS7vuuNuUEo7ubp4BNGJVd7MbzWen040WtLhq5fO5H9DNhMGham9lclDyJHYRPuD/gLjFdjD25ryGP7q7MWqOO5UOzbNx2M/0wJzd/kPmoNzCoQzPEFSkwqaQ/sPf4pD+fwzAdZ0eaDoY0LT0A/V0uroUkbbo4Irra5Nqa4rC5mhlLo+xY0kAEkBgpjZhtUADa6Iy2iE+zbaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS2P189MB2584.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:43 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:42 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 21/30] diffoscope: upgrade 340 -> 341
Date: Tue,  8 Dec 2026 12:25:51 +0100
Message-ID: <20261208112600.18869-22-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB3PR06CA0017.eurprd06.prod.outlook.com (2603:10a6:8:1::17)
 To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS2P189MB2584:EE_
X-MS-PublicTrafficType: Email
client-request-id: 669d59a3-07eb-4e1e-a233-2145a104108b
request-id: 06f3d112-4e92-4b8c-1a04-08df551e2284
X-MS-Office365-Filtering-Correlation-Id: 06f3d112-4e92-4b8c-1a04-08df551e2284
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|260925022911599003|260925021911599003|56012099006|260925021311599003|10067099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Md6S9FAPpKPGMu5Gcc6ChXWYJWQDGI3q3hee1EiL8QWIeLzRyEaohRbiLnWbKDCg/dQdX2oF8kyYIfqD/kH5KFx5r2txVE5H+xmJ/NPXdEhcmpSIsTthG3XyERGVFjEIxfqsxV4KIrtHEYucUpeUIaq3uIM1byYhfj+h2KmTzVlsPdwAqvWntvDweBvBexbL54W91GK2fBHZ7QB0YNdIQ50VVrGMVxCRLATKukMa4NklmyrndiSK2BKcjv3Hf+79GRDS/hHklItYFgl4qqV1C/kU5YwxDGF+VnVb4gN/qrttIUgZ1QBt7rqYLayExo2qQ+1gZhZ8Uy6jkyTqTvedvw/5aDbfuhQnLnGzxlS5YV4/7YcLqmxfIE36m7Hn6t30N8kY5epIvJtFhJxxNttLE/nKyPIyOT7HwFd4sxJzM/Ypdz6f7dKlzm4fzsQ/Ow1+QwlpRLqClxHCqoKEQbKPtZSA81Kjw58huAzGXZZSM3DqPreTGw9ZfT6TZNnjpbw/iHZlX7dve0GxZyqC1Jp2FaaJs5X7StQtMi02tfdHQb46gOa9fqm2JSkbutNdsj7E+OsmcQ2FB7tbAG8GqkZDqwK5j9lWXTZfd9WMAppMYeo5dALoLNpuAFF25AQQMlmGsqE1JUW0hfp2wsBWo3OgdJEdRBeQD7AGf9zVO/GVgxY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(56012099006)(260925021311599003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rjFuPR8ZGnVz5Hw8Ziaji5oP3xt1c8Z+uHXXeoGYCe6ls/qvMJMY2x9/5ffp?=
 =?us-ascii?Q?mXKtZiCbtX3NlOOwQgGP0eSfSVegsoy9v1QS/Yy2rYsloF4JqoSOBHQAjMPH?=
 =?us-ascii?Q?yYACMkXgP3ztl4mXjnjEhocrZorglwt4rLQ+MzzH/283pbnBI1TyNyZ6jv+l?=
 =?us-ascii?Q?W9m4nOnlY1TOVc07vgOC6UOjsQAxPJIGONf4xAQlxbFCcnVrnUOj+j+gxzdV?=
 =?us-ascii?Q?sG/q0Fapakq+esCdhCXzNtgHe0kTjaIe12sOIL5feUp7yqEICYpH1nQX9hjS?=
 =?us-ascii?Q?WPSwvUO1LLl2rPqYPA0rGawvuqpB9swOggpoSOHxHRnEYKt1I9u1st0I9Tag?=
 =?us-ascii?Q?M6LtQlGq4nH3NaLVQLWd1p+69BXU/bZa+rXu/VfabCiaaqz7CUN6Vs+acxic?=
 =?us-ascii?Q?ZkFK4bYNbcVChzGfzEjRnkWn4fpSmyD4RdMotvOJyCQbFeaLaYx6TUlhMOu7?=
 =?us-ascii?Q?DhQEzZvrKpxuH6SPQcGysNoKSyhXmb/eAh+KDUTSkdAjMwRZfGzyXHHUrZgD?=
 =?us-ascii?Q?b5MwBSjBW83zewluBjyJUSUdJtMTgtQZJtPR9XmD21EaEhyQ9+CC3ItYACD0?=
 =?us-ascii?Q?NFEDC7l3W17TlqrIzbOeokBLDf3I9XLR3PP5zdNXny7+6eScaUR7BisGSOns?=
 =?us-ascii?Q?G/oGBHjImOaUi3HMU0L85Q05665A7lkAGET6D8NMNHBGSFF1gBRWp0AezrY7?=
 =?us-ascii?Q?s7vsGuwjT/R0XaolPiG6jICCZhgTkZsM+e74J0QvQNI9QemfWxKC9ckn1VkJ?=
 =?us-ascii?Q?rDRGOfpQyAbjd4alPDCFnrRbSsRiWYej/liKjgH1l3hTG2TAQwrV118cLbYm?=
 =?us-ascii?Q?nIQXoGtr2r7SmpKO0VRVxIl67cl01pW7wjUHdlTRlUQLRGK8tU8nIrV7OI+a?=
 =?us-ascii?Q?bc7uDhhUyVMsijRis6R0zGEHUYuLNBTpqcdFkfLon+zLTcchnjUKxT9MR292?=
 =?us-ascii?Q?605PzBLjUmH0R5psx8qIn/WKVYmI/9R2XH1LILWQHlyZfD99ppEE7raMStgv?=
 =?us-ascii?Q?/icYu5o0+G5nW5hi2FmLM2qQQ8869Aad7CHkRg0z3k5jomBxYjo8mAWqlSIr?=
 =?us-ascii?Q?bSO+EpZgTF8le1JjlHfivXru6ATuM5IkeYWFwBoVAqPCWcYjwfhA8/j10/JT?=
 =?us-ascii?Q?zWeiW+EEvIwlXDbhmFr0ArcoFivsBQ+KEdUvby+f+hZOoGKxsGNlntp2Mmoz?=
 =?us-ascii?Q?Hth4o7Nc8FUzZfnD37othygB2SSYouVe78qoY8XAAOrsJaZUGpYyfcWQYKQo?=
 =?us-ascii?Q?pu8Nj1bYL+onN0xkvkujInhWu4blEZPGNBFI7uw94/f5+wjdzW8P6u/KbKqq?=
 =?us-ascii?Q?/YpqdI2Pi/9EKk6Ajfs6qrpwFwoKh4KrfR4SJrg1B0Ngmg0vqzWs6h63n2Tk?=
 =?us-ascii?Q?LKZFfLzpOzJ5s9x+vC0/jFJi8UWIexX1Y/RqguULo3KVcCXLg92em0196F/i?=
 =?us-ascii?Q?EcaLxLYvAWZQkbpap2dxrmyUqD+2BurHdGML/0chxaA2u9z3qzR754qPM8V2?=
 =?us-ascii?Q?VExp6qr4lFhXfdR90el4fwVblzuMybNXqvWzddhjOePr6+aVuYfH4gL5zW+a?=
 =?us-ascii?Q?E+ymIFBeIcGEmRsB40lYsvtyPZm76qFHb4F0jcLEUeGtK3QwloYHEvSeP6Lu?=
 =?us-ascii?Q?qohQNWADpXWzI2OhmwKe2T/mwS9b6wRN19OySkUqYDXD/Q3tbXNQR1FUXQ+q?=
 =?us-ascii?Q?kZXuZ5WMKO1klgoL5OAqG4Z33vgDCoEyXmzSStrPADh9k8XM0yeknlCHRvVW?=
 =?us-ascii?Q?ZKiLta2fQg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 06f3d112-4e92-4b8c-1a04-08df551e2284
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:42.9479
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: janZP/WeKLweBpIyDVyG20YXoWLZHKqQgN+KOQGhSNZhis2qkDAjVc3lt6augFjyEUYMypw8FU8EUxlE31hcGOiEQJVp3jl6MxLjXFKbC/k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2584
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252280
Content-Type: text/plain; charset="utf-8"

ChangeLog: https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/3=
41/debian/changelog?ref_type=3Dtags&pow_referer=3D#L1

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../diffoscope/{diffoscope_340.bb =3D> diffoscope_341.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/diffoscope/{diffoscope_340.bb =3D> diffoscope_=
341.bb} (93%)

diff --git a/meta/recipes-support/diffoscope/diffoscope_340.bb b/meta/recip=
es-support/diffoscope/diffoscope_341.bb
similarity index 93%
rename from meta/recipes-support/diffoscope/diffoscope_340.bb
rename to meta/recipes-support/diffoscope/diffoscope_341.bb
index f69eb9687f6..bd9d36e363a 100644
--- a/meta/recipes-support/diffoscope/diffoscope_340.bb
+++ b/meta/recipes-support/diffoscope/diffoscope_341.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dd32239bcb67346=
3ab874e80d47fae504"
=20
 inherit pypi setuptools3
=20
-SRC_URI[sha256sum] =3D "970a7858f78a45b1333091984bb2c5a59ef6f661be9cf06c5b=
ea758a69696bcc"
+SRC_URI[sha256sum] =3D "36639483205251f3f2b8ff94c2dc9da25f91d009c1004d3d42=
b48474ebb6b2db"
=20
 RDEPENDS:${PN} +=3D "\
         binutils \
