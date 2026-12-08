Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.18])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10238.1796729178081041993
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:18 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=fJI33m0m;
 spf=pass (domain: est.tech, ip: 52.101.66.18, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pa5W09lMXMZg7mb2boF65TE8dRwjh19rdju4C+isrlluQDLuJlV/zruOFnRUAaPAwSQxFMhDT+FlZrpQKLIio9m36bIwaAg/dL7Z7tFS1n8k+Vvuf46vx8CXtShcDdFlfwMe6p2x/whG1B+iNgc2UpP4Nmi+yP1iFAQmR4Yf3eG8WoSy5Vo9vmTER5Wn4WWQaWzTtgYgE03m8hTx7/s6xUgsnFEkUe3ogPAQNWYPPmlFn0uhHwuX5eJMBEtHH3E/FhkWHVV3iaRxxk3VQ7HcRDSBk23K5gjr82WDYuooXHQRLwuvIPqUYBF6OzZTPsqenCFAybqqVMEBG/vBd4x/iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3hyZ399c1/2M4FTGJt5H4T+ppVubwVzvL+dFIaqGcXk=;
 b=o1/46/fQ1vnPpWx1wphxKk/ZbEqzP5NJBQ4JdfXfZZr37ykVdVJ86jvMhbhglise3ZAKAcw+aQ2qBI0P9KSN/DdUL9PV6C/HQRFBVpI1YvKH/przrlrNM1Le6HFFkOguP6RQAbP30GBt1LzdXZpoqy7qWTFWCtD1gKdnSOg13rwgXx3sfvqTtBRUJa2DsfBkPvn1494QfujOStWZTiLWZ+EwR7Em4BCiENOPq0kdKIU9a1lNZKAT2pXdPty5SB7BS0y9PHP9rEpwlOUj9Yrz49B3CUqcUm+zfu7+JLkIzcgWP9wBYRNGBH3LJLZ9wEP6AfNjGSfRGQpwlt4waBGtsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3hyZ399c1/2M4FTGJt5H4T+ppVubwVzvL+dFIaqGcXk=;
 b=fJI33m0mDAmuxo4fdnggldUJ6x84VM3ocDVSxYfk/13ijb5lYRDsQ6GdysdzWHsFILd2NbDb1XFqUixaZHOw04c1fnchfUHTbpKoVu5L3XatRn9FflMksE8nI0+yGN3GK5/bajZBabOc4fo+8G7knanxYtAwwYaScTwjL/ySXsiBgtbYN5WF+q3CsDUzz0+gkktEb5OVwqdq9FSvBaf2wX08YgPrX3mXEdYhd2wYtgXdmkNpJ8S7OMQn1CZjSSfsEGYJ0WARTITgkBpUTZcjIlqYlZl3Xgu+hBps/L1mnOZX+U14alPzAZkbEp0hZiaWTSnGlazMCKNHdVUiKPbarA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM8P189MB1155.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:14 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:14 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 05/30] python3-uritools: upgrade 7.0.0 -> 7.0.2
Date: Tue,  8 Dec 2026 12:25:35 +0100
Message-ID: <20261208112600.18869-6-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0249.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::14) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM8P189MB1155:EE_
X-MS-PublicTrafficType: Email
client-request-id: e5b7483e-010f-41ca-93e4-ee952964fdc6
request-id: 99ec51c0-333c-4187-4750-08df551e1152
X-MS-Office365-Filtering-Correlation-Id: 99ec51c0-333c-4187-4750-08df551e1152
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: l3YLLHsi0w2eJX0hLdtUeNNfX+EPLCltTOZ3iqslayTgGWgG3etYj9sykU/e7PZqIyQKhfEQu+szvWzM6o+D6hJsJ2/1HLnolqwJ1qtma4T4ur7fEULWHszwDlm8dNm1TKY3Mow0MLGLTfxFwM6O1LzL/c+Sees3711yIwOH5TrAux6z0mtpoZkZzcuJA3JaCOCq+nvEiHNt1JzHZmIDXmjZJYz0y+5cnOGDLK8uscn2fT6jRtvOG+3ZOqvEAsY+u+zuO5cbYvUiIyLkT1gwg2VWcD7wL7ab++1XBUihVp7LuqgzKI2WHQcoSB6WDP/Z28WRoYDeJ7YZ7DVTkKKUdDm5tiEsOybJleBxDcrnF5EucCGeYWqVi5w6QxkvXs5qyx/cHeIZeuWphEKcVUXBTau4q78tycRYSguCKOfLgPzFT/8Srenw2bgcPYwnaBcsfwJr3WW71/rmblU2V+aWD65bRWSIbyZo2J7aoOP70lj7kT6/Fu/C6OPSzs/NB4dnX2eHjnKA1l4UlILRv+Rh/UwTZDuLaMlMG1KmeQ2ShDavinmeYqp+jIlfUa38PfZy7gMQOnoFz0Oslq7+hJTwTXvI8YSuuZIBW76FD30A9JYhKFlzOktbr/0rou1BawgIQB3dyBBPLWpuOIb64u/43iY/Ez6TSQ6ApY1LzB++pOU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1+0RkYlT+vOkQvBKz6GHGJLTFHggng0EX45nirwMK9MggaASkkK5MU3Eqhv+?=
 =?us-ascii?Q?zGJcHQwxHcGPXoaJ7rdxVZnZ+h0cvm9R3VH6DztRgtqhYk3zF43V5i7y5WRM?=
 =?us-ascii?Q?AYkuhQJz0xY7j5MPwCaAvf5i7/0hEcze8c2fKrxDgmqpzAI7zsNDdfnxGws/?=
 =?us-ascii?Q?YPtfQCGscVdNR2Fu9/41cHLz+P0uX60g6Jp/4ZI7GJ2SNHOydpxQ1gtE5wzj?=
 =?us-ascii?Q?K7U/Aoj5xVTSVqvsAkkDd5nfXT17u8NEtRBBugpmgLOYc2m+kcRhXEcf+SHa?=
 =?us-ascii?Q?0XsIm9OVYw2qyc6XOcTm9oc1FfOBv3EsZ9woiML24L/jK6Uel9KHUBKYVQc0?=
 =?us-ascii?Q?sEJRHB5M2jEMq9ihKoao1QFQJZTqUjjHA7NC94Cljm1+N1Iu9evfrLOXlARv?=
 =?us-ascii?Q?CR8gdUOBTMZhr7Jz9fXiV5iI2irk3EDK5TM4AcGg5NnuCpEvCMs1mH2sia3p?=
 =?us-ascii?Q?++Qjtv2AdPA9IIRSi/vgU7FPg/0qRrJcc01BszFIl/baE447Pc9QxHp/flhE?=
 =?us-ascii?Q?yzxPOjxjSXGrbFZoySA1eeWk5X8xfa2Vv1Na1ItfTzE2febaF7cawx77Z2kr?=
 =?us-ascii?Q?1+G65RsEeGUU6R5yqeJfYIcCZqs45WaM2bR0vjPARFRTt4HcHwgtoCYFVTAu?=
 =?us-ascii?Q?RzgjXTE1Em44esSxXTNlKZYUqjHeX52Ic1fZojA75Xju/TmB1vwu3I1tCQCR?=
 =?us-ascii?Q?NhcCK4vUnNokKQxH+G3LNUN/bw24b5GZHM/kmdSkSjo3uTRrOELG/wdgrb+I?=
 =?us-ascii?Q?2Xiy0qx3yPvsjRAYEraWZtzD/1uefKstp634f7j6RTsW40xEjNbMdNGkj+25?=
 =?us-ascii?Q?JrDzBdIK2NMRBUwKBA3Y2iaEfTBXLMq8mwxWhBD2+Tl9sPajcsm4X0Q2bJwm?=
 =?us-ascii?Q?XXu32liSMS6TnWS/MzZbaaMlLoUr7P482Ulxn8ORtmIuRtavhRVa29rq1fWu?=
 =?us-ascii?Q?z1fTvlUjC/GoXW9Dz+7QTKgyYGrgbcsjFm2YeyVv4bqYpCW7JZItkOotDgpD?=
 =?us-ascii?Q?xGJ7wUZJXGgpCmnkPdqbZX7BZKynv+QDqOh4ZwRpyHEnCOg3+dleL++PkGOu?=
 =?us-ascii?Q?mDXLreWeE9z7DTTdqmUoRdCt4ckqiFizuBtLRYY6EMIpHHyj4wN1r34xY5CO?=
 =?us-ascii?Q?+AsPPne6aWtFe2kPe2GisJI0a3ckjUcaGYsEaN23iobn0MzRGXJu+ZF+nI1v?=
 =?us-ascii?Q?16+xJNzRir13nYXktQ5NRs/kw94OqaF1zhg7qEHH5BkZ+W5tCwKQ06XDuSGe?=
 =?us-ascii?Q?8sMcEQEJcIuIHkzou6xng2xUktZMd+JbLIwW8OmACFmgCewCEAEh9jpePSPo?=
 =?us-ascii?Q?NA+XcdhMocWoqlOiyVdhyWcgnke7R+zHIkgFOSciIk7/76YzCWRlSrUstNt8?=
 =?us-ascii?Q?NFK8I/uPbrroB+igptvNA1aL4I54wa6RG/FM6O9NRgch5LxT3+XdVYMQaTob?=
 =?us-ascii?Q?2g3Yk9fAddQiWJcVmjs2xEKqMgum1gBEAFzniBgeSl0br2AuWKMcl/ha4ujI?=
 =?us-ascii?Q?RmhQCmm/67C0RbnOU7dtkdCSR2U6LUE2Su+WxigMYZPZbn54pUNOkYQQB6GU?=
 =?us-ascii?Q?RjxL8dDgEEyYILf+r4vX7e/p9Uvz6DvUTRl+gTVZpEtDg2OZsBNO80b8kn55?=
 =?us-ascii?Q?FVV1Hy92xTO01DwwlysldUvve6Gguz5l7N1MKfGviDi5Rsze1lv3VMPTugb4?=
 =?us-ascii?Q?N8MQRb5E0QSRtgn0dbYmaapyF3xwyt3O0loc6x+Sp6Lo8+qACJ6Nbn6btsLP?=
 =?us-ascii?Q?+xzftpOqMA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 99ec51c0-333c-4187-4750-08df551e1152
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:13.9650
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rXhMXrWaG6cPheEgR1EKrWejgaQjECixtzNY/HCl47ZrewSIQocBVIo1ONRLVlDBm2A55/Oit4GJ3rVBn8Oh50n1K7wGnRtLl0X+YtmQBBA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1155
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252263
Content-Type: text/plain; charset="utf-8"

v7.0.2 (2026-12-06)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

- Raise ``TypeError`` instead of leaking ``AttributeError`` on a wrong
  type in ``uridecode()``, ``uridefrag()``, ``urijoin()`` and
  ``SplitResult.getquerylist()``.

- Encode ``=3D`` in query parameter names in ``uricompose()``.
- Various type stub, documentation, code and test improvements.
- Update build environment.

v7.0.1 (2026-11-19)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

- Remove percent-encoded dot-segments in ``SplitResult.getpath()``.
- Minor performance improvements.
- Update build environment.

- Add URI classification methods and functions.
  objects from ``SplitResult.gethost()`` instead.
- Add ``SplitResult.getquerylist()`` and
  ``SplitResult.getquerydict()``.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../{python3-uritools_7.0.0.bb =3D> python3-uritools_7.0.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-uritools_7.0.0.bb =3D> python=
3-uritools_7.0.2.bb} (79%)

diff --git a/meta/recipes-devtools/python/python3-uritools_7.0.0.bb b/meta/=
recipes-devtools/python/python3-uritools_7.0.2.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-uritools_7.0.0.bb
rename to meta/recipes-devtools/python/python3-uritools_7.0.2.bb
index a19949c7211..1fbcf28de86 100644
--- a/meta/recipes-devtools/python/python3-uritools_7.0.0.bb
+++ b/meta/recipes-devtools/python/python3-uritools_7.0.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE =3D "https://github.com/tkem/uritools/"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D079933dfba36eb60b5e3512ca0ab61a=
e"
=20
-SRC_URI[sha256sum] =3D "110b773e3f8fbaebcdcbe1377d04e418b1985adf69deeca4ed=
569f3e328cbf48"
+SRC_URI[sha256sum] =3D "ca863bd6e5182238cb300bd2760be2d3b14216b7dec6bdd212=
ab668e957b09f1"
=20
 inherit pypi python_setuptools_build_meta ptest-python-pytest
=20
