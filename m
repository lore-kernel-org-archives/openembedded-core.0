Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.55])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10425.1796729204040350144
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=hJYAFjCG;
 spf=pass (domain: est.tech, ip: 52.101.70.55, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x/RM5I60ae9GBRjNE7oszhuX2vMmE8A90KzhH+yvhtjfc1IdV3DyDF//7gudhWVQPccLWVPYP4AxfyNhsH+O0KQ3c3PlSe1pdRHuc1LMlbKm5srZUT0zdgjKJ0n2nMcPLkz2lHNuus0XbutUMiN/BgGBD9w8y/5zQgeLSVsOUac1khcSlGyvxBIwo07YkYgyxuP6GW5FF7jZ6pVUTCE38/8PhVXro5LIRapvQF0zJ6a4YIufg5T/KKzmfHAg8spCXwhfSl8uXqVBjsZE/Hg3Mv9C8ZCUBK+O3OwhNb5SD0bKNG4wiuZeEB4TkmmNuOmrswdRApw4h3CacA8ihdhuAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sfr34OYMkZerCh2+UeczpiwrnlqaWBw6NX20ZDJzOTY=;
 b=AADBna/9JxYwymQYjXSG7yDnnS6kn/fKy4a9b6z6xvIKAaqVL4/IVZNKmXSQlVTcVrx+bS1yGHr9nZeFZeh2qcppWZdL4MjlU96ErEQ5xUZVa4aHLigr9TJr4c5Jm7TcUIrgh2tK87hh4h2onYFIGGG7Etb3uUEt4SJ280Hb2H2tEtYsbxXNon4aEN0tOKmWgfHYjJeulEb/uD45d6ojPE3ij8a8Hjh19C6BSdJHv5NpuCPGYC53QrCSi3kFYv9r06kDiJuOs8WFVBq7HxOOb1WKmeFGGQXoElrh+CkQeO0jfwWEvwwMrEG+9WtnxU2W37GH2d1vo0mK3QD0+i9dFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sfr34OYMkZerCh2+UeczpiwrnlqaWBw6NX20ZDJzOTY=;
 b=hJYAFjCGkMhB3iaVeXvem0PctgcsBlJWyPqOQOdXspwLK+Z8m9/xmmpjdMqMf+J2EMZveJ28YkiVM82B9++5fmyV0Xivvw3nIaMh3DNNgnnXCeBOn7FVnHkAKtJuT+TH+laC3DU1ujx0qpv7AmJc4L9iBpvmmeP77Jm5YF16qa6GknspaT+51sIZ1sCaj7ILEoo4BNHOsHf7ACMZWd5PvyACasx6/LWmRz+oeW6f2uwo7TiLrn2u1gUGs3VweTJAkQxocRmEQBd2+nUCYTlfbY0voPmlBUw27ExrEh4tKAqDLxrFPkhWKL3Ya24J61DA3V8nKPxsg5FAWYZWtPYu/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS2P189MB2320.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:39 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:39 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 18/30] barebox-tools: upgrade 2026.09.0 -> 2026.11.0
Date: Tue,  8 Dec 2026 12:25:48 +0100
Message-ID: <20261208112600.18869-19-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0031.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:468::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS2P189MB2320:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3933727b-28ea-4a59-9d5c-2e9ff68e8ada
request-id: 7210694c-a7f7-4396-086f-08df551e1fa0
X-MS-Office365-Filtering-Correlation-Id: 7210694c-a7f7-4396-086f-08df551e1fa0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|12006099003|11063799006;
X-Microsoft-Antispam-Message-Info: 6Id733jksH6QPGtLWIeeynpZpGh2v8PD/DpyUeSXgBKCW5ojEai2Dlhaf9u0Svkz+JpuV+9tOA4S0HIgiRKsTi5lUFL3JYw0ffPdS9hciPrF5ItA3KHLX2sFZ/w8zqM+JbgXq8iNNsjtM/mcHTr6mqNJc84wbgPyLdJtMNJujIq3/Hsys5/QwGbtTro6b2Y26nOfmrXoX75EfrTrHB21JWBlxvpe01QobjicgVSAMP5X0TORawon0pc8IEmHYlnaKYth0J3tv0aGLfaGqN2pDDebQy036WgpVV7mgqNPfJL1OZNEkBHOD7hBPYjKsbFb7anjkItW8+D69dxtzHOGF1QMDYwz7xZhpH1MAbqnGCQA1yrAYAw+Idl9IU1SD90KfuvmhVeEKde7CYdjnwBiifRJXxSO6KFC/OhESAvY/MFcfRjpJtMqxWZBV2yNhOXUYfVPLUIDx60trHCZtyXXTiVGhiNJbwCPOqssy4a9V1jnnlrqBFm9PE536DzPjlSiPSdwH1C/N/iQy7vHS7qm7DgRp/oeq/PSS2XdK0ReR3YoZ9YhwV2MErvJul20WC9UHcvd1LBue/QM78lOogGYVztb5u8/mxE2q/zNpqFIJ00=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(12006099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2SFTnYBhB4sW+y60ywKp8OBKIlc6DJx1evJpKPuT4POjLjNXr31tzvMsREZT?=
 =?us-ascii?Q?pRaRIpZwpQsIFbvIgKnrKDJl9sXmi9DUSswGG7813pW68Ccxi/rmNrDTiI3C?=
 =?us-ascii?Q?1FTJ2AAa5MyVtmc/ogKm3KIGfHECwROFE0MMvJqx/yN8BxH7VqsAkuJKNcUY?=
 =?us-ascii?Q?pgWsVnBP6h/39dCfvSkg+HwpFrjr5pNXfdeoDZRbtzKH7efOaRYGxYgixk/w?=
 =?us-ascii?Q?flTS5QTRUYejIor+3thY7bzSF85WnxBITjcQ8WAP4EazsD6h5gEWSgw6duDl?=
 =?us-ascii?Q?rLzmYxerys0fJyeQXa8r3QH43fOoSsTrDeSAayeN4QJReiqASF7jDLHFTPz6?=
 =?us-ascii?Q?i3w0zu1word8Ia5qKbduiRv834bFLFE+9wDkbM069RdDTiouNiHf5NLESRyM?=
 =?us-ascii?Q?uZr6zPXaZlT5jK9buJEfFJEaFHq7WW9/pTkC5eKU/ehSelJakhq9dVQP9SRZ?=
 =?us-ascii?Q?sx+oVCeOTWAoinpvrxDqYXXdRvEeWbH5v6+0xPdbHbRYYhusCdnVRD7pe1x4?=
 =?us-ascii?Q?sjjzyAxfm1RRcTvEB6MB/PTGDA3YgG+8+3B/V4VO8VCCXHiazcscUPtQRdNa?=
 =?us-ascii?Q?HGQBrUU97z4KGWdYL/ZOY/HH33CWmzhiR2Q9EvccWBo3qNTwc21Ke3woCeiP?=
 =?us-ascii?Q?ytppFAWdfVh23LaMAYBoGtukgkVcpGyUZg+gnNaYdBsvMCjAbcrx6P1CVBwD?=
 =?us-ascii?Q?mPsYXFtkCWhjupJ53tWY1y5bhlu//zKCCRA2Pq97uGXOMa7eCoMwKMQktfJS?=
 =?us-ascii?Q?KhgyciP0b60XKMRAB0orztWd4o/U8T81yOawMdlnMrwe5CVefAXJagzfJZWH?=
 =?us-ascii?Q?KCV/NBUadZ52H6OJ/IXOIv69XPaJcwDN2gJYwdFnjff73AMlyQPzaqygVsw/?=
 =?us-ascii?Q?S5MWcvhH+7LbbpiSbdpb1WEYq0Teggkn0AM19lVNOxyOylS8f6+w1XBllVHJ?=
 =?us-ascii?Q?sAcDyaxkFTXxTaE/hsbiyQp/wPQzb/C5AQiB6ESkd+rVBrfv/OarsAWB04PO?=
 =?us-ascii?Q?XwSlQdTr7gRuhR4xNeLN04lougSmdNhDI5zEpYuXugS1YojLvEke+QQtzRfD?=
 =?us-ascii?Q?JbShJ/j7cD7+P6zWl8BM7TySjWhA593gDu9EKRC/MFqKmIwGWIuJUfXlgfCr?=
 =?us-ascii?Q?qMkLSf49VuiQ4gNOJGjW4tHlOhdVtqEgmv+rKz9AB8mr9TZC2a+YoskFp6Oo?=
 =?us-ascii?Q?CklYLca02Fx9pkaM62I7pTgZgeprQ4y6uovraEpTvzMWGO8VNC3tRbY9KYAP?=
 =?us-ascii?Q?65VqBjAfd5qfDzhchwtD71p3966f7jTvZOH1xgM1Tc/g99o1+4RovU2pHSN5?=
 =?us-ascii?Q?Dghp13LuZuiGC7V2MprYyImSH0O1qLwAYTHIF4tgOyLLRFIZ9RZQ5V4okJ4t?=
 =?us-ascii?Q?H4mbder+kbj9Ug6OR56muQ0yFIdVJjidhvR5GZ6vaiPOT4hpwLMDtAptQ6HL?=
 =?us-ascii?Q?4T7RFFOywXQmPUigErPMrJmlqwB10y9RkFechvOLU0WVoXoII+DScbXIGSIQ?=
 =?us-ascii?Q?Zvbf91nhHjazXbqfS0juV/OkePSciuR2eo0mn+o0tndWuYJOghRuhT32IVmJ?=
 =?us-ascii?Q?hWenGJVOZ37pLqZtKbqiOGGene0So8Ct+9LKHC7i/RXBx+bV+8hOC3owQDho?=
 =?us-ascii?Q?slUcxSph31/HoBm9s95x3XbC5UiiGyyj5fvu28Bl1wODi5YK0Dj5v773Pnz3?=
 =?us-ascii?Q?LoVzRZ9rtKmOvHpFQbNjiP7UIln6bkcsoKKSUjHXp41iQCOy715Om00BSJ8D?=
 =?us-ascii?Q?NfafuEVteA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 7210694c-a7f7-4396-086f-08df551e1fa0
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:37.8900
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lCQD2HiKO2WX/NZVuKB60Hc5nZvdFrAdkh1LW81PIhPO7CcSh+2pkuek31AgcGhVYC7A2ER7XPzRnT1aZoGwcY8i7bN9xqjjzwp3C202a34=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2320
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252277
Content-Type: text/plain; charset="utf-8"

ReleaseInfo: https://github.com/barebox/barebox/blob/v2026.11.0/Documentati=
on/migration-guides/migration-2026.11.0.rst

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-bsp/barebox/barebox-common.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-bsp/barebox/barebox-common.inc b/meta/recipes-bsp=
/barebox/barebox-common.inc
index d94798193b3..f0924e3e8ef 100644
--- a/meta/recipes-bsp/barebox/barebox-common.inc
+++ b/meta/recipes-bsp/barebox/barebox-common.inc
@@ -3,6 +3,6 @@ SECTION =3D "bootloaders"
=20
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Df5125d13e000b9ca1f0d3364286c419=
2"
=20
-PV =3D "2026.09.0"
+PV =3D "2026.11.0"
 SRC_URI =3D "https://barebox.org/download/barebox-${PV}.tar.bz2"
-SRC_URI[sha256sum] =3D "491b504c8a79b5a4e30c419b824916b7329bad8abfe34987ba=
066bafa1fbcfc5"
+SRC_URI[sha256sum] =3D "81e10862fd4178aa10d8704e98f023c47ed7d1597f15e31d04=
e369599e1bd160"
