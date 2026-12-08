Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10433.1796729213099921357
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=A+eT1rd4;
 spf=pass (domain: est.tech, ip: 40.107.162.28, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mcnHFacPnz5fRsCeieft4pwE1pxP4sFuFRRd+Hb6TsLDQQzGDGuzWlKi8FWIeZQU7GdNXzIPgmM4ibVZux0E6aCu4CarWZ8h3ncoUWh2YgwIUrtD1BrZ/PHns89fO1tc0PVNLqpLM8nYqTFnxlDqci+p6j4srIhSmeCik8Fpbz0QYPUaFU0ojM/6T9CHrtLkiT847jh1AQDXVvYOiWonmdUmXJBNcn1tBjwV9keFuQZzV5fdMr4Yu6NVlBG/mF+OZeR0ca5Z5BB+/S1s3ajMg5jflGFHEdlHL2VriCYPex/dBvA/tTYPNsQcFHfZF2HtJ3/Whm4UpbQ1jqJItF9nZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J5doE/LUHrad9ydMQoZzuqp9JPQiRjNHUt0mEj3Xj8A=;
 b=Lc8KMOqp+qKMaN9wx0ieawEzw2oITOHY58PPgQT9JbHrXFSAEV28Ru0Z7VQ/nes+tSZx/L1iGdpT1rLFzrsoz8vfKLro7kbg3ndLHvObfujtx8LQB1x/g2W70L+ShbV+j/1/inFwm1wzXq+29v/AXb8jkZZ8us6QQTE3Vj6PYbW6FIqgsrJJ5xOAGC4TrV6bu6Sn45/xB2GYffvlvoos3KXMwwfpin1CZIsc7T2hGjQsTD3G2xVWmcoWgM5pENjAaiADnMNjigMSDvIVeEarb9JGWwI72Gnd3chWTRjihqPqdGdjsBpPBCoNapmUQ/7F0PkULOSiuYxG3Wd58p4raQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J5doE/LUHrad9ydMQoZzuqp9JPQiRjNHUt0mEj3Xj8A=;
 b=A+eT1rd4wpDxEIzOK0RPhj4Rz0uLDU7v4RloZDxyz13VaVLuz2Qv4xQegHYhqMl1pjw5BzT5XmUphlNW+hV3YNLAfc7mvcKhwTEMG99ApTYlZ1KTq1TSTyhVzK1KaY0RQ2ddYJ88dMZ8CXhC+6Ogy5mIhPb2XucX0ckIsfOgddaBQyDEwtlCzImzwwegsR1R8897ztVgeyWtrIzkecfawu9+jaBSbwKU06UBviw39CKD53GgykSKTGcqdt1ww4QTzi07SMQbnhKl2qPEnS1cP2njHJe5K+8HGc61VRrHC0u55m2PNFunI0cGLt0YIuUVfwrSU+2HCNjuJHpdW2bI6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB9P189MB2027.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:50 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:50 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 25/30] gawk: Replace printf configure patch with CFLAGS
Date: Tue,  8 Dec 2026 12:25:55 +0100
Message-ID: <20261208112600.18869-26-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO6P265CA0021.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ff::14) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB9P189MB2027:EE_
X-MS-PublicTrafficType: Email
client-request-id: d968ee9b-de52-4022-80d8-a5c816c7ec7f
request-id: d6ee3e3a-382a-4b40-b1cd-08df551e2722
X-MS-Office365-Filtering-Correlation-Id: d6ee3e3a-382a-4b40-b1cd-08df551e2722
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Snb3tH9l4DJnd+eqt1LxxxZQFhsyrCUwLoYvGZ8yyTeMm64aFTbcugH3A+p60M22z37L/kOJj6p9LxTZQ56ctHMcAiTKfuEXgDAeoc+WElwK/I5Ry5ryeaSWXPF12sUCj6i3zE/IMhul8rO1QAd25mRgZsbeL0M1UU9UVp9wsGIAXp+lQAJXW3b4Vekwm7odx6UyqKGgRhpPfS8eJ35I2vFaH1P7GY6gSO3QA/8VwYkpktRWeOm1vnfMSFILCRkE1/0TBou0UQYgntzOcFcDNWqr9KVEV71/ViyeWam0W1PNonw1D1HWfsIjxJwa/MTN2zrDxG/kprAP6EKnSHUea4l1NuRYqSlZ64kZmR7IqlyDIxoGO+SWRamLSpNOIXQAIsroAdixZ4XZWimoVc2Z8dRZl3vVlpNXmTiDFpefLOk79HSYOvH3FuPDIcAjlaLAYDa+wlf/Izz5cIAFZ+VZ0yyEVoyZhCwWQmDlhIJ4N1NqeWeMOTV6Ug7nhgaJyIIQ86Vp3ZbppTmuhfBFn+U1xdIjZDIXsg+p5T5THxN78TeHK1jAgVA1eOh70qnmjSlhKWubd7TB1OHNnnMkJP2rocG57nPHkLnwIXdROQXbDl9eqZ2b8H0x9XMo1TtzRWHK+JrCEg8sBWANRAPxmUoVcDlcf3JLoO2toG0loMKRwdg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wmaBSQI3l3z48h2t097YVXHUhkA0sbmFEl/nAT++15C1D9qRNd6ovJs39nIc?=
 =?us-ascii?Q?NDGGatSujJnfD0kmoIWgghbC82C6pQL//46NctPOkCQuoEhh1tTNxgr/8Ld+?=
 =?us-ascii?Q?E/qQ+yflydIi27X06md0sNn49Q19818bsiuxkVCOucG5NaMzmwDVDpu5DEm2?=
 =?us-ascii?Q?7uU5w2/tpwFS1UkXUHv9X/hxKmBFo8zW3x/Rvn2OcdU5m5rqmwsQ0SmNO1ZT?=
 =?us-ascii?Q?H83G1wj3Ghf0tzKZFXIzImZKrkGIR9bB2y7wGg1wUCQwl7KXiwEYM0eLWmc3?=
 =?us-ascii?Q?eoCv+/35T+ZV5kBa0b3mjo4PLU6f9zV95Pafr5V9Dagjy+IM36ILOzpiQHSR?=
 =?us-ascii?Q?XTUp10ryNwis6VQSjSsv2c6ncvs2KIzX0SdwOZJQ2Wyedh1USA4uNGuYAYs7?=
 =?us-ascii?Q?cn6OnnHO6Cvyn/WcHSWz5UAJVAOrkx2URrbo7tx8CsPNSB0dWmlySutsM6Gn?=
 =?us-ascii?Q?85Yzcp/LqtS2cv43XdJNbGji5ce+jfgcuJrlxAovTA165rQsG69jSBHF8XO3?=
 =?us-ascii?Q?S79wAyCcupoSTkdGqNB6o/lS9xvJm1sYL9FY7myxFhfkowKRRPfhHpVtsqvy?=
 =?us-ascii?Q?C9IN5uqDXAAcMiWf5rliuYTkezwLbfsvEgP5a0IcqgKynHZ6vjso88bfqv8D?=
 =?us-ascii?Q?tT6lEwfZExceKCWxMl8LOKQUPWRhcMgf0+xH62IWf3SonWKYfQ15tIN2CfNY?=
 =?us-ascii?Q?+SCCkqJhzKKLKqk4hCIcwVflsHhEmVE8ip4C9zxHlVnogPpqIe1ht63akVTi?=
 =?us-ascii?Q?7tjBcsjSmbYALbT7VeJuclBlgPpjrqv3RYUIPPeFUeY/VNLalh3rOeAQbQkL?=
 =?us-ascii?Q?6aIln97NsFK47JwgecA08X619/UmoqwmwoX35l3CtorP4FFg4BiWscX42ZPz?=
 =?us-ascii?Q?DnyXVB+uQFnP5pBcpq2H1jJWPp07t4NZ12bYzs6+vYR0fL6vV17w3tgGWgLn?=
 =?us-ascii?Q?izpLB2XgNpd5vPhy0OdJcKNL72mW+8sWaNaB3xJWtB9RKoePS58DErEo/ikM?=
 =?us-ascii?Q?lwIHo5v+Z8TR70+xdOXC//OxrEWeUBZ5n1BnkkIlmWM9NqtkESjV/c9C5AZP?=
 =?us-ascii?Q?06I7ZuFPuCWy3FBrQ0mYg7bzbkDv2dTwkQ4U1JNmeQPsJ6NhudBx6O68kyI5?=
 =?us-ascii?Q?crBg3VMZhVKqAXDO5vOUkOCWdgoUd930S5nqebveepJHC41JMu2jeWcUIFuv?=
 =?us-ascii?Q?nAHd4RKMm2NP+uaWoUg7ql5tsLILcvLp1c1avlxlZLA7JV0Whr1UDU+yN9Eo?=
 =?us-ascii?Q?3yMNjedHPnbcm+zw8iWHOaYyJ4+E1H/uuclJA7F2D1xLg/v0KhzQV/V56cU0?=
 =?us-ascii?Q?1E/lIPu0bsBvNXL5uHjL3K0vT8vaS5iqNNqRugGxeH/a/vbfGIpoMf6+NwJA?=
 =?us-ascii?Q?0BxsZEvuqpnV7eKEzrjqnNbAJqqFodUfFk9ciVIqoYQqfEdnz2pu/IOm9BvT?=
 =?us-ascii?Q?oVWFsD7Sd8gGP6oFhYMYRdU6On6khnaxsH64sXXqZmqCHY01gRBTGxhYwK1A?=
 =?us-ascii?Q?YzDowDGgI3CqZrBrCB/Sf7IkeZs0GGQzMJ/cZ7zQUDwT9xhPU1LSg8Z1fbmL?=
 =?us-ascii?Q?jmGE/GgRh5pXODEHtP+7fAx1GCqWDu8HASyDpJr+U9ZW+tiIStAI/29oOY68?=
 =?us-ascii?Q?eTIat31ajC9mIDDEmujvBLSLIMh8dW6fAj4l7jysvWmX80v5y5N97Za7Md5H?=
 =?us-ascii?Q?9hU6mm4T3MtofnTMgcp8AlP3O4iQCiIKinQBRUS6Dlnx2ce5zMMlIVToeQA+?=
 =?us-ascii?Q?ZSM7SMIaDg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d6ee3e3a-382a-4b40-b1cd-08df551e2722
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:50.6428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Za/twuGjkCAfB+Lglo1Xs06lyAJ2mml61gFHO44g7B8PzAgSZSQI6KJvnsfoUTc4bz1E4C2AmDyeu4qppA+I/RiP5Mxgga8GudwmQMxCgjc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB2027
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:27:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252284
Content-Type: text/plain; charset="utf-8"

Define them in CFLAGS instead of patching configure.ac.

Verified on qemux86-64: printf "%F %a" works in the target gawk.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...c-re-enable-disabled-printf-features.patch | 35 -------------------
 meta/recipes-extended/gawk/gawk_5.4.2.bb      |  4 ++-
 2 files changed, 3 insertions(+), 36 deletions(-)
 delete mode 100644 meta/recipes-extended/gawk/gawk/0001-configure.ac-re-en=
able-disabled-printf-features.patch

diff --git a/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-di=
sabled-printf-features.patch b/meta/recipes-extended/gawk/gawk/0001-configu=
re.ac-re-enable-disabled-printf-features.patch
deleted file mode 100644
index 697b78499ad..00000000000
--- a/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-=
printf-features.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 5f019690e4f723b9250a82f77f3c4888944ac494 Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex@linutronix.de>
-Date: Fri, 22 Nov 2024 12:13:58 +0100
-Subject: [PATCH] configure.ac: re-enable disabled printf features
-
-This is needed for ptests to pass for one thing.
-
-Upstream-Status: Inappropriate [needs a config option]
-Signed-off-by: Alexander Kanavin <alex@linutronix.de>
----
- configure.ac | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index 77a12b8..6cd5f50 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -397,7 +397,7 @@ int main()
- ])],
- 	has_f_format=3Dyes,
- 	has_f_format=3Dno,
--	has_f_format=3Dno  dnl Cross-compiling, assuming the worst.
-+	has_f_format=3Dyes  dnl Cross-compiling in oe-core
- )
- if test "$has_f_format" =3D yes
- then
-@@ -426,7 +426,7 @@ int main()
- ])],
- 	has_a_format=3Dyes,
- 	has_a_format=3Dno,
--	has_a_format=3Dno  dnl Cross-compiling, assuming the worst.
-+	has_a_format=3Dyes  dnl Cross-compiling in oe-core
- )
- if test "$has_a_format" =3D yes
- then
diff --git a/meta/recipes-extended/gawk/gawk_5.4.2.bb b/meta/recipes-extend=
ed/gawk/gawk_5.4.2.bb
index 7b3ad41fd56..88f7f16f211 100644
--- a/meta/recipes-extended/gawk/gawk_5.4.2.bb
+++ b/meta/recipes-extended/gawk/gawk_5.4.2.bb
@@ -27,12 +27,14 @@ PACKAGECONFIG[pma-if-64bit] =3D "--enable-pma,--disable=
-pma, "
=20
 SRC_URI =3D "${GNU_MIRROR}/gawk/gawk-${PV}.tar.xz \
            file://run-ptest \
-           file://0001-configure.ac-re-enable-disabled-printf-features.pat=
ch \
            file://0002-printf-Avoid-undefined-behavior-converting-out-of-r=
a.patch \
            "
=20
 SRC_URI[sha256sum] =3D "b95e4909533b5f988c6b5e5539b3b3ddf76e7d7df02ca2e5b5=
b7d6f62db78e6a"
=20
+# printf %F/%a configure checks can't run when cross-compiling
+CFLAGS +=3D "-DPRINTF_HAS_F_FORMAT=3D1 -DPRINTF_HAS_A_FORMAT=3D1"
+
 inherit autotools gettext texinfo update-alternatives
=20
 FILES:${PN} +=3D "${datadir}/awk"
