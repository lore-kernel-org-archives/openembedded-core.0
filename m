Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14279.1796141144694034587
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:05:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=PQ20rh+h;
 spf=pass (domain: est.tech, ip: 40.107.159.31, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IcDa4MQKwKGXeBVkbppw3hwbA5GevwIOMevZeL12rE+D51neodQU+119zWy9tCNiCEoQj5PPxCt1f+iG/ET7xB8Fq1FhHla4GF5ypYJltLwXxRAXohoLwXoLXMgjAvZzszVNUyedjUACCXL/9n81DcViQReWfDFsG/8SEG+B9iQr7I5WRYTMoPvY1GQ8194FICwlxQXmSxMYKfPoOh5+dxmovzYrT0eo96Vxr0+8OOB5lWsGpfNTeDC/44sEb2DStg3FfOv/EPLAmId9DiYnGA1NJoaEYC+ghBEFTmkU6qAOok+FYMmEN1YORpK5woFpeOECPdq20JD8KndGnV6Y5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IQV9S1wWcomZFSjusi09HpRKSqL+RItxZr45/T/8H1o=;
 b=HrThXEH995YzuQfnlUFrvDfxndhFf0xfQGFTf7tmb5xA5HJMqUBIOG0dmUIOLso1BaqlwCwbODO60Jo/rV2gCplSMXKNOcpeQuryMuPHSQh0MUmWKnRm+oWO0/bLDHq1Of4WbbGDZkDwq0Cs6wcAIBiqDdIufm6NOrd1ZTHwP3VYTaUfD/YnwRjYb7aRONhPcoff8KswSvWNAZVlUj/amr1kRK9HZZbYkqK33XUK1PqQsij4GCObpxxDu6PhT9b7jVntYh3Ek2M/Dq1KcVOMVEM/pYMPaqYgkbr/oN1NcMU22yVl4Z2BU8A3HMQJgYyCdkjUjDNEr/LgeLK9lETWtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IQV9S1wWcomZFSjusi09HpRKSqL+RItxZr45/T/8H1o=;
 b=PQ20rh+haoVDl8ckWyWJZ7ajJZ1J1Q1D3nj6K6oXxTHIJ1Ws5iW2Vaq/NtyzjQqCG69LR7Fb6zKFb9eKbmW5+KFbHTzbtOYnL2bOQjLGRJ95JUWjbR5S5NhXjf5rx4tddBSGois5g+yHMN/DtcEtigBE5QBNwfEIXo7cpF/k7X04ZAUBZhXNEzccSrgZioEffPYBiIJVDZAZCHI/PIJLPUfb3TPoGCgfe9cVHsnRYg3276Anr/9jfTjMc5/AWbs+C0z0CratKDD4SINB3wyx3ExvP+kkuPPmFJIml4PWYJw1h9XnZdzwsJJ0V8l5oiOyTwPLpy+My3gK3aFxRWmzKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB2292.EURP189.PROD.OUTLOOK.COM (2603:10a6:150:97::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:05:38 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 16:05:38 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] openssl: Upgrade 4.1.0 -> 4.1.1
Date: Tue,  1 Dec 2026 17:05:36 +0100
Message-ID: <20261201160536.56539-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0539.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:319::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB2292:EE_
X-MS-Office365-Filtering-Correlation-Id: 14826bef-6cb7-4fb3-9a15-08df4fc4f0a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026121527099003|261022113327099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Lbby9K6dSHZ1dsPylaLXvj1LDNR7DX/rcsCbjL5FufDz2DwiG+zhvNRXer5eX9t8PP2oDrSzifSAPlne9WyYQzPXzEiWTsq+lX5/Aq3rZQPRWTUv87wnTvo/pKZw9+yHipzB2FdObKtR9yT4JFSxuTF8JxXSFWXWmDKS1YxuyGbvBif6TulTYFDSAnXt4wX9NUdp8g5s7taqY2CNpd44PHeTZ0T0ZPcPQ0So6FV2IUYZa8naXlcugoQ8rvjipWyHKGZLYmNcpk0B9j/LK7qVvEze9e6JmhMrZvid3N8PtF855N3VRb4MJCahLdsFJKXt46CGTRzPSvwMN5Yr5QbE9rYYhPfVpUXT75g5cWUcaaGCbHnZhvMwI2tZoidvIP3Y3uo5cYUMqqZWlyl3nNkb/44o+Je4FylvFfkORTBkfQS0rdf5fg9iJmgV0jDY6coo5fYQdK0dyjuad23hSwapRtunIKEF9L41DXc2NNa2+YB8Hts2c2AOQ8DfUA+Ux6MZpSL9uit76Kny/wZXHQ93dvtXsV2PcSMYWFPyzygvBgUm/GGA7Vwpw5BxcjQn0HitqEosKi0VwaZyZAl7YfKwudoUH5hYaqBgH3xmC8yYRmFetAdr1XPsxXINtt/JdVss14KEcXf4ts/OrODbWPUR3YAj7l5N6n0DFMnZVwbt5BA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022113327099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?87J7JiAFCPmixHpD1OGX9je2yVJHPbiejeLK7qShW3fWzeXowu0EL7uPR1ZW?=
 =?us-ascii?Q?+FTccV0zzumb8Sa1vnPkSMChMqHvAuY8lUlomDgpE17tbFvu0b22tzSELISp?=
 =?us-ascii?Q?WeF5xc5f4TMZLigp0Mg2eEkJqXI57n6NCXul2wQrqlN+6Mtj8U2J8AwzW65i?=
 =?us-ascii?Q?HxhBD5yX880mdMMdXlkXi3CjHmTCW9MOJ4SC2/KDzwab4/vjwYg4Fn+7ZYTI?=
 =?us-ascii?Q?lyAJ1kWrG6BMMUFqykjPoUF/oic0e4CiLT6coqNY8DWYph+m/8O7+BilEc1G?=
 =?us-ascii?Q?iVgbK63vH9/M4ilSsxnia7nPhxziKMea51q6ZIRjWpQflj5Pu17m80PViGAo?=
 =?us-ascii?Q?c3R13McNpQ/fNBaLjxxTnakAaJEUXBJkxhYsij5M71jQC1twYF9eA7TNhM9i?=
 =?us-ascii?Q?24CK14krujEPaIxw9TR+Ks4LONzgyoxho+wjTZfaWILaGJd0TXBff1gGX43j?=
 =?us-ascii?Q?YFkU4++JKwoBQRQEz+HzWFoyVFN3x1E2uLIlcDTf5dlnr/zw/y3sIRMlNoBr?=
 =?us-ascii?Q?XjE2HtO+JmZMO7dJnhiAVmcLna3FZr4av1ZlB7thGNvRYIRx/FdCG7RDw9GI?=
 =?us-ascii?Q?J6gyPbcobQfwit2CxDQe5u6kRgOAPvo5bSYFWtuf9PV6Vp9bZlEIk0d/ep0h?=
 =?us-ascii?Q?8YY0009uXLJTUQBy14e6is0R21DQ8HnKSGDCYB1xhPEtD1U1z6rBzyvcd93y?=
 =?us-ascii?Q?2DJEaofqwrWV2tvAFY5NNLghX95t+KNvIxtiLROqccZwT7mlRX/Fh5bGbGIx?=
 =?us-ascii?Q?IYjq6zdvj3BSk62/7LRmxFe3wk25NBqxKnIdz0Yd0TwfcOWEAfiFknYfz/2C?=
 =?us-ascii?Q?0Lry4jVGvlPMwm1AtErmpnhkHjkPLWzERI13yqNS4aJ67roOnIkapnttzUF8?=
 =?us-ascii?Q?f/G2VreZojpGmx9PpXHb1gog7Oatou/vwDFxgoTwZ8xjNwPBMM/iKYls8rQH?=
 =?us-ascii?Q?fuKr6lE+S2evCb0M8xqMDbj3dyCDfpbngbJ2Awbkz+ZiApQKs68SXeGPzIyn?=
 =?us-ascii?Q?kYBjs24fpl20dRHoLlmfUnYhVND/56IO9kRGlw4wkEV4HWlPWmCv8y0HWYyk?=
 =?us-ascii?Q?tpQ3jQkl4+8fZZqGk4iHESe22wdVXGprMJPcs5Z780EA61SQcYOC57LYyhRx?=
 =?us-ascii?Q?0R4WS4fYRHe9Y6i0SCVHg1oLx2483UuX18s3onC/J4m07zlKTrFNcL6nx/Ta?=
 =?us-ascii?Q?ORfJw2fT9vqY6jdDhVzV8WdJzl1B0uQbW6M0rKgLfHt3qpWH73EK7XYnOqKp?=
 =?us-ascii?Q?vXYWeUyVg0rYqz+7kSHUXFewCwBveMqscX9R3NG/6leFh22d39Hpd+hsnX4p?=
 =?us-ascii?Q?ZP8fEMGbLwmtceuCtluRJpKUBci+YXoWg850c1SGJgrQmoY/R8S2cNkoP4PL?=
 =?us-ascii?Q?PaAZidfyFM8IC9bGghTZYGcswqyDa7NzgBbVymx9oy6jBhbBt8PIyuXvKVxQ?=
 =?us-ascii?Q?uUN72dmb6XVDNcTCkNxNKzoZp9IkD4pPHLrVwJtb8wS33yqFvMcgLB9EZIyA?=
 =?us-ascii?Q?Kaflw2CjFytjTUERXynGPnssf2sEqpT1+VCXQ4cCMHjjhikjjHzfFA7PRlme?=
 =?us-ascii?Q?uHvETXmGdd2V3aPPkdEMz6uvbkVELCG8932eCJfMUo+Q2BQAZGiy3iRY5PMh?=
 =?us-ascii?Q?0GFLqQOnnUpZHwsnu6nWa30r0Nb7YAJ+UzpK0GSm56XxknCcm0VWSwG4iyxf?=
 =?us-ascii?Q?4GS3jfZ6cbnLHnTSET9YwuFbuPtf67LxwRWZh55anHycUIlJjdKbBcFLeM0g?=
 =?us-ascii?Q?vIz3m4f68w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 14826bef-6cb7-4fb3-9a15-08df4fc4f0a3
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:05:38.0741
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xnx9be4qqMlOvLTYUv8rQTGVb+8x06F3+OMthDBichx3QsxMAOtuIUxBuAgU91CM1sp5GMwTNVqVuz2OENDbvlA3JnMwOOaRwN6Jt5xeeRA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2292
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:05:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251747
Content-Type: text/plain; charset="utf-8"

Release Notes: https://github.com/openssl/openssl/blob/openssl-4.1.1/NEWS.m=
d#major-changes-between-openssl-410-and-openssl-411-1-dec-2026

OpenSSL 4.1.1 is a security patch release.  The most severe CVE fixed
in this release is Moderate.

This release incorporates the following bug fixes and mitigations:

  * Fixed ECH server name verification bypass after `HelloRetryRequest`.
    ([CVE-2026-120665])

  * Fixed heap buffer overflow when re-encoding cached ASN.1 items above
    `INT_MAX`.
    ([CVE-2026-120667])

  * Fixed unbounded memory growth in ECH transcript buffer from repeated
    `ClientHello`s.
    ([CVE-2026-123780])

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

  * Fixed handling of incoming DTLS 1.3 `KeyUpdate` messages with respect
    to outstanding messages (such as `KeyUpdate`, `NewSessionTicket`,
    or `CertificateRequest`), resolves
    [#32878, a 4.1.0 known issue](https://github.com/openssl/openssl/issues=
/32878).

  * Fixed handling of a receiving an `ACK` of the first sent flight before =
receiving
    the first flight in DTLS 1.3, resolves
    [#33242, a 4.1.0 known issue](https://github.com/openssl/openssl/issues=
/33242).

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../openssl/0001-Configure-do-not-tweak-mips-cflags.patch   | 2 +-
 ...ildinfo-strip-sysroot-and-debug-prefix-map-from-co.patch | 6 +++---
 .../openssl/{openssl_4.1.0.bb =3D> openssl_4.1.1.bb}          | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)
 rename meta/recipes-connectivity/openssl/{openssl_4.1.0.bb =3D> openssl_4.=
1.1.bb} (99%)

diff --git a/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-no=
t-tweak-mips-cflags.patch b/meta/recipes-connectivity/openssl/openssl/0001-=
Configure-do-not-tweak-mips-cflags.patch
index 2991082a5f..cd8e7fd4d5 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak=
-mips-cflags.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak=
-mips-cflags.patch
@@ -1,4 +1,4 @@
-From 89d2702e00b0826fded82b06a9866e0fe7380540 Mon Sep 17 00:00:00 2001
+From 06f5a0b3da90da284f7157b07931969eb580a08d Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Tue, 30 May 2023 09:11:27 -0700
 Subject: [PATCH] Configure: do not tweak mips cflags
diff --git a/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip=
-sysroot-and-debug-prefix-map-from-co.patch b/meta/recipes-connectivity/ope=
nssl/openssl/0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-co.patc=
h
index 04f46a3d3e..50c394f0b1 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroo=
t-and-debug-prefix-map-from-co.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroo=
t-and-debug-prefix-map-from-co.patch
@@ -1,4 +1,4 @@
-From 4df92463252f8f0695db0143d3a26566a1736b2c Mon Sep 17 00:00:00 2001
+From 277140430fd22fb62affe5d9675f963685765463 Mon Sep 17 00:00:00 2001
 From: =3D?UTF-8?q?Martin=3D20Hundeb=3DC3=3DB8ll?=3D <martin@geanix.com>
 Date: Tue, 6 Nov 2018 14:50:47 +0100
 Subject: [PATCH] buildinfo: strip sysroot and debug-prefix-map from compil=
er
@@ -34,10 +34,10 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  2 files changed, 16 insertions(+), 2 deletions(-)
=20
 diff --git a/Configurations/unix-Makefile.tmpl b/Configurations/unix-Makef=
ile.tmpl
-index f8a5b16..807439f 100644
+index e10d424..9d09eb0 100644
 --- a/Configurations/unix-Makefile.tmpl
 +++ b/Configurations/unix-Makefile.tmpl
-@@ -532,13 +532,27 @@ BIN_EX_LIBS=3D$(CNF_EX_LIBS) $(EX_LIBS)
+@@ -568,13 +568,27 @@ BIN_EX_LIBS=3D$(CNF_EX_LIBS) $(EX_LIBS)
  CMOCKA_LIBS=3D{- $config{cmocka_libs} // '' -}
  DETOURS_LIBS=3D{- $config{detours_libs} // '' -}
 =20
diff --git a/meta/recipes-connectivity/openssl/openssl_4.1.0.bb b/meta/reci=
pes-connectivity/openssl/openssl_4.1.1.bb
similarity index 99%
rename from meta/recipes-connectivity/openssl/openssl_4.1.0.bb
rename to meta/recipes-connectivity/openssl/openssl_4.1.1.bb
index a7a4bec874..8023ddb549 100644
--- a/meta/recipes-connectivity/openssl/openssl_4.1.0.bb
+++ b/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
@@ -17,7 +17,7 @@ SRC_URI:append:class-nativesdk =3D " \
            file://environment.d-openssl.sh \
            "
=20
-SRC_URI[sha256sum] =3D "50c17baf54cb008f6ce42d50deb4b28050a1aad711636cabd4=
b241c7e90cc2fd"
+SRC_URI[sha256sum] =3D "cb6a1080edd2f71fd0cf785d57df479fe67998aa166151f407=
cb50e50db8fc62"
=20
 inherit lib_package multilib_header ptest perlnative manpages
=20
