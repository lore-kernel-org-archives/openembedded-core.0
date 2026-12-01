Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14205.1796140943724733919
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:02:24 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=0LcPanJ0;
 spf=pass (domain: est.tech, ip: 40.107.159.56, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gphlN43HMXN6+RCxrlojxP9LbbL2z84KM/NKfMy1g0YdvlBho2cRMUmVI7tYk6aoiWlmkOuB+yqUdYv7Ka2MvLcvd5I3napvF+QNlA6FJR/EQa+adHqg5RFrrUkHiXad4ddkdNnfezYovg8kBE0bE/rl1zkgQURe+czdtmjjtauxN8+LBS3ZT+aXUUR3DmWG8bONioZ5I0B3in5VIaPzJf2enjGxz2LOp+ExmduSltPs/ocMqRosH0RSryrHPiU42p4jl3ReHep55cjnLaOALooef9M57l9k37OJJLkwXKI8zZCuTjNxIlT6jk1RMD6f7MzcLGuzfApeZ1hBjAFbCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tyLNm69Hf3wW1UpkIdRHz23EgWepxHUihK/HsoHgWIo=;
 b=AigMCge6Wizd6inb7uyQ92jN0Gx8gCwfmKSxRNEA7RDqcPD9eJa+f8FJH4U3jC0liWv7IJ7Xr273ozohZPNv+UaKokjee66B7+PEVgzIKUGOtcXhuF2n9aBVIu7CsfabUGoSQLdl9DeCyr9FsfgHOCWCQL0jbhRfJpVx0TnAmETsxh76x5mYpBk3ZXz4rllB1WuHMwdRnAx4qNYkKjT6UESJgR0m8LVJXlyomphDdlMPTFBU0lDRcmir6xJG66IJsDDlRCrcYuWvEmPoWgaJuf5coy1FRZeTtGesSgOqFhkXMe90aB8AhGIWDQaGNDLoKoqgvht1Ejfy3fqT201quw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tyLNm69Hf3wW1UpkIdRHz23EgWepxHUihK/HsoHgWIo=;
 b=0LcPanJ02vd/EFP8l8zIn0pWXG3IX7FfbeyGQ06QGdwh88B1pKS+/n5GOWFIbnr/9kxYmG5BBVV+/CFb2LhsjrAaUzsrME5Kvk5TkaZAvq3hHgUEAfoiPIxcUgFY32YDCbOLAkTa12ENHDskln4IMGKOTD48poT5SHYAlooveNei/YjuDSMcGiKcxlbaq0cbJ6FetREypEA3u9qy9Ibf2SrlCa37nnb+89dpdA/IWLtR2AHMrGt3Sx5LGkc1q5LrozVbk1plbudVqlyREJoyFZZNQHvOafrwQqYB8hJNMUSWs6bQAVVXxDDjAeMeNRDOreIgrbJz0c2T+ACNFHyWhQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB2833.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 1 Dec 2026
 16:02:17 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 16:02:17 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH] openssl: upgrade 3.5.9 -> 3.5.10
Date: Tue,  1 Dec 2026 17:02:15 +0100
Message-ID: <20261201160215.56484-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0206.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a5::13) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB2833:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2bd1a5e1-b6a5-4849-8b13-89ac11da417c
request-id: 81110a1d-dff2-46cc-4c91-08df4fc478f0
X-MS-Office365-Filtering-Correlation-Id: 81110a1d-dff2-46cc-4c91-08df4fc478f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|260925021911599003|56012099006|11063799006|260925021311599003|10067099003|260925022911599003|261009223027099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261022113327099003|261021121427099003|261022075727099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: X/vm5eGA82M0iDrlkj2n86pWqzdx2yX9ZYEnBjYwIN80tNkegwJH+w0RQ31U1KgAIHB5BCXUnDkXkbbfKhGUdkrktRuuoBHnhX7FQ05IIOn64lt+WuY537aLehanJvkGgFfcUuC1eQG/CE0w7mD+uEpxePVkPpptBHwu7ycCIZOcZ4ZpkapOWTcnLSvaNJQ7QakPBEOOTrPRcga6cr/7y1aeCnhjjU7hCHSMDqysaC7OEwjrELRb4xeu1DkFx88rJlpP221z6OydPl/xxMFj1DeDkkfKj+jiutKWAJjwrfD1vVVbfjeLCD3s96hU0AYPk3qMi9KKZScuVzFZnw9EfwmqObEuyHTy97X62TioaA7XNkVhiLjyJAwFZb0CxkfHEvupAHm5TGvzjESXUOuG0gNuYVD8+qVPlW0B4VGe3tMy/Q+Gd7Os+JSqsnhwi5Mp6moFvM2K0GflfiaTOE61TbWeGZTMV+4tvobfzBFv2dbXJ+QmQ8sEMYf5mEyDO/Tpx+9BZfOPZqne3YnOLHVTORxAqgJ0nufOtHkyHHn+IG1Zar6wzoOLWthuw9Ffc1PcF5J32oKriC4BOFf/EOfEUXGv6zYad8dO15VyOd6z67SpNgpoH2OAPj03M5ofOn2YQ9g3K0abawjeAXDzxIdPDa4uI9cE/MddZdvYTFyrMTM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(260925021911599003)(56012099006)(11063799006)(260925021311599003)(10067099003)(260925022911599003)(261009223027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EmHy4JRtsLpd2k6jLNmHYNSr3ar9I5sHVOqfr0+CVn2JqGBtNuj8y8niR10S?=
 =?us-ascii?Q?AaCXSJyT3gu6+JBf6AYVfcT2vCP82k/gXyUOWW7gRar9O9j3//v2hFNFRzOX?=
 =?us-ascii?Q?z9jAxPDQn/m99kZxux89j5gnktlXcLDhankMUaoCiHT0L7qhz15n7n7NNVpR?=
 =?us-ascii?Q?Gz9pXtsF2xTSxrZOQNtyq0mcKKAlBX6I4q0z55p49/SMaRprcE7QfYxeiD1t?=
 =?us-ascii?Q?5zE2oXW2ujxjmOy/cz3uop7nC6MJG/aG34eA8hMYECeTBp8jA2ekiQuPvCud?=
 =?us-ascii?Q?jpS7D7AkDXueUxffYkoR4HO5uckm4wGNROIsqy0dzUhDPXjntYmUYdYbt1nK?=
 =?us-ascii?Q?GrsFLwcmNhcvy/t1gVL5d22fxPH+FsAo1IfBd1FS954yj58/Jm1S0XVAqHGN?=
 =?us-ascii?Q?m3VRGQ1OpkwwR8+j2WEVgT6Lgc4xN96AnzLkPlK0mgDWbSSrG3RCIAZnfH3Q?=
 =?us-ascii?Q?vlIjBE+Jm1jwLfeeiZKL7QAFM9/0Q56O37CE2cbrMoYwazHTiompdwoclAX0?=
 =?us-ascii?Q?mhS5/+ePCobyp99mRF3ZOqQfzg7n6mTtVFacZMXtZT6GXUJo6SAOiq5tTWp7?=
 =?us-ascii?Q?9HybUFkAY+UdTeaBdijjzi+Z7TqSaJF0d2EK2i4tWqcgWGJcVoSA1sb1Ly/y?=
 =?us-ascii?Q?pM5uN5uBW2mpJl3dOLezkTvjUfUeeavtDfx+BHtGRZe0uoGiW6GyDQkFsSnO?=
 =?us-ascii?Q?l2TYa3KdevGlBsckf6of39Ll9xYM16t2Kein4t9rI2vlpLuEyqercrgG0TLj?=
 =?us-ascii?Q?YOYe2Rtsm/Or9jjjC0S+GlJnGQmNGrwLY8lw0tCfhrmjB3Y80ubwBUoryULJ?=
 =?us-ascii?Q?H0Fngq5hsqW1tD+CPWTy+q3ySDed8W9C6DIqWytswsxZIpW9mimMO/8EGu+5?=
 =?us-ascii?Q?q17vBJYcfHD/m+lCiuZeMqmokbGgpjxl1eDkbSz3+T7758e/gtS/yIK11ZIq?=
 =?us-ascii?Q?1ixwEsKtd2WZkS4SPhPx9qMTrbvFQkXo5qYLEf6BgUbR+O/mNX8EeDMy0dh+?=
 =?us-ascii?Q?FOvd+r6WmkJvnS8N/+b2hBoo9uyoXnt+TF3XIk3lflpupUAZ26WZHwPqMEKg?=
 =?us-ascii?Q?WDqzdV/vyNE944nVZ6+cpQ2toeR0jpu7yYFv/OMB9JQbaTtQMAnN2PoRXr+e?=
 =?us-ascii?Q?lqUdmCP/HMTosb8Qji6GIGVV0JmAUl8Ye5B1NkzSOwhA+3C5sK18fsROgaxA?=
 =?us-ascii?Q?GMWnLdgt79uwS5Jy85LJPsAzxvq0WdLmT+uzSXFGCU3gtaRt1a/L5YXIJ0/R?=
 =?us-ascii?Q?XcRkAq+XCNmb3Th0P8ZYnMjTPAdHcPCPgxw8Tu/yeX/DcdFM1YcCxOVVyaOn?=
 =?us-ascii?Q?6i0mlluVrA+qDfJ5DrM77lcbxpE/8CtTKYUN5bsIjfRTu5cNlEXXYkdJgw9N?=
 =?us-ascii?Q?rENupKAObFtfZmrU5wJdQBmZbndmTUBWiPAuH/d66vzMD1wKAvC/I/y5VhOQ?=
 =?us-ascii?Q?8l/XtKSu6eDjOLHxYaod49iLGBBdLEPKWUsMcSvpIlaojWR0TJwmFXXMtRbE?=
 =?us-ascii?Q?X26TJj06s9NVkpknyGKtnd8A4FCWohl+Ul06Jl5KihOsPsJFexou/+TMEMdG?=
 =?us-ascii?Q?Xr6sPmcvjieR6icwpGRWC68bKj3ylb81WBhykJQX4EHeW1H4/MUgpLiNQ+p0?=
 =?us-ascii?Q?mjGwieawNAhcFmL0ft9hjBhX8mrDS14dwN8QnkE2JbP55dtu+89y3oJmIoqv?=
 =?us-ascii?Q?l1EbsVAfw3Y8MLZaAiUCCMbsekqzr6WOLmhdqO8zeYMJOT963+Ujd42Yn2mB?=
 =?us-ascii?Q?7SjklpHilg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 81110a1d-dff2-46cc-4c91-08df4fc478f0
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:02:17.2659
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xmcQKAAox1Wi8SmjJMDa0Nuj/nmj4ysD2C+3yJExDo6ojxQ26lg2U55Y/g1uLG9oxoAFcz9sws79H04fvpnYopeRD7oEKCeY8mfkYn88Yxo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2833
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:02:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251746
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
index a74c79303f..8f138aaeae 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake-histor=
y-reporting-when-test-fails.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-Added-handshake-histor=
y-reporting-when-test-fails.patch
@@ -1,4 +1,4 @@
-From 5ba65051fea0513db0d997f0ab7cafb9826ed74a Mon Sep 17 00:00:00 2001
+From 4af8ffc05829432938007f1b66f21a0692d6761b Mon Sep 17 00:00:00 2001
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
index cd8906df67..767312c3cc 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak=
-mips-cflags.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-Configure-do-not-tweak=
-mips-cflags.patch
@@ -1,4 +1,4 @@
-From 0377f0d5b5c1079e3b9a80881f4dcc891cbe9f9a Mon Sep 17 00:00:00 2001
+From ee4807b47ac78d2d160090d2fd9a64d1e9d2df63 Mon Sep 17 00:00:00 2001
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
index bfbfedbd67..bf6532d58c 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroo=
t-and-debug-prefix-map-from-co.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-buildinfo-strip-sysroo=
t-and-debug-prefix-map-from-co.patch
@@ -1,4 +1,4 @@
-From 5985253f2c9025d7c127443a3a9938946f80c2a1 Mon Sep 17 00:00:00 2001
+From 0568f949bb16aa8688de4682ccf3b73de0cbd1b5 Mon Sep 17 00:00:00 2001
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
index f6eb28069a..334d25e648 100644
--- a/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cwm-test-=
timeout.patch
+++ b/meta/recipes-connectivity/openssl/openssl/0001-extend-check_cwm-test-=
timeout.patch
@@ -1,4 +1,4 @@
-From c7000672296f4c367341aa3415f26c4d9f5e4749 Mon Sep 17 00:00:00 2001
+From fdc0e77d700e63cb438a10b79c29afaddd05f646 Mon Sep 17 00:00:00 2001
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
index ef806d0d98..c0562ba321 100644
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
