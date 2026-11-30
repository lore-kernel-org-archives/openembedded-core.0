Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31284.1796042326528370855
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 04:38:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=HCFMd7NJ;
 spf=pass (domain: est.tech, ip: 40.107.159.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TXbl5665YJuCYA5AZQrzHCCKkPTQYMexGLCdimRm+Q+tRjIIm2CjoIFkiA3YvTdzcHziCJxX+ETjYV1HI+SiDdlOUnD/nR3v3Oc1rCHM1Mh3kRp+jwaMdleuCAlWX5/QHTMpJezYU7HjTGQUGgX9Am1Pcl3D8nA4ojgtbmN2oJSwsTrOjlIBlwnD+TrVujp1Cidau7IJxxoufeX0s6xSz9gL82OYWefwgO2m07x/ts8AEwz2niY7fga1xJD5eCSlmNRv4TGm46gu0VoRHoMQrBT2V+M/nmDBa/TuMeZcKc4qXDjBJ9G9jfFQayWZb/kNlQGWgZI1D4BjTksbe/0w8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iMpYPz703ZDYdUWplUC8fOL8r19OtwNaU+gudkBGEFU=;
 b=kgkaZGt+pRsNHf6DW72ygJwaPiThy9GhdMB3O30YkocsaK/mow11im3snBhTNwN9u3mI85lV+iPmm4nLCoxsJvchO/v7hnow5em3TyGUtyThmuKXr5bCLSn2lXkF9J6Kj2bEltn5kAgKQdxH5Fcql28qHUldgBJVMU4RINVydAsFQ2KtOHmpY02Qk8uGGy99xWvz9oaE57vQQPKarw+L0BeYDWhOfgcDzLMS0/ptHSWlgJKeUo2dklNAiMQBAGp0YyjNlem5smqD5+Ze5+AJOW+YXM3KP5OqyOeYnMSxG3rYr2JuMTNxv1G29XrgJ9Rshl7bcUeipRdd7IPn43PyVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iMpYPz703ZDYdUWplUC8fOL8r19OtwNaU+gudkBGEFU=;
 b=HCFMd7NJnVPmROU3Xa8NmmvcIJ+ajy6fTBNE8/rd8pKTXvb6j7duCUxLI63VWP2YCqLgZiEP561aOzxs/QJeysJclJJPNkSD+qU5XEycqRynEPYZUBfn8/+/QUEj7eDcZfUMnN/CXoIjctrt7M6eQ2Mt/nkRducsqUNIRRsXsWzdq7tP2XyL2Tdw3ErFZ5i4BFgHxNhaYcbOEMxavbDEkvu2T5p+gICFVdXuJKsxSGklPkojy5j72bmQw79FdBoYjGbvocXT353i9ZSHbnwft26MFIk/MxXGV5E+H3MTpQAYGvCgDnjPq/Ysbk6ecAWb9nEdhE51kHVntnYcQliNMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0809.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:38:41 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:38:41 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/5] Upgrades on 30th Nov and github-releases bug fix
Date: Mon, 30 Nov 2026 13:38:33 +0100
Message-ID: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP191CA0023.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f9::13) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0809:EE_
X-MS-Office365-Filtering-Correlation-Id: e3f033a8-8b8f-433d-bf6e-08df4ededd19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 0/fgAF4UL8zdDN2h+Rm97iVqk+RT9dlMtiKOajey63U7Wjb8mUEA8Hn9CbejDEBgTf0fAg7XRB39NnBkSckDOejKAHYmpb2W11HL1qVUyJg+lSGnMvin7qfHzmF7MM3dI/F1NVZQ7bmUw0lyOe7qYxuloaQtwbsm8MjxosBJ+inTtXnJ/3cHUR9RCMv4hNVRTKDztzyMojp7imzUXHsGe40l/lEXIQcpukQi7trVmzMG+DFVmm0lr43J9iLTfqer9cTOIGJK356LI6hVPHO81Z6gaNuvAEIEJxuItmjTcMPIPbHzU0jYuQb1crJIl2hpHysGF1yhm00Xm88LceO3gAmXu13OMIFuHFElI+2UHQrMw1Ab12bDtAjOMOCr89LRQhmjtrNLnWpf+oP2g7Okp4nw/pDJp/KIdJL4mGuNZtwYA6AArNhzRKH2VXi3Gz2JpTPi2ggsz/5lesNsLi76bh5r+vGhxUaX6bWAzLb6GWAt0aGvzpWJjBQFy9xxk3KQAtcZDyQhIUBOgu+XJjkpev5UxhGCInPD4IzSncrlQ2x0iuJy0RmGkul9A4vAbRjBqjHfsq224TTlYhihqMATNTLu3mGtoVmd/JXEbDsltG4JqxI314TO7ehO4FlkK4qazAaX7MfR1WPHGVRHircg8RaGzoCrJH3jRDgf97Lme2Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kbeb24+ONuVJt8Chgf56fc+I2SSBSpFGGZjCnrID0iDRQDouNSd54ZeDbKhP?=
 =?us-ascii?Q?fnV3QWUWtQHU/J0S31PokYIQT8Vj6WH5jRyz3AkIpq9sMrfSqywvSrVCOf2o?=
 =?us-ascii?Q?+qo1IAFAFZZy9s6MCeIRjE7j/3r4UmwSpXMg1yNppKw/ao44dvgVHOZTqbhS?=
 =?us-ascii?Q?JVNgDiG0u72c2JTik/ObPnD4y/QVLyEvHnq9gzs9ijXWvVnjX0fPCQfmAPeP?=
 =?us-ascii?Q?l73mUKtmL8LbZZrAuKrb5poNY8NoqJNDG+Rz1izy3FN1+74ccG7gvgwB91to?=
 =?us-ascii?Q?WlyRlnSfGk559px2+Nj5z+Lyh6QjkZv68QRfr9jLuzcQKeVHwa4ccKCEwCqW?=
 =?us-ascii?Q?sKpzK6Pk6c8ubOiRRgjZDDSzBPecTi+xkTZOSTrx8Fy6K4OfqOkP+11tO5HN?=
 =?us-ascii?Q?VtVI88bnp3nVAZUUDTdKJsaBb6KGcQgSBTsJ7TZTH6PWRDsf3HxELUmCabve?=
 =?us-ascii?Q?9jIeU9nH5h1hK1yxFTouG/eRztB8I/+UTam7rj2kuEdnjsclzOdsaUbsAFF2?=
 =?us-ascii?Q?X3FMKQ47/lcvrrMadVGXrwjfgjLrMht4xFiwvxy9PavoeD1MtvabL08crhjX?=
 =?us-ascii?Q?SKbexi75ZcePRtGWCPLhQ/2CnkeRoHTVyA9BrpCeM9cjDFyHnb/QrzhUrdQ0?=
 =?us-ascii?Q?AtH9sbU0dQTPBOXhtaRJ/yEnmdz2m+lW7hb5QYoN8opA4upqlNc9CMi9KyDu?=
 =?us-ascii?Q?UqMfOAm/vfpz0cwp4kG/6tuCmrQyhaE1gD7R+JpK3fX/kQzBvkiYbP0G+jrX?=
 =?us-ascii?Q?Ige1FmkNgGe5kk7SNn8B7vNmVx0SLCCnuE35fxbAGgJTc14a2p+srEk0+wT1?=
 =?us-ascii?Q?SQRfxIhdb1bdxOzxtfO1zUU4pfo4M9u9WouRyKAgCGC2UuvD7WpLVPXtoL6I?=
 =?us-ascii?Q?OSHPGyLQTV0m6fxZ1NpYqbd0eoQQ394+6NnxjHGmdg6uFnG/dBl6OAnUg6au?=
 =?us-ascii?Q?EdjL6g+BCJWNMclqelNNzjTH+wILM+2RY686NoyOYjxvX1GpLZq+a5IdaTl0?=
 =?us-ascii?Q?PUjW+3Pr4m7LRe3h1rGArLfn/st37R/L/1ityV1ovyDUSoIEserhrGhGdZYS?=
 =?us-ascii?Q?QCvbujMBvaQq3M4a5b6Ac/Bj9oTnKc6HpjqwOvNvpWMOvypyBKxGnMUZ0ND2?=
 =?us-ascii?Q?wbgiFZUpLeBvyI09BRtfDojRMRKscF+op6p9b7hUbOxHjcBP4qgmrWDovfXh?=
 =?us-ascii?Q?yT/fDO57Ro+NsgqR3WHZKzphaZdRQLazyiJIq64Uw4indnjBh6C5le8dEkUa?=
 =?us-ascii?Q?eK+eTBSJIFdvpA8VzEB83u0atzYwt0yrn0P+diAMm/O9tY3yUeIhIEd6QFpt?=
 =?us-ascii?Q?tWgSHgoEI9XRa+34B1aiBZD3rL9aUBVCnuRhTgSERiBCQPVeg7XKyWbwP3w4?=
 =?us-ascii?Q?ew9Ja9cfzypP5hje7Nwk8Kf7lqSxB5uMgwHYVk+oL6Qer1D6w7wZPaPHQtfh?=
 =?us-ascii?Q?OT6g8FghOIVM+ZS/W09EB9OMzeJrxf9cGK2iHAVvivZnPdzITuEV6KuTjx2B?=
 =?us-ascii?Q?sq9U88nIG9gc0m5aYEMBVvKBPWayuDozoAOqlBSRto80e6bDQzNCsZK3q015?=
 =?us-ascii?Q?nlEH5ZKFkpM7jfg1YkgY4r/caqlO17qHOgjP9KVDDxydQ14JgQTp4NK4VNT/?=
 =?us-ascii?Q?JQ/uqBCU1h3XwCOYxaZvKbi02ZeBiIu5COA18y878b9R0UbJyoPT2wfqQZwH?=
 =?us-ascii?Q?BD9gQoS40xXdriVbSg9YTgu//L8KSW1mAzbbNIAIRpg6T231ae9MORm1aOgZ?=
 =?us-ascii?Q?R5fpbD1lvg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e3f033a8-8b8f-433d-bf6e-08df4ededd19
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:38:41.1146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eGppqpolN6gysfywDUJNgRuFJ7eDasJkP77lldKm/C2BvwJAiMpmds9wW2vhNZYXPdyDkPGvEfIC9ZjwIaV6R6Z7hPXSiN0EUXML8KD+tis=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0809
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 12:38:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251590

Jaipaul Cheernam (5):
  fribidi: upgrade 1.0.17 -> 1.0.18
  which: upgrade 2.25 -> 2.26
  dbus-glib: upgrade 0.114 -> 0.116
  diffoscope: upgrade 339 -> 340
  github-releases: anchor default UPSTREAM_CHECK_REGEX

 meta/classes-recipe/github-releases.bbclass                     | 2 +-
 .../dbus/{dbus-glib_0.114.bb =3D> dbus-glib_0.116.bb}             | 2 +-
 .../0001-getopt-Fix-signature-of-getenv-function.patch          | 2 +-
 .../which/{which-2.25 =3D> which-2.26}/meson.build                | 2 +-
 meta/recipes-extended/which/{which_2.25.bb =3D> which_2.26.bb}    | 2 +-
 .../diffoscope/{diffoscope_339.bb =3D> diffoscope_340.bb}         | 2 +-
 .../fribidi/{fribidi_1.0.17.bb =3D> fribidi_1.0.18.bb}            | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)
 rename meta/recipes-core/dbus/{dbus-glib_0.114.bb =3D> dbus-glib_0.116.bb}=
 (95%)
 rename meta/recipes-extended/which/{which-2.25 =3D> which-2.26}/0001-getop=
t-Fix-signature-of-getenv-function.patch (96%)
 rename meta/recipes-extended/which/{which-2.25 =3D> which-2.26}/meson.buil=
d (98%)
 rename meta/recipes-extended/which/{which_2.25.bb =3D> which_2.26.bb} (92%=
)
 rename meta/recipes-support/diffoscope/{diffoscope_339.bb =3D> diffoscope_=
340.bb} (93%)
 rename meta/recipes-support/fribidi/{fribidi_1.0.17.bb =3D> fribidi_1.0.18=
.bb} (89%)

