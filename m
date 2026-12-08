Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.12])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10440.1796729223018124433
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:27:03 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Pf2QZIQb;
 spf=pass (domain: est.tech, ip: 52.101.66.12, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lb8HRuzhSotstzY27oc+xZLHn3zudHzDsXli4Wulc683IqAndvwthKGgxfWGGcNlMXfo4V6S7AcKnx0xCdT8ADNhh2dcp8XxDos+jXUtv2GlYnJdS+SdaEbylyLdTR+8fsl/0XmGvnELL78ZrvjmG0KAuKfUQGjqMjVdmEmCvpHZxhEUPvcOEo9YNMzWR7T/n8f4uuQjkwOTU4GJcQnAyujYSJeGQTsxOSQlSihNgQffuvW/huipLCK1HKg1fgnrl7UyL2diELMGJiHM59tntp3qN5yHAETnkI0zqFUvu7UZganjyuN9CQhCo7g4KfBvB3V3va1k62TxLMLSGA9vwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+dSNWjSqERTv6yy/g66yjRJR/qcq1Y74S4mES+32sAk=;
 b=PAmPxD/ET29rwjo4ttIteJUwLdGaoJpjK5DmNBrf+5P3GLxxfzW98CHGVlxwTr+3rnWSU8UBw2uHgfPg0utqllaeAu7h9THuSJaLo9R4AGlBSqNTaDooCQSiBW1AKWzG4tKVVT1eSPRo7own6c2owmPqyk36TArWKl6xONsTTFY+wZ8fbqksf32g0MKt8cs3RjelGbeOwPViJ+O1fG8N9T5VsBx774FlgS6R7FSLnyVUmvFM4S/ioVPI5S5d60dUe7ldWhfj/6RtGu7RC5Ni3YBuahdegRVARnMfQYpHHB0RAtBgkhRIlZD61nI/p+zZo5W6zKivPaVn2OA+pkzlsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+dSNWjSqERTv6yy/g66yjRJR/qcq1Y74S4mES+32sAk=;
 b=Pf2QZIQb3CQR1Iw595vSeY7D0tzficHJLmVPnDb0ZX21ycmuHGPaSBIaWXbS3Ofl0jFPVzinlRHWvJrliU6f0hxOU5qBmcpQjSQmfCi//xVq8qiQoeof+0Zm1jNrnl4eXNcLfk75LT+ofeLCeJ5UfPoYuFtksqKgmozQwZimqM0Eo+3XJtJA24lhYonb2WqRKUt8uhgXTJljp7Ixz0m+S1Gd9xjWsgxzQfMkUgvuFoCrBJ6L/cyEKsxcAdR2Mx15+ZeFmcVKaAuUFKyDdHsKRi1JgfLMpWRAfG313p6mjz6Bcq0cnDCTlWnFwm4xkobo8cC4jmJUyJktzLmjjZIaVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2070.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:59 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:59 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 30/30] gn: Drop redundant -Wno-error=maybe-uninitialized
Date: Tue,  8 Dec 2026 12:26:00 +0100
Message-ID: <20261208112600.18869-31-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LN2PEPF000202C6.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5bb) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2070:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6cc053e2-7cc6-4c96-9b67-59a52e4160a2
request-id: 65632d97-dad6-4631-bc2d-08df551e2c79
X-MS-Office365-Filtering-Correlation-Id: 65632d97-dad6-4631-bc2d-08df551e2c79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: 1eAd/mvdTR7LLs90PBOjynNNO6oazusgrkTFNNFOBYYq1kDt+DsPSF/hmbKBSfk/6nWBPDbuObpuPYKQa2JzYrnP/H3oHFzBuSS4uqVLE4MrixxhaN36GXVelxYHU7+bsZnbZq2m4/GtjZBaS4Qz5UTcsaYUPLFXAoWizrFk3J7RdCzgRnC7lke+hnQ+0CKEWUg5bhhn3MjfQO1dIufEuNtaJh4ZSDSykB0Wr5eNlNSyxdPhhOqcLdyUNccPH98g7efZ08CBBcLE05X/NJJnM8CYRmXy5nkuDbmwBp1XxG/AMGxxo680eHiOdjB6iQ3sIyEWseHwVKuow+s0fnNfUrasdL2IjAxj3X14z35kJIydF8gwyi7xWk4Yji7y7T75j5hodX99S6uLGj0+0cD6+C9YEcrzsgZ/BwP+yfpv6rlADXp3TmJY14b0d4BTjKVTAhUGvM2lrXPQCH/uM4WQVq+jhtYG/Aa0vCvZ+toatpd7SJ3y+N57ZK5Bjt3OjCPVF5ZxftRPGnKJDQgHtTwj0UShirSi6onPB7B+P+fZlapzpF//4BEexqSMZxJyTRceB1PaYKtELfRxPFGrlOLH3ASBcNUMZY5iQ/j049PyQOCo2oQu5qcqIEU/oncSCWEhtuscqUgGkrVkliMF1LvFuGSFOjoAdcWavXuHOCSkwNc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oRC+oW/8OQgvTUnNXVqBa6J7u7Up6AvQT7Gc5L3JNXFbEzlRn6GRdNM5ge7T?=
 =?us-ascii?Q?go7QU7aYt2yqDp7FU+IDtfL0JgdXXMHxyOOr2Uy5jGUCSU5D5aMjMaocSNnt?=
 =?us-ascii?Q?yhtCXTj0cZDzpisiNoVVBTWt1US0SgliOheu5LFhhFJoxQtqAw1r1k56cO1G?=
 =?us-ascii?Q?k7bI0NEvUVncRTpIgiPTLPNV3LpQ5SeAiHA87JMZbc/idhBP7pfi+zxZ2lXp?=
 =?us-ascii?Q?pNdB1+ChpmgaPhmlWUqtkb2DsLEV5caXNga9wcu/C8Bo8sKltnEObEucKDrX?=
 =?us-ascii?Q?/7qt3dqKdB8gcJtB85i3vIPk/n6uTYGZ0Dwznj7muFtkA3UEiTDw99mATT1i?=
 =?us-ascii?Q?xPsiaab7D5rMKDyAhdsPrAz3b/fvYKt2rKti35Hjsp2IRbaDvGfoJDm8Otqj?=
 =?us-ascii?Q?oxwJ2l2xDR0MeqC5Z79DLkZrhpyetTcqpkKNR7rImAj6lF7fbUgGINLrTaI1?=
 =?us-ascii?Q?GtaDmGZO6r1qEF3BCHVBTxu+Hub2oB5v7io+GGt1DB4/9sAGyYERXp59f1Nz?=
 =?us-ascii?Q?Ft/s5dM2axJfAW7AW5x7IGKCawh0aN68d/LI3NfEefUEiZJoqR7Hflp6fDoS?=
 =?us-ascii?Q?r7Hrg89229CGBiOjOv2G46dX3RZ/ZjGMe0sXjxOT/DWEZlb35noAtbanYMzH?=
 =?us-ascii?Q?uc/MqKTf99sMryNF/CILB6DzApEVN/i0oYqJrnst7awWMinH27T0FfLmtDL7?=
 =?us-ascii?Q?t34dliJ+QK2Eion930tMPynSmFd3eWyLUEGJBNaIr5CEzG/o6+FfKWR199uF?=
 =?us-ascii?Q?jeppFostjzW76Tu+ufqVrG4xV9e2ygv+VTSkXCiu2JrBcfyl5hPsfXZ+12vG?=
 =?us-ascii?Q?CiAzGJJTpr2r9sSk1G9SUIP7WPj4/+uJToCyoTpzGKZtVtYhLKJOUa1EoM6N?=
 =?us-ascii?Q?AJiem+1eRONaUCO97lvLbaPYfUaEucqDy49CWMKvXKFIwOD7Pk2qu9AZoxdB?=
 =?us-ascii?Q?0NC+vEDcJnCHHVwtLehSzPta0M/DyQT6Xpk6gvSrB060WfGllf0sv7v+UPj4?=
 =?us-ascii?Q?L2hci2NDKEeMdgG7tpmj66FYAHKJV16RAvDr9o8lliWiIRfpcgGcj6SB6shb?=
 =?us-ascii?Q?/1ZswSZWbRpVxaVFBsVXtGSn5t5oZoK9GgZaJByCVPuVMr18vodTbHxGX5Dk?=
 =?us-ascii?Q?+/Vj7PBr1gC+oXuRGoqblNPDKuY0LzpfV3O9H4TQkQZRHtlnhhx1OsTx+YNh?=
 =?us-ascii?Q?DnGQjrgk/TRMknt+71eZP98tNcnMce6HY+kwHMHsDSdppXFD9dFZmw/jSWy5?=
 =?us-ascii?Q?9ofg8tT19aOPBPL5RmLelnhxih8J2v5rlBiYPdWihAJcgL/wuoXRtWjlS3Dy?=
 =?us-ascii?Q?21WWqPOIAAJhjh+g/yLnDXAWj24ur4az94vk7FCti33Vty096wIvuxaJpJH5?=
 =?us-ascii?Q?pJgZ987qeIASJ9YnE0XBZttTwGWnItPKJIYMc7SKCr7eGKCNcQb2C0Tn4MF8?=
 =?us-ascii?Q?gMvq+2uaNgS8EqODw9lz9YMUHqIwb67nFD41mnx1SGR0zB1F0FGAlh/xdBOh?=
 =?us-ascii?Q?TBlzM/sUpSFtmFTt+qREo+1JFw//43Ta/qLtYKMuVBbM8+1XMQKbUAXWgoxy?=
 =?us-ascii?Q?b1/At9VvT74CWZdXvDLrXUPFQ0a5xYUcEPuZlvZbfiLib783zYQAg008y6X5?=
 =?us-ascii?Q?Af3gx+jRbcLKm7joZUxd3P+BNSXtScjsCPo2D+rT7yYMGL2s1bamDepaeIeE?=
 =?us-ascii?Q?tNuwpR1H7NSBmzrQ2y1ai3hqrtvc8YU1gkPe7hhEZu22rSDIEcFAZNKy+3Ua?=
 =?us-ascii?Q?3h1xpvEQ+A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 65632d97-dad6-4631-bc2d-08df551e2c79
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:59.5436
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zrNztNdrWF8P/uf+9EKtvONuZvgOPTQWBUwIRMztPsADal/zcXRNYPx2xcS6cpea4thKzn8IsF6Ih3323p9rv6UTSpI9haTgPz3j4ZdCHl4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2070
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:27:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252289
Content-Type: text/plain; charset="utf-8"

gen.py is run with --allow-warnings, so -Werror is never used and
warnings can't fail the build. The flag has no effect, and the build
emits no maybe-uninitialized warnings anyway.

Tested: gn and gn-native build.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-devtools/gn/gn_git.bb | 2 --
 1 file changed, 2 deletions(-)

diff --git a/meta/recipes-devtools/gn/gn_git.bb b/meta/recipes-devtools/gn/=
gn_git.bb
index f4f4abfed8e..f87ee8b06bc 100644
--- a/meta/recipes-devtools/gn/gn_git.bb
+++ b/meta/recipes-devtools/gn/gn_git.bb
@@ -51,5 +51,3 @@ do_install() {
 BBCLASSEXTEND =3D "native"
=20
 COMPATIBLE_HOST =3D "^(?!riscv32).*"
-
-CFLAGS:append:toolchain-gcc =3D " -Wno-error=3Dmaybe-uninitialized"
