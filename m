Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9128.1796985574817441671
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:39:35 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=vRtXcmbK;
 spf=pass (domain: est.tech, ip: 40.107.130.4, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=viGHa27aHopdMyoYhBQZnQD6gIOtCq7w7tVMoKU9syPVqV2HdRDXjDtcwgxKmcRQddB7D2wpPrASs77SYSDYmeHLhEoRlaYODpCk8BA/vZ1GxN0UPhcWBuiBklTTDf/EAJAx7J6fG19DZtvjn2/w4tNS8sLz4eIT9cq2U5q3eBZEjejCqjDB0EEarezPR6o0eS6ANzgz4pDedJiIhvODiajkqNDigD2BJTZqZpkErOpXqjTrLlirkCM1IoLkQKOrvJD1hdVzxf9qBBlFV2pvF2r+87r3Ra3z+yPYn7xjjIbZHBcTAjiBk0dhnHTludrIgmJ4r1LNKB7MPOP5AP65Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wxjDtLp6cDcbl+R9NqsBefBWCDNQDtQkXnzT3wA+0xU=;
 b=jJOGyrPB5ysvDMxvPqKiS+mKNnsQzQAmK4MQRJ/mOt0H1nYRVL+dmfj5AOS5jP3DqnAlVfGMhPaa/jqtGxMu0LL4LLRag5QugwfMest3L/NK8F2yBg2RoNB/5BdopWNwZiNSwqq/Jc1teQjtCWSK1Hcf5x7rFUT+4mfYIlamOC8PMtdToPflXxBQ5mGXLHhredHdihE1yguafYcBWQP9HgP0n1HURRYizip7bNAOe14LZcS+tNDgUkyddeGZqQa6jEC4q+fxGpYPEwNOQUVZ/OZ9YCdDCx1rQwl/LgapbcockvYAbgFu0JcQHGDGyUZFxr01N0QXoKVN5wPRtPMsyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wxjDtLp6cDcbl+R9NqsBefBWCDNQDtQkXnzT3wA+0xU=;
 b=vRtXcmbK9/xKmGcjjit6Dk3qY4LHlgXRP4RYX6O6n0CSvXllgz09uxTGbyKpNQy+Q8mllUSwYA8x+fxKlLDi9jTWO5UxeW/Hq38YklemD15rxWS/1tROOCwMCC1c7+bVQtDqj1xNebdc27wXfiGDBZImnyrYOaRJ6VyR/62EXvbTiyMxHRqrTsaPXYaLLuT9P7ODhUzRlNNosNuldQ2FPZO5ChrqPDYn4i/FUkvmcccBbNvCWcV+XZC2z3992frQIe8QhfsOY0URDE9ixs1FWbfGRzWFZ8XJALQE0TcC1mFd0ww/WpEbYPZxxLG7b8/VmnX0NlI1lN2WX16Kt4wA9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV2P189MB2863.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 10:39:28 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 10:39:28 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/3] gdb: drop 0006-Fix-invalid-sigprocmask-call.patch
Date: Fri, 11 Dec 2026 11:39:21 +0100
Message-ID: <20261211103921.70288-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211103921.70288-1-jaipaul.cheernam@est.tech>
References: <20261211103921.70288-1-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0189.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:311::15) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV2P189MB2863:EE_
X-MS-PublicTrafficType: Email
client-request-id: e5e5c871-a548-4937-86c5-75fb5c39bcd5
request-id: c095c0ac-cb1d-4ad0-1982-08df5773084c
X-MS-Office365-Filtering-Correlation-Id: c095c0ac-cb1d-4ad0-1982-08df5773084c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|261028144727099003|10067099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: n6JY6fbkLvFewABE1kxkDp+t6o1RLtIALFdxwj5xVA7figc75vARRTx++GUljNgmVXDFOwKxmmcWZMFz30q57kZqM16rri4IG22xvFidmoZAtJe7fTwLh4piH6y2xIPmLsQqP8uKdSmycOv9W9/dGaTCqirttGI3noJUmG7ZU+OazpeGfANmNZ7kbRWVHQd5+EVud64Wb+8xQ+cPFA0SUCEccsOhHIMzJJUMWBQisDcaOORtooczLcpawYOVs0J+cNmUsBbElnraN0y2fOaHH0xkYfQSewbIwKl0Do8bSNbgOUcEfaWu8j7m323CHbFOP0txrV4C36+x/OACTAEgSkvLfDB/4tclwgyDMlFiZVo7+q1U1uGXIbzMp1/Qp8FtmNRbiYnEQ9U8J7rXRawpmWFzh0435/mXqtXrqxriqe0rndeRFIvqDzJfay6vEqxGeiPN8Uf9xg5EatIceENzfEKxNHEMCEoCgQ+0kpQfsxK2UGXhCjjtlTxyPUsnCdlbPDnb1bzRbTYW5e0azQyfGeBywXO7v5zSvsgpvL/Y3AdV2GXZiV6820BIiMgcBpcaM7yXWjQAhFJYQ1mVaspPBRwP5ssH2FDPQ4Ea/pNed4g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261028144727099003)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZTtJ7dgv3CoQp5abq87VJxl9NZ0YzkHNl4lrLHMbD/zP5wDNYuG7cViuZNAl?=
 =?us-ascii?Q?KfCKJvEzZWerySPBIlfmvG4YhaU5dnB+0e7HS4rfDz1De6Pm7oy9QjLNNyyj?=
 =?us-ascii?Q?vJhdNj7fFF98jksKRMQJ99AjImsDKhFhzs5vIS7Q+agiOQ43dhJNVvFP1/Lh?=
 =?us-ascii?Q?pSI3QbHi+M1iqTGGAPPZvVmYyaoU90kQ+uwTLDHSdqaXrGq6dc6vCRtwNCrb?=
 =?us-ascii?Q?ODbw3vnsIi7woTnoQmuk5273s/8y+gsEB3q4IpNPPjMhcdl/Owd/qEqB6b3Z?=
 =?us-ascii?Q?mnnaA8JnzJHm6WQMhx2kPKBfhSXCkcDfIdZt9DfK4VcnGdepmzqAwTsa7c/9?=
 =?us-ascii?Q?VeMAqFszG90UeVE8NZE8MrqKK2zilm3mF0oZjml55en98vDoQQtGYUhruBcj?=
 =?us-ascii?Q?T4EvDoyf5zwBnHnNWRcEXDSI5Z5wEs9QI57vGfNh950ucCUOR+jQkl2pAi82?=
 =?us-ascii?Q?zNE/TXjU/0sNELu24/cFWPbs6VDJY8h3IhJw3hwQl6mQguNyZJvbE7avhN9k?=
 =?us-ascii?Q?mwqBERy++zLytcmAEpwdk+jH/AWINrebvTw0bjbXXKUn38UMXxIcNEL62TVk?=
 =?us-ascii?Q?3nrE5WVQS69NWqr0n64EMRjYMlkA7SDfBrFAx1lx2kRiHH0mL78DwRE8l+eT?=
 =?us-ascii?Q?KtQXy4BHOY28x5PM2qou0RJMkHwHY0IgNqQv9d8Cj73ZZmveth1DHBKM77LL?=
 =?us-ascii?Q?27KT/lX9TPPaW0Ot7MoIDfRedmpNIJzAOpUUbdyee7mHiR7IkbtBx8eeDrCD?=
 =?us-ascii?Q?psdbA7BRu208Bsgkbeb5xqIX5F9S6ASR3cYNr5ELRUFxYVbX7gphYm4RyrEv?=
 =?us-ascii?Q?nGbqxC+/wtqQ4+8nlTNch1P9nbNTdal/bDzQN/PuNKZFt9XqVYtFmzs6rJSG?=
 =?us-ascii?Q?q9yKO4r6LCN1k+nTkoYNTrdYuzAyond4/zHA8a9ksZV3WRRFE/JfJK7NKyU3?=
 =?us-ascii?Q?Ewnms/7z+z3zX8WPzaA/6LwR2iDfqQNnAYeuBiKBUm6/KLblRSAQGq+R0fXL?=
 =?us-ascii?Q?yCVdKi5e/nsCs3APPFGvPDOBkiSalhv05PXBdTu0Y3pWACdrCXLEyKrC+OXr?=
 =?us-ascii?Q?n9Vr+U++T9dGiQ00GyTp0vU6UXYM1CbX/+Y3lgXf6Mb2LuuHcXt34MSiaI6P?=
 =?us-ascii?Q?MRYWKJ6beW/cxpaCq7IA2d9jSuE6qWqhqakfNK/zSB7jUOi5rr7BsmPfWAAP?=
 =?us-ascii?Q?ZgEqiQfe++Pei3JB+CShDoJQpb/TJo6s2o3Di2v9821jId81sxVOf6ieHKVH?=
 =?us-ascii?Q?zBsa7ZBww0WhooYlrDGo3UmxCnnlMoPMccVrQB9wTOgpSi0wZcebVwFCFz+i?=
 =?us-ascii?Q?S7y5NsU2xToAPG+cK6QFoy9VRR4/3joZZptd7JOI/uH/FB4MZ6HsWneAoas0?=
 =?us-ascii?Q?XmBqcDt6KB5eaF8VGb7ZSiz6m/rZ3nxO/SG3ylBt4x6VYpJcCwt806dTzlw9?=
 =?us-ascii?Q?GzyviPRaI0jjXBrnFylV/95FljoOrorIRR4YcyDbczzjIsq5MwEQvbNM1/ZC?=
 =?us-ascii?Q?8ddaemTohxX/FCtoO93RBFWayFvlnZb/JEbHv9i2IJr4F4s1bGA247BcMMcN?=
 =?us-ascii?Q?VuVAWvdsCQVs4B34f9ZpQmPy/Kjf5yXj3oM3n+WeSz+oGtUbOxyX8WtLjPSP?=
 =?us-ascii?Q?UcXfPPIMl/9x7Tfdj25VubfYENZIkeVsirRiJo2YSKjftEmBND6d0NMKGrYB?=
 =?us-ascii?Q?5PmZHfkoTTIO3U906M3AJRAvMqrcAjkMGrlKbdM9rraTCfU07smWRMlWNXte?=
 =?us-ascii?Q?Uxq25wPZAg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: c095c0ac-cb1d-4ad0-1982-08df5773084c
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:39:28.3707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uWECikKVn+tmGj6Sptd95lR5HLXspogu2+dvXL2+8xR+4lBNINtC/ir5fKJjS/e7tEIxc1xTjr7d9Z/hRNIc0hlf7CTvbHTdjUlJ96DRdak=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2863
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:39:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252613

patch was added for gdbserver on musl/mips [1], but musl
stopped rejecting an invalid 'how' when new set is NULL in
v1.1.21 [2].
Built for qemumips/musl without the patch: gdb and gdbserver start
under qemu-mips user mode and sigprocmask(0, NULL, &old) returns 0.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3D0b9d94a5e54=
191f93659f7b4e7a3cb4376487823
[2] https://git.musl-libc.org/cgit/musl/commit/?id=3D1ec71c531e118971e70ddd=
0e9e2ed9def2b3c779

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-devtools/gdb/gdb.inc             |  1 -
 .../0006-Fix-invalid-sigprocmask-call.patch   | 46 -------------------
 2 files changed, 47 deletions(-)
 delete mode 100644 meta/recipes-devtools/gdb/gdb/0006-Fix-invalid-sigprocm=
ask-call.patch

diff --git a/meta/recipes-devtools/gdb/gdb.inc b/meta/recipes-devtools/gdb/=
gdb.inc
index 194ee16197a..7258340a40a 100644
--- a/meta/recipes-devtools/gdb/gdb.inc
+++ b/meta/recipes-devtools/gdb/gdb.inc
@@ -10,7 +10,6 @@ SRC_URI =3D "${GNU_MIRROR}/gdb/gdb-${PV}.tar.xz \
            file://0003-Dont-disable-libreadline.a-when-using-disable-stati=
c.patch \
            file://0004-use-asm-sgidefs.h.patch \
            file://0005-Change-order-of-CFLAGS.patch \
-           file://0006-Fix-invalid-sigprocmask-call.patch \
            file://0007-Define-alignof-using-_Alignof-when-using-C11-or-new=
e.patch \
            file://0008-Add-fix-for-packages-that-are-not-compatible-with-C=
2.patch \
            "
diff --git a/meta/recipes-devtools/gdb/gdb/0006-Fix-invalid-sigprocmask-cal=
l.patch b/meta/recipes-devtools/gdb/gdb/0006-Fix-invalid-sigprocmask-call.p=
atch
deleted file mode 100644
index 72f82f5174f..00000000000
--- a/meta/recipes-devtools/gdb/gdb/0006-Fix-invalid-sigprocmask-call.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-From 7a405e07c213b25800eb79fa401c5bb9eccb91be Mon Sep 17 00:00:00 2001
-From: Yousong Zhou <yszhou4tech@gmail.com>
-Date: Fri, 24 Mar 2017 10:36:03 +0800
-Subject: [PATCH] Fix invalid sigprocmask call
-MIME-Version: 1.0
-Content-Type: text/plain; charset=3DUTF-8
-Content-Transfer-Encoding: 8bit
-
-The POSIX document says
-
-    The pthread_sigmask() and sigprocmask() functions shall fail if:
-
-    [EINVAL]
-    The value of the how argument is not equal to one of the defined value=
s.
-
-and this is how musl-libc is currently doing.  Fix the call to be safe
-and correct
-
- [1] http://pubs.opengroup.org/onlinepubs/9699919799/functions/pthread_sig=
mask.html
-
-gdb/ChangeLog:
-2017-03-24  Yousong Zhou  <yszhou4tech@gmail.com>
-
-    * common/signals-state-save-restore.c (save_original_signals_state):
-    Fix invalid sigprocmask call.
-
-Upstream-Status: Pending [not author, cherry-picked from LEDE https://bugs=
.lede-project.org/index.php?do=3Ddetails&task_id=3D637&openedfrom=3D-1%2Bwe=
ek]
-Signed-off-by: Andr=C3=A9 Draszik <adraszik@tycoint.com>
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- gdbsupport/signals-state-save-restore.cc | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/gdbsupport/signals-state-save-restore.cc b/gdbsupport/signals=
-state-save-restore.cc
-index f3b7541a..c1534254 100644
---- a/gdbsupport/signals-state-save-restore.cc
-+++ b/gdbsupport/signals-state-save-restore.cc
-@@ -37,7 +37,7 @@ save_original_signals_state (bool quiet)
-   int i;
-   int res;
-=20
--  res =3D gdb_sigmask (0,  NULL, &original_signal_mask);
-+  res =3D gdb_sigmask (SIG_BLOCK,  NULL, &original_signal_mask);
-   if (res =3D=3D -1)
-     perror_with_name (("sigprocmask"));
-=20
