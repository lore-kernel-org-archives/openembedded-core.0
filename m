Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.65])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10850.1796625149013880095
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=d6BW7OKS;
 spf=pass (domain: est.tech, ip: 52.101.65.65, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fwZGf6HkpDojq64W3zllogy90dslrOQaelzbAGofGt2My/3xycWeFTdiTW/rP7i/Mg0HudASfqpWSLXg0wco7AkIefsA+KCnvhhCjfwUj2vNdfSHGmw9zG+oIajBVUGZwrES79eE53LyWbY2pa+ihgLRAqntVNtkb2raLVIq88fvGRaCTKcYwbhu9djD1hGU0PCG6j6Al1JbW72H5frvV1elrBXvwEVb1tDcChak82AsZ2Q89oPPrwkFTf1i53+mg4tmwfvdPEoIi1nUNqHydQ+p13tHUZfWoULXeGcr7IUNW27zn1oJfNb8KeQalqx2rkvorhcoIMH6aH2EtFkTDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HkuUxObusFhs4/V1thmFeHv5yaDhFh4X2YU4JlSGBNc=;
 b=B0I/nK+jmV/1p6bNuIEjhrlLBTKvEOMZs5EPPOvY78/DPN9C1ezmn5y0fPVp0gJE+xSq9p46wCWCRJBzoRkEH3i3SiMnrAPq5bGrIoPbaiC2daExhwH0eNLYmViSpSgAL64I5bTgJPIjRH6t0xgj2D5wwNpvvtqz+mGzd8mbes5DAOiJVk60y0G6GhtXX79RxJ7Y2uNPlRqPfQvLmsCB0A/MToyEliwfe6INAdneBFhKHk9UBK83wH3v9Q3i3/HSBPWAe9FyCgxWIsdhkASM2JNFkfeNWy2kIfG9pofZsz5KCylhKwElpfsT33dL7OIcOElYXMoTUB6dZZH+y6qDRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HkuUxObusFhs4/V1thmFeHv5yaDhFh4X2YU4JlSGBNc=;
 b=d6BW7OKSyF+xMaplanC6I7FENvASxmfCozirWvQRIEQ1bbnzTz0IJuW1SuCCjPNaMaQc1AeOgZHcAkHFNcPtWW6FkxrQpGUfP2PJ8V5T+V+5wOp9/3dgpXv8TKKydEZrf95VC3sJTwiTR/0nBzV4ZWJIELBpRP5V1PTxqZ0GhrcXNck4QqyO7sIx1rpLrkADboc53JW0kJrgybYsYy7NdXZCKKodcVYyZ+jwpd3/T+lla9U6n+VpBhUiljf1RzfRWAulsuRdjBIF6mSzeys8C8tNw68qyfvSJ7HWO4eUwt++yXOg/nXCEJEBcTbgx0e3MiTbLy7e+0CsH2owkhjS8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PAXP189MB1925.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 06:32:25 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:25 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/9] xz: upgrade 5.8.4 -> 5.8.5
Date: Mon,  7 Dec 2026 07:32:09 +0100
Message-ID: <20261207063214.5535-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB9PR05CA0023.eurprd05.prod.outlook.com
 (2603:10a6:10:1da::28) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PAXP189MB1925:EE_
X-MS-PublicTrafficType: Email
client-request-id: 16f6633f-85e8-4c5b-b6c5-98c592bd6dbc
request-id: 797f67e3-b218-4264-d009-08df542bdb1b
X-MS-Office365-Filtering-Correlation-Id: 797f67e3-b218-4264-d009-08df542bdb1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|12006099003|11063799006;
X-Microsoft-Antispam-Message-Info: inxcG2RyTm4Hsopow0YOkF3eFfQFQ6+BKrteqqt0+tFS4THcL0G6MPsTDuFgFjhdTVGZotVs6vfACxbG2TNIHrq5uTnRVUsrF9z4ooWJ+3f8wMQzT+VgFfRSU9dkFHFnuTYMl7HXNLIdGz3MHzlIUGnIGQIZ5E9l3IYnIFI3TbewtJ9nuE59+kCTIJihynR76BzPaXihvGMx87Vrz3Qwddd36peVH8BYGuMtA5edqc3uSYCV+17K8+ninqrzx5cF1zCJlcaNsBg2qqfppLsZu3AyVO8In5hMWRpjWqIeRs9JA/MbrAgf//ijr8mXadcyDVv3NCFA65y9Rat1pPpOVM8zoGialptQpsM655ueTuKwDzA1hCRqok/0DJuh0DEbBFXd121eAgrvIm/stNSxiNN5wqYLHw8nLDeq4lRYsKTZ2koYZ8S+zTZ8t2Fj6AKnt6I/AM06j1NY2Nuzx3/fiP3W/FPz1LvJEdiuxSyWG/XmnM6rukptX4W6AENIYQIgNwtXpRUAsSTA3WxEAomq01zMy5ihc0H9dHYsmiE/pbea+HEqOHT/PvDruflMg4MKpiboBqjXuzIqytILEuCWOKc8vIvfDQzMPfCP6qQXfkgGaE+kdhHSbamAn0LjhgjaliYQ7FqeVJT0JpafQDdMmX0/99SVK0+/6eQ1TH9q25g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(12006099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VHTXWG1tsjNFXJjHs9CTZ0hWT/NIn56S4qUlOdlIq9qnDDK657TEszfQpTqz?=
 =?us-ascii?Q?75Uy+MnYRAmR87tmmrDdik9vuJKLvLNbiwYvviaYaf2zy/NBcXnJVflN+Wuo?=
 =?us-ascii?Q?chCKxfYChYwR7AUeFgXUUOXQsU3Z+v6wKXXPj9exwlagrFOp08gU2Yo1ZZ8t?=
 =?us-ascii?Q?rFURC7DWGBcpJSpXswMYFUpJSLtzatqozFOaTRmRr5EJqJOt6tGYfkn6GYTs?=
 =?us-ascii?Q?cEDwStqvY8kTF1KL++AjD5KLYskp0534tIj1imkAessoXWvXTI0djmcrEWUo?=
 =?us-ascii?Q?zehpaoR06oNo6/8RkeBcn7n0vWjxcOXsvvoF6wCr6zHken+VFOkCNtrPC0Ep?=
 =?us-ascii?Q?Hw41LGb7gL8PFFOXmqy7aTRUyL9VxiQ4kVZZqPCQ9ZZ5Zp+UghyyHOMKaEV1?=
 =?us-ascii?Q?I626acoo2ejNTIF9CUpzutTjffQg8qoy9BUiWwLWol0uQOIHw30pzgnEz6Oe?=
 =?us-ascii?Q?CrservtrDrTZYFhyDUsHFaxlE3WuI2NHJS+m2QlZlGs/sYiBE/wA8Ofq0cOE?=
 =?us-ascii?Q?pl2hSS0Xm4noHpNFpWeT3hmIc0nQfYBkNoxF/QrNneDM8aE/+basxoiGLGHL?=
 =?us-ascii?Q?FwvN1Vd5K3Jnp0//zwpu//NEt12tgT5+SUpoAeZpebHnT4sv9WTiGqW4XTpv?=
 =?us-ascii?Q?RBzoYqtBPR5uRp4xiMqZNdI9DbZQbg6hxThWasWnqiqZvb1ey/esnNFfAQv4?=
 =?us-ascii?Q?V7cm7oz+KBn0NInHCRcA/R2n047Hr1dXclwwMNP6jshWJTuasqJ7XUL4lp7c?=
 =?us-ascii?Q?j3xklFnS6sdSv9uoAprWL+d8i0TYV1JZGcdVZAU0mHm9wn4BVVJa6KjYztF3?=
 =?us-ascii?Q?PXMavn+J1AY69EGyHEL+2mgOKoAghnKrEgNu2YTzzwK4vcpZmomjtW0QJ73H?=
 =?us-ascii?Q?QuNrZI+u+wTGNb+qTaKV4jQNkxeqrLkQNGVnSRRdIl0dPbc/qAnVs4gOoNzs?=
 =?us-ascii?Q?qY4X0J2TSBzjmiyDr8LZtWC46lWtw6pK3AIkXe76nnh89kGzoOTgBIJgNQX9?=
 =?us-ascii?Q?em7YBSV0yAsgcUaxANKTh0eZ84T07mL6H3FpowJt9qks9uPmG0KBgNordi05?=
 =?us-ascii?Q?q57og7dkefL/URHVt1NxBjHzP2QZKZfWwhYURXgrELq8/o1/ipRUMDBjT989?=
 =?us-ascii?Q?jWRFrj7ckGGcedOOBXMERhS3G2o3FH6jLHQzRAbHvAAmw0oycbgEuWoSVfXQ?=
 =?us-ascii?Q?j2OplHpBSjGlazMBj6b3lh1ldRReI9E55N225PNyY7NbRdSs43WFETO/R5nN?=
 =?us-ascii?Q?hw6ZbZ9jKagXdv5eLB1zHOaygVcp/m5AAZ8PAUbZH4lF/VadIx7IYZLilMYr?=
 =?us-ascii?Q?i5cvUq5G6A5bVstzN8QD0advPntT0fIlhCzOrSUycUOE7kAzWYKi8uC3pz4C?=
 =?us-ascii?Q?mHDzsd0TI1BAgdrVthVPBlZ7lIPyqHMz9AtPNPyHm/YV9X8SWGqZHKhM7wTD?=
 =?us-ascii?Q?AhKKv0w8Zp/W0OUFeHgATd4DmKVp/A43i+gLcyPRwn0rnChVfPyuBv3RDb9X?=
 =?us-ascii?Q?5tMLZfSPLYf7u6rcpuV3AIQj+xfB6gPEeFvQgVBfQr71mY+5JPMdREHOxw8H?=
 =?us-ascii?Q?9PzzQbop+wdGpL6g63yxf2jI1Sf5LOr4R2/9xUmXomxgHwOvDE5I+FxSMA2b?=
 =?us-ascii?Q?t9pTTicUbPZgXux02wpdhUHRNmCQkYxYh5ctMEFHCzdn0hV98P7kiys0lYxs?=
 =?us-ascii?Q?I5VZswRQ2EKmnWsBkdnhsGb7mVTnE1iXt2iwa89ziX+FwrEIDHsM1CyDemYz?=
 =?us-ascii?Q?JVn9kF3N0A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 797f67e3-b218-4264-d009-08df542bdb1b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:24.8953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l4iSbnKzBQK4oO1eW9JOQTf4D4t8qI8M8mjanTbvP+GikVS1jnHpqpPS17qN8KN96HO8Wq1URmmYqdFiuG0VhB7H3kw5f9yUGHCCcBUy/9M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXP189MB1925
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252169
Content-Type: text/plain; charset="utf-8"

ReleaseNotes: https://github.com/tukaani-project/xz/releases/tag/v5.8.5

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-extended/xz/{xz_5.8.4.bb =3D> xz_5.8.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/xz/{xz_5.8.4.bb =3D> xz_5.8.5.bb} (97%)

diff --git a/meta/recipes-extended/xz/xz_5.8.4.bb b/meta/recipes-extended/x=
z/xz_5.8.5.bb
similarity index 97%
rename from meta/recipes-extended/xz/xz_5.8.4.bb
rename to meta/recipes-extended/xz/xz_5.8.5.bb
index cfb0574f0d..ba850eff88 100644
--- a/meta/recipes-extended/xz/xz_5.8.4.bb
+++ b/meta/recipes-extended/xz/xz_5.8.5.bb
@@ -30,7 +30,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dd38d562f611217=
4de93a9677682231b2 \
 SRC_URI =3D "https://github.com/tukaani-project/xz/releases/download/v${PV=
}/xz-${PV}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] =3D "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4=
cd33f55b2591d9"
+SRC_URI[sha256sum] =3D "7393bd41ebac79c9817547f27b599a55db5574978f5902453f=
5a9e6665fec789"
 UPSTREAM_CHECK_REGEX =3D "releases/tag/v(?P<pver>\d+(\.\d+)+)"
 UPSTREAM_CHECK_URI =3D "https://github.com/tukaani-project/xz/releases/"
=20
