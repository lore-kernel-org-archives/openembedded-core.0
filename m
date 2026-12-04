Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.12])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7985.1796390989075287510
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:29:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=dPREkA/X;
 spf=pass (domain: est.tech, ip: 52.101.66.12, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KX0FXxDpk7bLN/4HGFWOzLKXAjcRMTb+yj9IXzXPT6UWTdRIm6P9ukRXD6SOKTGtWnZRf4XblvNx4SkePGltZTAp1SoKOzl6i78A1KjhlC7WjMmav8mY+/b8g5YE6gNHUg0po8ZHNOLZ6srvC9IBac1PNGcR4GM8cIAscuYIu9iJKGx5EE3U/+ZVP1kVbAsS/35yq+ryg/TJyc+i6gzmdh3BHjYhPWLBsWwURuUA0xp/PIwJtlOG4mJmc2Ft2GUk5aUO7SV6MBkxDQiKcdfN9wMLwt5GlPoVCqQ2233czqaIZ9iPPCuhdfkDne1+KwjgWfd41ucTp82XihH+OeF20Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6sLOXDjrr9YR+X5jCXAE4cBHQYd4c6jIauKEVIK/EUQ=;
 b=BKmGc1orotlWxURpxwF4I212xqlU+mOr671DkbWPeJJ8thgakBib8QBowIh5NJyTvqmge5BMYHu4YtBAhzVPEB7ioRYW0Fwo7KEeWuunFdwXWOPPdadAe1UihKx+SiI8aE91IDpYewYcNMC7eM10NeHGMOh5XZhDKOfPqTNyqH59k+XUKGY7atPLVxUrSyErazS9jF0+pInzMKE3DUtMof35Sp90yA50E9WqZfHgjAK9CjUSi7hdBwMP/kGjM7OuZaYkl5Q8QEWIwzkj0h40ShHyWqYWyB4uVnVlcmqlad6EkPOYCJqH+lh5PsnwuDk3LqEUFl6I3pWnUq6VbJJ5rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6sLOXDjrr9YR+X5jCXAE4cBHQYd4c6jIauKEVIK/EUQ=;
 b=dPREkA/XmoKP0zO/7vt6vHwuzmfMENA4Nh+16lzmEf8tuUPK7wuNnXrrEmYbmEC3P6dAIbJBoR3P/Hv8enPxQSRE268BQUsPnYSnB2+OJ0G3TtOV72KiD4VV+zPoW2R23hjtwt9blw7oy1njTkq5NbFBqRI2nylg69nEy3MGZKz+BMPBN9FE2T1E6ZtTtH9FyTjoxRif0QhgpG7wFiW+W0ATFixvBNRN9MdQF26W2JNYLA83qFb/gTnsAFFMAKtx+zXmvbVZ3JQVGFUCtTZ8GzByEgfVzjAwB8fh4QnpwMOcxC89DmqpMByogSDKTIBK8EYw7n4IOZt7oZYCER7OjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2529.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:637::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 13:29:47 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:29:47 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/3] ethtool: drop Automake test target dependencies
Date: Fri,  4 Dec 2026 14:29:38 +0100
Message-ID: <20261204132938.89486-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204132938.89486-1-jaipaul.cheernam@est.tech>
References: <20261204132938.89486-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO2P265CA0485.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13a::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2529:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a1871d5-d86c-40c6-d45d-08df520aaa25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261022115727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: iLilmFxGyqLmn1oeEYdaoldBg8dQineR5Ih36Wk7ABeAtsTDX7XE5sKJRgaB5Q0G/tdaE3nUm+7xAHZKM0V64T0SvWT+rjac1qSB/ipV6p2+v3aiZh6wp0qvMYqbcY1rLMk9dUSr0zz+U9kV4RHanRlwUustqCbNiaKvZgzvTauGzE5qfJFNPflyAVZ/soHrAJFYoZj/OZ2cj75M4HhSzXjVBOBbyW6uAzSC7t2RcnDExiBUPs2h2/wmEwcaOlYJBsVSdrovE1S96DbuH+l5ieoKGimMnpv1eSz6y9GD0PDgMr8wtFfHcF539OYMR9YMAWVL7fLW266QanzIdMC9nztyTemnhCp9MxGuAD9VANJPk+OG3NbJdHy3vwf4EK1D+W4GSNe8MsBQkPVI1V6TXg20FepGkETjq2RqBvLjd7XQPZpgV34Ds5fOnvhv+6CVYWO5gLNtGZTZIj4kYlsrUg4i26DknOQcorQGXkjcnemAHamjCbaJTd+A8Kedg5zd+NcpsOuHax/HDcazy/FPIrW15sgsNRSIatWcef9KsJqc0ebdr/Ny7AG/acSyOhgL14m/VNUXvv/rgTALT4VcyIy9pCOBDN7NfJVWveOw9HztuqdsTssi+mDV2/tNrUBw
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022115727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XXfZ7DTJtp6oaf8mi5YSdCVnWMwjZBccDJjyvxCcJRT2xbC/fDaxbbS3fr7a?=
 =?us-ascii?Q?AdfYDED6O1WliMWdNmgIY/+zakm/gzVAw3FyAHxLHZ67sa5vCBxIvnpw48II?=
 =?us-ascii?Q?nr5bXTIi/V4ERdSlN5DcTLzL+/AO6elabF0V3bg0Q9zi9CCltlUqdPxxPJx/?=
 =?us-ascii?Q?fcy6lf6rFlyD5OPI8x2nNH1m9/KVcTkQBL3/PbG3JQOx9Op77EEWCJorWpEp?=
 =?us-ascii?Q?RfYIKPQSYYKPYZaDX8l9UghC3O6uITZlWPnaW0Ydq6ifYtm4LGxriiCBzvxW?=
 =?us-ascii?Q?Ir1XhW74wzUEFqWPdFxLe76c8wvKUo9dJd9ItQ0MkRiBYJxA8mDdut+W0Qnq?=
 =?us-ascii?Q?QU4gZBpFO5LO1NzTU/qxG5L38wLypqmRSMS0NigeQQwU799VM0qtelKeSNRf?=
 =?us-ascii?Q?SIicfORnIja9RGKOqqqqDCO1y2NWWuMkhHswnNJg66+jxd7ODx6SwgNl+03z?=
 =?us-ascii?Q?l+7Hgp5FPsbj0f2lPJB/9rGvLo8UPAPKfhsQuNDB6A2sQxtZAcuI310+CRb7?=
 =?us-ascii?Q?pgQope8MEp9D26MMRbzxWc6gCCY3m3AVRkIUCwp734HALKqVsREcW8y6HT4O?=
 =?us-ascii?Q?p6j7KvFutleBAQjhZbEFxTpmXyHj6MKwTGNhLxjJ+q/kdHLXqvgMl2M4eIz1?=
 =?us-ascii?Q?mEwbTiJeKTqFFuRB4I4xnAZ0Wdx/SETF+D1Jo3dyuTyJF3LjAoBwo6Mjzmm3?=
 =?us-ascii?Q?hrM/DaNGyzXnyatdJcXH7cXIndAVjblszW6Tl+I30WLcfGB5j+7ZCu6jscxV?=
 =?us-ascii?Q?nlIRTmHdYFDcE3s+9afqLJd2mGS52JPW8NwmGUoLPsBx35tUIkqtL3hcROoq?=
 =?us-ascii?Q?KHHLQzTjjJql7si343vUqisDDqnPtLnM7vEpZs2q6sfN/k6hqCr4VWWCc2AY?=
 =?us-ascii?Q?ANTkV/xZj9iHoNvUi5GznDrdTOfYrI2qm5QoNkxUlcOgOHdgPgf7j/DCFbd8?=
 =?us-ascii?Q?ql2GATwdZqkX4lZNPrS31Tk/WrHJU3LYQSzPAeFCipzXgk8sirb5c+wvb/OE?=
 =?us-ascii?Q?3KR05pg9mzzmtY238GmVqKcGMkE89zPFsTu05DKQOsblwwDp0XWbsMbbAfKG?=
 =?us-ascii?Q?sWOdGFdTXuSVdYQVPkG7tY4mYSJyGWishNE/JqxIvp0X1c4JxPULauATw6Dv?=
 =?us-ascii?Q?M12tSrUvoUK1Y1kfN/ZMKr2c+c8yM1esmkn15+y4lwJAUhUkLL0S8IemyILr?=
 =?us-ascii?Q?zw+Z/HbREKNxDktfAzXzycRwAjf1O8PBHMba2eKdi3/75V2ncvBJoaMYhO0q?=
 =?us-ascii?Q?Gt/J3jJ4dS6GvsaFzRhd0+xktzLy6fvgyAHZ+glmxeFlqfKDI4ErZakhaU9Q?=
 =?us-ascii?Q?hTH+Z1qz8xFrcafWlhTcbFSDyx4m7p3vT8I/PT/iTvgqkuDAkXgLXLaEMZVy?=
 =?us-ascii?Q?OcpvPsl16/DwYXUNFmkKSeFOrso4N9cSN/wd1ZYrpPAItCuun4wNyryw0b6P?=
 =?us-ascii?Q?3Wl+cMH7vrdQc+R1/WLgqkW2zvjplVcdJhLeSvTs6MprInYV/lFXrAAiH+A8?=
 =?us-ascii?Q?z+pQUY6LluCcx4ErDCcMdpG1wvVzDUHo5vvbXEuF56Ex3bhePSj5LWurEaJ6?=
 =?us-ascii?Q?HsRUH2I43/kSMFdjn2IdOlmwE5x80JQVcSRkhRmPmqy6nJyFNEQPYcfFz1yT?=
 =?us-ascii?Q?mM5kl6G0ly/piPNKwof+inc8nboSxhgFj4DAo98Oz4bgxHbIZx30yhwWpamW?=
 =?us-ascii?Q?dYt9CoaOG9rmV0ktX30bnem85qxtCnIfbU0ND9e0/HNxo4+NftUU0rqUwqbB?=
 =?us-ascii?Q?dYimjh5uCQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a1871d5-d86c-40c6-d45d-08df520aaa25
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:29:46.9343
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: usVqdTwDZ6EWoQbczBDk3eUD9J64aZUpHiHgZMAVbsq/uO2+AGfLUdYpkE/TA+7/oLx4oHzCo8sUX2N7ru6qMGGuEdvOpIREaksOmKX6+p4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2529
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:29:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251982
Content-Type: text/plain; charset="utf-8"

Drop avoid_parallel_tests.patch and run tests directly from run-ptest
instead of using Automake test targets.

tested core-image-ptest-ethtool on qemux86-64 (glibc and musl),
qemuarm64 and qemuriscv64.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../ethtool/avoid_parallel_tests.patch        | 28 -------------------
 .../ethtool/ethtool/run-ptest                 | 12 +++++++-
 meta/recipes-extended/ethtool/ethtool_7.2.bb  |  8 ++----
 3 files changed, 14 insertions(+), 34 deletions(-)
 delete mode 100644 meta/recipes-extended/ethtool/ethtool/avoid_parallel_te=
sts.patch

diff --git a/meta/recipes-extended/ethtool/ethtool/avoid_parallel_tests.pat=
ch b/meta/recipes-extended/ethtool/ethtool/avoid_parallel_tests.patch
deleted file mode 100644
index e244850f06b..00000000000
--- a/meta/recipes-extended/ethtool/ethtool/avoid_parallel_tests.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From ed7f83a6be18b659899fb3d60a04b91bf5abae77 Mon Sep 17 00:00:00 2001
-From: Tudor Florea <tudor.florea@enea.com>
-Date: Wed, 28 May 2014 18:59:54 +0200
-Subject: [PATCH] ethtool: use serial-tests config needed by ptest.
-
-ptest needs buildtest-TESTS and runtest-TESTS targets.
-serial-tests is required to generate those targets.
-
-Signed-off-by: Tudor Florea <tudor.florea@enea.com>
-Upstream-Status: Inappropriate
-(default automake behavior incompatible with ptest)
----
- configure.ac | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/configure.ac b/configure.ac
-index 0289eb7..30261ee 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -3,7 +3,7 @@ AC_INIT(ethtool, 7.2, netdev@vger.kernel.org)
- AC_PREREQ(2.52)
- AC_CONFIG_MACRO_DIR([m4])
- AC_CONFIG_SRCDIR([ethtool.c])
--AM_INIT_AUTOMAKE([gnu subdir-objects])
-+AM_INIT_AUTOMAKE([gnu subdir-objects serial-tests])
- AC_CONFIG_HEADERS([ethtool-config.h])
-=20
- AM_MAINTAINER_MODE
diff --git a/meta/recipes-extended/ethtool/ethtool/run-ptest b/meta/recipes=
-extended/ethtool/ethtool/run-ptest
index 1e245da112d..a238fa0408f 100644
--- a/meta/recipes-extended/ethtool/ethtool/run-ptest
+++ b/meta/recipes-extended/ethtool/ethtool/run-ptest
@@ -1,2 +1,12 @@
 #!/bin/sh
-make -k runtest-TESTS
+
+cd "$(dirname "$0")" || exit 1
+
+for t in test-cmdline test-features; do
+    [ -x "./$t" ] || continue
+    if "./$t"; then
+        echo "PASS: $t"
+    else
+        echo "FAIL: $t"
+    fi
+done
diff --git a/meta/recipes-extended/ethtool/ethtool_7.2.bb b/meta/recipes-ex=
tended/ethtool/ethtool_7.2.bb
index 0ae1ebff377..cd8274e7974 100644
--- a/meta/recipes-extended/ethtool/ethtool_7.2.bb
+++ b/meta/recipes-extended/ethtool/ethtool_7.2.bb
@@ -8,7 +8,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Db234ee4d69f5fce4=
486a80fdaf4a4263 \
=20
 SRC_URI =3D "${KERNELORG_MIRROR}/software/network/ethtool/ethtool-${PV}.ta=
r.gz \
            file://run-ptest \
-           file://avoid_parallel_tests.patch \
            "
=20
 SRC_URI[sha256sum] =3D "b2f2f1e94c3b6e35715d969185a0208d411586d88f49ccbad7=
40063e51720f94"
@@ -17,7 +16,7 @@ UPSTREAM_CHECK_URI =3D "https://www.kernel.org/pub/softwa=
re/network/ethtool/"
=20
 inherit autotools ptest bash-completion pkgconfig
=20
-RDEPENDS:${PN}-ptest +=3D "make bash"
+RDEPENDS:${PN}-ptest +=3D "bash"
=20
 PACKAGECONFIG ?=3D "netlink pretty-dump"
 PACKAGECONFIG[netlink] =3D "--enable-netlink,--disable-netlink,libmnl,"
@@ -26,15 +25,14 @@ PACKAGECONFIG[pretty-dump] =3D "--enable-pretty-dump,--=
disable-pretty-dump"
 FILES:${PN} +=3D "${datadir}/metainfo/org.kernel.software.network.ethtool.=
metainfo.xml"
=20
 do_compile_ptest() {
-   oe_runmake buildtest-TESTS
+   # Build the test programs without running them
+   oe_runmake check TESTS=3D
 }
=20
 do_install_ptest () {
-   cp ${B}/Makefile                 ${D}${PTEST_PATH}
    install ${B}/test-cmdline        ${D}${PTEST_PATH}
    if ${@bb.utils.contains('PACKAGECONFIG', 'netlink', 'false', 'true', d)=
}; then
        install ${B}/test-features       ${D}${PTEST_PATH}
    fi
    install ${B}/ethtool             ${D}${PTEST_PATH}/ethtool
-   sed -i 's/^Makefile/_Makefile/'  ${D}${PTEST_PATH}/Makefile
 }
