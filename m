Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.34])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74270.1797252660541690010
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:00 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=0SKozF8X;
 spf=pass (domain: est.tech, ip: 52.101.66.34, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ttbycHzCeHYTxCjh9sh4pmJmGKgdxaVm+IHSUjnkrwj7WMjMLjQ9QdvIxT4ZVwziT4V/HiSY9w3K2bux7fxvb7ZVMSTbGyqb9luh8IXQyaqunpLtk27YOUGOikZGjuHSLQek2ZGhCHdIYWRRClZYMsMCxnZNqzBnQUsO4o4WhGn8i1yu8cCzSHuGAo2xMyc6NZZ2HJMhJYy/llWPMJvieFadJi9H+uULkPmJ5YbPsFt2vLRoUK43W9m6Xp+8dzYxbsHq39n0195a5hVIWa2jOvjbSM5sAoRXsrzt2I0FXXbRi7le5vbrT31MG2zXcpwEUpvlX6YOumfIVRHf0Dkw4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KKkwohaasZJdavjgOUooLc3oY0y1pxS+bM9z00MmFo8=;
 b=zQT8wJdhCmZ0rMMBMwcETelYswKA/23bLGmraVVHJfSBQYOoH10bS4HsVUG1+80oEJQcsD1SofHV2rFegvTvsVGDB8wiVqcLi0iM6vIBAx62JDfuGjtZfkL2yVuKn6Paqs8zdudwUugZHeJCrjr+9QLdlPROqSQxsH9WJTvNx6ECxbwNvN7SqaM5T0EYCfj65BZabfvrU02h+3qYmfgn/pRxw+N49tl9xnbOWAZboAOp0M3rWtM6f/WwRvh+hn/f0WiY786k9B2Ktc9iJxQIXQMq9ycFmYRkneGATZO2GHC0xNFskuYaNkVWaSLPd5jxDQnXy3Gb3ybfcNnhq3021A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KKkwohaasZJdavjgOUooLc3oY0y1pxS+bM9z00MmFo8=;
 b=0SKozF8XZViP5DSEpt44rxOjZ5FLmX8wNbB5tg0OAGAdq0+Vo/ixR0wRqombEoT5Rfg2iyYMU6yPNFh6bZp8I6kDfClvHfl678B82yk7sTlF5D2Wln7bnOJ4JPHtn/OymMg/+PcXMkxiZLQ18pwEHwYqVqEKGtZMfrjHsa3lz86jZQKVqYYHLBcO9CeqdSlePUL3/KKL9WZZE2Sge1sReCsYXpIR2BC3nAXwrbs74f59Ly+M5wSS98tgWSAynQyPHTsbFXMJRFUQmPwNWjM0N/pJxExQn8uL6D0BLNBCEM4c/Gh9SeSBPX0anzQIQiIfeTBNy6k/NNNLK+Ms29VlEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2091.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:58 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:58 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 22/29] gdbm: drop ptest.patch
Date: Mon, 14 Dec 2026 13:49:12 +0100
Message-ID: <20261214124919.96271-23-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0117.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:192::14) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2091:EE_
X-MS-PublicTrafficType: Email
client-request-id: 90b0484f-4b03-49b0-84d0-7b1f95909a99
request-id: 251573e8-f0d5-40d9-4af8-08df59e0cd0e
X-MS-Office365-Filtering-Correlation-Id: 251573e8-f0d5-40d9-4af8-08df59e0cd0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261022115727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3Bxa13dk8w0pwHNs6py8TtzoL/ZdBA1MISwyUQVOo7QK4OQwNWx1pr91/z8WZuHQGn/y+7eJO/CtHE8faedUO6OdcZD3vWm1zbd2ooZ2KjaVDMKGOSx6a9rXi3SSTTe0Fel3QKfC4G1leHv3p9FIEyrJNae4u2HjrAVPw/81LSf4gMdI3B2fFuusFIEPOrOgR+ytexIz9ZponyEBAJ19RjwpA8eG+aTY6r/Wth7wexsMxTelHX9CXH97Pw8qebz/V3hGEMGw/1Lr+Vy2QSBpilr7u0NKGw9juQXWgwZeE5sEWYu5JtfJeBGh/SxLUWGut6PVq1KTwWfv3RuqTVZay8i1VeYDKTFkBP5yCF+c5iomGmuGwEaDcpC84nOO0f8P8aEGJT2cQwlaK87Lzmheb03bOaFM76fT9I/rpX2bkp7nfbnYAjGeoeopPytvBCJdZ2pgfE+3f8Arpi9brT49i94LBlMqHVRcwxhAJy6sm4B/59IvpaZB2ihQqOqQgsMXFoXd5EPGHV3Sb3Bh/6L/X5GMY4yAi3knbCTcafh2bIH+WUUguvj8oNeOmfWWSUqkzwrfEtx0SDnIqzhPwdBDFBn4ME793TDlvUdMoL3/kmwvxp99mHe0QFKInueEYNBFhhnc4YgA+NnlG4d2omarZD7mwvCBHsZDNf8IAEMvYp0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rDZvv1ptS2Zz6aSQWS7oeAGrsR82rTkIi71CR+5ia2k+0xyRkpsdQhH2YCQA?=
 =?us-ascii?Q?72288VYt7pZxaz5cCAwpIuNjhuIWcekyqnkrRPX+Rg539rv1OM24i/0m9qUB?=
 =?us-ascii?Q?1RQIckVI33YrmQ3H4v5rcxFg9EOj7yC+/0WpbSnCZI0pjicLQxbAAKAijxdT?=
 =?us-ascii?Q?JcsoB6DLN3yoCKrw0j5FZsdjIhzJXdHUT8ahs8DWjpZYmbA1vCdfCcO0AeyD?=
 =?us-ascii?Q?kpOJO+uEi9ThISXuHUMAhfOhKWcKJ57k/R1RG7QSBGco0JFCOIoSLFsJBXXB?=
 =?us-ascii?Q?djOZAL2ofJgOtVBofMKlprWBykDPGWKd2ulJaVwogwtUGOcuK2bCE4ups/3b?=
 =?us-ascii?Q?dYdzgp+PsLo/ou1+pZYvUdpQGDvx2lw8z11ykyNBkCj5rpMTHn3xNc4+mPx7?=
 =?us-ascii?Q?vx8x6XkX+6cuJdRutr89f7vVLkfLp4s6wfO5Lfc7P0AtjozHAO64p6/QRXPV?=
 =?us-ascii?Q?YSoq5sfTTRe64CqsOJ3fByNe/wDLfTeF6l/dGUpYD8vroQKGwMhktiamXR08?=
 =?us-ascii?Q?JX7q/e4B/o9HxwtBznHsgKqf5orieirxxiRnVaEggj1tyIfioxc1LbGxiI79?=
 =?us-ascii?Q?5uAryo6BEF+64Pv5YM6YXLuuIv5ZGvHLFFiJ26PajpzY8pn9Mii+z4J+z40x?=
 =?us-ascii?Q?sQhyFp74idvZlDpxEJ1yPmx30WeF+ctsjiPc6oET4HTZjAv/6+OSEMtFuRAJ?=
 =?us-ascii?Q?38mkCXHP2bmPFuW/CbSIQ0CpGe5DazFd3D0BIRk2zhXZRICKZSF/OCgsfC0e?=
 =?us-ascii?Q?7n9nxLqn3ExBe28tCQ8+YfN3Lfim5r4YGC/XyaJmZOwgFLt5wvTi+7uH0Z/v?=
 =?us-ascii?Q?0iHe5KW4MgcC3/ogzjjqcYOLgFWq6KK9pyEQpoXvMpu43c7IHEJMKEMu71Xd?=
 =?us-ascii?Q?e2/Fadm2r28jRM5IObMCksDetKTgwIsU48cTdAY22TFZZEOzjB6esrjlbvpM?=
 =?us-ascii?Q?xTFfVE7Ch31cchyHaTVex2CFMBjMTQD6b8o7jmkEqZNNa96otbf6/u4xOvck?=
 =?us-ascii?Q?1fPlKaGE6sn91YyFsd/VZ02Q0E+Y9htfBrT1gk5PMMTU1Dtpzfzf1f+hazxF?=
 =?us-ascii?Q?LL+0YrRvtIpxcOIX1MLwDncyc7ZvBfqf/E7kuUiP/yPEYGqWnMrHp/AJ11qN?=
 =?us-ascii?Q?U660ZrXzpnONCNm/maClyUS4GSUXUanc5pF2iaywevCRIEttNiiQWFYDlW1B?=
 =?us-ascii?Q?SoR3R+VhrilBHlkR8BdcJqhapf1CdG7BnxC5mOfaMQY7aHhTspMqlYl5sjjr?=
 =?us-ascii?Q?4T82mZbHBBWRdR8Zly0sKtd2grhKmSZoRBMoUYnV8CyhYrVs6asRVLlWiL/f?=
 =?us-ascii?Q?1MlrGxFkW2oXkx18whRSNy7Yjscuxhc5PF6Fk7A1GX5W8RARv/mG0Dimh+lF?=
 =?us-ascii?Q?1f6O+fY+lMnb4izyte9aRBsrDlBc3cOhULff145KhUbl812U+mEcsgTWg5We?=
 =?us-ascii?Q?LeMb0OVHKRWwaxgR6jNc0TP4HKfUMtLmZdE6SiJpyrrNE3VaON1vFkY/eZl/?=
 =?us-ascii?Q?Wb+eqbkLbnC6qqG/oDtoHzQXjoZj6FQ08A1cJtHHdvq99P17rpc51vOrp9lr?=
 =?us-ascii?Q?gDW0t6kW8qKddn6k51wY/81kL+QOsZh04qjUNSYTKGqCPhzfM/dnLQVodfxg?=
 =?us-ascii?Q?5d3GKqmSeMLwPAuPyPE1yPG/AVRusJTrfyksg+PyxaZunuQ9ONHn7P4BhB/c?=
 =?us-ascii?Q?IaeA+KXmxTFY0nesDg9L/JJydUWgRCw/1yPYSpZlGQIfOGskw5PqqPGh3uVg?=
 =?us-ascii?Q?JEuT8ZzFew=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 251573e8-f0d5-40d9-4af8-08df59e0cd0e
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:15.9615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RCKJCmxnOKFY8bFWmocmX39V8jre2EeHa2TvknZFuCOamb6p0OJ+IqcNag6LIbuIie4bO5cHodbrOE5uUfGfLrwr4ydVh0uTbz9hIFAPjxY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2091
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252782
Content-Type: text/plain; charset="utf-8"

Build and install the test programs and testsuite from the recipe
instead of the patch's buildtests and install-ptest targets.

The testsuite in the tarball lacks the --am-fmt option run-ptest uses,
so remove it before building to regenerate it

core-image-ptest-gdbm: 38 passed, 0 skipped, 0 failed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/gdbm/files/ptest.patch | 42 ---------------------
 meta/recipes-support/gdbm/gdbm_1.26.bb      | 13 ++++++-
 2 files changed, 11 insertions(+), 44 deletions(-)
 delete mode 100644 meta/recipes-support/gdbm/files/ptest.patch

diff --git a/meta/recipes-support/gdbm/files/ptest.patch b/meta/recipes-sup=
port/gdbm/files/ptest.patch
deleted file mode 100644
index 96196f63b60..00000000000
--- a/meta/recipes-support/gdbm/files/ptest.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From ed0b5a48c7ce59ea971a10c7e522933cf613841a Mon Sep 17 00:00:00 2001
-From: Josep Puigdemont <josep.puigdemont@enea.com>
-Date: Sun, 4 May 2014 16:02:07 +0200
-Subject: [PATCH] Add install-ptest rules.
-
-Signed-off-by: Josep Puigdemont <josep.puigdemont@enea.com>
-Signed-off-by: Maxin B. John <maxin.john@enea.com>
-Upstream-Status: Pending
----
- Makefile.am       |  5 +++++
- tests/Makefile.am | 12 ++++++++++++
- 2 files changed, 17 insertions(+)
-
-diff --git a/Makefile.am b/Makefile.am
-index d0b46ea..6c57b11 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -64,3 +64,8 @@ ChangeLog:
-             mv ChangeLog.tmp ChangeLog;                                  =
   \
-           rm -f ChangeLog.tmp;                                           =
   \
-         fi
-+
-+install-ptest:
-+	@for subdir in $(SUBDIRS); do \
-+		$(MAKE) -C $$subdir DESTDIR=3D$(DESTDIR)/$$subdir $@; \
-+	done
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index eb071ac..9d14fe8 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -150,3 +150,11 @@
- t_wordwrap_LDADD =3D ../tools/libgdbmapp.a @LTLIBINTL@
-=20
- SUBDIRS =3D dejagnu
-+
-+buildtests: $(check_PROGRAMS) $(TESTSUITE)
-+
-+install-ptest: $(check_PROGRAMS) $(TESTSUITE)
-+	@$(INSTALL) -d $(DESTDIR)
-+	@for file in $^; do \
-+			$(LIBTOOL) --mode=3Dinstall $(INSTALL_PROGRAM) $$file $(DESTDIR) ; \
-+	done
diff --git a/meta/recipes-support/gdbm/gdbm_1.26.bb b/meta/recipes-support/=
gdbm/gdbm_1.26.bb
index 0c8c7ec6900..eba47f4249e 100644
--- a/meta/recipes-support/gdbm/gdbm_1.26.bb
+++ b/meta/recipes-support/gdbm/gdbm_1.26.bb
@@ -9,7 +9,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D241da1b9fe42e642=
cbb2c24d5e0c4d24"
=20
 SRC_URI =3D "${GNU_MIRROR}/gdbm/gdbm-${PV}.tar.gz \
            file://run-ptest \
-           file://ptest.patch \
           "
=20
 SRC_URI[sha256sum] =3D "6a24504a14de4a744103dcb936be976df6fbe88ccff26065e5=
4c1c47946f4a5e"
@@ -35,7 +34,17 @@ do_install:append () {
 RDEPENDS:${PN}-ptest +=3D "diffutils ${PN}-bin"
=20
 do_compile_ptest() {
-    oe_runmake -C tests buildtests
+    # Regenerate the testsuite so it supports our --am-fmt option
+    rm -f ${S}/tests/testsuite
+    oe_runmake -C tests $(makefile-getvar ${B}/tests/Makefile check_PROGRA=
MS TESTSUITE)
+}
+
+do_install_ptest() {
+    install -d ${D}${PTEST_PATH}/tests
+    for t in $(makefile-getvar ${B}/tests/Makefile check_PROGRAMS); do
+        ${B}/libtool --mode=3Dinstall install ${B}/tests/$t ${D}${PTEST_PA=
TH}/tests
+    done
+    install ${S}/tests/testsuite ${D}${PTEST_PATH}/tests
 }
=20
 PACKAGES =3D+ "${PN}-compat"
