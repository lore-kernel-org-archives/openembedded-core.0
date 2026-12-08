Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10418.1796729188142714995
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=o2MsJJ/E;
 spf=pass (domain: est.tech, ip: 52.101.84.56, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h9H9dYIPr7yjefIJNuA3/Fh6cLxno3JrCJhi/Zo1SvTKDsl9Gtsl5URBnnKDnLqnhAZWYbfs3AG1u2g0GAZv3mknxBHBwJLC4O9GFxlt/rA+taa6b3ffKCI0PRk6vYTFdm9Po7drPsrsKTna7P9RsTsTIzEEBDqtrg+3yZ+CzG6whfNcSKEvkdamWlQQ/pnhhL6+TEYbTh7eaEtULbFEIaFGJ2T/DJWEMN0Z8L9sdx8oPUBwL+vlPL86zCS0XrwUHpGXHVSXW3mZqXokBE/FZe6S/sgQtNmYr5+yf45ZFnupOfJZtCmC9GhLOIOVSfy1ZsmlxnLJZ3MzJZUaYjHLxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bvM5rksXqhVeLwhlKh4eNvH8rgLnq0MGLyCCehjCZBM=;
 b=pHfKxCGySroWzOxBAE7yo1ICXSgB4MPE+nFw7g8QCxcYsJ6JDBKrjUkruw4IYAGu4qqVAzVAIbN+Z2bFGv0XkOzLDlVTCI/H61bTO8jTsD1auqCDayrZDLGEbMAEgyPeMuURo4B74PGO/mFXH6sovGOL4CLwS8L+UYSnh1VOErqZ7sb/N33ZL2l9plgmsc4KjVXfK4Mb6AUFr7/zZaMUrkgmENFpDLBaIC61cU36uvcdYqAlUMgPgPcNQBVAt/RkgyotasHis7XFJB6gvfMdWQ+fZ/xq+P03JJ7DfAotDcCbXpw5bAh+1YE7IGdds4e6iKv3zRsVH3D7AZsBGvkEvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bvM5rksXqhVeLwhlKh4eNvH8rgLnq0MGLyCCehjCZBM=;
 b=o2MsJJ/EArUs6cmmyZVXEH/SyPml1tU3x/1IEcqF8XMrQzJU2wq1cLzpg3iTlBYhaQpfbo9q47tNAAH9HdCW6tlUktJitwGuRFjc/wmipTzO72P9cql2N88I/Dz3QhxAjiKDnm2RqaVFtjEVdfnHTMydkiB59SJ3bNvTtGR1+YbRCE+CIBFX8CfPERaiy8evAI8n2NpDGgFlLcFaJ2/YhRBVsTyaMKsnuHNhnJkrsWthIYZA8trMj8xoRJTASYfoe3NVgedc5geQuC0upmwmD4TcWNbIn2zp/nalMop9jeJ+RZQFzBP3g6+EpwWu58YMsKz4xhg+9ullcCaCWr7UoA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GVQP189MB062586.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec
 2026 11:26:24 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:23 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 10/30] libical: upgrade 4.0.7 -> 4.0.9
Date: Tue,  8 Dec 2026 12:25:40 +0100
Message-ID: <20261208112600.18869-11-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU7P189CA0019.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:552::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GVQP189MB062586:EE_
X-MS-PublicTrafficType: Email
client-request-id: e564f529-9168-4059-9c89-b9e403157d67
request-id: 1c6322f0-4ec5-44d4-766b-08df551e1723
X-MS-Office365-Filtering-Correlation-Id: 1c6322f0-4ec5-44d4-766b-08df551e1723
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: gcB3PYdLYf6bV2wPBGp1dthnBrPLOk795ossBVeKTTpw6rWOxra703nFqzonIuhhFN1odVBi4QKpK/fSQ8W9shTQzxj/mODULO58SD7qazqB0fDDuXpJxQ5vI6cr8w1D6pUiCjZudPjSSAwCtCHIbJs2b1164kOvEsQAb7L+t8Z2z6o2T3qicSRdZLmQ21qk90d3kjc8OHXejuScemm3ilj9WcyqHk1ZZMsXhmLBZPD3Mvwi7ZXdlesNsOvCqGJCNueDTHV8osIHAblXDFt1uGwHKgc5cHAY7rkP1Klqe55ALn7z0zVFGTMWTcYOZk8AR0hAuOrvwsah6Zkc4BiIMhGtLMhBOkmqD9z1tW9d3Vr19Aqw0+epMDnAPNoDSMonXL8xgrog9EqAHCSwxDKcAM5/k89qZE9ankVintxSX+ES2O8X4zXIZIXuwmoz5tNYzkj5269n7tybzWUlWXAyGtiNuc7TLa7o1/Igs987gYaOqPvhwpJdmA91AJCyYK65qU9qAR22Fr/aZv+2Xm0FC/ZuvIZJ/g98/FdqlBjEvCOqArO0t7b74+6kFgrpFvhtq9QH+7ORPiNuRHZDrr4tMlhgRuH8IopiFwNvdajJJNeT2JUG++P2z3FuEYNlQyDubsyz2+RCziH1tMghQVx4+IC1LOk07r+xJPz+IzoFezo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rovRnjLwHAnC5bKX6nD1iz38FNrS6q4f1Avoo+jAiu1znBKU1plXq6narEsJ?=
 =?us-ascii?Q?lgdwg88Tvb51An3xNFQ5CYeaEI2K8QGZxOlL/L4RhRpSrFo84KqNel+r6Cgk?=
 =?us-ascii?Q?CRY14DH+Qg41nhwShsxrv2yDJrt+6MvfN0flv6d2gPGGBEOMnoBPelCdnqcr?=
 =?us-ascii?Q?ocKTKnMXKvLXl70LO67MkheRHO8JZLMCgb5+1E1hKPWkD386wEpHnQKqXQGP?=
 =?us-ascii?Q?uzwhGHpsWAI+w1juK+Pu+JZ2ZtBZFwWKv5q9wBYW82SsAGiil0F+O0pN3UGb?=
 =?us-ascii?Q?zRhyt2xMI9qUfbONrus63GtrJoCy9m7MMn2iIQg6zebYP9BThXFfPo8pNjac?=
 =?us-ascii?Q?Bs5lTGO9CMXdqA9p1OJv4q0CW616LTGAbVSwJCV0EN80HxXK2ssTHPAOqlGY?=
 =?us-ascii?Q?KWJSWeo7wmDiCgf02u049YG8tJqiKtFFI+HqexLhiEGGrTl7XkLtyzlTHYPw?=
 =?us-ascii?Q?WfJTzDVprrhezaln3njsYYnnvqEOKjdozvnlIkgKGXyXfdRKNOfL7R9K3eNG?=
 =?us-ascii?Q?rrKVh4R5QNHoCDtZXR79xpAI7SZhYfa9vSrIQnxnsJMv/G+m+mnWGXRmKCrU?=
 =?us-ascii?Q?hNTEAtaiE+agDgyizrkVBU+wnNJy4SgRzqGGQgnBKEZJJxmA8coJESVYAtLM?=
 =?us-ascii?Q?62KJzvpozFSrT623cBmnKVjSGs02w6AGBZiQVPOeprSiyGkWZLZGuT9Hhsz6?=
 =?us-ascii?Q?88h7m3r1wwhw1+eV/oj4vvdSEwjK1SJFIa1PfFJJg9UFWBF9cCevId8negvi?=
 =?us-ascii?Q?AUW15bsRXh6s0yo3c4X2v69mbnJnRBuDvGodv90JFl8AkNdU0RJUS00gWo4J?=
 =?us-ascii?Q?6i6xHmgG9rH8mMi61QeCciDFEmc8Y4Zlsi1l5lI8YnxG4fcPzlxuOc+aWdfx?=
 =?us-ascii?Q?Yt+mZVrzKYN7gd/5uNG7pFDH3xXSoHXwXjQFQQMkvCgDYKew7L2beujBkdCq?=
 =?us-ascii?Q?PjovxTfZ104N+fQWtLFlPDXYcF2qw3dA/WPBHJQFw5YBtzYdebE5myJv3qGt?=
 =?us-ascii?Q?fONFU/gHoMRG7i79SuxayRyfXneJCFw37r6Vfc29KVn3FBGdCUyIIRZ8COOE?=
 =?us-ascii?Q?h8Ex7HpyFV1e/amfKf3nC4UvV1lzgJJ64zQw7E9D6X9uDaaDZxR02VTLutw4?=
 =?us-ascii?Q?kDRS4aSnTDWd64WY644EY+6FdlBtV/Mh3mfwfhaA04pfSCEe1KG7sNy3/oBj?=
 =?us-ascii?Q?Wl7dKvoOl7j6CycbU1M4eZ2Eb7Mp1imz+/UKEXLJi9p2Q+Kuq0eOHijYt+W+?=
 =?us-ascii?Q?kwE3FNByEaeF0lGLeCb2V7O7I6t/DE977dOLaoGzVrVwDxVcu0mKthTaRH5T?=
 =?us-ascii?Q?1ycStYICgKK7YLlYZplCvgyRaIxigMsc1xOj9gc49YUwzPirvM7xnnJt+8La?=
 =?us-ascii?Q?VGfhuelgb5DfEkle1IbMgI20jY1ctp2Z5G9CQDDj5mtwpEvF4fyhDnSoNSFf?=
 =?us-ascii?Q?w/dPkuc5egxECBt5rV265HqP5QN1cxz96OjfsYW13kJTAetj4oKZU/MoVjM3?=
 =?us-ascii?Q?13y6ImtmQmxT0JoIA8K2moERbkxTZfwIxq1tXmB7ol2FH4frf3MG84yi1j9F?=
 =?us-ascii?Q?o+S/oSWFOtem1k/DK1wurX3yfFE1/G6ay9SCHDH2lcKUfW2Eh1qEsDYtPFjU?=
 =?us-ascii?Q?fRAAb1wbBEyH9ps9MQkCBA3CFu611BXpW60vgwS0dJrmW0otTwZUciYX/X7s?=
 =?us-ascii?Q?0WkT93yGfcICIF2eGurNWhjvlT6ZY4ymnZ2QnFZpwSmbto9ysRtsjGd3mC8H?=
 =?us-ascii?Q?AmsndB2OSA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c6322f0-4ec5-44d4-766b-08df551e1723
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:23.8035
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 56l9xzL/0sL2ktsP1S0zuQt4lQ07zSoJ04SGoUclbmnWWq4pBOIImH7g9hhPSOMVq316A/MoGiqRl5hgO0iaUwMwp9ZK1sh7X6fI3XTFS8Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVQP189MB062586
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252269
Content-Type: text/plain; charset="utf-8"

ReleaseInfo: https://github.com/libical/libical/releases/tag/v4.0.9

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../libical/{libical_4.0.7.bb =3D> libical_4.0.9.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libical/{libical_4.0.7.bb =3D> libical_4.0.9.b=
b} (96%)

diff --git a/meta/recipes-support/libical/libical_4.0.7.bb b/meta/recipes-s=
upport/libical/libical_4.0.9.bb
similarity index 96%
rename from meta/recipes-support/libical/libical_4.0.7.bb
rename to meta/recipes-support/libical/libical_4.0.9.bb
index cbfcb0675e6..f0ba3e6c478 100644
--- a/meta/recipes-support/libical/libical_4.0.7.bb
+++ b/meta/recipes-support/libical/libical_4.0.9.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE.txt;md5=3D6d9294493d=
031c817783b0400a126c89 \
 SECTION =3D "libs"
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.gz"
-SRC_URI[sha256sum] =3D "47c05bc96e41416578cf1803bb2ba3f8d292cb17d5ac2fca53=
9dee922bae8a94"
+SRC_URI[sha256sum] =3D "7f3769bc420694630b81bd0a49a7031efabaca78d6b797afd2=
76ab8f045b1e58"
=20
 inherit cmake pkgconfig gobject-introspection vala github-releases
=20
