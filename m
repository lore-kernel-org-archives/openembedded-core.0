Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10251.1796729221716143963
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:27:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=BVsjTfmO;
 spf=pass (domain: est.tech, ip: 52.101.65.56, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jfOJa6Y63IJYQhff5mIGmzo6le8H5F+3/pR+/Q7Kl6liTbDGwRSWWyRAxWO8XK9mRGpG4HiS8UBmMGpvHzQEf73FuMI7K1n5/PEXwXhBdB4Mt0QyWNOEFaU+/WdUgvYa1maGn1jn8x28Wt2OKp3OZgT49pRLEFNw2L8u6fTTdKJAT0NAEGkoASRJsMSGpaCl0BUfgb7Oh11sFvr+ZIdr1rdhooVy+YVZYWs+CQ3qq5Z0GYazQxFVnvJ6ywxB0Yw16r4kZQEqI21aaPCU9SvNIgPJnQ4QeNUVTbob3RinRJ6vSSRQdgDb7G6xkC8pn6IWlB4tfqaXlc1cjcr+4hXfKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HfJQ0FbjPDJwabu0RbXxyMnyfEXx4HuhvDCvzjfjhn0=;
 b=AuuLs8Y8/37OjbyzIlXzzqOnHwmZTvdcaCBWjHURuCwWm9sGwexm2ZJxbo+DeNSmuGkcFdKz79p4Z0lpP1Jn0wSWSPSpgN5ovxZXXn+BMAbzdLzl2IiLGDAzwrbSZZRaRKwng7TYcDDjW0o2idrSkxYfPcD4e8i/UfSujfu1RnDSHKWOKMyYDZJAaBQDbAymMaQNXtB4Rcz+HA2PGWHUyzQ94L3Qde5uR6OZyFXS6jic6XkRBnOoSYTTmDYZOBFkaf42rj34ror2Ui4IUH0dR6/yfjgAABz2og3T1C3TinrayL8MeQYawOYxyOAWTLAj8o5iDr85RQNKREB0tgdhWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HfJQ0FbjPDJwabu0RbXxyMnyfEXx4HuhvDCvzjfjhn0=;
 b=BVsjTfmOLfEUWznNsaFf5KvI8yc/v1o3LtBqFKN6/NKUf7fqIzlk+RWsfQ1IJTmoVHhIVQAcY8xQGnuMKZvW251APIKan1/NsMFrHrSfvSMLJ3A+36O4rWsob5aeDVr0joT/tk0Akj26XSXIcCKLyETVQEzi4+xSSz2AXWRFavHIIspXTzgDi31gii9DS8AHaBOHZgcoH9/OBtv3qVoStk0MIUOtItT7MHm3aYtfbfQuLrmYRg48PALzbbYFlGdGlim2lNo3emls1ImXj1I9QLISsCLG0c0UHh9Ax6AqPzu+w3QV8Kv3mPb+Gm+p6C0FrZlr8sjb6d+9zfnrWmgvIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI6PPF313629B4C.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec
 2026 11:26:58 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:58 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 29/30] libical: Fix bdb PACKAGECONFIG option name
Date: Tue,  8 Dec 2026 12:25:59 +0100
Message-ID: <20261208112600.18869-30-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LN2PEPF000202BD.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5b4) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI6PPF313629B4C:EE_
X-MS-PublicTrafficType: Email
client-request-id: a128d74f-6221-4a7a-856c-f92ceb1e2800
request-id: 87c24a3c-8ec1-4c5c-6ffd-08df551e2b88
X-MS-Office365-Filtering-Correlation-Id: 87c24a3c-8ec1-4c5c-6ffd-08df551e2b88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|10067099003|56012099006|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: TgrfvaxxrDMLXfcfeSUKtO1Q9N8DNTjVqhVY+npCYaet3z/nihaoSuhwe4I87KuwMKZlubkjQLcT1U5Qq4/6ibVgxaL8b7ur75EtoccxwalE/vfmqRIOYMOKR4VKqzUnAfApTd4RDf5zCQaZoAX60DX+dbw2VcTbbUn1GccRrkXYryKNtlkzSM/BwHMvd5oa7eTA7ur3j4Mbw3oNrnmsOMA1t5GebJSWAe7I4O4YrcRU8j1gxRe1FBcxV7wUHWMMfzmjU3Qy+SbVqFX2FSG9gvzrwFEbIEV3NIvpG4zLATW9p9iieuMr6QL0FG131awecbE6ZsRhig51QUVquAhDQJulFbTzfAkQKmCKYzxzkzvJ558ptWvoAKK7uPuEEDeqxK6DKLpm8vzbEGsu8iELZHGHs2Uqidd9ZCjCBnj4fLt6L0BiRneoH6xUjUpnDmrUHs+kDUddQ3khkbNVM9jMGe4Kr6ynog5V1ffLqVwXqmVJqDyCU246QhfDby3Y8zzBvfRloivcnEAF7z316oUmJ+Zo/lBOtpG3tZM0WZ0UtOQ/B3xmTJv7D9NNcW2PuYwLbzukYEW3QesJVTfyDwIYj1e+Fuwjz1qnzSshRd+se2dc6iE67uA9YYpzor/oijdTYGN5Uen6XiB5GnSwsAUGq/BSdTPkiTGREMKh4TTX39o=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(10067099003)(56012099006)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aK9GSShohOkoZ7sCN8ya29bhcFk4abcjky57NlSmyz93GCA8Oc2pqEHf98iI?=
 =?us-ascii?Q?TW4QJyzQU8fLU/4sfqTzWKJIklsKIwbtwpGZoZlw7ubTS4t6o3/PPpBxQw/R?=
 =?us-ascii?Q?UZj2n8pkhaquyQNihJPhDamZpy+bDtXrV0s8t2VIouA0a0bBUA91AlfyYfBC?=
 =?us-ascii?Q?uzLDSyHriNGKU8O2rdKdDYCw/MiVKwwzrmPW3rcc0Vrr02uUp6RcVPVJqGPp?=
 =?us-ascii?Q?lKPs8EkeYNIGx3sjYVoN5L9s8AORA7AvggAk43L0OMtsBYtxDtKRbpGN9vmg?=
 =?us-ascii?Q?RfgCUKQUR4yUAarWVhjry6VLx+83Uyk4r0TBIrkKvtYiob44A2neB4tEAkY3?=
 =?us-ascii?Q?JII28i+jyvwUVCeTaoRk/XQEhel0GMCG4ZsXo/yWeTtWJOnXvx/7LvQgU199?=
 =?us-ascii?Q?w+UucRJbokZZlrhuP68PVD6Q0TibUljcSdGiL43yi5pvN/L4hXD2HUG4MSWK?=
 =?us-ascii?Q?V1TCB+bCEhC+xfhQsECgz/iTTxdoh7j5dEfipeTG1oAqZZJVws0iaz5sfEXI?=
 =?us-ascii?Q?y3oL/FEr4QVnvJ+HkRTumYN5xR+t7jGXLtdI/+U2Z4fLghQhmDhqA5ZSNyD0?=
 =?us-ascii?Q?C5Dejr28+0Tkk27P3wjxeJtMkbdKzu6AUGKxRiu6Q3jXK8qGB1TkRfpHfiIs?=
 =?us-ascii?Q?cw+hwhQW5R75PD2CkyqsWJBg701ZmjepcwptgzzK706pBUCkjbetX8CTaOLK?=
 =?us-ascii?Q?3l3+3SRLI5KtE51YzOSVf0EhIC8MfMfojmDNLVeq00HAHQbyDTBb5sR+uo91?=
 =?us-ascii?Q?jmEl/MUSeLc9BUE2fJSihO9C0qlfVigFiV3clmjDe0f7LTKORJz3d/Hzzl5M?=
 =?us-ascii?Q?61h6yo3bPx+OR6HjraEY5N9NDhBPLUxfOvPAcpts8pI+LW/lwzNT/juHV6Vx?=
 =?us-ascii?Q?n5Qk2TgtOAWv2J4dsIJHF4CMarXKDhYQlEU6yrMZAjSEK9PCoWh3Nl19ITFp?=
 =?us-ascii?Q?d23DxE9AhR+y/0vnWrAaDgDicfwNKAhVFIXx7hXF6SBnDEH+7B0MklBG0iDu?=
 =?us-ascii?Q?6z/qkK/45aBWKpm4leEoUoRWYFflVytFRZRWbpVmink/U0JoQ70C7cJ+BxxC?=
 =?us-ascii?Q?9Do2YQvVdjokKowZLWTZlMRRiu79s4WIyMTeFl3dp0sMPU5bA+7HXGAtDw8C?=
 =?us-ascii?Q?AHBxVkYFOtQmY37/3owZXW41+fiAUIF3zxyMr6/2bl1VevXAjcPfrzF44u1c?=
 =?us-ascii?Q?+N135GPiLOGwsRYiGUietVbQhNXO5am3rDrsnEsg0zOgZxTVqAUbHpn4XLmY?=
 =?us-ascii?Q?WjOy2ihAmM4Gr3kwE4h06M71aRXUgs9PdJcsFbsuDD9HJB8HD2zN4GkTmoYU?=
 =?us-ascii?Q?5bT9192BEiDeuhxFpVLHQ/4R5cAsvLET0I9z9uhWz2IVLHNjeZ1zDLiue0oa?=
 =?us-ascii?Q?PPvE2E6oxW69jqswWv0uZw1ghBVJxOksJLLCzcQ7qF99i3VKj/bSBrwLkGlO?=
 =?us-ascii?Q?wd9AP/owzBJtddFctL8DNM8h9kd1SHzS44BXgMtqxJtDoHJ8cN8LcFKUffTh?=
 =?us-ascii?Q?QXI0BVEXGsymrzfXkqtU5XkqfpcvuLgCCMAtCtfe/vkJxdSnuUZ1SuSI86cu?=
 =?us-ascii?Q?zq2SZqOJjdYhUUwk7fCS0OwIUfAYdv4H486QmyGU+GtPVA0CStBmRmaTJqTm?=
 =?us-ascii?Q?3tu6EPVtCF6Na/OlMh5page99UlRDx9ORkT+duOHrsOf+kQFdGmcyxSUVWlD?=
 =?us-ascii?Q?f/8Vn+gYLtZpEtCepzCcjWf9Khxtcd0p80fggsc/TgIgk12dRh2sxnHHExBJ?=
 =?us-ascii?Q?N5R4wr2Mwg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 87c24a3c-8ec1-4c5c-6ffd-08df551e2b88
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:57.9392
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f1ClExIZLsCNjH9tBG1akqJJAXqW+CovW0DRsRSEYwStsymmAhKo28W0k1APbVovLhLDGlRWxoCMISW870b1Lw5CXYIFWWNhKjr+9u+oeYY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPF313629B4C
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:27:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252288
Content-Type: text/plain; charset="utf-8"

libical uses find_package(BerkeleyDB), so the BDB variable was ignored.

Tested: no unused-variable warning, installed files are identical.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/libical/libical_4.0.9.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-support/libical/libical_4.0.9.bb b/meta/recipes-s=
upport/libical/libical_4.0.9.bb
index f0ba3e6c478..ca8c129da85 100644
--- a/meta/recipes-support/libical/libical_4.0.9.bb
+++ b/meta/recipes-support/libical/libical_4.0.9.bb
@@ -19,7 +19,7 @@ DEPENDS +=3D "libical-native"
=20
 PACKAGECONFIG ??=3D "icu glib \
                    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'intros=
pection vala', '', d)}"
-PACKAGECONFIG[bdb] =3D ",-DCMAKE_DISABLE_FIND_PACKAGE_BDB=3DTrue,db"
+PACKAGECONFIG[bdb] =3D ",-DCMAKE_DISABLE_FIND_PACKAGE_BerkeleyDB=3DTrue,db=
"
 PACKAGECONFIG[glib] =3D "-DLIBICAL_GLIB=3DTrue,-DLIBICAL_GLIB=3DFalse,glib=
-2.0-native libxml2-native glib-2.0 libxml2"
 # ICU is used for RSCALE (RFC7529) support
 PACKAGECONFIG[icu] =3D ",-DCMAKE_DISABLE_FIND_PACKAGE_ICU=3DTrue,icu"
