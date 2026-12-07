Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.67])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15855.1796649788912900784
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=eX9kqllN;
 spf=pass (domain: est.tech, ip: 52.101.65.67, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gd2c163MF08O4Qqtn1KJQTz6flQGDTxHMJ18T0IKPTX1JFLsVrpOV+8ABJbEdimNTyFfmQpOyfvSUAIAmrJF5UpIrThXa5Rp5AiAdI2WxYDyF07+LEx2ft/pogJbjz0LX2aNhIoLIGRHw9isQUWSksnKNK4KaMkdfAGOgiybZwmNPI4n/heNkKfr0jtdnCa/V4EUzL5oBdTq0TVo2dI93kqiB9QgysjA46o5jgPP7BfJt/iE+eKjE/0iS2HAelUg5wsQg27Itrpc/YUmeruIWa71UKqmOtmKVi0XgqDwlk+RUmT2j2LFRaUyctTWlHXu1pb5DMO2ZONCqN9bZTyuAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TZnoJ4sdNPB0SRJyt9CDyqe/Ds5MrYKJ/wsXetV7gmY=;
 b=uMiIno6fGVKdG8nIP+05ThDslYO4V0BQ19w+biEpmXUZGCnszl8ViyfCiEs5Yw+BJH6PWJxcLuA/3kCpPgsHQNrzTDqZyEKRQSkKrzu85KxRTkF2zKPDu0w5CZiJC3jz+jsaYj6WzJa3uFTDmSKCPu7z1bRvJjPOLT0Timk9fkic0zGYEbN/RuhNEVHmau2NTDQQCMiNTTPLI/G6K/SLHHAtZ2TaC6kTLl/R5cXDcxbis3gDlWEVtk6Nb5RyrFSGCrOVIBjN/+fLlzndJO5iNJNarEbuReOTHXyrBTKRDeny+XaeqXdvTwuND1t+42GvUj4mNWG4/oMnnQ6+XVLc5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TZnoJ4sdNPB0SRJyt9CDyqe/Ds5MrYKJ/wsXetV7gmY=;
 b=eX9kqllNGfqBdkPVHJw/2GYUKwZ+YFFO+x1ARcNBDXE4e2KaZ4cNDVTJ6Sm6gMa2hNvgU38cZqdD5xoHjpOOP853cIQLRyDjMA95JmVYTGqg2D36+zA1PgbxPLNRo/csBrbdITU59cacr+iUF+ye/fu6PbryKWtjCOC1rGrtbJp5/1uUjilGbBwppDPPaRxSuMl2QIErFZgIj5XWnbysuT/tykiuhcUCLaSWxUXocbT/GkgjZ26pwq5Z2fIhXoNttnzopB1ptWcjINUstKW9SdIXuo56xql2GOnTPrYckCf8Wdogk71cUON0hmpBaUw4ebdMz4LtuBe59ARXIbh1xg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2323.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 13:23:04 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:04 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/8] libexif: drop serial-tests patch
Date: Mon,  7 Dec 2026 14:22:54 +0100
Message-ID: <20261207132301.12424-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
References: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0508.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2323:EE_
X-MS-PublicTrafficType: Email
client-request-id: a60146bc-f2c6-4d7e-8616-6b86fdabe5dd
request-id: fc09e682-fecf-4814-84de-08df54653972
X-MS-Office365-Filtering-Correlation-Id: fc09e682-fecf-4814-84de-08df54653972
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261022115727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9rx3GXhgsiPObOuUJWbGLkwLmL93l6XlwFmE6iZUV7EiwwRuuCDv8lHUNug1xnkdU30OwCZhBKziRO68s3Vj6oQxPGrIANcaFh2tdAhnBx7D+Ss1xTjS7dmzAzENPqQhp39tvZkYpqXhhJ5h0LBjHpHcn7bDZRTHdx5aqkgoHXpExfYe2Hqb19ICDU8w6CRVctDRhTaML+E3oIHhvu88o8eYRaT4pJ3YLE/mk8sw8yfXpe19vxGz86Bux/oGJ4STiorA/bsCNQOaTiKjV9+5kP1G/EbQqmiskbgdJG/jeF5X37AKx0iV9K5mAMKNCne1Be7R+0WaMdAYDlVKC30N3wgxSSNhM75UPRCk40uw6GMvv9WUe/hRcrbwuTx3FPsciYEYajQkPLMhs19rpe3p8k9OiprDZ1EHskjcbBW5taCc1Vpu+7za/EKOi0auxDXaxMCFZsBLqNwBANFfEX7zDzJh2OeZpVTp5J1LzqtGaXDJoEDrzK3XszQ0IqZvL62N5ufxdJXLN1yQN9Z7CZoilu6U9iR82SQQLUMiNPyGdQwp4odjxHkK3yFl0M8wLqvl06ppX7NMiJTZl1V1j3Gd4mYaQRCJn8fy7v42/v0LQAczFjYGFAa/beV8JRSciNW1Uo/gFaYAlffOfwIsTjnI9M9WyANM5AvZL9nj7+ze25Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261022115727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oHlFwws/YL2IdhgsLr4EhP2bss3ndVRQuNFQ9f+HAPb5ukyVnLf0L+sdRwYc?=
 =?us-ascii?Q?804liqLd0ut2Ij0bg8pWw72orKxfVRfA5FYRZhQ29H5YDtf3QYorOOE3h0Z0?=
 =?us-ascii?Q?vOMxV50fWAvvy5V7I7idFRc3Jklncl5pjyC9g9jfwKBSWn3UCDvFBybTp0Ag?=
 =?us-ascii?Q?9eWhkC255HDEZ8di8ALKeIDXwPOVZHdVFDQb6kKeAFJtN+q669sYwcGFgWxH?=
 =?us-ascii?Q?neK3xno59HNND+HRQl8RigLeU8TkTwhYMB3Ecz41I8NBfgvMhmD8M8DmSEjt?=
 =?us-ascii?Q?p9zU5oKMM/n1ONTHkgL3llAUbx+cLtySdrshueSgTs6RpB2tgfT6XgavGIi8?=
 =?us-ascii?Q?xrEay2gGcBTjQtkAItw6MfRlCnqb2uv5hBfZ+Y1O54MS8Xv+0dJVhDVrgtze?=
 =?us-ascii?Q?/w6Ztr+89Rcvja1c6ADQpeulERGe2SfdRVVerAJ/AIoeUP5yKFOpCloU2Xlv?=
 =?us-ascii?Q?nzJtFq1NxoWWIgo/sJcxNyaYRy24kp/JgmRjP0rH6bAgvn5U02Q0XMJm/cN6?=
 =?us-ascii?Q?JVRH2yfhGXue4p82ieqOjaOv4sZrkit9AZRE+bcD31NZyFw1IpPlCqKbPPDy?=
 =?us-ascii?Q?ozEjFfYcHVBWEl6QQwKkZuEosyTLrEi8wclj4QMg1gSzSaDnaksWiZU8TxxA?=
 =?us-ascii?Q?uVyldM2M6na+qySxTFGlpnmsaa/5d4u1VuRQYIhL+m3XYwp4mmhTpejaQ4iT?=
 =?us-ascii?Q?lETEZXqOrFlar9CDz5K5JeoaQSFPriqPjphXAtrbLNTC9zzo9UwQol0+2N5Q?=
 =?us-ascii?Q?QwKcw5z/9h3HtSFqpdQmruIdmqSQchWnfgLR2+wXbVRDLZB+o9+KE9asblP3?=
 =?us-ascii?Q?g6Z+t8XwUkSKvJzEeUe4qMtfO57peoLRSOqYYsTOWNYpvRfjjvdEOGIxcCUz?=
 =?us-ascii?Q?vylgXCA5T0BmM5MdCkz1Da0QJnFwOGIBRkvMhuBhK0su5wdAPmVnXY5J1W5O?=
 =?us-ascii?Q?LtkOvUxwPX1Tduli8+SFUE7IQyb8261C/CXSHpdwFpnCt4Hq6x6v5rWq8jqx?=
 =?us-ascii?Q?og56etHxxOfNHv0SfwnwibXYCR368L+MY1Ol9bL+/760LC03Vg7LOBrpyft5?=
 =?us-ascii?Q?jhSxHEt9HnMPc2DAVdT9kOwPjtmbN+zlNBg5JtPhHA0SSYwaOXa/4+NL5Btq?=
 =?us-ascii?Q?kRzz7NIuZ3fvbNUCGDCDY9wKgJeSS91EPgo4hxtM+ub/Pi73b73C6yY7JGXB?=
 =?us-ascii?Q?pcrUsQdaKWrGiXFg14z+0TC7NzYizPX4AUFll0Fca33zs0Xlvf10Dw+4Px1F?=
 =?us-ascii?Q?mv9vUduw/tanxVaDhEzp8X1o17gaNAHO+qEO8s7dAEWmdD7i+IGRvpnmyzuq?=
 =?us-ascii?Q?ioidnvz6dlN319KMp5e8aozzwVlwgH1NY/C2uQ1ehuJ/QvXUHGeevzp4Uj3o?=
 =?us-ascii?Q?HQSxamTB5zscReMp6ZVaY9ivRVuUPPwwBW/h99WYssL2/Z4PbDbd6NNrFCj5?=
 =?us-ascii?Q?sx5N2wCUHxOYDIlBNMkrEV/xY8Wq+P+Q5eLt1Ibp0o77wnT+/EOiVQ79KqcX?=
 =?us-ascii?Q?KzkoZbnxEg0B9tHKPwQ2Zu86D4uwTHF7TA7lMe2GI7p2stEMV0dls5UCqpEN?=
 =?us-ascii?Q?KtZ470WVwmytoSL1hWoYSnpkTklL5uOMucMYQGUbfwQ/ZzMdg33W0DteBJiv?=
 =?us-ascii?Q?roMVYAzGso2HEKoahdlbbx/JW3Y3qwZg6lzqGnIz2wPNgxRNzArubbrTJ4iO?=
 =?us-ascii?Q?c8nxpEZo3XpbcmXTEYgWlmwP3XLBNGLqjIyIAdGQTfwdhV6gWupTy8xOPT7A?=
 =?us-ascii?Q?ahsNCEcEoOhZ5MFe0WguNt0bax/kFTI=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: fc09e682-fecf-4814-84de-08df54653972
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:04.4239
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fEeJt2mS9jjDgeMWaxg+4k8uCIfKhxrYXBPfcUT6oevBuf8GtbdobL0ogCnpEj0rXRAQbcJ44POc32ztvu0t1l8pk8o0eJ0mCPXWG3zNWRc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2323
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252199
Content-Type: text/plain; charset="utf-8"

The patch only provided the buildtest-TESTS target for
do_compile_ptest; run-ptest already runs the test binaries directly.
Build check_PROGRAMS from the Makefile instead.

tested with core-image-ptest-libexif on qemux86-64.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...-serial-tests-config-needed-by-ptest.patch | 26 -------------------
 .../recipes-support/libexif/libexif_0.6.26.bb |  3 +--
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 meta/recipes-support/libexif/libexif/0001-Add-serial-te=
sts-config-needed-by-ptest.patch

diff --git a/meta/recipes-support/libexif/libexif/0001-Add-serial-tests-con=
fig-needed-by-ptest.patch b/meta/recipes-support/libexif/libexif/0001-Add-s=
erial-tests-config-needed-by-ptest.patch
deleted file mode 100644
index 26ab7f657f..0000000000
--- a/meta/recipes-support/libexif/libexif/0001-Add-serial-tests-config-nee=
ded-by-ptest.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From ea0110e5def8eaf2567193323601f06ff892ce15 Mon Sep 17 00:00:00 2001
-From: Julien Stephan <jstephan@baylibre.com>
-Date: Tue, 11 Jul 2023 16:07:54 +0200
-Subject: [PATCH] Add serial-tests config needed by ptest
-
-Add serial-tests support, ptest needs it.
-
-Upstream-Status: Inappropriate [oe specific]
-
-Signed-off-by: Julien Stephan <jstephan@baylibre.com>
----
- configure.ac | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/configure.ac b/configure.ac
-index 9e483c9..561b61c 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -21,6 +21,7 @@ AM_INIT_AUTOMAKE([
-   dist-zip
-   check-news
-   subdir-objects
-+  serial-tests
- ])
- AM_MAINTAINER_MODE
-=20
diff --git a/meta/recipes-support/libexif/libexif_0.6.26.bb b/meta/recipes-=
support/libexif/libexif_0.6.26.bb
index d0d313e96c..0f21d55ed3 100644
--- a/meta/recipes-support/libexif/libexif_0.6.26.bb
+++ b/meta/recipes-support/libexif/libexif_0.6.26.bb
@@ -8,7 +8,6 @@ LICENSE =3D "LGPL-2.1-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D243b725d71bb5df4a1e5920b344b86a=
d"
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/libexif-${PV}.tar.xz \
-           file://0001-Add-serial-tests-config-needed-by-ptest.patch \
            file://run-ptest \
            "
=20
@@ -19,7 +18,7 @@ inherit autotools gettext github-releases ptest
 EXTRA_OECONF +=3D "--disable-docs"
=20
 do_compile_ptest() {
-    oe_runmake -C test buildtest-TESTS
+    oe_runmake -C test $(makefile-getvar ${B}/test/Makefile check_PROGRAMS=
)
 }
=20
 do_install_ptest() {
