Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.38])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74274.1797252667018132393
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ZyySV0SR;
 spf=pass (domain: est.tech, ip: 52.101.66.38, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gTPgyOyArdCRZ/cUpBWMvTGu7J5LhqV7YBlxaPBd8HOTRf/lIr8TW6+IHec0yAx5exuJpRq5cU/0wMvXQrLq1+MeziI4MTKMn67fevCVjh0E10TMOi9eUwY21BkObleQRNmBOW8vjBOgdal3n1teZzSEYqAdM/+pPAj4RGNrC+ewLFuHid9gbuqBV+A2Bpo0/vPI/xVRxjBwW95xjpw5aDCRhRfUTKh9HI2pj7cU00TymqUn7CqJyG+9TyNJknceFuxeqKXxl309BO8BPB0D4fk5ZGNP5+GlBv5TnmPsK244OFiBhlpC1x7Z6D0Snjg/TEg5DImIlIQNIjQcV0EcTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Uvk8LECSYq6RfmghUglrU2d0S2/j4OvKqvM+w17YZ4=;
 b=BvsUPMkeSoY79XsA+16qW8fz8Pog4IOdDHSI/lrGYoEDeKo7rBlbAuD4trnlKsxuFEIlM08jCZS1st9uM9zzh+5SCfw0UnnneoXWtuOJPdqi9EXfz34eRQrqh8XKPn7B5AcS/XV70NKyCQ2qn26eMGFHm2u0NANx/DuhAPh53IhBYgEkUZApgF01PHvy+spZr2b4NmVDjsGYt8VjuqNCmy1M2HrLVxb1snm1JiDbxgIyT4c+x8506Dybsvc7Eo55I0nCJiYkHSIQNHpoBwrREnWkbfeFl4TytkmH07EOgyPtonztzbp9glDkozTUUlJTtUjmcK86K1NLbWRlPMpdqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9Uvk8LECSYq6RfmghUglrU2d0S2/j4OvKqvM+w17YZ4=;
 b=ZyySV0SRT9KIolbnJmoi7TL4brsNx1Qc77AJudlRjXYHvpkHqoaFSiQo3iN5LVDiIAAwtuW5zHQ9Yb535lHbUUx2UmB8MwR8qLgRn9hbqchPSYMhCNl4A+VG7s5CtD7fEHKV79RKYkl4h9c+kkAvpw5a31FPdbIYhNrrAk2wtKMo8jNyg5G04ekZTTzex8HzepMOIETtdZ9xs0GsBEKy/VLbDblke1+YU+jZ1hZSmnSkp5fTQ2q1cEzT7GcGy9j9NiTGSEKO3sxjNu9AdiyvZTtubGg1Q6ly1d4ZtXDv4f1GOQogbX01BByJdkGsIe9KuiMT6/TrDC11lPbZTKe0OQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by WA4P189MB234033.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 12:51:01 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:51:01 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 27/29] libxml2: drop install-tests.patch
Date: Mon, 14 Dec 2026 13:49:17 +0100
Message-ID: <20261214124919.96271-28-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0267.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:194::20) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|WA4P189MB234033:EE_
X-MS-PublicTrafficType: Email
client-request-id: ac50736e-a4f8-4818-bf5a-524d753a19df
request-id: ccdfed16-6932-436d-87ea-08df59e0d296
X-MS-Office365-Filtering-Correlation-Id: ccdfed16-6932-436d-87ea-08df59e0d296
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261022115727099003|261022075727099003|261102123227099003|261009223027099003|12006099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: xMhun8skl5kn2lr6CCt9pS0AaiH7/MRURTp+z2X/s9KuRtLBDFEHD4vXEikbGBeJXd+YJ4zejbes0PDGKRpBoPwuymRPHxjaBD1Mw7CjgN8UtJN6hJn5W8XTYfoEv51xuykGbVOEXvBqW1R/aOetuTa2+WRCN0dMLUsRbrRUSGlPhBjGE6Dv9ddfl5nTI5xZLiMpfwPkhmlHrxsZwKVuElcGmgk0h6xj9uh90HRYom7oBhCngrLUemQttMyJwoTVFcL+ohtIIfcBTi4sxc2DSHEZ34XwearcWGVHrK+iwad8ldPUv64h/+oHf/lJH4RdfHnwhV3LGrf73/EmS54d/ZFqcwLh3H8l122xrpKs9LAHa6kS3Ez8h8Vrsb2TGu95D3yva0c4pKDbSAyNLWReNn8lPV9fV4FXF5GvJHuNkROa0j9abPrFcTOAs/HTd098mJYyd0bRHLiN2Z37xN9iBI0sRUl3I5MxXbuMBGT+1HWD7vfcQnTlMipFUq6hcP5kTGMBhFmazwRvOOcdvLsuzy0HOiTF8MVYKgADmu+NiqB6E6qG0gHxzKULw+Japr6ahRMy02iCOjdChOognOmE+Yt1AOFnVF2IsjvtHcdscVpcn8gAGHgXR80ulRmUbE92
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022075727099003)(261102123227099003)(261009223027099003)(12006099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VhKFwaQcG2jwLuLNpJEwb/mn8xA5SMthTukzt4v1ZNIXoUetPpbfPMEZ5lEd?=
 =?us-ascii?Q?lVDNjIF2O2KKJJQLLTGXYMl6oepFdGsbuav/k4zIX2FGhTZYAqduO97HCK3W?=
 =?us-ascii?Q?NyKbZ5KQWyrIuDngiDa8+F1y/ld1s7CyH5Vnr70QUHvO53pSM+nKlvBPei9B?=
 =?us-ascii?Q?ucOnnq8SJdEdqF6hLpAUHaYI/h2Xfv2+lBFFvaR1WWi6Ie0V5ylQq3pV1BWB?=
 =?us-ascii?Q?XNS7+WE+RGAlNHLl2P+arnnjI2pvYPL4vVXLiSYqNlz9PiM35IzfBRiXCiJb?=
 =?us-ascii?Q?jk9M6+Oc2G7xic5Ce1xjcZdOz3jcZ3qs0sAq4Oh4jo/eJCeN29fdxADd2Alq?=
 =?us-ascii?Q?0vGKDsQV5spz9ZRDSxdp2Cp+sAvv6sqNshQkK7qBfld0STG1Mp7bsEzi2EuI?=
 =?us-ascii?Q?5rS7knVbWtdg/xwdY0RzveXPNHfUm77q19azwYAhNvyFPMkPvXcAXXW6kMUF?=
 =?us-ascii?Q?+18H1vlUyjwJ4ShK/XE4hcxmSHi0DtdUlNr1C3EQAiOe8h1hgg4HlD8N/XQK?=
 =?us-ascii?Q?jISz2VYXch82C35vnjqPmd8KB84B/IlP5/6AN7yLTPOM9SV9ZMsyt48rId1V?=
 =?us-ascii?Q?r8fwF0zKlQJFUy9yHtMdTOyklpYXHPqXSQ00lDCGuGwFIbCeNtMmdEf3AVlb?=
 =?us-ascii?Q?qLCbTtuZM7uLvehOzuoqceh/FYrJXxFvUUgmQqBIFGyB1bkTjFK2pDKsS1bK?=
 =?us-ascii?Q?omMwB8x4Tlz7P+vh7Orc57l6nRqA1YKtw+ED/P4UkEtq7XPen3n/ecx2mW0D?=
 =?us-ascii?Q?74Vy3qVdbrcg/y5yPgB5AFvilKv59I+sslF3WF9hTtBk9vNq6zRoRGLdi15z?=
 =?us-ascii?Q?s4+1DIoe3Co+qmFbmSuZDUJrxWo1fjNvxhujizCIdr+FzfhavfPxkqSdHXAN?=
 =?us-ascii?Q?jhLJ9Cu8brBGELn7l7zEav7HQCT2+TC7FwF9GrrzV3LC1s6WNgPbaUkEJcTa?=
 =?us-ascii?Q?f2KutvHsJl0v+Wi0t5G+m1Q2QxlfxzoKVrrsq2yxSoNR1DJD1V3Sml+s/972?=
 =?us-ascii?Q?8i7ZUtepRIy0v7kVcRxQqq9C8bgxtfxIgIqE7H2MFgs3aetuo7be2koIBTmo?=
 =?us-ascii?Q?WscI7U3tYHb9PUT3qg9rSuhoo0Q/t8RedFZJc//cLsQahcb3wWTIFNOkxdQS?=
 =?us-ascii?Q?iQf6SO4pn9F/HNcLYSaK1b/vzr1aXKE2os3Lg5HDCvNJNf/bHEOkbNsKdnzQ?=
 =?us-ascii?Q?MrMD/AmVtlu0Zi46TLM9HJYf8SIX0aZUnPa8r/yoaGJDJu11djHdhBwNdu1n?=
 =?us-ascii?Q?UlZCMGkSkKJFL/HJGeBWxgIREeqO50IdNuA0SCZoen/nhU7BlHod3nT2ymWH?=
 =?us-ascii?Q?WW8BFe1cNrwMOpPcnz7dqqcMTdAX1Wre20QCaJMmzzsVexZRVLfTe2DcWoUu?=
 =?us-ascii?Q?A+jUXeF8KQyVVUWVpytJB1+zdM7ujKoo4OY7mgoCDH3/qRRV/QNmxE9jPFb9?=
 =?us-ascii?Q?vzrgAfNS+zxbISYXdN034cXQtpTNWiHChKpPVoSggVN6sRONbqCvsh1nWRDZ?=
 =?us-ascii?Q?EqsoaGp5TqMVriwAOx09jfULsTlQHY8Vb29r/SihfzFaQ84mzb923r4SUDGV?=
 =?us-ascii?Q?0mPO1LyFtc0+Un7JVjtJk8xMRl2INGTqTJFTfEvQgmAnJSSsA5yCYdTBh++Z?=
 =?us-ascii?Q?VTvXEddz207l1upB7ahmQHJMXMkYc5NEEX5+2qviISlngmq7Y59KtbbDAowc?=
 =?us-ascii?Q?UqYSrnvYWGmCLx9YpffSs2GWp1dbXHzbtUY5E9FXB7K37e4q9fojfE+jb7R4?=
 =?us-ascii?Q?PWHKgF0M+g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ccdfed16-6932-436d-87ea-08df59e0d296
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:25.2771
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Nuk7n6Zp3JrIJV/2CML+52yTPiFiTPSrLj/64GG4op5ZO0ol8y7fbsAEdVn75wTaBWqThX/HCZV9bphAjbYZq6RhhTTsgeNAcsDpv2Bnggs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4P189MB234033
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252789
Content-Type: text/plain; charset="utf-8"

Build and install the test programs and data from the recipe instead
of the patch's install-test-data target.

core-image-ptest-libxml2, with and without the patch: 9 passed,
0 skipped, 0 failed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../libxml/libxml2/install-tests.patch        | 35 -------------------
 meta/recipes-core/libxml/libxml2_2.15.4.bb    | 10 ++++--
 2 files changed, 8 insertions(+), 37 deletions(-)
 delete mode 100644 meta/recipes-core/libxml/libxml2/install-tests.patch

diff --git a/meta/recipes-core/libxml/libxml2/install-tests.patch b/meta/re=
cipes-core/libxml/libxml2/install-tests.patch
deleted file mode 100644
index 55559b7df3e..00000000000
--- a/meta/recipes-core/libxml/libxml2/install-tests.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 11159757ae9ff484e02764b36cef970b3d0178c2 Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@arm.com>
-Date: Fri, 17 Oct 2025 14:15:36 +0800
-Subject: [PATCH] add yocto-specific install-ptest target
-
-Add a target to install the test suite.
-
-Upstream-Status: Inappropriate
-Signed-off-by: Ross Burton <ross.burton@arm.com>
-
-Do not install python test cases
-Signed-off-by: Hongxu Jia <hongxu.jia@windriver.com>
----
- Makefile.am | 8 ++++++++
- 1 file changed, 8 insertions(+)
-
-diff --git a/Makefile.am b/Makefile.am
-index 0a2a729..7ca5bad 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -30,6 +30,14 @@ check_PROGRAMS =3D \
- 	testparser \
- 	testrecurse
-=20
-+ptestdir=3D$(libexecdir)
-+install-test-data: $(check_PROGRAMS)
-+	for T in $(check_PROGRAMS); do \
-+		$(LIBTOOL) --mode=3Dinstall $(INSTALL_PROGRAM) $$T $(DESTDIR)$(ptestdir=
) ;\
-+	done
-+	cp -r $(srcdir)/test $(DESTDIR)$(ptestdir)
-+	cp -r $(srcdir)/result $(DESTDIR)$(ptestdir)
-+
- bin_PROGRAMS =3D xmllint
-=20
- bin_SCRIPTS =3D xml2-config
diff --git a/meta/recipes-core/libxml/libxml2_2.15.4.bb b/meta/recipes-core=
/libxml/libxml2_2.15.4.bb
index 99f3b9675aa..cfb699a7c83 100644
--- a/meta/recipes-core/libxml/libxml2_2.15.4.bb
+++ b/meta/recipes-core/libxml/libxml2_2.15.4.bb
@@ -16,7 +16,6 @@ inherit gnomebase
=20
 SRC_URI +=3D "http://www.w3.org/XML/Test/xmlts20130923.tar;subdir=3D${BP};=
name=3Dtesttar \
            file://run-ptest \
-           file://install-tests.patch \
            file://0001-Revert-cmake-Fix-installation-directories-in-libxml=
2.patch \
            "
=20
@@ -60,8 +59,15 @@ PACKAGE_BEFORE_PN +=3D "${PN}-utils"
 FILES:${PN}-staticdev +=3D "${PYTHON_SITEPACKAGES_DIR}/*.a"
 FILES:${PN}-utils =3D "${bindir}/*"
=20
+do_compile_ptest () {
+    oe_runmake $(makefile-getvar ${B}/Makefile check_PROGRAMS)
+}
+
 do_install_ptest () {
-    oe_runmake DESTDIR=3D${D} ptestdir=3D${PTEST_PATH} install-test-data
+    for t in $(makefile-getvar ${B}/Makefile check_PROGRAMS); do
+        ${B}/libtool --mode=3Dinstall install ${B}/$t ${D}${PTEST_PATH}
+    done
+    cp -r ${S}/test ${S}/result ${D}${PTEST_PATH}
=20
 	# executables take longer to package: these should not be executable
 	cp -r --no-preserve=3Dmode ${S}/xmlconf ${D}${PTEST_PATH}
