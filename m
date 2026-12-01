Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.61])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14771.1796141255468543078
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:07:36 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=uv/YICvj;
 spf=pass (domain: est.tech, ip: 52.101.72.61, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uXrScTPcp5mdH6OiNE1JqRMTnkXx89EdmjtI944kVeVkU3aVYpJLgSbpUitq5ifAtodLp88EPwi91VLB8Hfkre6oHNujnH2khXpC3/wekjo9LXDfZ/K9zXYeaMJDqloGI7SETtDVHladWYYB227d2+qfCRK7tJH/eCzKCXD9/nOJAW207eLwtqe+8k9W1DNSztDZ+O5hes681wQnQLR5pWt5wJLol8Geo1sh2nN3F8V6l4va3sRdWEdax22YnQ6Hyle9WKHJgK7HzTPnxikG6oZzm8UFVxMSOGVZlrQGEn8xYrqFadpxtbW05aXuouTOTxBCcT1ZF7gWBxAsYZSYxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XcEQcyocbHQFHgl2CjZQwg+m5rSz9mi0uLrLjrAvFQ4=;
 b=D3UtAAjlslefvGfxOvfRIUEbpcxh20VkV50bq53yryEiPcZ41GdKVn2BActbIoLw78vA971ktO2AgQVDdixodm4aMdMqb/HB10ua6GQKZvmYwXNQi/uCo3va+nbBmgxGxzZgarLM7I762N16ovvwRSq250+oka/oaQlSfQjI9K8t1B/476X9jyfelp+ry8m1xuvtMNQgorDtkS6dzd8Cte61qACrYQmuLTa7e+4DsDa8lrXgtAgznYEVEEhG1FMaNWoAhj+AaKAgQ52lqmvhvbnTr+VAtrJRMo7FmzKtE2RQz9qB+LbPXyyWzPI3WF0bOYWrbIjLG0QN30SiQx/dTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XcEQcyocbHQFHgl2CjZQwg+m5rSz9mi0uLrLjrAvFQ4=;
 b=uv/YICvjGlg+ktnjbxVOl6Tg6/DpFzwbPxW+FkH+sJeh+CYeiN/OhIBFfGFp6tKXr3Q/Lej9HcO6rzz0CrykyzKpNclm1J94d0QCAjBMTYWzaTyAtXxAhoFoo5T49Vcpw8r0Wzr7IorBcSuGxHBgPkdnLYOhgHAKAGToTWpktm9ohLU1OnFzrL6UmfkFQkgqwSLkfNfUGc6wdKUV6D+XtFaDwYuXs9pfkRQn1u6Vhmg6cPQW4YCAGiC91E9yYbKg2ZpFqNSo+DbmMpVOI/m+IDnW6LP2S3kyFnhQwsw2a3l5X6WEQ48znNIC9zNL4To0wcLWxUGud0uC1aGPefUROA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB2292.EURP189.PROD.OUTLOOK.COM (2603:10a6:150:97::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:07:31 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 16:07:31 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [wrynose][PATCH] openssl: upgrade 3.5.9 -> 3.5.10
Date: Tue,  1 Dec 2026 17:07:29 +0100
Message-ID: <20261201160729.56575-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0306.eurprd04.prod.outlook.com
 (2603:10a6:10:2b5::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB2292:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ae40b58-f04e-4271-5b48-08df4fc5342c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261022113327099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: EjjsG+AoAGfx3t3zBvAocmC8oX04zqo9RidIkXFbIOEU3PA7vo7XjLm7/34d+8V37s/NsKX5O4t1y/MqiygmiC/OUqbKr0oO0wHutrmWXKYBq0f4CqQU30o7L7GDd09zhjYANtCuYdngFHiD0kMEqId4gBGJYRP9VqXLvNbD2czitNq8b5dUSimPGtwpokqFn0+1bg7lm11R9B3e0L+U0Xl/yPWKX+vcJzumQHJTufVMNT9cEmgnR9vlIP8caSHkFesQdu6OOt4KHdDAxn+Ujy4Wp23bMzwocYjoIImTSt860UOmFjraURGloJ6eCFVE+m1Np+9NrS977GtYYKCCne2YR6g7aU3aXUq5lXgaYq6OSqLX3CJ0ygdy0ubqtYVS336zCSNoiTX+tZ/n8Qcsn7aDHFv85f+54EkBkv42uV3F0ZRAHe68LoctMSGSvg9Xat1xQ3F1ZUtum0ccUTDG2nBHc9VT0yCgxeFm0NA9MHUxmYWCl9/FcB+jE7Mdc+9ucvU2cOCmiHjJpsERs2dVYIoYazCKlnq4JyTt0/QE7yvpBHaJ6l5d7DGi8T6vuep/PBeSNRLJAUT9V1EULzrZhjTDIxEmroUUyhNDL85QNsVc/0ylPzjbBNlYIuUmE3DlQ+hkPA5rr9nmaL1Xbn+DDfEc4AjTuh9tmpjQ0zv6z6k=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261022113327099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cuYoTh7dm+UUGdcS4SlvXtWypP/zHTUH7p8+//xPLIcF63e37CgEd+Jr5Rot?=
 =?us-ascii?Q?BIsqnLGq7zhPSgRtsXzxXTEu9grulEm48hVLjEsaC2V3BGA2frdywLHY20XG?=
 =?us-ascii?Q?EKX0fe7dh/2JEUVD0dY+wdbjYVgIPubgllNOUqEE39xYsEzrMSiEEP5NSouM?=
 =?us-ascii?Q?9RVvODisgxnwDJReh92w55sNYj6+l5vchxuh2b/HFefh/PtEcyjRVztI/nV6?=
 =?us-ascii?Q?Q5re2DF0HbXVN77DsAMlWyUmzTxo7B/SUndVQj1L1OP2RYvkj/QfV3M7SToi?=
 =?us-ascii?Q?Dg5bAjcS200g9RWHhaGYzA7s12SgAch6z2u3Dt0I9zTZL2JGieUhV0ECtoyN?=
 =?us-ascii?Q?sc+bihYhDu6ygfJ0C0cDVUxAA48WRzY+tQonXb/hY3ghkhCRfV3OMLOtX70W?=
 =?us-ascii?Q?k+JOqNfYw6Qxlal5v6wlb6NVjQfCQO7bE/P08ZBh7HTygqXIvvKcK5KRPQOP?=
 =?us-ascii?Q?oTFBt17X4pykfDXy/yVfqHeyd3kOtjMOHN0IPw6O0keSvLDugPz3/ZN6HSdw?=
 =?us-ascii?Q?F9dPQfexj7os8pLjy2BkWbB+56p8puKCUB1h4mxgenrJLxbvFPjKfCSOxqaj?=
 =?us-ascii?Q?M+B1opXs4hsW7rudG1kBNMaV5H9Xf9Lu0ItCvxZQjiBYwktX13hR0irikurm?=
 =?us-ascii?Q?ZUoKc+q2nydSU/BN/CfLRPmnWaRKW4XmO5sczoqSy+ssqnjha5xi1x5qx692?=
 =?us-ascii?Q?btKt3SAzVxbtk5mrdCE7fYGNPVXbDdcCQh0ZDVuB326nMuo1JOU/t8n/0CfR?=
 =?us-ascii?Q?emkSyQeXVtXvUTmyqKNGL3XcQI0V1oODbJoWO9tMJrVmyCW8OeM7AoUVvwJL?=
 =?us-ascii?Q?XcTENkxYe6ftUc+srZ/Pq2IIoA8AS357CuihTFeAuRQgMfqLI8PTMo/JS3fF?=
 =?us-ascii?Q?wIokqsLrpg5phRSxtR2ggb56RASZTXx5egCfHAun9v9UUc64okXnK8XL+wqS?=
 =?us-ascii?Q?hmuDf6Leuo6VbUpHxo6TbMsNwbTGo5GyTYd05j0D7kGGN2CxTXpqGR5NEb9x?=
 =?us-ascii?Q?nUOfITJGVrl2KooxfA2NbnV2fszsNP0hf1Kn3kxARM5wgSgmZzlodzhUbGtx?=
 =?us-ascii?Q?wgWU0gU6b1uCi7Q/Y7tC1MCsOYCkKqCjFv3BMk0xokz8jtTyiAKkNLhJwJUJ?=
 =?us-ascii?Q?eQo3OnWeXqsvDxw7bdWO/PHSfqe+JQlBZeJiKLUg4bAIVXfqmNh5pE/fJHch?=
 =?us-ascii?Q?EPEmtDlNseBbg8XAgaAaSlK5BPjx0paR2cxbOeglROle+w3VL7IAz8sVkF8W?=
 =?us-ascii?Q?wFXwtB0EqBizUwExjHNeVyuTZaIf4mhUGjt1hs6lIO4EXEPfEHFZGLgDptpv?=
 =?us-ascii?Q?OQBTXiTAlMV61OLh+GWAcDi3VukfLmg6Xd31VTJ89gEENPRld/aFLQi87Ped?=
 =?us-ascii?Q?CM0riZe5YQ4hgaDpQuhvTwWWkyvlwhaWTs4mVJUNXY523FOYgQXaRLKbjJ6c?=
 =?us-ascii?Q?XLUiZbhbVxIKceq+xo54UDPCKCybeOX3TLt8ZGlNN4E23cuID3yyHW4/+uzr?=
 =?us-ascii?Q?snnBn8xkw0SEiBreyLzXc3CDMXZ7q6lRIdPCBM6eFYKTtjcwlqjRgVMt6PF6?=
 =?us-ascii?Q?Mw+uKCHNFmHHS5RgP3AYf4BI0+f9nZqur6r5liX0FrNZz06izSLY0uN++kxU?=
 =?us-ascii?Q?O6JfBtWftyATID7Fh5U1S0+1yPE/g5ODIwPdV+guOMpPdm/DvJFhw0bPXxu3?=
 =?us-ascii?Q?SqdxTYSUCPc7A4MXT1D6hRNRDCFr5FEyb37QeHJE79jmjxio/4M2J/DfG9dB?=
 =?us-ascii?Q?Aft9eevuVA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ae40b58-f04e-4271-5b48-08df4fc5342c
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:07:31.4282
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MpZk69f2CEfkZmuBDR4z/4YDimW97TrgIcONHq4/uL93ZISFKR5lI1NcYDq92ldkUsD715X/pJ535MOWz6HYc86YjvxNe55vI2mwTrX1NU8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2292
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:07:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251748
Content-Type: text/plain; charset="utf-8"

Release information: [1]

OpenSSL 3.5.10 is a security patch release.  The most severe CVE fixed
in this release is Low.

This release incorporates the following bug fixes and mitigations:

  * Fixed out-of-bounds read in TLS 1.3 key-share processing with Suite B f=
lag.
    ([CVE-2026-35190])

  * Fixed unbounded out-of-order fragment reassembly in QUIC streams.
    ([CVE-2026-84785])

  * Fixed possible NULL dereference in non-SMTP DANE clients.
    ([CVE-2026-84786])

  * Fixed use of uninitialized stack data in QUIC automated peer detection.
    ([CVE-2026-88822])

  * Fixed AES-GCM-SIV AAD forgery after a zero-length incremental AAD updat=
e.
    ([CVE-2026-88823])

  * Fixed use-after-free on retransmitted QUIC `CRYPTO` frames.
    ([CVE-2026-95691])

  * Fixed out-of-bounds read and incorrect IV length handling in AES-GCM-SI=
V.
    ([CVE-2026-95692])

  * Fixed use-after-free in `PEM_X509_INFO_read_bio_ex()` on stack append
    failure.
    ([CVE-2026-107493])

  * Fixed unbounded QUIC `RETIRE_CONNECTION_ID` frame sending queue.
    ([CVE-2026-107494])

  * Fixed infinite loop in `CMS_encrypt()` with an EC group order of 1.
    ([CVE-2026-107496])

  * Fixed AES-SIV silently ignoring Additional Authenticated Data supplied
    after plaintext.
    ([CVE-2026-120666])

  * Fixed relative CRL distribution point names rebuilt per CRL in X.509
    verification.
    ([CVE-2026-121482])

  * Fixed unbounded memory retention in QUIC server for rejected streams.
    ([CVE-2026-124709])

[1] https://github.com/openssl/openssl/releases/tag/openssl-3.5.10

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...andshake-history-reporting-when-test-fails.patch | 13 +++++--------
 .../0001-Configure-do-not-tweak-mips-cflags.patch   |  4 ++--
 ...strip-sysroot-and-debug-prefix-map-from-co.patch |  7 +++----
 .../0001-extend-check_cwm-test-timeout.patch        |  4 ++--
 .../openssl/{openssl_3.5.9.bb =3D> openssl_3.5.10.bb} |  2 +-
 5 files changed, 13 insertions(+), 17 deletions(-)
 rename meta/recipes-connectivity/openssl/{openssl_3.5.9.bb =3D> openssl_3.=
5.10.bb} (99%)

diff --git a/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake=
-history-reporting-when-test-fails.patch b/meta/recipes-connectivity/openss=
l/openssl/0001-Added-handshake-history-reporting-when-test-fails.patch
index a74c79303f..bf0de1b38a 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake-histor=
y-reporting-when-test-fails.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake-histor=
y-reporting-when-test-fails.patch
@@ -1,4 +1,4 @@
-From 5ba65051fea0513db0d997f0ab7cafb9826ed74a Mon Sep 17 00:00:00 2001
+From 7666c9200edb3b729e1ddd2346c6be7d5b95269b Mon Sep 17 00:00:00 2001
 From: William Lyu <William.Lyu@windriver.com>
 Date: Fri, 20 Oct 2023 16:22:37 -0400
 Subject: [PATCH] Added handshake history reporting when test fails
@@ -13,7 +13,7 @@ Signed-off-by: William Lyu <William.Lyu@windriver.com>
  3 files changed, 217 insertions(+), 33 deletions(-)
=20
 diff --git a/test/helpers/handshake.c b/test/helpers/handshake.c
-index f611b3a..5703b48 100644
+index 39de431..27f3cb7 100644
 --- a/test/helpers/handshake.c
 +++ b/test/helpers/handshake.c
 @@ -25,6 +25,102 @@
@@ -195,7 +195,7 @@ index f611b3a..5703b48 100644
          case HANDSHAKE_SUCCESS:
              client_turn_count =3D 0;
 diff --git a/test/helpers/handshake.h b/test/helpers/handshake.h
-index 78b03f9..b9967c2 100644
+index 7cf654f..b4459d7 100644
 --- a/test/helpers/handshake.h
 +++ b/test/helpers/handshake.h
 @@ -1,5 +1,5 @@
@@ -300,7 +300,7 @@ index 78b03f9..b9967c2 100644
 +
  #endif /* OSSL_TEST_HANDSHAKE_HELPER_H */
 diff --git a/test/ssl_test.c b/test/ssl_test.c
-index ea60851..9d6b093 100644
+index 27b4415..64a13c0 100644
 --- a/test/ssl_test.c
 +++ b/test/ssl_test.c
 @@ -26,6 +26,44 @@ static OSSL_LIB_CTX *libctx =3D NULL;
@@ -360,7 +360,4 @@ index ea60851..9d6b093 100644
 +
      return ret;
  }
-
---
-2.25.1
-
+=20
diff --git a/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-no=
t-tweak-mips-cflags.patch b/meta/recipes-connectivity/openssl/openssl/0001-=
Configure-do-not-tweak-mips-cflags.patch
index cd8906df67..042617e78d 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak=
-mips-cflags.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak=
-mips-cflags.patch
@@ -1,4 +1,4 @@
-From 0377f0d5b5c1079e3b9a80881f4dcc891cbe9f9a Mon Sep 17 00:00:00 2001
+From bab4bbf3f2247ed35e3e30981314064741865779 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Tue, 30 May 2023 09:11:27 -0700
 Subject: [PATCH] Configure: do not tweak mips cflags
@@ -17,7 +17,7 @@ Signed-off-by: Tim Orling <tim.orling@konsulko.com>
  1 file changed, 10 deletions(-)
=20
 diff --git a/Configure b/Configure
-index fff97bd..5ee54c1 100755
+index 1b020fa..5d98d19 100755
 --- a/Configure
 +++ b/Configure
 @@ -1557,16 +1557,6 @@ if ($target =3D~ /^mingw/ && `$config{CC} --target-=
help 2>&1` =3D~ m/-mno-cygwin/m)
diff --git a/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip=
-sysroot-and-debug-prefix-map-from-co.patch b/meta/recipes-connectivity/ope=
nssl/openssl/0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-co.patc=
h
index bfbfedbd67..231364aaf6 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroo=
t-and-debug-prefix-map-from-co.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroo=
t-and-debug-prefix-map-from-co.patch
@@ -1,4 +1,4 @@
-From 5985253f2c9025d7c127443a3a9938946f80c2a1 Mon Sep 17 00:00:00 2001
+From 175ca6bab206b883d1294f8a47298e0e5d352c1a Mon Sep 17 00:00:00 2001
 From: =3D?UTF-8?q?Martin=3D20Hundeb=3DC3=3DB8ll?=3D <martin@geanix.com>
 Date: Tue, 6 Nov 2018 14:50:47 +0100
 Subject: [PATCH] buildinfo: strip sysroot and debug-prefix-map from compil=
er
@@ -28,14 +28,13 @@ Signed-off-by: Kai Kang <kai.kang@windriver.com>
 Update to fix buildpaths qa issue for '-ffile-prefix-map'.
=20
 Signed-off-by: Khem Raj <raj.khem@gmail.com>
-
 ---
  Configurations/unix-Makefile.tmpl | 16 +++++++++++++++-
  crypto/build.info                 |  2 +-
  2 files changed, 16 insertions(+), 2 deletions(-)
=20
 diff --git a/Configurations/unix-Makefile.tmpl b/Configurations/unix-Makef=
ile.tmpl
-index 09303c4..011bda1 100644
+index 5bf397e..1609656 100644
 --- a/Configurations/unix-Makefile.tmpl
 +++ b/Configurations/unix-Makefile.tmpl
 @@ -514,13 +514,27 @@ BIN_LDFLAGS=3D{- join(' ', $target{bin_lflags} || ()=
,
@@ -68,7 +67,7 @@ index 09303c4..011bda1 100644
 =20
  # For x86 assembler: Set PROCESSOR to 386 if you want to support
 diff --git a/crypto/build.info b/crypto/build.info
-index aee5c46..95c9577 100644
+index 058bcc5..52636bb 100644
 --- a/crypto/build.info
 +++ b/crypto/build.info
 @@ -115,7 +115,7 @@ DEFINE[../libcrypto]=3D$UPLINKDEF
diff --git a/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cw=
m-test-timeout.patch b/meta/recipes-connectivity/openssl/openssl/0001-exten=
d-check_cwm-test-timeout.patch
index f6eb28069a..eabe26f401 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cwm-test-=
timeout.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cwm-test-=
timeout.patch
@@ -1,4 +1,4 @@
-From c7000672296f4c367341aa3415f26c4d9f5e4749 Mon Sep 17 00:00:00 2001
+From f5a6075178e0a8c1165466eb59570c9c6affeb46 Mon Sep 17 00:00:00 2001
 From: Gyorgy Sarvari <skandigraun@gmail.com>
 Date: Thu, 23 Oct 2025 11:24:36 +0200
 Subject: [PATCH] extend check_cwm test timeout
@@ -15,7 +15,7 @@ Signed-off-by: Gyorgy Sarvari <skandigraun@gmail.com>
  1 file changed, 5 insertions(+)
=20
 diff --git a/test/radix/main.c b/test/radix/main.c
-index 4a1e886a71..39f8c61ef9 100644
+index 0f3dc11..d925639 100644
 --- a/test/radix/main.c
 +++ b/test/radix/main.c
 @@ -25,6 +25,11 @@ static int test_script(int idx)
diff --git a/meta/recipes-connectivity/openssl/openssl_3.5.9.bb b/meta/reci=
pes-connectivity/openssl/openssl_3.5.10.bb
similarity index 99%
rename from meta/recipes-connectivity/openssl/openssl_3.5.9.bb
rename to meta/recipes-connectivity/openssl/openssl_3.5.10.bb
index 06e25a6158..717be4358a 100644
--- a/meta/recipes-connectivity/openssl/openssl_3.5.9.bb
+++ b/meta/recipes-connectivity/openssl/openssl_3.5.10.bb
@@ -19,7 +19,7 @@ SRC_URI:append:class-nativesdk =3D " \
            file://environment.d-openssl.sh \
            "
=20
-SRC_URI[sha256sum] =3D "603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb=
24c670f1eb859a"
+SRC_URI[sha256sum] =3D "809c73022dfbda5dc7c6c6908cb838d59cbbace61c02f4e6b5=
cbf0b3c456ca03"
=20
 inherit lib_package multilib_header multilib_script ptest perlnative manpa=
ges
 MULTILIB_SCRIPTS =3D "${PN}-bin:${bindir}/c_rehash"
