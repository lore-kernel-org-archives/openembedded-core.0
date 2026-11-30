Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31284.1796042326528370855
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 04:38:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=DAp5BF15;
 spf=pass (domain: est.tech, ip: 40.107.159.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzGzOJ6F6zLk0ojEeT8G2RPNqX1B8dUgelYo85gpV9obd6gAv4IbL47cKyr/aV9iJd6sZzOfwHC2PrbsoeAa5NkZ5Qa4aKrWJtqu0TtSB2lZA95+RD29Tu181SklQmmEEemM9oQmyTvQbcg9OsFFstsdYrpq7/yGgZmGhdOlZlPAN9/BeLdfuX6Eukvzfe4Xpn1lU1ogcVl6PvuGA4I2Tyl+dxdunGfItJen8HnWjZ4HPvnM/MqRqTtnFtxvxD6XKIz2OSeRvghAx2qoe6pU4Fts1tCVExzr5DFFSUkrPApKSFqy0nOM0Tq0Ieuswklf7K+bBCy54peCZ/jDT/6cdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mttekYLbL0rTnV0P4Fx/sdcrhlbg7/ERTXdEnZGf8qs=;
 b=PEdD5dAMp7c/U70yxDYXLGZkFt8x3iNPxD33u/VC/xbnrEWzWriaLARgQeA73eEGPSh2sLA7CviYgstD1tGXouj76dKHy2h/Hmo0vDjPAQIL/6ygPMa4AdQdIy7A17I+vwMQD6UBH7GVfcl0sfK1Z3idOxaGv31KyAvCMAxEk7969DnkHA40v/IXNNwfOeyCsz1APjjuf1uUSIV9mtj8+jZg93eKpgj5WFWasKzZlooI4eJY6rJ4cRmYz05EH0VFri+q0Gq20G4oqrx4SD+mQOrkOrlF1CUJ2M8eAdN7GC0hiC0dfHRL0fzMO60U2UXPcAx1E1EjBD1YfmpD9ljbfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mttekYLbL0rTnV0P4Fx/sdcrhlbg7/ERTXdEnZGf8qs=;
 b=DAp5BF154Lp7jYsbGgzSFWsxJVYXJ94M5+kafC5nUoQB8Hj2PnFKT6Ow+trJ99MPIelIuopDVQbL9KK4BHIDlB4E0ZX61WTI4o8TtEeNC+xdSuUVSoeMdg9JYj3/85dgflUXh/qpS1/VmaKOrPIAi3foMOxH6rZaFQG9ojvIvx+VjTL7RX34Xtozh42e0idc7veLV+svNYdPF42sa525JyehU4dyCRyCQAZd/RTdnxyl2IJCXqbDirjYQ/hQJvyDl8YrBtiRQh2KFIDPlAVGhRoJ+kSaKCMYxDg74vKYYql649LTeZdaBVyMMhtU3yGlWvwASdW3uspIAc7kWy5YkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0809.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:38:48 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:38:48 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/5] diffoscope: upgrade 339 -> 340
Date: Mon, 30 Nov 2026 13:38:37 +0100
Message-ID: <20261130123838.40497-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
References: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8PR04CA0019.eurprd04.prod.outlook.com
 (2603:10a6:10:110::29) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0809:EE_
X-MS-Office365-Filtering-Correlation-Id: 6571fe72-dce5-4d7e-a509-08df4edee182
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: INbATFUQ4e/xeFqZTLWXnyjsYkKxPAU5PFm3WMoJOVdZVFekVmWDouGoXj1dxznvwZ4Ff7l/nsBoXYjeIJNNQg9y6O/O4SF55a9YER1wjgnEuTZoHph3UCEO7cxXsRxCFk3YlRg6H2F8A3UrMHqH5OhbytBm4OZS4hmiQQkpjyQqyMiT6MrJKA0Z0Gbtq2b3basOnJcu26QFLBUEOAa8ft9TkfMCmBGQSzCSE74Ur+h+bXL9yOo3bOzpIWF4Wce4+T0ASnZrUhlzUc1AuKybRYbHmio/tn/NxZc31XgUpc8RuDV7BH6letadPXuaQqOfditLRF/0VgX9RXLOt4TjtCuSp9y/lBt4zVec4uqQDVZmUntyEhZ3yEpV8dX+CRWUpxLeVPlJH0anYx1XIIN/wyF3QzDFbpaVZh+R1jDIHN+6C6IGOd/4i15iaD5ioZGnNTmSPvIdiczuK55nAqRJCQwmmg/q5JCWgzbNB3b26e6u4J9OuVfpUT6dOu+WwQt6sasmE6Vt8VnzF85TiYszMoJwO9YVgvbDKp0SGQVhkoT8kQnbzxGNZfvDZNWt+4ZARnE9ujMDSnQ/ObS6emdgDihxSfBJBp9caVaKPZgfC0NewdDevSZsHaqtX9n0htDd
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DXHUKCKdcGIUSXq77IDV5+5gjRgNhIxdwyF6aN66CwwuWKAw/zhaphGxykwb?=
 =?us-ascii?Q?YBsAiip8orDl/tHc5IB+Ua/OOOxGLyL2vXO3hLxGIiwN90sJhCMQ1qiGhMb8?=
 =?us-ascii?Q?ZxU96GfI8TXxJAKvh4BSIGNiuWmY9r/CyVyF7LRnEnkq8dOvrnLs8CT6MNH1?=
 =?us-ascii?Q?WhqyouinWZbyeb3umyZ4eEgpOBPPVD1b+kwGntHb2w8OgzC3E+nKN5OIwUHs?=
 =?us-ascii?Q?XZWA/YCR0sXqoRdNRc88ZalRH1E7YURh/FW2Q8FodaONKuC8dG/ZTcpQGs62?=
 =?us-ascii?Q?HUw7VhXSG66h6UNL0rP0cgWH7v/bFQYsONKwUCGHAnaESIr+5LyS/F1h8ZQs?=
 =?us-ascii?Q?5rIThR2Q3c31GZVZ4ckh8s9piviptlBimdLBr2lfsExPuBK7tWS4+J4DspG6?=
 =?us-ascii?Q?qkGi9+0tI5W7ZKESbWVFg+ZYaR7RG/B6WaQUYzc4W5Doggakc7D/igGMh00l?=
 =?us-ascii?Q?PyJUCfxkJ21mbur1VGiRx8lBiLekASbBN62br9wcFAPGP+rYNl73UkoDEhpO?=
 =?us-ascii?Q?4ngUR2nkiBir+Hq5na7QVSDNC8pxHb4R/p7SXG+YWmOKRt2NTTh6+B+7Bx5M?=
 =?us-ascii?Q?E73udn8eGyo7S8m80+U7moRL7Hs7HavbqkaBQ2jsswTnsyW/ffzxQy6FVmWL?=
 =?us-ascii?Q?SjGqlKsCbCBRq8haGDI31ExHvG9GqgE/XRLXuPfcwMQ1UmNIdmO4pQPLtDSE?=
 =?us-ascii?Q?YwVNTukrP482QXBYzFHUI4pu5TvPblY4CT0LTHBR5JQ2dSKQfW/cQabaK7a0?=
 =?us-ascii?Q?iIcC/um9oOSXz88OqcB/41lP2rq1OIXTKiBY6SfkTSbR/BdcJD1aTE0hoB9w?=
 =?us-ascii?Q?bNTyEpu9ITd1A3Vyu2oFe/AsYex+A57/GLSZDPyXSmBLUEX5VLjciu+Wvsqw?=
 =?us-ascii?Q?XWrkMuKFi7hp19nLQDMmfO9/Cz10vPtyxIZIHn/DMP58PFEdMWZIfau5SQPw?=
 =?us-ascii?Q?BcxvsbiwWyfiFF/BSJwP7vW4Bs3oqCEMcfl9vmpik/P1nU6gcEr0uI0QZKyf?=
 =?us-ascii?Q?UHjIYivrbFBaEoPoD7Wy7sTXenTJcv7HIhMFTOXjMbWyxr23/BEgduSFK2n4?=
 =?us-ascii?Q?CtLOTGy8gYLgu6iOskxRDnlGlLUkzzTSeogXP8Ijj7UMb5XYC6Rwme+wzt4E?=
 =?us-ascii?Q?vfMcblWudqto7t0KYR+H5bCLo8kRtqHZrJcp5x7et7H0Fb6D+b1uc9KBcO+n?=
 =?us-ascii?Q?O3M7STT/Ft9fZDNS9ZZMcBcXk4DbDSkmF13h/pba5XDGEvsrH3nmru5vJ8kX?=
 =?us-ascii?Q?9aNcGdX5K0QIz+kixJ1iV20siTgQhu8eLigXVbxTJXMOd8Xww5VJ4hTRBcG7?=
 =?us-ascii?Q?KHcq8JtCCnxnBlXLtD+egicvQJF6WacG++sv18vU44zLAgy/qz/9pnBjaU2t?=
 =?us-ascii?Q?Pc9iUlm2g5K/POrjl+EhbJxj/5/IflXS9p3J/sUiqhEiO2QD+Keuy8Irr8lx?=
 =?us-ascii?Q?ojOwtPsoBDAC0d1uXkUY24ok8jOnM1L9bTo8ODDktgbyjT7cMar9USyyH4b3?=
 =?us-ascii?Q?Np0cp6gV83aPPR4oQ3K2XlGpdFhNG6g/6C/B6UFONmvoVIpxe4hdDAbDLd0J?=
 =?us-ascii?Q?cyIaY2PNfdQQwRdRv7WrqwJDi1WYaO39hqE6WApEPdGzcK1l2DtQ0OmoJ0Fm?=
 =?us-ascii?Q?5HwN9L43Dg1QY5qFlTCeFks8aNOji0IrpMS9RiNhtNJkTEs2kxeSF/qfVbkS?=
 =?us-ascii?Q?nOdQJwFVhauIVEZp5MZnU5Q39EOtova4RztxcUxWbSL8FP/MuC9q701eqEPD?=
 =?us-ascii?Q?/jRefnu/vQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 6571fe72-dce5-4d7e-a509-08df4edee182
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:38:48.4691
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kQT0FjWH+M+/y2IvCDUb7Wi7IhsCB75Q6X8PEQnQUDn6FBwlCRIJNFtawEKEj52ZVgkmCgfBy0Wy4sRruWwwV9LjsdpesC74Q9gq2lAq2G0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0809
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 12:38:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251594
Content-Type: text/plain; charset="utf-8"

CompareLog: https://salsa.debian.org/reproducible-builds/diffoscope/-/compa=
re/339...340

ChangeLog: https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/3=
40/debian/changelog?ref_type=3Dtags#L1

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../diffoscope/{diffoscope_339.bb =3D> diffoscope_340.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/diffoscope/{diffoscope_339.bb =3D> diffoscope_=
340.bb} (93%)

diff --git a/meta/recipes-support/diffoscope/diffoscope_339.bb b/meta/recip=
es-support/diffoscope/diffoscope_340.bb
similarity index 93%
rename from meta/recipes-support/diffoscope/diffoscope_339.bb
rename to meta/recipes-support/diffoscope/diffoscope_340.bb
index 65c30d29cd..f69eb9687f 100644
--- a/meta/recipes-support/diffoscope/diffoscope_339.bb
+++ b/meta/recipes-support/diffoscope/diffoscope_340.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dd32239bcb67346=
3ab874e80d47fae504"
=20
 inherit pypi setuptools3
=20
-SRC_URI[sha256sum] =3D "fb033492c16017963bfa04290c3ffd8e3b7884e1226dfaa6da=
2b1a07368d8e82"
+SRC_URI[sha256sum] =3D "970a7858f78a45b1333091984bb2c5a59ef6f661be9cf06c5b=
ea758a69696bcc"
=20
 RDEPENDS:${PN} +=3D "\
         binutils \
