Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14624.1797613416202379736
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 09:03:36 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=lCIL0f0j;
 spf=pass (domain: est.tech, ip: 40.107.130.69, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jFQ9g0rkngPWD2vLVeJ8M7UJMm7MhWDGwWI023Nq2LNe/JLDqY2sQKFXk++e6U40yC0N8dsG/tkex6WraiT5A4sKGQ4d3OilK0bVrEeszc6iYsmONy5NQen7SCBcJEFgQsEuMtLUFtbtaUe4tezJcbsY1froRAMOxMr16HUyzeBhzX0hKYVGRoc2X1d4AARD1uZlGYNuvBRsu4HuFmFKLPkkXHt1+TjLX4xTLsTqP3xxnsRtiln/XJfU+YarmfXWK7t5pQCqT1cMCVoLzWaXVVkEOdbtnctR0ti1nQk/82q5W/LwjtXV59hYBhxcaDdBn1SHbWhxNp7mXIT7AYj3oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ikJhg1KnoslD4Ziv6ajI4jwBgbmgIi5DuVBAgNJeJM=;
 b=XwTYUShMWIguvR0L7pnsxreeKpskWzqKdYyrqhAQOISofcj4zsW8YcxXkA79XNGXNLwahbdOELoZix1CLp1BHmQ0MEe3vdIl8Y94kJzR/+gpuRSS+f9TG//TRm/YnJJ4Q3YP/qlA4Rn7grtS/ToQ9WqZJiHlZcwmprdnK8GOKWWB2z1L4NCOBDv/i3WeLDa6wYUk2g/BpU3sz7iEcjZsYOkaL7r6zAOaiod3i+sfBM60wdXvVGe9ygvtADMVEyPgYQRrKzYRrRYOmJ8ZsTYfszNldh/HSAk35/Uja74bcRi5XwDQi/d1129Q19744cgWRRNoAKTm4cx4A5hcBE/d+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ikJhg1KnoslD4Ziv6ajI4jwBgbmgIi5DuVBAgNJeJM=;
 b=lCIL0f0jq8RIAt0U6g2TcvkHuTiGGgiUDvuQSFcA85iq6o7jBTu6xikon3pg+qDVYel6eCL0Lw3ClGTgwBe0GoiH7ERUXQWvItjvB+AlmcGynXm9Lm8KcBQaDq54naZUwxbNUXPymJ3Typ1sYX8BX52MJJMOPb+zNod5n61BO85BnpSDgWWSufG/9J8wY2kndUXWSvpfps/rmHAtvj7kplLwrbmYDMI5aSbZjZYnv74z1/+Z9xS6bqOeWpjrwqLiygV7fqxlwZf8L8TfCEHgz47MoiYhfj4n6woGG76Uzpn9CHAVN8iUMaunyz4GakQGXSGMfT2LqFb71YcrO8WdBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB3251.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 17:03:31 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:03:30 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] bind: drop bind-ensure-searching-for-json-headers-searches-sysr.patch
Date: Fri, 18 Dec 2026 18:03:25 +0100
Message-ID: <20261218170325.60107-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218170325.60107-1-jaipaul.cheernam@est.tech>
References: <20261218170325.60107-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0543.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:319::15) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB3251:EE_
X-MS-PublicTrafficType: Email
client-request-id: dd3b8859-f28a-4a98-ba75-b5d7adc6d193
request-id: 9783e04d-3918-4f9e-1292-08df5d28d794
X-MS-Office365-Filtering-Correlation-Id: 9783e04d-3918-4f9e-1292-08df5d28d794
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|261022115727099003|10067099003|261026121527099003|261009221227099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|6133799003|12006099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: CnLhBMS2XfpR/2sVB0YW1suFqVJjMPuAHauu6D9HMYAsnXXbYmqop1aXc0P01HkNhgRKHYOyaq6y1Io6xer6DfT1t4jlV7wy4e9QOwY57fqB8vNEKPVFQt8Hh0P3+lKTRFEXWbpTFWapKJr1hMWpRpfu6xHcahyEC48Qn/CaUrLmBymXnVOXD81pcxTbStpBVwAJsufmwOwyA46povO10BH46+GZCVzFtsX5UXBFSsKqo+2ub5Qw9nIcjLK7/YuJhBCGuC8I4hqYLMEXdzEZO8168AncQqqHNbGs2U+IjIgcdnUoRFYtBoPKSk+p4Wc0vnt42Zk+pTQ+GyXnFr+dggJtcGRVLRSlP2iDy45so+Asfop5sLhfXpaU/QKifye2FgriruysGBfx4eT6aiSITmpo5GGB+mXmIA8OBLu67MmTpGmN/bjzEMssCnUmAzvWEbsbdbilowvGHVgRH4KMh3X1O9LSuY2mnBYepKhGws8udiFtH4Pa8lq1SPLR9mWTYCO/GMkJLPNyLtHbYd7MpFwqmV1LoytyqY1WTMMGKYvb6Uv0XKCqG5u0DEgAxhbZRru+r3WxwBhW293/2WPLPihE4j+FAk2Eqqj01NmhuewT4eMI+ehAdnux+B4HkVkF
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(261022115727099003)(10067099003)(261026121527099003)(261009221227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(6133799003)(12006099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?A+PrufTxJC/lW2XebZwfEA+9txWIj2qMuZmP9+Ks0jCoXqTNhItxHnQ3ZBVy?=
 =?us-ascii?Q?SceVq5V2V4jZlPOZEDUuUD5+4Hr41vm7kMt0KPulo8DSahvhIhZsRpjyWipC?=
 =?us-ascii?Q?8BZrRqLAKcpiwXoZQ/L6T7STCQMPvo0CJ0zoGyHtTaPWObAjpVKCb9VLCVIC?=
 =?us-ascii?Q?diqxbI6yaxy5atxodt+Uk9FFS0E2ze4ZCh3A9OE0vVY3W7o+2wkeVESVeATo?=
 =?us-ascii?Q?7tSDbctUMjUYb1cAPSxt8+PeF+/YlYZMbXIZwzFmj9z8hIaCzO/l62gDneEO?=
 =?us-ascii?Q?0G0400hGI8Hl3Iva8mHrVCuDA4+mw5bqCvHmq6PD6haOzA1VwQuQSRRA94qG?=
 =?us-ascii?Q?FbfqrMfJhp7VAyr++SDG0I8t1YgUb10KuzIDttzG2FCa8sVeocmmhWSs7Czq?=
 =?us-ascii?Q?qm2mRYpjhtKEfLSz/3GwHJ2qpNitYN4bhZqMdY2IGtQr072/u3LJ2pFjToVc?=
 =?us-ascii?Q?22pfhuROtV+kQuIjFXRpWlPiNAjNkY+IHlFm/gmiKDl/0khjAFkT0bxw+dam?=
 =?us-ascii?Q?BgbSQx9BKmmHpdiY37qV1SH7AOpVPOdyl2bCTxIGbhx98JP6kSNzGhOjFE6/?=
 =?us-ascii?Q?Dqv9i7woD/1SgRHnekRNEZOSAx2iUyZbvFO3y/io2LKGcbb4fnsqmt02Zj1f?=
 =?us-ascii?Q?1PWA+WNl0H1gZulYgZk4IwXr3TviI95do7qNyVHhzEB4RL8whadl0IuEDvhE?=
 =?us-ascii?Q?qPEVMJrUIlY9lNGgffIUOsifHQDH3oE2WZL9vdYVDBEtexT62aMtNX/+pt0p?=
 =?us-ascii?Q?F2JdobL8SebIMSwkMWgQ53Hxuq+mKPBWg5bbGDKei0ZuFI943jeURk9u1X7y?=
 =?us-ascii?Q?9PFChMOCIL97xwl6chYWaQt5Dpv/xT/wWydHvXZDO6NudT6HYp9RJMPtDoQ8?=
 =?us-ascii?Q?9OS4aYkWK/qLFepQ4O09UVC7cw7d/+34eH3YSeSjmCk7DxQpOUjAH2N6pi8H?=
 =?us-ascii?Q?UkkRr5J1jo/pqanyzcl3qFRYLsWDqb0RIJHGOWDLdBv8cf8578OLpFLA3iW/?=
 =?us-ascii?Q?wBq31IrXlbvN7KbSuLz59ncfzMMfyjdEwHynxAiSrfvRkiyhv6T5t014wWjC?=
 =?us-ascii?Q?mOoRw1JgiS+H885RCRwkB5XWiEYToWsfioEikzR5yR8FA4vX/KGTg34gD16f?=
 =?us-ascii?Q?O28YsWhMTvjZwSdZQnT2dOPGyHO/DBguXmL73p7X0qGE582b730sJhGgDYAk?=
 =?us-ascii?Q?uvc7ShXE9k+YDX5cHiTWZ1580BTkhG56bQlB4jZ1ddTG2ySVn6zuaqNgqtKq?=
 =?us-ascii?Q?d7rXhmXP2d5tOc6pLJtzgskbdyS1E2x6JqKPetEDfG7qEnjzYmEV+4cvSB8Z?=
 =?us-ascii?Q?9zfaDfkMlcD+dV7vVdIFTE8P8DKacKw/xfWklBaHIoKZGB+IyCgJR5vHLwY7?=
 =?us-ascii?Q?T76/WuEopAvoDVdDYY061vsr48Mctj6TkddRk9K3p8FfZRQgri6zDVcoibtc?=
 =?us-ascii?Q?gjzPO1McNWsUrJyTt0PrxB0u2F6Ee2gi2iVPfIEYgIABWkkUkiGsjzMqK1jo?=
 =?us-ascii?Q?TCSH1EkxxjaldkFr7MAZN0kFX4IgKfML3LHJGwynQuKdSBrs2YNGfJ4DDXPH?=
 =?us-ascii?Q?5zbHXKa4IQZTd0fkNnbzqliLgd5f4acvtAlVFpD5yIgeI1AE2A3JPMxSSZPg?=
 =?us-ascii?Q?LSqoaCTyYz/nTaIu3HzSLPkoNjn5qN4dnY4WFiH1O3l9Zo2ielz5lpAPQFdU?=
 =?us-ascii?Q?L5qk+SR2PjJt0A2HKTHALUwxuGP9wnRp85PSBC4sko9y0KZ0egGwd45poQOl?=
 =?us-ascii?Q?XoED3ArPcA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9783e04d-3918-4f9e-1292-08df5d28d794
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:03:30.7950
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MTRnrkxBk5Y9BXOzxJUyZuqDDTAy8anF72RsuNWHKHKBe670/j1S3M7viHfE1Zy7TthVIzcJUm8cJFRC+z/QXZhsoSa/b9GFft61rmdlVOs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3251
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 17:03:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253328
Content-Type: text/plain; charset="utf-8"

The patch now only changes the LMDB search path, and the recipe
disables LMDB with --with-lmdb=3Dno.

core-image-minimal testimage:
glibc 22 passed, 61 skipped, 0 failed;
musl 22 passed, 60 skipped, 0 failed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...ching-for-json-headers-searches-sysr.patch | 46 -------------------
 .../recipes-connectivity/bind/bind_9.20.32.bb |  1 -
 2 files changed, 47 deletions(-)
 delete mode 100644 meta/recipes-connectivity/bind/bind/bind-ensure-searchi=
ng-for-json-headers-searches-sysr.patch

diff --git a/meta/recipes-connectivity/bind/bind/bind-ensure-searching-for-=
json-headers-searches-sysr.patch b/meta/recipes-connectivity/bind/bind/bind=
-ensure-searching-for-json-headers-searches-sysr.patch
deleted file mode 100644
index 86ebe80fe0b..00000000000
--- a/meta/recipes-connectivity/bind/bind/bind-ensure-searching-for-json-he=
aders-searches-sysr.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-From acc752b67d7f5b23f95579bc16af677c92d63131 Mon Sep 17 00:00:00 2001
-From: Paul Gortmaker <paul.gortmaker@windriver.com>
-Date: Tue, 9 Jun 2015 11:22:00 -0400
-Subject: [PATCH] bind: ensure searching for json headers searches sysroot
-
-Bind can fail configure by detecting headers w/o libs[1], or
-it can fail the host contamination check as per below:
-
-ERROR: This autoconf log indicates errors, it looked at host include and/o=
r library paths while determining system capabilities.
-Rerun configure task after fixing this. The path was 'build/tmp/work/core2=
-64-poky-linux/bind/9.10.2-r1/build'
-ERROR: Function failed: do_qa_configure
-ERROR: Logfile of failure stored in: build/tmp/work/core2-64-poky-linux/bi=
nd/9.10.2-r1/temp/log.do_configure.5242
-ERROR: Task 5 (meta/recipes-connectivity/bind/bind_9.10.2.bb, do_configure=
) failed with exit code '1'
-NOTE: Tasks Summary: Attempted 773 tasks of which 768 didn't need to be re=
run and 1 failed.
-No currently running tasks (773 of 781)
-
-Summary: 1 task failed:
-  /meta/recipes-connectivity/bind/bind_9.10.2.bb, do_configure
-
-One way to fix it would be to unconditionally disable json in bind
-configure[2] but here we fix it by using the path to where we would
-put the header if we had json in the sysroot, in case someone wants
-to make use of the combination some day.
-
-[1] https://trac.macports.org/ticket/45305
-[2] https://trac.macports.org/changeset/126406
-
-Upstream-Status: Inappropriate [OE Specific]
-Signed-off-by: Paul Gortmaker <paul.gortmaker@windriver.com>
----
- configure.ac | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/configure.ac b/configure.ac
-index e030b69..3969b3b 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -872,7 +872,7 @@ AS_CASE([$with_lmdb],
- 	[no],[],
- 	[auto|yes], [PKG_CHECK_MODULES([LMDB], [lmdb],
- 				       [ac_lib_lmdb_found=3Dyes],
--				       [for ac_lib_lmdb_path in /usr /usr/local /opt /opt/local; do
-+				       [for ac_lib_lmdb_path in "${STAGING_INCDIR}"; do
- 						AX_LIB_LMDB([$ac_lib_lmdb_path],
- 							    [ac_lib_lmdb_found=3Dyes
- 							     break])
diff --git a/meta/recipes-connectivity/bind/bind_9.20.32.bb b/meta/recipes-=
connectivity/bind/bind_9.20.32.bb
index 561f1ec4de7..0828525f962 100644
--- a/meta/recipes-connectivity/bind/bind_9.20.32.bb
+++ b/meta/recipes-connectivity/bind/bind_9.20.32.bb
@@ -15,7 +15,6 @@ SRC_URI =3D "https://ftp.isc.org/isc/bind9/${PV}/${BPN}-$=
{PV}.tar.xz \
            file://generate-rndc-key.sh \
            file://make-etc-initd-bind-stop-work.patch \
            file://init.d-add-support-for-read-only-rootfs.patch \
-           file://bind-ensure-searching-for-json-headers-searches-sysr.pat=
ch \
            file://0001-named-lwresd-V-and-start-log-hide-build-options.pat=
ch \
            file://0001-avoid-start-failure-with-bind-user.patch \
            file://0001-m4-Backport-ax_prog_cc_for_build.m4-macros.patch \
