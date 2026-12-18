Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.58])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11432.1797603241415543138
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 06:14:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=BMJ6CvTX;
 spf=pass (domain: est.tech, ip: 40.107.162.58, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=el3Z7KT3Jif45+OOvPtof+fJKjyuZoVzDcG7bfjHFpC7qq0EI0QJjLE5Oil3hMzrzyg6eld/JhI8VmEh+sE3Dxu7ksZWw6n6BrQtdbjTRX5/GTq49wvGA8zP25pALIwU9dfV2i7M71O+csohJlamT9RiyjdcPEkCbB4+5GpXsH6nhJbHyIpPT9cpcIajvjSjAYFb/zyZ8lCgWUmqu3dVx3SwFBaVWExritUfnKyQHLSHGXh9nm67nkrc1Z3JKTDc6BJxQud4lNvSoPYKwm3hHoPn7+ISaMwwiismfOR81hk/Nc8HNbgLOOUchQUjkCis47cZpwh5p40m6DcXzgcotw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UwOVDBVpGrYA2MLD6VUJtqhL1TzMEcY4Sp1FPIpk1S0=;
 b=p6O43ehKc6sYhZrX/c+tTiFkZLE1NK7nVAcvFKwWEaNuk22Vb6CN6hwjNs3SN3hxNghiv9dxfpF7RJ70Pl9jjU/efuoV/JjO55q1u4SbBLuiVhgYrBVNfJTAbgfBgSinfbsbmxWMRAx2jv35yrnOHeYHghBwBsKyGQD1aRvNbhfnRAeyUNwQLt26hGB6hIW2zLJkTyGLHGIFqW/JGrcXiyH2aBhT1zwKKciSp9aBvBMZbCdbC6WXUYIgcxMidF3q6gKIFMcrsYXbosZ0uZ+JprzKbszfbQaEYWSbzUhu6skdPnfok1Rkiw9XFm+4m+2hMSp3sU6Rk/In9kh0yF1hvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UwOVDBVpGrYA2MLD6VUJtqhL1TzMEcY4Sp1FPIpk1S0=;
 b=BMJ6CvTX4pUI/Q2cUUbES0QnsqCB0WDQ5hsy/5b93Ewy9m6lOVZRFuZET/9wdVz9Gq0XrXJVC+N4+Lfmk9ZFTakqgXU+O4ZeulpvtJtvzlM3DaLJJCdwH93IKon3aTMF5sAkOwScEjPmY+Nhvr1Sa464i/IbOsf+/weTSteCr65BfOauKvem8Eu9Eu45PGBqG2w7YadpTxa9u3lUtQhfsIsTIuzMwN+qUDq6cWLYalkrgWlSIolHEwxqxcbEZoipzoekInRtgASZrkstuL3P09JKd5KBxblIUwiEHpPfFnPbFK7eCX0Yskl3uN7f7cJld7cxW6NDwzD4fmAafBJK6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2602.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 14:13:57 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 14:13:57 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 2/2] apr-util: upgrade 1.6.5 -> 1.6.6
Date: Fri, 18 Dec 2026 15:13:52 +0100
Message-ID: <20261218141352.57000-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218141352.57000-1-jaipaul.cheernam@est.tech>
References: <20261218141352.57000-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8P191CA0009.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:130::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2602:EE_
X-MS-PublicTrafficType: Email
client-request-id: a2ebe3aa-1fc6-4c33-a894-2a15577f81dd
request-id: eeedaecd-c7bb-4a68-e9f6-08df5d1127e0
X-MS-Office365-Filtering-Correlation-Id: eeedaecd-c7bb-4a68-e9f6-08df5d1127e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|11063799006|56012099006|22082099003|18002099003|261022115727099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8cVJFMilN6NEckJvxiP7QrXAwdMpSqgQl9STwS+M/HkqmkEQcKUdpe/dYCTKf6ccpq0FU7BsoPv6gzBWmo5TTamsfvDw6Ml7+a0/aNVC24cJW2ZKVO0c5PC6bHVbglUl4583S4yJY60dPPv34B9bvq7FJA1FL4oRlW7JhUAAl8MrfkOOxgeKvwme9dXd2XVkinDoyFwgPg52lvYksb2KCRlMDJEqsVyOpSLldO0xCYxjOvUlewIs4x1ijGAcXfR+QN2XL0k4z8wctTt7Ts4nf40OUjl2tpvt9GJ1NKgu5miEYDk3Ai9/7ZCmjFonphsc6EZAmzXUehTs6d6XilsPIZZcoFDLh38P4r+IBg9drztOqA/DpIEaCsPNGQANoYIRNqwx5+GJXb6uVjWDsN7IMBmueBXi0NsUObFmrT6C0pwCaq6EPPMPDNEAPCQLU/bwIt+LnCeFobZSk8gkbs+G2+KcVvzSfKatbzH6B2A7L+By5Xn4ygH5yonElhULxJ4wAXcQ6MNJlAGZNeZlAqzQt+BHViFpLLC/J8y5F8Av5Q66+pPgZ2y9Bs/0IxLqKmq6EOXB/BvUh2MlJlMcnUbEzwNcuYBF8E0fp/OcQeVC/xzWLwjyKVVW762h+sdL1uVevDSOV87IZRXY1V+Q0oWQt/JkmTRsoBjqH9zPpqf2B7I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261022115727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QTQVaNDotlsOeDyjit04Rgo7puVxpNzIzRrnv/hOEoEYtAkrAHe2k5UkQo78?=
 =?us-ascii?Q?LqB2nL+RLZqlPKPeAycJcjZP/QOPZlrje1UpmuvAe1LnXCduMnhhop1Np1W7?=
 =?us-ascii?Q?FZQkvI7PFiCwfZ4U/XSoJFDGLlVa5avjCjw/ZKpuA61byfc65ea++8lJhKis?=
 =?us-ascii?Q?DvNDdlU/KsQjDBO2fapY9hfX3rJUlDJk3DUxGO0hUOJEjApr/FP2fmHWztxM?=
 =?us-ascii?Q?MuLu9nfNDXaU6KCUTp9Gnyfk8QSIS+p7IBaYOPQgkfHZTUwqoKZ3GrJ/X5+B?=
 =?us-ascii?Q?zItcmLQ/M3Yqgsu2dtK7JlsSky9PQ1Hr4LrfEdK98kh5TqSTUf0giGfgaDsP?=
 =?us-ascii?Q?NttRSXqblVu1i7pBwBHXgOqnu77Y83thm64IuJD3IQjIW3PdpCFS528ecVnj?=
 =?us-ascii?Q?uqCtut2UtmVFLhTZ1iCJKylDBmh9xqwGU4KcLHHeRmhCAT+J9syHfzVvYXTx?=
 =?us-ascii?Q?vVH3mvNr9f9TH+KN0NqOOeLn5p2n/lzfehDdM7CzAP8ugUxUMwypj8L1yqvC?=
 =?us-ascii?Q?oU5WghnsCHskvGX1QIp3O9r8XgoLrPAJ2cuGT/1ZN6iHl+xNhH/LASwxyzik?=
 =?us-ascii?Q?1lDCgf45WYqC+Mttvk+BP+0o9lLUGvfiNXjGPYU5pGot+MbSFr8uh9gEJYaQ?=
 =?us-ascii?Q?2e7weH8qi26c3WKtEzP7V9gYSF154y6JVmfMZnKrKULNGVsr9vtSKxhNnWrj?=
 =?us-ascii?Q?W7Z90uyJYS6P4Kp6lvbwqaZ2GkldhSYpPpZIHfK8DL31NZrFFtNNFPjg7Rl2?=
 =?us-ascii?Q?5neS7hES0pTAPV9zFDpt6SQnrB9vpQ6h8vW2HOjysM+k/ctXT8oFgDiKL5Ux?=
 =?us-ascii?Q?xUGQVNQygmyodmFmtlFAz1r/IYjtQ6hhuLoGNNn5LqixHfNuUDGQUjl2D8XB?=
 =?us-ascii?Q?EjvsyHlGlCa6xW4H6lBHW2EBXiwcFqs0YZaVJTSbHQJZiu/5I0g3l+ndY5Ez?=
 =?us-ascii?Q?XCgUbkPJHSeE6M2byK0W/WcSNNPGIvbKfrCWS3XeHGmH0tQUezDMS9qARb1h?=
 =?us-ascii?Q?jDrZytWKveCTN4RYCrnoLnB3776RvCNFpaGua4tjh8gvSFLMZti0ng5BqnmY?=
 =?us-ascii?Q?e+Fwdn9Z0E0Lc9c7Ax8DpbrNO5WbpP571ZcxfpotQOMv8oOKlpzg58buUdaU?=
 =?us-ascii?Q?5cHlWklGpOChDomyx/oi6xM3hZ7YnTcPfgBZJErlfiQrQI+iL8dAA+BDGoxn?=
 =?us-ascii?Q?I6CeKDvPqZDAMls/lZy2s5sZWANDEcatP0L2eUHNDbSR9uUQlbeOJr++Vsts?=
 =?us-ascii?Q?s6iM/WlrZcrFc6YlR+Z+MQGeGV0h33+/bhO4NEFqAF4ONqsQbWES8H1mxWrk?=
 =?us-ascii?Q?IUEE2VE3zquR6woGjmzSel2n4mBgl5PgyXDJXfD/3Pc1OggUdy5neDM4DLEx?=
 =?us-ascii?Q?okjSEssntvihPhyiLIy/6V34vMgywwoDAYloIX78xk3r7SaEWx3aSHPnPcfQ?=
 =?us-ascii?Q?1LrY7cA5luMZmaAPAl0WUEFYg+Kd72IT2U4ljBxxZAuv5BEMVozpui3YpH5q?=
 =?us-ascii?Q?+0XscTTEgbJl10Gll/9RwBrnpFR5GWl48eDicgIGzabJtRpXyhhSoAq7znF/?=
 =?us-ascii?Q?FRD9Jpfeg7hdSj0Ptho7whGGmTxQVB+ay2TEbzkSD9kYzCT1pfxLxQd2odtI?=
 =?us-ascii?Q?v+B9feNTtv7TAfkd8NHMKiN2GfhQJms1QL6xdrsVST3g00bwgkLNpDf7653X?=
 =?us-ascii?Q?vg6DLJJThQXc5PYDBljCPX/Sq75B2DdyZwXqa4FFu917nQ293gahJCXggPsu?=
 =?us-ascii?Q?tAh9vZ7ZMw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: eeedaecd-c7bb-4a68-e9f6-08df5d1127e0
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:13:57.5888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NrXBarmb4bmYgVfyR9np4k/aFWFhMVUpKleiodqnus0rKgwlccQqeaKnfTlay2StNkUGZOvorcyn/XpOmRFOFXXTEG6Z2yJ5fDDzYIncAE4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2602
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 14:14:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253312
Content-Type: text/plain; charset="utf-8"

Release information: [1]

Changes with APR-util 1.6.6

  *) Fix crypto/apr_passwd.c compilation errors on older systems. PR 70283.

  *) Fix crashes in apr_crypto_get_block_key_types() with default cmake bui=
lds on
     Windows. PR 70260.

core-image-ptest-apr-util: 19 passed, 0 skipped, 0 failed, before and after=
.

[1] https://github.com/apache/apr-util/blob/1.6.x/CHANGES

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../apr/{apr-util_1.6.5.bb =3D> apr-util_1.6.6.bb}                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/apr/{apr-util_1.6.5.bb =3D> apr-util_1.6.6.bb}=
 (97%)

diff --git a/meta/recipes-support/apr/apr-util_1.6.5.bb b/meta/recipes-supp=
ort/apr/apr-util_1.6.6.bb
similarity index 97%
rename from meta/recipes-support/apr/apr-util_1.6.5.bb
rename to meta/recipes-support/apr/apr-util_1.6.6.bb
index b3692b4db4..ecd8e0cd9d 100644
--- a/meta/recipes-support/apr/apr-util_1.6.5.bb
+++ b/meta/recipes-support/apr/apr-util_1.6.6.bb
@@ -14,7 +14,7 @@ SRC_URI =3D "${APACHE_MIRROR}/apr/${BPN}-${PV}.tar.gz \
            file://run-ptest \
            "
=20
-SRC_URI[sha256sum] =3D "f43a1c8c79eef497a022ec6c99dddbdf57e42001da6ccbfae2=
59631ed5aa2805"
+SRC_URI[sha256sum] =3D "acd5f38440eda830e40c4fe35c2a6b8119493cfdba9c9d73d9=
85c317beb4e4f8"
=20
 EXTRA_OECONF =3D "--with-apr=3D${STAGING_BINDIR_CROSS}/apr-1-config \
 		--without-odbc \
