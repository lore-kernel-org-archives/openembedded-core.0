Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74281.1797252723129694133
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:52:03 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ZQUvqWui;
 spf=pass (domain: est.tech, ip: 52.101.69.51, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x05ln33OxMIVQyYXv7j84R1Ie5Bwfp2AzrJVqhLAYcfZxcdw8C9XX16z7qmgA+f2f2JgqQoQ9yyn49BpFCF3iSQhgcUkDnB33L/SIZPkpsOcU0AhzXHl1Ux8V4VLJnYy0W2Nqu5iQ+eHLiSmXsrkqDGENm3wcgIceQh7I0vlfXXEQCtlFTij4htyx5HX3xNrNpUgsVQfNCvIi3y56/uwZBsFUEInNoofthH3jlRcX90KDdELqvA0t8Au1+OuZN7o9wZ9zcsDWqAkTmZL0x9pDPrw1cWqDm03aQitqd7HEnDIRr0cVr6d4YT1O+g5knurBka29/Up55q17xDiQiidmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=skZSzwMJCbNqdHBnopxL+wEsmNNMSm8Rimq4X8JNIoY=;
 b=vor+0S+FO4M7ZsBm04mYIzDjR7tA2dyWKq5jaNwd1SV+dokuIg4aQ1u6JGDs/wNBQWLu1qz9+25jWNOAzQwtI+amajv2y6oMqg8Tz6LPgES87CgYjHwtRk7pw97urYEwfBRwM1KEhAacbFvkanMGwd9NzFKol853l/uiiQnjo0JfR1F/1jL6TyhErcmEy4d+AyUQY+5dP9ej/3Lv2xvBL5ZSGw2RKcbAuRXUounCKsmFxzRJFtsu+WcMr/i8GidQJnoHQYNAzchnPQLh0Mf9fpQtPStyiGiYRCXvAwSwGWAU6NXwHEbZzniJcxDkHcQ69z3Y0TN90NsVoSBMWtGsAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=skZSzwMJCbNqdHBnopxL+wEsmNNMSm8Rimq4X8JNIoY=;
 b=ZQUvqWuioPGRfmhM2WvOiNZi9RDFBVfaUqdLkzwF0mAjFnBTSHh7RCnrfqMkWEVK3PiAsezjNwvNJ7XsJQjQrebSg4EY0Wz9zh186kf7y2y2CVJti0fUt6XRg/KpbPE7zySVjG3AdEIqXry06o28JwuoLzP+/D22ujcIvSjc3PAprLbIfrbpkMGE6Qc+2xO+0BmvdeKny9xb9cVT8e9T4K31VYOSgl27BpuGVKXo+NVID+WsIfcCYy5S6rEctgoseuVLgyWMv88u+tctqX1Ujxqyb0G+nVk0X5+5hua9yTPy3u+AgDzSRW4nGAG8m+2rFVWgMf7ZVsqQubhWgREiJA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PR3P189MB1097.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:59 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:59 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 24/29] at: drop configure-add-enable-pam.patch
Date: Mon, 14 Dec 2026 13:49:14 +0100
Message-ID: <20261214124919.96271-25-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0033.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::20) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PR3P189MB1097:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6bd762c3-0fe1-47f5-99fe-fe33eff5e2cf
request-id: 7c6fddbb-b313-411d-ead0-08df59e0cf56
X-MS-Office365-Filtering-Correlation-Id: 7c6fddbb-b313-411d-ead0-08df59e0cf56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|18002099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info: FH5CaiJR65M9bw8DIXTvZBpC3WopOcSLQWZh/RrQk9vRRIxTewrVuKBU54NwCqyPQEfDhJV30F+C4TWwhHqcE9RaHK21UCHF8YBV8FWI/a1TBi86NmnC70IBXCgGni0xzqGedbrVCKT3kFnxKEirds2jddKZBiOK1JLyR39B6OfoV1JB66KpWW+fM/IgtKmEFsTkoBoDDi9DsyFA8IbGlQC29Xxfds8hqoHxeJAjwT4b1dDJ/ZJp32prk12rhUCktQJyY7O0P2Vot7rqVD9d/k4P4B0IzHX4jKSvhVcBlkwF9uWjW1bjuRNIhnCfOpTNE0gRrmAb0teepqCKmINsER+Fwh6Sd85/z1Eu+4QpfleDgMaadTgNOCckSmMyUxNRlcceQmZz9RyGmrezfF4q6GzyoH73rq3UvyN0z9g1ntcZ4R7+zvCepLRc8Z11joFN9FfXAS8OxRbkSEYLhK4gQtzmNh8K/HPy/93Iq96jHXPG7oB5hpd3fv3cU9ZqgI2PNrkfN33trWQ30mVnmnKFsERUUdlsPEkxhj6fvHEKmX/+MlH56P0dpqnUpj5Oa12EIrDWpYGZvoEzMIDx3hXmxszvYfAKgzYRWjyteK25Z+mx5d04Ir3HtknlkxSpzxShNN7gHDsMpNPkot0+IUPieC+cl2KTcabgoU0q87aRkKg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(18002099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?puMsNgMaodSkA50kjMDjO5lrdiQ3nNsp4J5cA5SaOhfgrfcQfBpKpPktSLUg?=
 =?us-ascii?Q?hYtduaaCmPIGdFohW+peK5nTbSbKu94TYWbGGHzlolhuaZUbVizyQnVQrQpC?=
 =?us-ascii?Q?bGp3guxdE/zf/jhh8Hak+ePrb4BRzgRifxqFL8qmDa/cvyFutnMNA/QBSjAh?=
 =?us-ascii?Q?LFfjC/yVBnm9s0KO8a/3MDtEITeTrWLr8I6+nM4/LFMRjMBVjmHGR3I+AfOG?=
 =?us-ascii?Q?DxjQxxP3ChxQZsQiHm9TPUeiUJYBSPQbcky0EMuXR9tPzCqpvfqkYkXiHq9u?=
 =?us-ascii?Q?HvKfiI3qftnaWep+UmKrqAtkSPRUFPaB5c+e6DVJkcDis0LVrf3209ObSac2?=
 =?us-ascii?Q?4knVLZ1BtOyTAZIk5DOHx3+K3SzOUCYjDmpyOU67ecBdmJPz7o7Uo9MRLtF6?=
 =?us-ascii?Q?TlHjsygbk81+3Qp54hINdT8UI0gehlxuJGf6agjOkClNNvKejKod3v73ckaR?=
 =?us-ascii?Q?c1dlODew27bIFrO1fPuOxt4XFXKfzk14L20eWsXGi1rEKiQPvp2OeaUPu4wA?=
 =?us-ascii?Q?9iW0e+ul/dBSSIB/Z0Tu3LXtyxXypEOiLKse6WlZcRiG+Dft/4+sX4GdL1GU?=
 =?us-ascii?Q?hgAkty43kgEwXq2JWWyi8zN13g/16FCtS42N+UKzsRJRh1t2tMxjv/95USK6?=
 =?us-ascii?Q?DlWbBN3XpCD9Su34UqKDiO3gYzWd5hN8wTM83xzGzv1vRY8gSd3/G8DUCNg1?=
 =?us-ascii?Q?8zxDwOk70LxPKU0jGU6Qet758d2YUX8HMDD8CAChG2jDQEiXFYBaSAO4bubx?=
 =?us-ascii?Q?poFt4c+GWNolQ9VMearq8eCpZtQwI4GIbSz3x811iQXWY5tj7E3kBBaOlydI?=
 =?us-ascii?Q?jk+34O2x/NzYGAZlcdyVRWZbK1r290QZ6Hh7EoY4W+dTYwRBhKM9zEu0WgS8?=
 =?us-ascii?Q?nKmxLrn/bXb/m5I7Fp5U3DbjhlhoFAdgcwoK/HjilaA186FisKeX6d748pZF?=
 =?us-ascii?Q?ojqvwDiRfMDPNNHEj2m1nh0TIhO3DJOp9utoHQUznXSYDr9M4rLYUGFeQukt?=
 =?us-ascii?Q?zzAKxuPcsJINnufK7FOp++p8UUHm0xuIBMamo1Kjf4d3M1Ae606pwbGvMNoK?=
 =?us-ascii?Q?DT0EBl0KMPGFThD4AuxgPDJtMHRDaE3FUjRo/KjlvflWqhKNj2NATQ9vbE1c?=
 =?us-ascii?Q?Co/iJ6g3wy8/pjk1XDQo6JQLzlZUfHmDbcBGblwQvtd46oVGw8wNMOhbpjgX?=
 =?us-ascii?Q?W8Oq2SQJSjuJFF8sNTH1esXiF+DcHLTA8/OgA08AnKjyO60ToZahMg69v7PX?=
 =?us-ascii?Q?+nYtFXhP26Mj5iiOS6RBIlEk017jUzObovSnRBlUavTFA3S3t5L7li+OH+vr?=
 =?us-ascii?Q?2NTWsOSZSERGEg0aGYRksGcoje5htybJMEwSaPruzuFbiK3oykxzpZWcZQoM?=
 =?us-ascii?Q?Tfk3+Tx43KB+OzAotFHbXkjf7f5Qgt8EJIlmTEDDoVr2xJkoH6eNLVXmzFu1?=
 =?us-ascii?Q?44llGZJlNToNOIjkC/kvYJbebjiGkYdtGR0F+giqW6cLYfxRWO9L809D5Wgw?=
 =?us-ascii?Q?VopP9fiBM1eSkPJ+j2wfViMNe15i5UrolfRtDDledDdRp7WGpV4rCtaeMo1D?=
 =?us-ascii?Q?NjFXvO6R2av48sYaEsdq/u1aT1h3AzNrEs+owvduHtcteHfg5ety22Etz8Id?=
 =?us-ascii?Q?QvOwhyaUnAp8ry3Z4oF2KUUEisCx1B5fl3AeasK3gwtz1DdQeDLVex3BXI7r?=
 =?us-ascii?Q?fDJHapc4UN4SSs63iQ2wbOBPGBHNSndQttRVXLnTpCs6lfRS2IAqz2txbWzn?=
 =?us-ascii?Q?CXcUIhgUpg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c6fddbb-b313-411d-ead0-08df59e0cf56
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:19.6961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3jn9+2EVhyMueKc4UcIR9oNelDMTxUheny/r8GiTnkJTbhgNuCbLDJ+8xKD0sZjUlRGZ/YALIO6mgq2SAoW0Z3kPrMY6i6TzuXoQs5c14gM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P189MB1097
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:52:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252794
Content-Type: text/plain; charset="utf-8"

The patch adds a --with-pam/--without-pam configure option, but the
recipe never passes it and selects PAM with
ac_cv_header_security_pam_appl_h instead.

Packaged files are unchanged with and without the pam DISTRO_FEATURE
(sha256, qemux86-64 glibc).

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../at/at/configure-add-enable-pam.patch      | 25 -------------------
 meta/recipes-extended/at/at_3.2.5.bb          |  3 +--
 2 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 meta/recipes-extended/at/at/configure-add-enable-pam.pa=
tch

diff --git a/meta/recipes-extended/at/at/configure-add-enable-pam.patch b/m=
eta/recipes-extended/at/at/configure-add-enable-pam.patch
deleted file mode 100644
index 1e5efef128e..00000000000
--- a/meta/recipes-extended/at/at/configure-add-enable-pam.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-Upstream-Status: Pending
-
---- at-3.1.12/configure.ac	2011-06-23 14:51:03.653572945 +0800
-+++ at-3.1.12/configure.ac.new	2011-06-27 16:12:14.903572945 +0800
-@@ -81,10 +81,18 @@
- AC_FUNC_VPRINTF
- AC_FUNC_GETLOADAVG
- AC_CHECK_FUNCS(getcwd mktime strftime setreuid setresuid sigaction waitpi=
d)
-+
-+AC_ARG_WITH([pam],
-+  [AS_HELP_STRING([--without-pam], [without PAM support])])
-+
-+if test "x$with_pam" !=3D xno; then
- AC_CHECK_HEADERS(security/pam_appl.h, [
-   PAMLIB=3D"-lpam"
--  AC_DEFINE(HAVE_PAM, 1, [Define to 1 for PAM support])
--])
-+  AC_DEFINE(HAVE_PAM, 1, [Define to 1 for PAM support])],
-+   [if test "x$with_pam" =3D xyes; then
-+   AC_MSG_ERROR([PAM selected but security/pam_misc.h not found])
-+   fi])
-+fi
-
- dnl Checking for programs
-
diff --git a/meta/recipes-extended/at/at_3.2.5.bb b/meta/recipes-extended/a=
t/at_3.2.5.bb
index ee485f67ec8..a2f0b4bf0f3 100644
--- a/meta/recipes-extended/at/at_3.2.5.bb
+++ b/meta/recipes-extended/at/at_3.2.5.bb
@@ -33,8 +33,7 @@ SRC_URI =3D "${DEBIAN_MIRROR}/main/a/at/${BPN}_${PV}.orig=
.tar.gz \
            file://0001-remove-glibc-assumption.patch \
            "
=20
-PAM_SRC_URI =3D "file://pam.conf.patch \
-               file://configure-add-enable-pam.patch"
+PAM_SRC_URI =3D "file://pam.conf.patch"
=20
 SRC_URI[sha256sum] =3D "bb066b389d7c9bb9d84a35738032b85c30cba7d949f758192a=
dc72c9477fd3b8"
=20
