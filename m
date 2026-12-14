Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.62])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74353.1797252770838116323
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:52:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=d7x57Ma+;
 spf=pass (domain: est.tech, ip: 40.107.130.62, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AusYQi1U1jGcPIyDafqX+TVpkI8kO7u2MUIYJji2KRHGaTFEDq1aj2A6xiEFkbLrNf0cvm0w7R8h7pwdoPjOnWm/cLJVSSyFtlzaazquAgw1zduwJIM5lNZ5HvldxN1ZfmbDHyvVqIZRc0wLYunIEywmAnjG8dNU6fG0qA3zI34WuD2NjUYfUiothZ1DY+SCJnTU2Yle5pifSvydt9y7b8gJUK5XOn75ACtYtMcKF0jvzzrKchhGLO50mG/xSsYpM1SIx/P7CwmO7D4rcuyRRVxb+pdNhUDGeFPzZKgyIZNbLswaU9tJeDIi7BTa929AukhifzOQEsTnmVyT2l0Row==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=88AX5PuYOF77cx6f2h+gFUd7eXZaU5u0Z6UC9XbI7TQ=;
 b=YT4ssZF9in/prJhPnck9oMBMBEjJHKIZVCClWdOVlB6o7RN/XeySby9wEYsK+nz6c5opXOXFRXl6mYaTh3GvIWhwTc4Ey2H6RKeghGpLFCbXXWwIaVIhinIa88EgVUj2BCA3qxGBl85+gz9ISA0O6uwN9t2/To3Fxve7BPurKCG++dQCRH0pfro+dyjvulV6FKIvUxQb9zqsNXZpn7C9zAqRfW7rEUzPIe/AzD92ZUIA8a/rC+stnW3kW8OoTxdaRj7vOu06q9eZsmopycckp1nwI0dVg6P7jN0//wEPhE3Ol3UGCDUKS3oblHoXxPFoG96FMk6dGtTg38Po6po1Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=88AX5PuYOF77cx6f2h+gFUd7eXZaU5u0Z6UC9XbI7TQ=;
 b=d7x57Ma+qMl+3B3eFVr5A0UOOyEqf4bLjpJ8c3e5F1ZVlhkUftSj4neGHNc+hyDaOv5tZYVwy/YXhZHVuU/X9zIK05hjE2R9toKE6FtwL4Gw8Zzye/hKpa60QtL7PTcHLcMq8R0qUuyG4uVu/H8aXFXGfemeamMEeECJwWkX8tyeztcikUD7PSG9DNUNxsPxAsigfYNS4Z5j+f0lt3rnYCFZJt8NHU9agKONoFsFGgW8WibjrcNvK4GEOgEoFj1TqvUPlMje8gsZs5ouN9FKSBUxUgQE0j2VBxshSCrxCKkwWU9ckpOQIBUWxlXMorM8KKxkr0oEAzreN/aGRM7x8g==
Received: from AS4P189MB2136.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:51b::8)
 by AS2P189MB2319.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5e4::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 12:52:45 +0000
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;dkim=none (message
 not signed) header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS4P189MB2136.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:29 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:23 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 11/29] valgrind: drop sigqueue musl patch
Date: Mon, 14 Dec 2026 13:49:01 +0100
Message-ID: <20261214124919.96271-12-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0489.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1ab::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS4P189MB2136:EE_|AS2P189MB2319:EE_
X-MS-PublicTrafficType: Email
client-request-id: 51760d66-ac5f-4cd5-ae0c-6d5de190f082
request-id: b7317cb3-83be-4a76-6ace-08df59e0be00
X-MS-Office365-Filtering-Correlation-Id: b7317cb3-83be-4a76-6ace-08df59e0be00
X-MS-Office365-Filtering-Correlation-Id-Prvs: b7317cb3-83be-4a76-6ace-08df59e0be00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|14060799003|366016|41320700013|23010399003|1800799024|35042699022|11063799006|12006099003|6133799003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|3023799007|261009220027099003|22082099003|18002099003|261028144727099003|56012099006|261021121427099003|261021133027099003|261021135927099003|261102123227099003|261026130827099003|261022075727099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261021130227099003|261022115727099003|261026135527099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8jH4ESVoZXc3Wx9vXGK7h0hFOkJY3Ij8siLj1js5xTahLHpC0AclLnN5Pef2T5HCDqwFiTTMaaIimQAZ5p0gBiIn/0xF0wci3CvRuDiGX9bFrOU/gDFUplQTjnBL18ZZLzDfhTsdK3Bi37SV2tlTH9UvT4OBB2lNYqPIzIkCMv2Qf7B+t4zAuSA2fraf2StcK4u+vcFckeda6YFRbxq7P/eESwtoEISudSUoMldj7NWoJ/9233MOf24AefSvXKabqelYmknYSa7WZP21MGTOMQ+ht1CB88BGlhK3swfFd/ABb+FzHnDaYjuX2mKl0mkLM7zSUX8VaG05tzOmxSQpaaXG4df/Ad1+m5Cz0Sc/PmYrytItms1CbwCFyAIKzCKM1KfTpQ4rebLCyRRTGcqVuZk9FH4z4fsTuB1dUV/QuIiveYS5EUke8w4f9iLChgwb//hA/ru8xJTSOhPM+Fgiuge47IniHQhGHe1iDI3J6cP5YNaWBXKp9SMLzZnYXOuUXAbf8G+sCiW6KTwE5WD9u9wOmHyLn2CCkmilWiLE2O5BjSbfSJNV0gf6W/vVCIdyA2rJodRWZr08dhxaU/TzGF5ZdQ7v+gLV6D7wNCbCnbQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS4P189MB2136.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(14060799003)(366016)(41320700013)(23010399003)(1800799024)(35042699022)(11063799006)(12006099003)(6133799003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(3023799007)(261009220027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261021121427099003)(261021133027099003)(261021135927099003)(261102123227099003)(261026130827099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021130227099003)(261022115727099003)(261026135527099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cONX3GkIhPRjAe4I9Ijl29So1tzpn/6aleikFaYQFj8CHeHcG6MeJjPLyJN/?=
 =?us-ascii?Q?pb9vWcwWPttnH9NqgMDnnQ0TiBXTLifl2CcKJiNjHrPmqVyiHNaqxAONgE48?=
 =?us-ascii?Q?H6fJdzbrLwHeSXrneqM8MTn2QepqjdSQqIbP8mofyBWjfOVyQ+855Vzv15EM?=
 =?us-ascii?Q?j0+UaGqRT4d59U8sjaaXXVMoMkC7oV1bxaAPv+zabxHl/tR3Qc+KP2dnTjJG?=
 =?us-ascii?Q?DPI0UFucUeH3K8zwBD2YRoAv2oKudrEsKdfE7ViisQGCKS2TQJHPXxInkJin?=
 =?us-ascii?Q?+gLiN34jNQf0dJ+g3IF4U81+CdWTetOh1EW0Z02JQQsCO/ON2Nb4aNPcKjTc?=
 =?us-ascii?Q?VwQXLilKlU7MNF1O16vw4E/UTWEJOVWnpi+hqsI2VPYr+CiU78bZ8Jh/DDlu?=
 =?us-ascii?Q?sHh+KU6L0avc3dBt0romOmr20A5+R+QiESypQTFxcepbFoZbwpbnyfpl2C2u?=
 =?us-ascii?Q?QPpYMYZiVMw0nDCPB7/Q8HeSwvYH5OzHO9LLGuD7QTBSDPyltBEXKtE4U+7O?=
 =?us-ascii?Q?lrQCxFjZgC3izQKKEplQOSGI77Cs91vKOcFPnhjzdRHWC5vbrJjDzRoAMDxP?=
 =?us-ascii?Q?l/av9bNHNB6WT4iN/0+XTw//ahrCzgMzkEqYPRKBenDQd62D+NFlN7IzZI+i?=
 =?us-ascii?Q?UexlhLYEXTc+1K8L4Rv4Lfn8IWEtZo1QQGHx6QLfdsowpOu2j1o0MgTEMc4Y?=
 =?us-ascii?Q?LF1bvlGmV8sra9NCU4HQPvbcxY9gqfzEFBBoXWo2FTxC3NUnRc4YcwuDj1VS?=
 =?us-ascii?Q?km+CHtoKuV9neOx4sdSj04NdtwHmjRqcynBns5PiYSvK3z2dXmdoyA5WlXH0?=
 =?us-ascii?Q?ak0xIXsBUFgHqVFgkXYXSPqlTskamt3Mk737CeJEL2JphttDMcDImifNbcrW?=
 =?us-ascii?Q?LHCF47s7q7ZFDgOgYmcT2K9KFW6OjAqZDDg7QJ0aq9kX+NumTcQQJ/PhfWCj?=
 =?us-ascii?Q?m5KbAUEuB4bQlgaJRAA33OD5jqEjSxRcz6AhcVhSTd3mkX7E9KZJ7LoqPSUK?=
 =?us-ascii?Q?o1w0zQwUfafBMPPxVjh1HseFs9Tto9krTAfwYoN1xXfYuerIaqO3TFirw3zn?=
 =?us-ascii?Q?dmirGBsjBVPW2xr326aQ12LGqBoQuCxw/m6O8OHvMElMRCVgn0LpQD29VjXD?=
 =?us-ascii?Q?s3OeQGWB6HTC+Fr8S9Z0FLKGInUQvFvIlTLvwIuv34YPmomS8Q/SFXFdiG1W?=
 =?us-ascii?Q?NZKHFj3hQraS+qSP+fv4z1qpMIgMvY9S1P+jWh+m/sOTU3mkChHC4gt17Tf5?=
 =?us-ascii?Q?ZrPYYMA4WOPe1EypeO7yECCVPjZPvlYM6y/PqgYQGrEe2RBthihpblPXXs5L?=
 =?us-ascii?Q?KjuJ551weubrq0Z4s5D/145xc/UprGvBNODUvSGHSbE6xCeLOgsZloQRHtWZ?=
 =?us-ascii?Q?1uXdbODZABFPFKTxV6sQLR2c0Hur/SbBigcvboSt/TuXHNj1RRpb7/ANey8L?=
 =?us-ascii?Q?Z1xlBc7kQ6dyUrJkSEiTfvSjYyMS4+xVl9IdwNC1pLtbfm4IzpzIZkefM2w5?=
 =?us-ascii?Q?+UNqSuHq0s/XI/c8LTzFiAgoiHz6FVRQsyL1ggLhOdUlC3cBM/5zTOX9+62T?=
 =?us-ascii?Q?jQvZfS62FGhKdG/F27VxLWPULVWijW8q/PP7VYICtQXiSv20ySB+LVvcTNIA?=
 =?us-ascii?Q?SxNyo97svlF/xBAjXW+Xa0VtC/QFu3MrZHHLVBf5l6wG3UVD9kpQZahhWhpO?=
 =?us-ascii?Q?2l+GmO94aY5pU/IluvDsSBcRtGnIwzwSs9eBd8zHlZXDmeFmLtnGPC2yyxnU?=
 =?us-ascii?Q?KOR7+01FNA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: b7317cb3-83be-4a76-6ace-08df59e0be00
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:50.6812
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IJST/7lA8bLnk3b04L29IZ62ccrkfrvJLBrrngrh32ZE5Xs21KgkRpjVnY7CgH7YgTGGx6f2d3Z8i/UDtoUOeD4NZL+kY2s4Tka2SMzfzvs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2319
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:52:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252795
Content-Type: text/plain; charset="utf-8"

Drop 0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.patch.
Upstream fixed the sigqueue test to build with musl in version 3.16.0 [1] a=
nd it
no longer uses _sifields.

Tested on qemux86-64 (musl): unpatched sigqueue test builds
without warnings and passes under memcheck with 0 errors.

[1] https://sourceware.org/git/?p=3Dvalgrind.git;a=3Dcommit;h=3Db07722631ff=
47670fa193198f5f56a1b7582673b

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...ame-_sifields-to-__si_fields-on-musl.patch | 28 -------------------
 .../valgrind/valgrind_3.28.0.bb               |  1 -
 2 files changed, 29 deletions(-)
 delete mode 100644 meta/recipes-devtools/valgrind/valgrind/0001-sigqueue-R=
ename-_sifields-to-__si_fields-on-musl.patch

diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-sigqueue-Rename-_=
sifields-to-__si_fields-on-musl.patch b/meta/recipes-devtools/valgrind/valg=
rind/0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.patch
deleted file mode 100644
index a020d30ec8d..00000000000
--- a/meta/recipes-devtools/valgrind/valgrind/0001-sigqueue-Rename-_sifield=
s-to-__si_fields-on-musl.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 951319748b6e60615fdf12a59c6df56a25e39cdd Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Sat, 10 Jun 2017 00:46:39 -0700
-Subject: [PATCH] sigqueue: Rename _sifields to __si_fields on musl
-
-Upstream-Status: Pending
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- memcheck/tests/linux/sigqueue.c | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/memcheck/tests/linux/sigqueue.c b/memcheck/tests/linux/sigque=
ue.c
-index 4b6fb0f..d37fe93 100644
---- a/memcheck/tests/linux/sigqueue.c
-+++ b/memcheck/tests/linux/sigqueue.c
-@@ -8,6 +8,11 @@
- #include <syscall.h>
- #include <unistd.h>
-=20
-+/* musl libc defines siginfo_t __si_fields instead of _sifields */
-+#if defined(__linux__) && !defined(__GLIBC__)
-+#define _sifields __si_fields
-+#endif
-+
- int main(int argc, char **argv)
- {
-   siginfo_t *si;
diff --git a/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb b/meta/recip=
es-devtools/valgrind/valgrind_3.28.0.bb
index 94802267c8c..95c42501c5a 100644
--- a/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb
+++ b/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb
@@ -16,7 +16,6 @@ SRC_URI =3D "https://sourceware.org/pub/valgrind/valgrind=
-${PV}.tar.bz2 \
            file://0001-configure-Drop-setting-mcpu-cortex-a8-on-arm.patch =
\
            file://valgrind-make-ld-XXX.so-strlen-intercept-optional.patch =
\
            file://0001-makefiles-Drop-setting-mcpu-to-cortex-a8-on-arm-arc=
h.patch \
-           file://0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.pa=
tch \
            file://0003-correct-include-directive-path-for-config.h.patch \
            file://0001-valgrind-filter_xml_frames-do-not-filter-usr.patch =
\
            file://0001-memcheck-vgtests-remove-fullpath-after-flags.patch =
\
