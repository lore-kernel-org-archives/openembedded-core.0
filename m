Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.35])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10417.1796729185740703700
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:26 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Bc3JbSny;
 spf=pass (domain: est.tech, ip: 52.101.69.35, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oNJJEp45Eti5iiF51mm+ZJRcuJqDoJO+Np/alBUsLiPQ8qKE35E2DDklv/JjUNCBgt4rAg0x5ywv12d2gBhPyqd62vD7gVWDgF3W8cIVQHG9mwwKxssV+awRbmPgfVhUtMD6YYUlitkO3fekjrEI48/58SwA7BW8jeGa+uLNSNFaJIq2AREcY3GXDiDTRF3bV5U6Dj36OLgrbjsDp/dLY/eFcWyXITqikgcWa5R9UOcjztTe505Uv2fvUM6/RkyvfiGBv6CMr8s8XosmViA/3W0a2x+hYqaXhiC9adnTS6YF1H4rCMJ79Ibr+U9sP43Tut221G5jIjSM+15AEzDwgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vmBFRUw/PjoY7JQUS1SJSGTgDQXh/tWpbSW193Pxe4s=;
 b=ja9K+Io7wUYrp265hOGl8khKpnirFX8eUtV0/xs8ArssihM/9EoJ1RM/b22Y5xXhjqobevNW+W25/aWTXfYC0MrILrLFGfhM0ZXZF51nIQLlmJSfY6N8l99JueyDKn4lVXDU8okGQF+DWNjhXxoQBN46bOQyLAy6woFc9LFTSjODYOytkr1lT73oEKb1bPsGbjElpD8q/0cjPHvtTMIBjvPvao3qE3dh/bc3WuW2BwtGc/R9Qq5WxpFQBze2SBfT3yYtOY/8e7FUVv8kEzKDRJ8ntsAkQ5sMkZLsOm3ReQ7u6UamiTE8wFr8E+0ycvnhQcRhxcAGnQeBN530DgkhCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vmBFRUw/PjoY7JQUS1SJSGTgDQXh/tWpbSW193Pxe4s=;
 b=Bc3JbSnyrMnA5lAStbRlZNs0qUdquToL1THRaP2c8xEbWpeQ0vuKZEZCaEddYb3AFFhIcA9KQntotUs9mPUR2ZiZUBSo1jk7Cf5qd+CgjbHg6ikxOuBXb3iev1JcpZrHJ6nKkh7hzQ8+tZNEUikzHyQvboJUyJKBPxwmUHL1NFnlRGgw01JeHIObd5ATxkmBq0k5fy2Gc7acnuZN6CZL8nkXjVS/GStpaHAAmx4col5RueraGxyDof1Q+yZ4+ml7M1EYEMySyyTHgK4G7vtQqT+nhFi2sjGxl5m98PP4I48GEJvSxlijiZKXxTRyPzWcl45JoYGNez7LeshbcRSoYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM0P189MB0641.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:20 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:20 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 08/30] vte: Upgrade 0.84.1 -> 0.84.3
Date: Tue,  8 Dec 2026 12:25:38 +0100
Message-ID: <20261208112600.18869-9-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0204.eurprd04.prod.outlook.com
 (2603:10a6:10:28d::29) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM0P189MB0641:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6204c5f6-7dc7-49c5-b536-d692eb33a285
request-id: 9de9e122-4e05-4923-06f7-08df551e14f6
X-MS-Office365-Filtering-Correlation-Id: 9de9e122-4e05-4923-06f7-08df551e14f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: MbkkViUWSOK8fC137Acti619qSz5P4oaaokZnuNmbLCSR2knHu03fKWCNsSUcogAPKCbRIVhK3BbE2ykIe6+SrANJhnwZhayw/DjeH7CUgNKZ8TF/F20+R/rBiMtrPak8PCKtFF4ryXgozsnBcFdK8wm7Xqjwg8WCyWEZhqQ96W019SPT4e/kiYSCK9k+Mw5Lb5XauEufBXncwz/zIF+IdlM27BGmUXarRavmydk72OrLwPU8TpfUGniFB9E29KcGnHn4tNSBhDG48CerJ3DpZDloKquDWkoPY0PRwqRl3Ms3JwY16/8JxFUo6fBqrGnsBNKiVGQUPJdIlkNf1ZcXdCGJ3WWFnXts8Tb37+/AffZMdHbb+cOj29PBGOOIGX4I18u1yyNgK8aIcgjva/jBKu1atZnK1nzSVBTsF5O4EScnvjIJ65k1BNck5FDLZV0eQq/eh3d9Vf41/SzX9qqqMnPRwAnd//cc/CewMbXm4jHvdXTY1cQx/WkqbJ7vXoajiMQajK2ppUjvPPU1wmvLpyObukzA7Ty9h2lblN2ghKrpZdSTciO3cowRsRy7KE2blhGfXYcfW0xFm67s1N+TyFgec8RWU+u44PLU1C8y2zHYmf6wIdpWVCc3dq8QCej
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZzevSgfVBvvFsRrVcXJfqfvNhd5FICK3WfJOsQS61C3Wgype/mmEPvyD3zhU?=
 =?us-ascii?Q?gpXJB3cZHj0COHuoa2V/ehUZSVTPaqFewD4bmnsXWLeLJq3cxIR+M/VLig8m?=
 =?us-ascii?Q?Qp5TimvmNcnQ6EuQ839UWaazntRxWlgu7NFL3DfF5SD+qBRlGcyMES2D9LUL?=
 =?us-ascii?Q?BcxlL84mZ9if5hyld+GKY1e7N0Gt7wuRt8TtxS80TzKXIFooxSprD0q9Hy3w?=
 =?us-ascii?Q?ZZ1pVaRFqxXaooe3ZXBU6+jM9D96kMbhgUrPZT73VDFBOgXxtCpBhLSfUSQo?=
 =?us-ascii?Q?ChfKd1C0EWsExocczRBSyjpJnJ0Lzb6mM7ghrF4x2eefLTYi4A248uFzdWpw?=
 =?us-ascii?Q?B5y/Hh11fQUQnYs3YDyJhjjUrGBfLA3eJ3znCfQVnpmGMIyhgvn8MzJvGOyC?=
 =?us-ascii?Q?h4clIZTPVk88NCEma9cQVhgbFNZxq/acWn4hlg0sCXJiAPfGl5d+iEawaFli?=
 =?us-ascii?Q?D252taGqrMHLO+9w5T1UjJbdSNrtOD1YDkzBJENGb3sSgF0XK98yJvEibQ3Y?=
 =?us-ascii?Q?p17v4ml8Zsjo66jzo6ChyWdDt4CTztnA8mdUoTpge0M9YSFkz6KbBOPICBbT?=
 =?us-ascii?Q?//jaKn05O5Tw7aNM1AOIEGUAXfuXQVUT3LUu2OKNALGowgCXifRpf8bU3975?=
 =?us-ascii?Q?H8pbZgQ8P92HIjgNVmq3/srzxPDGTciRHTCmXUQDPE3wAru0qyP+LNrCjwc3?=
 =?us-ascii?Q?LFMUG4eH9sKjfup9A7Enu1+nExmV1rIguq+GCVQPP1TDAatmtmkkkuJ+Ghjc?=
 =?us-ascii?Q?7v4zXHKO9q3C8DHRneFrAq6aEKxenRy7ns7Ad8y3XhaW/4JTNEgILPtTyuoN?=
 =?us-ascii?Q?LiGvJQj/yMLQ9IVa464ddi/e0It+3lv09XKu+I3Gk4wDTjLXoRBNqdREwgD0?=
 =?us-ascii?Q?raIt99mMxI6iTi/ptsFo0NKgXTPckMLvsWxuTvvJ1dJT7S4hkuqstwxhk7l5?=
 =?us-ascii?Q?r0TCytXgpBjrWGVDdKZ8uRH2WLbwM1dBlikk5bdYu+4akT4BKF9TthuAFoK7?=
 =?us-ascii?Q?yRUMJu5ieLc972exFCIHf3wkV2xadUTeZI+ffSVoCtX/uGKX5DpZANABAxHc?=
 =?us-ascii?Q?Btn69vuewj6UO1Smw6jpopWayV4J7nGeTxatVLkhBJ4L+bCJHusidANKGT/r?=
 =?us-ascii?Q?yC7htG5PvY/U+4wC3TuR++8sU+MtLxhyj8SphDQBdZgbVCT9KAgkblCym0+0?=
 =?us-ascii?Q?IE8AnMWQtF0VZ6PY4T7BQL4rGFVipXRQq+/iRxJ9L2JMSEghnMgfGNTnKj2x?=
 =?us-ascii?Q?JUtUtaa5mfQSd0+J3JN44227i9ibOT5RCkQcjeq4xUsQbTVju5OD7Ie0ucs2?=
 =?us-ascii?Q?lkpAnFNk/rFv1LWJ+zRMRTehRHhoTpSCqWpJ0VzqIdJzAI+R6+efdZo7fFcr?=
 =?us-ascii?Q?N/3y/qCqlQMosgG1wzOYY1VXkKpBQsfFW2GmOWQXHpyAA+yV80zR01iPbJrf?=
 =?us-ascii?Q?fb5WUAvKArY37r7U2eWevWNbn8zORqnP3qykVHSjDNBifXhyd6pZtBmsACyJ?=
 =?us-ascii?Q?Y7ASw9hbzMFcEdM47YhqLn8f2y662sXDOO0O+rpkhwfuAA8Afq7bH75DTxCd?=
 =?us-ascii?Q?w47vMVasfOUTat3ygpk7WH6idHoXblk5he92ql0l4AHj0pQ14o5yGUqC+NNZ?=
 =?us-ascii?Q?5t1Q2b0bNiuZVx1WObAkCrGVQYuFTtzVf4wOuJPh26XpT9LTaaGm+xsoJqlX?=
 =?us-ascii?Q?G3CUx9PUCpl4c74q9ZHdGCLqCHQVamG4fBaVbvNB+Cxkm5ggcfVSrghezPCp?=
 =?us-ascii?Q?9KOexFzNSw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9de9e122-4e05-4923-06f7-08df551e14f6
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:20.0902
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U8tf1kV/sUq7Y7oquxm+EpXjFqeuVpN/qdbbn2LC8ZolssQoahxhcP+eiZa6Fcl8F11dpSnOQ4POP+rgWqkJnjzdW6nA4FEbITDygOr+YHY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0P189MB0641
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252268

CompareLog: https://gitlab.gnome.org/GNOME/vte/-/compare/0.84.1...0.84.3

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../vte/0001-Add-W_EXITCODE-macro-for-non-glibc-systems.patch | 4 ++--
 meta/recipes-support/vte/{vte_0.84.1.bb =3D> vte_0.84.3.bb}     | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)
 rename meta/recipes-support/vte/{vte_0.84.1.bb =3D> vte_0.84.3.bb} (96%)

diff --git a/meta/recipes-support/vte/vte/0001-Add-W_EXITCODE-macro-for-non=
-glibc-systems.patch b/meta/recipes-support/vte/vte/0001-Add-W_EXITCODE-mac=
ro-for-non-glibc-systems.patch
index e2cff6cf764..7d04791c839 100644
--- a/meta/recipes-support/vte/vte/0001-Add-W_EXITCODE-macro-for-non-glibc-=
systems.patch
+++ b/meta/recipes-support/vte/vte/0001-Add-W_EXITCODE-macro-for-non-glibc-=
systems.patch
@@ -1,4 +1,4 @@
-From b8795dda629614cd842fcba1c4b50be759c20da4 Mon Sep 17 00:00:00 2001
+From 3c6a4629e229405331e6da8bae77e263fa1bbaa8 Mon Sep 17 00:00:00 2001
 From: Danilo Spinella <danyspin97@protonmail.com>
 Date: Thu, 21 Mar 2019 14:19:26 +0100
 Subject: [PATCH] Add W_EXITCODE macro for non-glibc systems
@@ -16,7 +16,7 @@ Signed-off-by: Andreas M=C3=BCller <schnitzeltony@gmail.c=
om>
  1 file changed, 4 insertions(+)
=20
 diff --git a/src/widget.cc b/src/widget.cc
-index b8daa5c..c357960 100644
+index 2ea7eee..db08f27 100644
 --- a/src/widget.cc
 +++ b/src/widget.cc
 @@ -16,6 +16,10 @@
diff --git a/meta/recipes-support/vte/vte_0.84.1.bb b/meta/recipes-support/=
vte/vte_0.84.3.bb
similarity index 96%
rename from meta/recipes-support/vte/vte_0.84.1.bb
rename to meta/recipes-support/vte/vte_0.84.3.bb
index 543a4c6474a..af6b16b8df6 100644
--- a/meta/recipes-support/vte/vte_0.84.1.bb
+++ b/meta/recipes-support/vte/vte_0.84.3.bb
@@ -20,7 +20,7 @@ inherit gnomebase gi-docgen features_check upstream-versi=
on-is-even gobject-intr
 SRC_URI +=3D "file://0001-Add-W_EXITCODE-macro-for-non-glibc-systems.patch=
 \
 "
=20
-SRC_URI[archive.sha256sum] =3D "aca1caa8478aebcdbb1d67897fb3511eb7601debae=
6810e16a15b6fa25f31ac8"
+SRC_URI[archive.sha256sum] =3D "eb3cfccf16d394956ab3f339115aa20b0c736ffbd2=
79daf980a660deb70f985d"
=20
 ANY_OF_DISTRO_FEATURES =3D "${GTK3DISTROFEATURES}"
=20
