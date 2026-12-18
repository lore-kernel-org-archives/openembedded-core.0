Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.38])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6019.1797579073280259115
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 23:31:13 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=QGaY4tTy;
 spf=pass (domain: est.tech, ip: 52.101.83.38, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N3/wgaiz5lpw2XI6Rf8s2DaNZKrwfEx9mlyQ1P1YBt9YPHwV5UISHlaHWLbYBHnTOZeMQuQPE3SP0yX4A+g80d3PR23pF4tOI54dTKGQiAwSMmey0QSYt7BwzYUdPQm0wFkIbjrrYApyZG1ObzafOWV1aqdTHrDZisVECZdO4IVgI5q/CmZqiOT3b/zj7XGBNwGntBegxLmOvs4leVldTn9xchpwiq88rHug70lSvYeWnnciT/6TWgk75rKBMp5y2JuE4isxTwt/iSFsbAF8NJvfEFLTrankrZYsJKq5a7Sj/8Tn4BFWaXrrIeWo8an41DAdA1Cb3ZETX87hS4tPQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9z+wednnLWtRQUdpWMbLnf6Q+kXT6ZAyxtrDHxjynw0=;
 b=m6IzZP5Rf4lpGoXDEC9zymmYBhk6tFaqP1h745kYF9LmGcDuXYBwt2bI6ozhCFqucPKrXpB2vyAQGwOSzNmt2VrQYjWfx0e4erqOgK1s3MxjXLhPicuy/2xU+3jPpX/2B4k/11LkNgUWy3Udur6QLbqXiTD8GJMZiqrYhRU+jcRm+GuLiqboKOETMAHYlDew3+1++IA0dhuw29VFcdDWHQx8W3gU7xxGW30ztHZFK9FRJRdm6JbaB/bwEDXkb3DaUeoLQGlcB6FBZ5EZ8wtcLSjkkLGv6Ha0chmVoVC446XN2OeRKti3trfDU184vjW8lmcH+aF+DU3c0oVWx4ICXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9z+wednnLWtRQUdpWMbLnf6Q+kXT6ZAyxtrDHxjynw0=;
 b=QGaY4tTy9rrMLdYkEoAWFGNDdimdPQ8K2snn4jDrIB/TEXezW25CXYwlCC2vePAzwObFUJH0zxWqFChWDL9SmOK8+uPEVkrpZYKdvn77Rx4qclrQPR34LHaKBJPddBB+PigcTPoEyunrLVnkjkfwUNU55p0+QDq9SaFxmftOHHSp8fxu6ttG7gkoRXRoscvh1O/gJ0uiDD1htiZIch3hx0AmGad6/mLpNbzDK/keOow5pp/g/X/3ToAxNIHMgnccvdtNupCyfRDAm98AnCtSApoqabjM+pUj7I5zQrKZNcjp/vaUzewxE6G56OrYuN7krZCnfSde/sMRQDk37xlmCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2614.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 07:31:09 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 07:31:09 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] libgcrypt: use ptest-skip-executable to skip bench-slope
Date: Fri, 18 Dec 2026 08:31:04 +0100
Message-ID: <20261218073105.50167-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218073105.50167-1-jaipaul.cheernam@est.tech>
References: <20261218073105.50167-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0691.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:37b::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2614:EE_
X-MS-PublicTrafficType: Email
client-request-id: 926586c7-d3c8-49e8-9b3b-c3a72e0b6f40
request-id: 0dc14bdb-f805-412e-a06d-08df5cd8e258
X-MS-Office365-Filtering-Correlation-Id: 0dc14bdb-f805-412e-a06d-08df5cd8e258
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|56012099006|11063799006|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261022115727099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ioTS6KeRrqDWym/f8o1X3pPYdcF3OOjm0ZzMxJ75NzCTIOqNOmy0u7jCLYYtRZyjRPRGtAeL0qrZbN6nOuTA98FvoyXUxg4Y8T4A+9F69lH6XTI4h4rLMiwO5zhaghUErBIKQQFsT32I3QC8L2YLHs+h/R2UmDV+Fu7s/B2CuHAx1D+lekDX/CNOIJm2520vtdc61VcSIzXSrOX8RQqt4wfVzw+QnPw0ybhAa6+Q4OMoESVPaF0vQBgpH1j4MS67Iy7kG/k9PoxU7qQ2mKkZU1NksEW3vb9hPW1XuTXKXewmGOcPcxDCiAxnq/2XHHArBQaAyky1EsFl4Fy6mR3kIOqJuq/C8zShvVWUXXnMrOMKbhuvNuD2VHHM53BttDZrw34CzUliErb/GmohSiasyZH6ChJB015cX85B+3OyKuBjsfgfJQfhjveUzLywo+N2QY98SKLPxUom0Vo6YfHnGdE+ryVZvxADnUE2Ic0XgwK77WGoXsWnwAVmrdhReAM4/Ir/CRC/DFwOwUOTtEJHZ3GdUdg7tlLJYQUSK106jJi1O5hO5+1by5wNklEWWsI5whEu1CVDSJg2v/b2KHSuM9A89PGhRhSTk+2O57LYxTHByUrvFYKmmWo23vV2ZBNOCb/DS94KKLsB2Tf62mibMgQe659iDn+iYN9xHuBAUwc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(56012099006)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022115727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?svAqg/CfhUwCW8GEOzjO2W+bGkFKxPJpT9xZ0tpVaKB0w5fWFyAc/UszZC8z?=
 =?us-ascii?Q?O8dWI2jxG9zuVuffS3QOy4PE9E2BCp2AfAsHij2D81Xv+16siWAu3UITEMhF?=
 =?us-ascii?Q?h2DRgA2nrKZ+vnQDzfIDEKrC1R4ioX5XMAUVMjE4xEpmyyzhnConLVBPzmyB?=
 =?us-ascii?Q?P6ltVFVm5qDWC7SakpAwLCTAAQxJ1PlUsCT/IEunwIJ87wWBFjcBCrwPdC0B?=
 =?us-ascii?Q?Zw1DixeiWnorxGZePjfF5pJ/fK+TW/TaTKTN908CMhyRGIP3i0s89QpDAHXx?=
 =?us-ascii?Q?9NgDpbc+EUtW/6RT+3VnWfurfkMuqyK8lsvYlCA3lXVne7NKMtbd0fJt8+GB?=
 =?us-ascii?Q?VrkMUx1C7dfRTptCEA+DMATu7lHZcpNBxMZaAflvxlOcwn2KoPtvj1QQqVtF?=
 =?us-ascii?Q?abiyLWdXQYH7JCjF5MXH+1eh0dM4R5pDFsCDZGnNERkAHTN1A9evBgeishh3?=
 =?us-ascii?Q?PXCaVMgcziEo797b3788Nxdnt3DM5jTL2gO1W3hlqhkV3LemxUqxnGo0Tskv?=
 =?us-ascii?Q?H1rThOahK8Fs+O3DEkU7jEGYWiYe/5uQkelOKFn2jtWKCB4HsB/o7KmxLWac?=
 =?us-ascii?Q?3gwJ9X92m/+3sL1DNC1aXuUDaTSKC4+vUEYYTBl4Y2mCltHcvIjvhw4uIPm5?=
 =?us-ascii?Q?uQX31l1iU6rDcxJc5vW4fbb405DJiUKQU+AL/kSK+SO7bq7UNsInyqqP2rmZ?=
 =?us-ascii?Q?Bsmc8qJUcd8Bg8GM2A0bzdWj/6mBrW6XsQpz42Xu7qQsyW5tzAUGJLCbO1Hs?=
 =?us-ascii?Q?ftMEklEJrL6hH+ERpji4ng1mYF4XwqoRX7ZPDqJ6E/JKtymBxfZ45Sov4Mof?=
 =?us-ascii?Q?aY8ZtU+tMk26o1gU/8dDvfGV44edUTT9JI7GehDDC3WVCG/rFUZMzO9Vf+Uw?=
 =?us-ascii?Q?2Hi6WQAC+/axS7Zj7/FiCupGLzLVJg9rT3gZ0b9U2Z7bwbFDMTDcrKz9newJ?=
 =?us-ascii?Q?618Nn8Le3jfKIcikSrlLnZq4qBsQHviSVrh5sQs6vUd3UUbm9WcA9rik1gDa?=
 =?us-ascii?Q?Ro6JKZhiKF6ibtDo9frw881Xn1ESVvnPf+lNeH4j4VweT2sW7UrzCj84XnRV?=
 =?us-ascii?Q?Lf646ddRM+Vc3bDqvtImcok5+twnQFR77fm+pvm9J+YyRN7V3paUJwR7e64J?=
 =?us-ascii?Q?ard9j73KYxQK6RWhlEDFzDk5UuJJCdOPQeD8jN4d5cKilKyqeKQC2hSRMzhF?=
 =?us-ascii?Q?WzyLIpHwRjcAKkKG7S++vTDvBoTTUZfguKVNoZzt0/DSYgHnzqhhllQ+x62H?=
 =?us-ascii?Q?pQ3cdEQHn0feXVm3Iv8r+CUo6Vtis0Yxpk3f2alCUu/t9653bbFKT2iLYwBu?=
 =?us-ascii?Q?nQxWpGrPB3smhrrrLNGH59w1wVQZ+lLwP27uZeMxUF4hRDUxLkNe5pJ72EXd?=
 =?us-ascii?Q?EBiWowa8DzKtDAonkSYJ95tQD7mzepECqRDbxSAai98CEFVBHATNNDIVEkGM?=
 =?us-ascii?Q?oHe4vEzI4Rmm8lx/0YqFxBPYPQzoJSlX6XGDNyrjUlZU6TqdiFx0grKA6PQ5?=
 =?us-ascii?Q?p4XR0ziTOVV5lbgWZulZgEKpDE5RNfMUXaMop7lCg0l148HF3RXDx/f1R135?=
 =?us-ascii?Q?eo6WyH8GYpATQ5EclHzKJN5PcB3mPhck2PmXeAJsQZ6YwSeZlBgdG3z+/yX+?=
 =?us-ascii?Q?c0YfImaUu6Wuzx4/whlksov0Nz0dqUBM6BbZ1k9Rr+aG2G5Umphl1ltdHk6P?=
 =?us-ascii?Q?bAC4tZB1FIC2xW9MQ6WQbfwL0LpFGq9N1CpRX8IFjoaKz0XJbOQIXc+IdR81?=
 =?us-ascii?Q?r6UgzRm7zg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dc14bdb-f805-412e-a06d-08df5cd8e258
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:31:09.1290
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WrPI6TaHmFkaNeGrZVCmBx3m9teV6UgQgxOBOHoARfiLcsUP4MJFxI35c7gdmFvH+s+NTDVAhXDZWAyEZyXY+Dr6X9ki5NDMo5jcdZzNqBU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2614
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:31:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253263
Content-Type: text/plain; charset="utf-8"

core-image-ptest-libgcrypt: 34 passed, 2 skipped, 0 failed before;
34 passed, 3 skipped, 0 failed after:
  bench-slope: skipped by PTEST_SKIP_EXECUTABLE: Aborts intermittently on t=
he autobuilder
  SKIP: bench-slope

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../libgcrypt/files/no-bench-slope.patch      | 28 -------------------
 .../libgcrypt/libgcrypt_1.12.5.bb             |  5 ++--
 2 files changed, 3 insertions(+), 30 deletions(-)
 delete mode 100644 meta/recipes-support/libgcrypt/files/no-bench-slope.pat=
ch

diff --git a/meta/recipes-support/libgcrypt/files/no-bench-slope.patch b/me=
ta/recipes-support/libgcrypt/files/no-bench-slope.patch
deleted file mode 100644
index 541a8b59e96..00000000000
--- a/meta/recipes-support/libgcrypt/files/no-bench-slope.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 2a523c303f3a8abd3fde8bd8f3f0fb0ff66092d0 Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@arm.com>
-Date: Fri, 9 Sep 2022 11:13:37 +0100
-Subject: [PATCH] libgcrypt: disable bench-slope test case
-
-The bench-slope test appears to be aborting fairly frequently, which cause=
s
-failures on the autobuilder.
-
-Until this has been root-caused, disable the test.
-
-Upstream-Status: Inappropriate
-Signed-off-by: Ross Burton <ross.burton@arm.com>
----
- tests/testdrv.c | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/tests/testdrv.c b/tests/testdrv.c
-index 6aa6f1c..2a89b4d 100644
---- a/tests/testdrv.c
-+++ b/tests/testdrv.c
-@@ -83,7 +83,6 @@ static struct {
-    { "t-sntrup761" },
-    { "t-kem"       },
-    { "benchmark"   },
--   { "bench-slope" },
-    { "hashtest-6g", "hashtest", "--hugeblock --gigs 6 SHA1 SHA256 SHA512 =
"
-                                                      "SHA3-512 SM3 BLAKE2=
S_256 "
-                                                      "BLAKE2B_512 CRC32 "
diff --git a/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb b/meta/reci=
pes-support/libgcrypt/libgcrypt_1.12.5.bb
index 4842d0af7d9..632f706a25b 100644
--- a/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
+++ b/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
@@ -23,14 +23,15 @@ SRC_URI =3D "${GNUPG_MIRROR}/libgcrypt/libgcrypt-${PV}.=
tar.bz2 \
            file://0004-tests-Makefile.am-fix-undefined-reference-to-pthrea=
d.patch \
            file://0001-tests-Fix-link-errors-for-t-thread-local.patch \
            file://no-native-gpg-error.patch \
-           file://no-bench-slope.patch \
            file://run-ptest \
            "
 SRC_URI[sha256sum] =3D "e44f3071bd66b6b06b7982af42bef28001984f7ea240f9fa74=
b575202686cbdd"
=20
 BINCONFIG =3D "${bindir}/libgcrypt-config"
=20
-inherit autotools texinfo binconfig-disabled pkgconfig ptest upstream-stab=
le-release-point
+inherit autotools texinfo binconfig-disabled pkgconfig ptest ptest-skip-ex=
ecutable upstream-stable-release-point
+
+PTEST_SKIP_EXECUTABLE[bench-slope] =3D "Aborts intermittently on the autob=
uilder"
=20
 require recipes-support/gnupg/drop-unknown-suffix.inc
=20
