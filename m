Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15999.1796649801438639246
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=xz4k6niM;
 spf=pass (domain: est.tech, ip: 52.101.65.23, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o/e/YUR21MTbIaxCATHRIdqpQgS2YRgE0MFxr/Pwz2TwkVvMcTUGHD2zO5T5mzfQSiVVfQ/5lsRNnqQKge4Hqo5e0XdDcLFi8V5zy8QwPPiMR4IpbQ+WN6xCSx+j1h/DjSani0NfE/Tcb654CauYl4bp2yA2C2ClItBM+9VyslMBslvY6Y6DNhUjfrV4a3TCMIiioHPHt5IxwPJB8n/5CgiLoLI2hywF/+BrgaAdNDDYIi/mMNqAOgicTi/MDJog+IpG7XHAbjbCmoSi1JlyzHkoevkTDoloPyqCRVOLwtWoIX3fJZRkPpFiVwVrKSf6brrmSEzSQsMPaEq2lUC3QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LbVnVohnXewwPaghj4FXb8fAKa6dn9/eiWooGxkWlkY=;
 b=uVRerb4+cLvoh1bdNRdV8Pus9NLCjy4f0geGAYys+aaVB135RzOem6ujceMSk8QiBsSQ4TyrOpJUS+2Sc2FEgRBFjUkMxNJm+BkKN0/bEQtmkjGQzWX4gAc7CLLnxZkfJeeauAUxOwar6K24XWBrhL3npPRazYO1ePd7Iat2k3IpuQPsPrIzcLHhpawjCMnmhI+YaZapCwNsnrkjOfAJgVdyuJv382XeEq0ayMHsn1BaZxsjCPBewNu1pHCNpRXh7lql69IXq0DZwEiiEKAC1CsL/XcWkk+0czCthmOw0sJdYgWqNAE6OeH7ZOF8ofT9HR2LXzHY8z1uM9rabMC5EA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LbVnVohnXewwPaghj4FXb8fAKa6dn9/eiWooGxkWlkY=;
 b=xz4k6niMOamEPsCwavQHPwndSIZs87WHaceyJuZ+I4g9BlJCRyMWUUHHDLTH3jOr+ZGhAJZQ5amafaXQaQfd4e4m3dULhUDOpEf5iOXAfYjoGmGOMy+odDOx9rJ4YEG7pZcuZFrRR1sk/6EULvPsaZAZPv03V+N3oCaF6J796T2h1wd1L0Wdcm6AKB4FFat5mNsPoZqKecxlbC77XyJdvTnCtAKSRO/t/zMeC7EJ7GpxUg5aTFUep51XXz8OatYcv8ccA1j2wFJcaTVwwgJzx+dQ8+jkY8Vowgl/bG7BHiOqNEt1JGjVSkKFoZokEWZk6vFoOZnsYMQ63Qt4tzUJsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB2130.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 13:23:13 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:12 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/8] gnutls: drop Add-ptest-support.patch
Date: Mon,  7 Dec 2026 14:22:58 +0100
Message-ID: <20261207132301.12424-6-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
References: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0517.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::20) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB2130:EE_
X-MS-PublicTrafficType: Email
client-request-id: 14923b99-718a-4d53-8146-1c56c759c807
request-id: 35179497-571f-4aa2-bf2c-08df54653d5e
X-MS-Office365-Filtering-Correlation-Id: 35179497-571f-4aa2-bf2c-08df54653d5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|56012099006|261022113327099003|261022105027099003|260925021311599003|260925022911599003|260925021911599003|261021121427099003|261102123227099003|261021123027099003|10067099003|261026135527099003|261021133027099003|261021130227099003|261028144727099003|261026140227099003|261022115727099003|261026121527099003|261026130827099003|261022075727099003|261021135927099003|261009223027099003|12006099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 0soHO/NjVMSlIt/3esJHIcy3INh6ZqY/nQXsZ/AzD37E68T+bRD6CSaj35JRsHgCHgifZ9XJANCorxFJXDSE4uIWvXqP8IxikRrY1MSNKz3l4+RoR13XdR7cn6X9olCkSzzR7GUJlIHfU6eQSNeCdyBUVMKQSaAN1pVYeo7Z82BJ5MEyYYOosCIB3706QZGxovbQVy3jGfs+stSmmgsdKBjoatfrBhIBfFuwXPTs1HnpQLUGd+RfxYzGuQCWUl3ar5ytV5olfjZy8OyvehskImVlabfXYXHyUp9e2/vCKZoT+jgHRM8SW4Gw8rH79JC9ElwSZcUmrDeXAzsDJohiXeUCr13NRrWzW1QGJaS7v+A59xNXRwpG5HF0AN28rGx++MJ17VvhafC7tOt8S3gpjPHmJQMooDXeJuAFOFQl7jl+RTTNqj7OVf6//C9+harINnflwhw7qtoOecSAFjFmWSf7ufYcprU/dKhNtTwdsaH2uzfwQ24DutCpIno2wqnWtISA3W7sOrrClt+H3GE6vTeF0ItF8BsZTMeDXJXxpP9TJAJWf/Hphr1eZAcEY2QZipahb67xRt25TZGKXtZqSvqYE5GtmI28s69RdNk4uHQgIS2rUBMvYnbOVkPTyonj
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(56012099006)(261022113327099003)(261022105027099003)(260925021311599003)(260925022911599003)(260925021911599003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003)(261026135527099003)(261021133027099003)(261021130227099003)(261028144727099003)(261026140227099003)(261022115727099003)(261026121527099003)(261026130827099003)(261022075727099003)(261021135927099003)(261009223027099003)(12006099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VQ/13EU5JSZ1XI+y66vYriSgC+S+7pxagDMcCpZg6QnYuihxxfoKDVyYhC76?=
 =?us-ascii?Q?N9gKqptd1pmk4oh5WSrKj3Iuoc+Qp/sfAkd+QkWyUsJQyYuhUT5qYKS/8sZu?=
 =?us-ascii?Q?ediLvuDP1pVeE3W6yADWgBuT1r07lT835sc+zeseB5ibFuHoc8vJh7mepjQu?=
 =?us-ascii?Q?DT89RUOveLKZkqb7hXg6NsckR1ocjffHLLCajcyC/uTWM8ya4xwhUsjT+OGI?=
 =?us-ascii?Q?A0DlEh9gti++G/djWwbdECrun+FNiJhRD255FpboneMnlH3aclTUyQqiQfkG?=
 =?us-ascii?Q?KSmKsEED+6kvePtW1TvZBGcUENqgaMjKi33/4HQF+pEBNEiCDhsLkB9EehxW?=
 =?us-ascii?Q?1LjXzxDKn7vHZ60XVBOF0SP+xuPMGBbvSrZ0cZ7KPOBr9UzKr9/m2ZK0Kjql?=
 =?us-ascii?Q?4Dl3T9owquPsfnOApEhlpu54uFXcjZmugp7siimpo39ryXRu+5k9roClqLIY?=
 =?us-ascii?Q?+W+BriZUPjtBGMEDG/nt3ig4sWT4q2EtQWzFfCtOolHVOfPZlm6Z5io3kBS5?=
 =?us-ascii?Q?5XBWIt1aaB+Ni/nFvBIhHIkYNsDMgc23VZyQiWPjLFejk5xvl7n72Ulr0w5q?=
 =?us-ascii?Q?uNZLN3XgqEUBxfqPPhOwy3Tu3TVajZR4XSrz5vVyT5iyMyltf18FPN9RKxwz?=
 =?us-ascii?Q?sxQ5ZsSwaAWZTFG8dR2u0YWV2S8TdPc45lpojp+dVE9qv7zDzwp7TZIWCZWV?=
 =?us-ascii?Q?ems+Knt3NF5mNV0IxybULltV2k96u1nMi/fQIVC6X5Y0pnSyM0XRezWzeBPM?=
 =?us-ascii?Q?fB6p7vFe2JichfCtw+zUo82WKah0pXpEpsmxf7LRcUApLlbYdVAV2a7lEWeq?=
 =?us-ascii?Q?54ZPb2JrGycuZa39SSEHJnf4vGEnh/HDtt948lolNIaVMDgwych6rId/guSP?=
 =?us-ascii?Q?Bk3WUM9z4lvyvzBINxkpnLGbl4VsRgvDwoSwxmTmihFrcmrMcgr4BFA5xP/V?=
 =?us-ascii?Q?6AjDIRjEJuPdQbzaBWV7Wk633LmitZmRs0/gPXZr+3cDhpG0xyl+bMaCAnd5?=
 =?us-ascii?Q?xdHJCZ1cZ5+CErasAaH4xyAHBIv9sXMK2kIVvLqgBCrGATn/RfGPB5LbAAgX?=
 =?us-ascii?Q?N8/Ie3MEEUvFahjNHM2QQP0jQvy+gq73vpEZzlrped7iUspvZqDkCOqffVDR?=
 =?us-ascii?Q?jrm6hVo87TD+96UKCi5Yuc8z96zqJzs+yqfqngpydA1l5X5tV3WuiC1lNq0m?=
 =?us-ascii?Q?B3TYcMNhD+U8LMJ9pIIUd+TiSjPfyjhUwS0uJP/NKK2lCaffn0n596kN+C2a?=
 =?us-ascii?Q?122JYrDMZgpkDPTc/uQJ9htVr4TK04AyPV5QrV3uxgFDIRwW+/xt2yLDzVea?=
 =?us-ascii?Q?8itLSu9rqHyKtkYMDusc+YbN6Cp1ht2GJjNzSfSXV1G2R5hLlSETUq/25c5V?=
 =?us-ascii?Q?6KfAm2ribpAIpgAwTtOIsWicI7EYF9q0b/R77fmxWtuXpbZNg/xXu0jZCEWe?=
 =?us-ascii?Q?oGG+QVIcTP6Tf4TDGCM4x5QJ5JypiqNDBwP050o1ukTiTMRfOtllJlD+UDrl?=
 =?us-ascii?Q?zcMd1t3dzT+CsJHwlw8s2Nt0eGb3JcWc+axkGpA9M4BGYJbuwtIwi4riiem8?=
 =?us-ascii?Q?m1PtOqQgo2wMSx6lzsNezkFi3koa1APZZCGxoA7BxzAdxbrzMhwO+r1FDqdF?=
 =?us-ascii?Q?EMEDpHzVd/5gOpWEjCXvo+j4nNZqU8Jw1nTH3eR2kMK3alFSkIXwKiXoQ0Yu?=
 =?us-ascii?Q?rYZ8IAIH4AEsXikZIxjeOy1ljaEqbIYtb/l3mp6VE7cBhm+tOvPkcdNag+M0?=
 =?us-ascii?Q?NvEi+wjlvNUNmOUTVSvjsOlxOH7moOk=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 35179497-571f-4aa2-bf2c-08df54653d5e
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:10.9132
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HWPxptisnlG03yZ3ckXXK+z3Wg/lje+WV9EaGA7enVjlLIdLN+R8o2RNYv0bB67LEDBUJysX65fSjbyBxc6oOwxRBA+FWFo+INEyKbs0pK0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2130
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252205
Content-Type: text/plain; charset="utf-8"

patch only builds and installs test programs through a custom target.
Build and install check_PROGRAMS directly in the recipe instead.

verified core-image-ptest-gnutls on qemux86-64.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../gnutls/gnutls/Add-ptest-support.patch     | 57 -------------------
 meta/recipes-support/gnutls/gnutls_3.8.14.bb  | 10 +++-
 2 files changed, 8 insertions(+), 59 deletions(-)
 delete mode 100644 meta/recipes-support/gnutls/gnutls/Add-ptest-support.pa=
tch

diff --git a/meta/recipes-support/gnutls/gnutls/Add-ptest-support.patch b/m=
eta/recipes-support/gnutls/gnutls/Add-ptest-support.patch
deleted file mode 100644
index b945474173..0000000000
--- a/meta/recipes-support/gnutls/gnutls/Add-ptest-support.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From 6d524052b77e431902c8216e9964c6cb955feca6 Mon Sep 17 00:00:00 2001
-From: Ravineet Singh <ravineet.a.singh@est.tech>
-Date: Tue, 10 Jan 2023 16:11:10 +0100
-Subject: [PATCH] gnutls: add ptest support
-
-Upstream-Status: Inappropriate [embedded specific]
-Signed-off-by: Ravineet Singh <ravineet.a.singh@est.tech>
----
- Makefile.am       | 3 +++
- configure.ac      | 2 ++
- tests/Makefile.am | 6 ++++++
- 3 files changed, 11 insertions(+)
-
-diff --git a/Makefile.am b/Makefile.am
-index d04e475..893f750 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -205,6 +205,9 @@ distcheck-hook:
- 		$(MAKE) -C $(top_srcdir) abi-check-latest; \
- 	fi
-=20
-+install-ptest:
-+	 $(MAKE) -C tests DESTDIR=3D$(DESTDIR)/tests $@
-+
- .PHONY: abi-check abi-dump-versioned abi-dump-latest pic-check symbol-che=
ck local-code-coverage-output files-update AUTHORS
-=20
- include $(top_srcdir)/cligen/cligen.mk
-diff --git a/configure.ac b/configure.ac
-index 2e51385..52d531d 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -1411,6 +1411,8 @@ AC_SUBST(LIBGNUTLS_CFLAGS)
-=20
- AM_CONDITIONAL(NEEDS_LIBRT, test "$gnutls_needs_librt" =3D "yes")
-=20
-+AM_EXTRA_RECURSIVE_TARGETS([buildtest-TESTS])
-+
- AC_DEFINE([GNUTLS_INTERNAL_BUILD], 1, [We allow temporarily usage of depr=
ecated functions - until they are removed.])
-=20
- hw_features=3D
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index b55eaf0..e3713b2 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -693,6 +693,12 @@ SH_LOG_COMPILER =3D $(SHELL)
- AM_VALGRINDFLAGS =3D --suppressions=3D$(srcdir)/suppressions.valgrind
- LOG_COMPILER =3D $(LOG_VALGRIND)
-=20
-+install-ptest: $(check_PROGRAMS)
-+	@$(INSTALL) -d $(DESTDIR)
-+	@for file in $^; do \
-+		$(INSTALL_PROGRAM) $$file $(DESTDIR) ; \
-+	done
-+
- distclean-local:
- 	rm -rf softhsm-*.db softhsm-*.config *.tmp tmp-* x509-crt-list-import-ur=
l.config.db port.lock.d
-=20
diff --git a/meta/recipes-support/gnutls/gnutls_3.8.14.bb b/meta/recipes-su=
pport/gnutls/gnutls_3.8.14.bb
index 0369812cd0..2d672bfd85 100644
--- a/meta/recipes-support/gnutls/gnutls_3.8.14.bb
+++ b/meta/recipes-support/gnutls/gnutls_3.8.14.bb
@@ -22,7 +22,6 @@ SRC_URI =3D "https://www.gnupg.org/ftp/gcrypt/gnutls/v${S=
HRT_VER}/gnutls-${PV}.tar
            file://arm_eabi.patch \
            file://0001-Creating-.hmac-file-should-be-excuted-in-target-env=
i.patch \
            file://run-ptest \
-           file://Add-ptest-support.patch \
            "
=20
 SRC_URI[sha256sum] =3D "7e2d258071f5db9620aa7ff34259331d004f7beafa3eb18560=
cfaf60acfbf02a"
@@ -69,7 +68,14 @@ do_configure:prepend() {
 }
=20
 do_compile_ptest() {
-    oe_runmake -C tests buildtest-TESTS
+    oe_runmake -C tests $(makefile-getvar ${B}/tests/Makefile check_PROGRA=
MS)
+}
+
+do_install_ptest() {
+    install -d ${D}${PTEST_PATH}/tests
+    for t in $(makefile-getvar ${B}/tests/Makefile check_PROGRAMS); do
+        install ${B}/tests/$t ${D}${PTEST_PATH}/tests
+    done
 }
=20
 do_install:append:class-target() {
