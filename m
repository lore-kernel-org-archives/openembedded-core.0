Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.60])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10978.1796993013988473139
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 04:43:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=fWHpcLVe;
 spf=pass (domain: est.tech, ip: 52.101.84.60, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YkFhYQS7rkiU4tYvDjznCi8JDMVgjOaBoZ7a0XmExDwFP72gQPFV8mVV5HsOBaiwtVGMEfxhZEUHVoEJjokRO7Vurco2mqxB/19w8v4aCDjjowxv2tw1fq8VT1AL5JJ2C3cM9LYhSVRsCdQYvfs6fBVMgw4g6LZauqeckrNHvBrvrnvME++ZPrXaG9nDR/6pkCK3jj+U4GTevXWK1dQxqiUHmNsKR4BEq20XUJ5/BCUucsAWT+/Sx9GaUWRvUrB0g0uFDCrfX9a9TO1f/2E3mz+FJ6E6zTZ5yDl/lPQXfZ1Df+h6yE6IO/hdxVEjsA8j27SZ6KG6kVoLESpiZf6Bbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3f1zoODzpknqdT+eiB5A2Gf1qgO3uBwvNlXph6NYG50=;
 b=X0hET1cjKDtwxUIv3W9WrXZd6ox61q6W4FedpFn7fx82QDZC3qzTfh7XY792536FEkEFC0oV3GmYOaibY8bSXtajuQNlTqgG5ITO6eyIp5EwUdEna48l8yNHkFJl9owzemwKBdVjQWci+2yTwaw1G7NeE8ZxUVBfcFInmCdLSv9K8YhdDgm97/70/bW56XXgQc8v3WYawiRsr3RdUec/v6NNqkrKYOTTCznU6Gc5WE3fzRTPUB3Hwg6utaMLXsq58eIcZeqgtuMtqdGiEG1pHlfpQdm2fbySRKYfAVJCVJhDKMREzIOIqQjWeJnInqXkejvHrBr+1ftOtdFp7NCixQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3f1zoODzpknqdT+eiB5A2Gf1qgO3uBwvNlXph6NYG50=;
 b=fWHpcLVebQoAZ4urgv+G4o5/rTtzsNYayPGnVY3c4Pv4wWfIkpsrFU2SIjlJ3u56W2zJwjfZP1voWynBK0TPyaXp2Tp6SX8GPtXEAAk4ZkSxUdJZgr+vLN16fQr1pjmoWJbFxZO4TvtIpFjgiNhG9GuexAUIorGsvcC/gfViw86/ktZYeI2+Sfm5wH/A+7mpdhydy5DOsOcCqfQXmVpJgLISZi8veAI3t23XZ+DoP015nfuQU7F5JYJr3eiz8aFQSBfKtIPtsK5bHAKB2u+uF+/TlVDZd4gtN6X2I3WvowJGkCEqDTPBbrdk9hdKtMNC3oBcVO5SRJKca4HKKc0LnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PAWP189MB2327.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 12:43:29 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:43:29 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org,
	daniel.turull@ericsson.com
Subject: [PATCH 2/3] mc,popt: use https for SRC_URI
Date: Fri, 11 Dec 2026 13:43:23 +0100
Message-ID: <20261211124324.72512-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211124324.72512-1-jaipaul.cheernam@est.tech>
References: <20261211124324.72512-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0224.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:315::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PAWP189MB2327:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5be3d60b-8e2f-46ee-bd00-622b60498c97
request-id: 3be8c314-030d-4aef-7534-08df57845bb8
X-MS-Office365-Filtering-Correlation-Id: 3be8c314-030d-4aef-7534-08df57845bb8
X-LD-Processed: d2585e63-66b9-44b6-a76e-4f4b217d97fd,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|11063799006|18002099003|56012099006|12006099003|22082099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|10067099003|261028144727099003|261009223027099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: BWTs94q+b2lRSJYrdXhJiAfR24P66UWY9lgW6V96+bH4vezBDcOPDFGeHlkvKMhEPgVbAIh/yQaBzw0O+dQOeCh8O3xgze8dj3AgQjwo5MKIXcNy1Ese40L2o7Q7KVFOEkxElBUjxnSC1+zPFQERWfw9w1o40hjFQaY8ktMMfOlcl+YKr8NsbACE+vAWe5k77KQWm2pcifpe2p0J+Yae63LE7G4uNrOy3VcBGdoMlSxPlgBBmWJKGInf+uuCixK4smL9GqqXlpHuZZHdxRm8kDh8MVWAYJ5GqsAavSDEEfSXfdBlmyDM215kLLhRDSo6TLTJ3fENKHa8dXgLwOofOlbt55BGIuSkf/t6MAsFeQYbyE+uGpAKSjvN0t5UNAysFvUfzZpk4aZd/fSeYi6PSxdfh03e4S3jls+FrmgIsGKozNHZkGf9KO0GFqP26ONiyzox+WTXRTk/2LOFPGi8MPKcQcjtjczqLW/5j+/ta+aD6UVVDnm/FwJUfUSbRtRyKMek2GFqkMb1VJd+bvujy7ml9gbyDVUBz4jztsgU/5PU802stxyhcz9sGLaDdXcSIl01QmuAZ6MQ9XFm3/m/hU+CFmbuQxXAcLKJ3yqWqzGyFoG0u2zTqHzC92r5IvRn
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(18002099003)(56012099006)(12006099003)(22082099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(10067099003)(261028144727099003)(261009223027099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jhg9FvNUZYCWARRx83ATkdkzP5pnIu1k1wOf4O7NS0wZ35P77EJ0z706hrF6?=
 =?us-ascii?Q?79INbZC+k71YUyUpsvvaniaujMCkW1KTBC6hzh+VEf42DDp9IO57VuIzoDSv?=
 =?us-ascii?Q?vhlv3Qc7H9GEeqAfRB5K28RbPCr9ZZJpK21rhiun9j9Q71aK0SMG2O9H+C76?=
 =?us-ascii?Q?hSaMdUahBytT1kaBP3S8YXL+eZZjhz9d953jnpXVuR1NMzXmwdfdojEKfox/?=
 =?us-ascii?Q?PY0irvAgw3Eyfu6WtP0lC8qD28MzoIOQ2fLnB9OsImvMP5joNEqHhD+oeSMu?=
 =?us-ascii?Q?4LnGA0mpeq0pCSDTBC7og6+AQ10LwWU0D1UVknUmkTCmK/8dp+cNVeVTxBsJ?=
 =?us-ascii?Q?12rJDuPcvseeQi5lqOo3rDHaPrxJ2IiQExyoxAi8N6U98tFOLxTZIAKGzB+A?=
 =?us-ascii?Q?KJd6WCz01BMo2dwgIbyljhGiDjK/zGrCjS/ahlPJYGNMEAXQgQ4Fk+6eP82u?=
 =?us-ascii?Q?h9dVY3yJBUITPVOfeQKe5JCGK6HMhnX3SVmCzAtbPl/wNeX90AvXtc6pnUjA?=
 =?us-ascii?Q?DgZMC8/ojMn9p1VYZNvpljQDn4eVN58UNnY0L18pdeifu+V5oaSsC09EHxiX?=
 =?us-ascii?Q?0nu7Md0EsBpjhn7UljQI5Ci4iTt/APF4G92Y+c0z2FRKZmXHr/4nvFYfznAa?=
 =?us-ascii?Q?/aYrnxbj0RLYk8Y/LAOSlTSUCsa9Gyv3XFlJiRmcxyRTe2vWlND3y/vaXCW3?=
 =?us-ascii?Q?SPPhY7tQ6/p8I6v03977KAoJvhRPEwOln79VaGikBH83QFBH54FaINk1ctMW?=
 =?us-ascii?Q?XoSGSJPKmrV0OkX8KF/bjV7dney2zHCvlAk8ZdB2fKFvEsvxi8ozLXdAfcbp?=
 =?us-ascii?Q?qt0LaCRCmO4wt5Cxv6uO3xtaYnxBqc+kHpLBcMFiYtronVJvWuLidIGdZiRj?=
 =?us-ascii?Q?QTMk69WpxSpLxbe4kW9TTK0C4/uGOLzmPPy06g8PsKNkSCZUP9K3nVa/t5nq?=
 =?us-ascii?Q?x3SeJCMZnqgeOLB8/2KnYi2hqxocCkOiP4Fze9BNT/rDiOoZBqrdgwoRBuPu?=
 =?us-ascii?Q?eFST9SK9hImwtcslacRRNa+LpfUcGTuVU+ueIXjWfWuITyKFohETX/in6hVc?=
 =?us-ascii?Q?ZCMtHFFrhSlbd+44cLb/XEuVhuEMroFwKucB/V5/S1/PjbHCp/q9mp1qQcvz?=
 =?us-ascii?Q?A4UWt25FGM8T4Q7Mc9m81LGtVLdrOkmL+kAg4OpCI+KR+4wAaxLXvpi7FkVo?=
 =?us-ascii?Q?yxKVdsUQXY42X+YgVvpY/yI+p9msoQiV0r4hEw6BNP+t9LS/ZfeocxNPv1kr?=
 =?us-ascii?Q?KAI0iopUGrhVm/xqjZn4Aw1R3QNQ6iEsc8n7NXJY0c/jzI8wIAw93gLX/7yE?=
 =?us-ascii?Q?fFSqZ0q9256bd/Rrh49Grbvy74yxgW6CKPX1zsfr56s2B0/mVwSkKHgeqmn9?=
 =?us-ascii?Q?MMNHfkR9pcKOODQwoDfLhJsVYXJuCVIji4xgQHHTcWNlIwBJa1b5oHRIRZm+?=
 =?us-ascii?Q?qS/B5oO1fq4JD6t3iVFi1H1QrC40HgfO8TA/3jT4Hwp7ePCEyfF40mVAiB9M?=
 =?us-ascii?Q?A9iO7OknVpy3E1L++I0ewcUNrUHZxDBZmEsoVYYILtBgcfLFcQYBJrI3BXW3?=
 =?us-ascii?Q?bRBT7YshEid0dxJEvicdRIaFAX+xIF3U5EN3JjapwPyYcFoOzHmb2bsrTi/p?=
 =?us-ascii?Q?9hsfGDuDDp5dYTvIBEUm5VQuY95Cx8OTgCTaDgzy0zGzy4YnbrQa6nFAME/T?=
 =?us-ascii?Q?2zbQ5vKS3TlrNhaw/1Sgv4Azwe3eDzmkyvuVskDXCxpFheqYsSnL+x+53R37?=
 =?us-ascii?Q?Js1O8LhYLw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3be8c314-030d-4aef-7534-08df57845bb8
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:43:29.7179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8+a5YAQJRrg2CKcMjbXiQZAWTa58aymORLvGsJnvjr/AR7kUxDDxlv23VXrUDO/roQLuk4FWGWeAeRqW1cElGUobTtSISkIcbCTxXF0x9zc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP189MB2327
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 12:43:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252620
Content-Type: text/plain; charset="utf-8"

ftp.midnight-commander.org and ftp.rpm.org are aliases of ftp.osuosl.org
but their certificates do not cover those names, so fetch from
ftp.osuosl.org directly. The checksums are unchanged.

Verified with 'bitbake -c fetch mc popt' from an empty DL_DIR.

Suggested-by: Daniel Turull <daniel.turull@ericsson.com>
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-extended/mc/mc_4.8.33.bb  | 2 +-
 meta/recipes-support/popt/popt_1.19.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-extended/mc/mc_4.8.33.bb b/meta/recipes-extended/=
mc/mc_4.8.33.bb
index b09416415a..8f4af28d05 100644
--- a/meta/recipes-extended/mc/mc_4.8.33.bb
+++ b/meta/recipes-extended/mc/mc_4.8.33.bb
@@ -8,7 +8,7 @@ DEPENDS =3D "ncurses glib-2.0 util-linux file-replacement-n=
ative"
 RDEPENDS:${PN} =3D "ncurses-terminfo-base"
 RRECOMMENDS:${PN} =3D "ncurses-terminfo"
=20
-SRC_URI =3D "http://ftp.midnight-commander.org/${BPN}-${PV}.tar.xz \
+SRC_URI =3D "https://ftp.osuosl.org/pub/midnightcommander/${BPN}-${PV}.tar=
.xz \
            file://nomandate.patch \
            "
 SRC_URI[sha256sum] =3D "cae149d42f844e5185d8c81d7db3913a8fa214c65f852200a9=
d896b468af164c"
diff --git a/meta/recipes-support/popt/popt_1.19.bb b/meta/recipes-support/=
popt/popt_1.19.bb
index 6161d4a7c4..114521aa40 100644
--- a/meta/recipes-support/popt/popt_1.19.bb
+++ b/meta/recipes-support/popt/popt_1.19.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3De0206ac9471d0666=
7e076212db20c5f4"
=20
 DEPENDS =3D "virtual/libiconv"
=20
-SRC_URI =3D "http://ftp.rpm.org/popt/releases/popt-1.x/${BP}.tar.gz \
+SRC_URI =3D "https://ftp.osuosl.org/pub/rpm/popt/releases/popt-1.x/${BP}.t=
ar.gz \
            file://run-ptest \
            file://CVE-2026-18743.patch \
            file://CVE-2026-18739.patch \
