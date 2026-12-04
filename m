Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.70])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6776.1796386113637373529
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:08:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=uNuCbK57;
 spf=pass (domain: est.tech, ip: 52.101.72.70, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LvDZAJV+7Rucc2Ba45JfVY8vA3MZLNXdzTBJFGq2AGNzYnXoPbifN2scjFDoehoFKOJyUuDVBx1FfpePk5XIjJ5Ojtq7cVHLMKOEl+w12Hch9HdUJ642xWGD9tZSOfZxzRH9n3fGHCpVXc1HoR014VUmWt9YrmnKZ4uwvoD8lugDhQfNDXFbGNAjdmrbUo4MoezzbxW8dVkASD2IxTKtI2+zRr+bOxGOUZBmmBOVM0aD8oJzF1dRWkGIDXZPfax0Ppsqiz3GIrJlNDZkXMGtiww/55W1qcU/qdFTK76vejRCgRkZBh1+xxB6L/IaRDTpcYZtxL3yFWPY7dCHC4ye3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S5wXwoX44Td/5V2sqiGvQZgqiU9RVTev09j5Q/Uw+jw=;
 b=q22ncOhsHlRtHSSyECwWRpU/gEHqXjYZiqyAJdDzJ7MHOKp5niI7KEY5FalLgaML9dgp/rywOFcHlwKsPx+Hw/1QboA21GRhXE2haS8YQotUc4yGaeq3/ms+2faPMWmJ12sZPxXKlqh80sPy32dohmC3ryHD9ldFw2qsjC6EV2rim3L6U4a926GZfyRtsTPEa8Zk48buXsENdQ2QH2qPU8BmEQdteErrNAaGEoxhOGIyxzZAlVWFOh/X3vxgXiePAHUIdouiclHh+F/F5iu0W5nibJH45IDioosxWGcUpRP1Muo9y3wJt05wENBNwcX1m6u1SVxc9/1MK4QtbpGvdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S5wXwoX44Td/5V2sqiGvQZgqiU9RVTev09j5Q/Uw+jw=;
 b=uNuCbK5723zs9SbuC06vyUY9Jr3KUKeUyerYaN0gh9hNOxj/fv7lxrfPhKALnuAJCciWHU1ymHEoZcFLZj43yx8s26WDIBFztkSqvrMw+/bpEHVGrdUGspL2AvWmfINqIqwzDOOFSf8C/ym/TNNINgG6bPao3F/jaP58egq4+2tPzWHPnOJbHSc008+6QTB9077YXV5G3jjI1fdKajy/UhH9iWX1LxwGgxKa1JZ+2Czh37XgzlBgwkxpWHPZ3JmcOjtrHxH2DMshHXsW7D6Rx7DkD6hmb8p9NKrH8IqWRHrvX+bycVMcNvuVA03DrwxIxhyxkg5LHCCcOg0g799/uw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by MI9P189MB079044.EURP189.PROD.OUTLOOK.COM (2603:10a6:290:bb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 12:08:31 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:08:31 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/5] elfutils: replace test_nlist CFLAGS patch with a make override
Date: Fri,  4 Dec 2026 13:08:20 +0100
Message-ID: <20261204120821.88472-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
References: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8PR06CA0054.eurprd06.prod.outlook.com
 (2603:10a6:10:120::28) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|MI9P189MB079044:EE_
X-MS-Office365-Filtering-Correlation-Id: 3aaf82be-ff59-4243-e7aa-08df51ff4fdc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|10067099003|56012099006|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|12006099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: y0fECstCusjeCra5ad2ltIvLFNMJnKJKVuL31FQDoCgfkbGVU8I3ob/dEjvCeb3KrDjQGmx9r/Zo7f6iK8vNcOIxFmReIUByTbYiHLFu+xU858AZTC1iwXuOr30N4ABJSI1Oo0GQm7hrKGZY3HE8xabMmd+9WRjJJDjMAFfkZuqSX8RE2Aa6rr11LC8Ni/YHo03xNhXCwlvK1cH2UWMU9VY4VsJUf3LRGLsEVw/r9NBHMZCFVWwmULXPYVU8HCq5FmGZybAvXzZ1QxlC6pnF/XLVUAudzdl1ECx7JJ1VkmKSKGW/SrqUtOHegZb6iAtV1ErpV1NyWUAb/UQpA0uyXzK3lX8KtA8P9jOGuOPwoQsihjUBc4P9gPuDqGiwbJsWgqPUVXSanMC7DpsfHsu4SjSSmSnX8qD7W63RwXO3UECxQ8YdZWgdWvoJtAVmHjfhSmRF8FvuRbM5F7BPzLWBL9PzKIh1Sm/lt062TF0Q1biELZ1TiKkXkew8MtHE4+crEIksRzNqFzdSmWjXEmRVjW2NVo/IwqsB9m+YlULMGhKdPEr87kt8Ob1OaaXICeaTKLmGK8cOARsVYgPf73KQGVZO71xidMGujgAMqNsPiHOU1GlPPNs3fkjKXh5jXe3v
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(12006099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2EckofTsncO2dofzxnRYWWDJPML0ufFPKi2o46oq8anTM1WH0DN4E0lak5uw?=
 =?us-ascii?Q?y10G8KoUSUtEVuh4B8nngL9UDiw7aH53nAmyebq5OuyM51GuZ0wYu1wDRYSU?=
 =?us-ascii?Q?IHvYpiYKVN91OvTcA2ny1IGX4E5Atd5vxIqXhPCMAYw/TJ8B4sEdiUEtSY8B?=
 =?us-ascii?Q?HOvWdwyiZX02FRIXZfSeMcgQjCjx+oVC4mDtxO3DHLPEmdRv8Fzmp7VPqMaI?=
 =?us-ascii?Q?U0cjBqhDRxv6YVF3bzf6GA+xBdgH9ktCSLQezBv+AlKHhcw8GhWdUGaAze17?=
 =?us-ascii?Q?9svTcoEh6PhF0wy2rsqoyrPGvA0JmztsQAd1t9FkgFlpiSw79ezEnoxP8ZCq?=
 =?us-ascii?Q?vRh2EgjgFNIdypaC8GQ/ZPMUR6s8eN6U4ks0pHJRQ56yUKOiriNUwPDX/dbm?=
 =?us-ascii?Q?cziHuNPUrdBRAUijhoVloDJpqCCK1At7zucjFZLUWyo6d4NGiImubG7Tf3Yy?=
 =?us-ascii?Q?7+bNAxuhvWhoiUK2+rZmxq0c9ywsyAjNuVvO6UYPPHbsr94zvkUDBXb3IJS6?=
 =?us-ascii?Q?DZb06LBLTp3oHZ7LC6Dj+vWQISa7G09bry8kwESD+KqXUDTDBagbVKSerp6P?=
 =?us-ascii?Q?3Sxsd0PoceJBrWaH3RzWRZo1iQU3sa20CsRMydreyA7NioupKnV2mqNCrW3t?=
 =?us-ascii?Q?FA8z/by7TVwVcZU9cjICScqeJnSqRB2sen1y6jvpbwy8lQqOZwIgGpfd+581?=
 =?us-ascii?Q?AaTgfQCZuECkVSsCfjBxkTZncixOu4nGG6YoRG7bIgX16CTfz+du86vBT7qG?=
 =?us-ascii?Q?SD7IDOaFk4gd2dNXLCJj1gYfl8GYZBa9Pg1XZVLz4sZpbpV0kSDU875mYaCJ?=
 =?us-ascii?Q?3R0w3gfA3yaDJmkfdXp4xotfNN7iHd1gT4VzvJKFRF8vyx9cdgvS0u2exj3E?=
 =?us-ascii?Q?jcMjYbrIgCnhX+igML9vx9EOazigl/lhJ1chc0kRLjrBZAAgsJY5NAoZRBig?=
 =?us-ascii?Q?FeSMwMD/bl2Ev/yEK/UamqY+m5aTIj4ACGWo/84w1rlQi3PXOCbswqfLTz7s?=
 =?us-ascii?Q?B1K7tfI5A0lEwRToe96nSfu3skTLnSA0EiVRwK+HrFVhq0WPReM7abJsmpge?=
 =?us-ascii?Q?ngpUOWJdsS5nuJwNyRRSpx5aXb36weFlFYd/Eve6XFX2A7I6docoVfXsToQ0?=
 =?us-ascii?Q?sDbX4gVKI+sTUV6PI5TtPfmrQH1L7uauGaqgsit04kvpALl6fLLol23d2z3s?=
 =?us-ascii?Q?yMoHYS6k/4JEJuMuyzEd7bCwc0+HpZzaoutet8hjpZ7sybPu6JVaYJLpefqr?=
 =?us-ascii?Q?P3Go9ctwHIsOJM/4JTEiXUPs7I6MFY4OVxuuE1XY1i21lzOi9lx2elaHkgjU?=
 =?us-ascii?Q?zKUFOMWbcrhsXs9j8zfIMFTIu8IqIoWm9mLb0/ssB9g7LdAI1uN4zilDyxk6?=
 =?us-ascii?Q?DRrktNBvR49T3bB99HoB+djkBUkcw0Lk4+ZRv1W9yI75iWLxDNQBhgVm4W88?=
 =?us-ascii?Q?IS27JNGz5VZQbc/W54l87CFDj/4sD4wOu6nAqf/TWfzocTP7acEswSpvfuGk?=
 =?us-ascii?Q?8j6arog7qo88/REPLqFmJI4znuIjHRh+dO1JVNRAdOrV+iaczZ8N6gcR78wT?=
 =?us-ascii?Q?l2iXQeVkgc0Xcpwug60eeKrFkBrJlYb81DoCicZMha9NJLz4oNpGK4V7VrBC?=
 =?us-ascii?Q?T+YoJhPXiFN4GJKlb0vm4qVVLZjo/q0N1oseMRMOLH97NmjZaYmDp3iKw756?=
 =?us-ascii?Q?zDhBwu/NlfwwqwMNRba5r7b7FuJ3G/WNyfycX0edMwn9ELaG+y7X19lokLlx?=
 =?us-ascii?Q?E/iNNHP+hg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aaf82be-ff59-4243-e7aa-08df51ff4fdc
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:08:31.0878
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rIgaTxBfiLmDt7sbBLLoDAfO7KR1GMKzOZ6W1f4PraNDc59kgAaGyzj57dgHsaVhXlFjJZGDboHKrtW4+o4bTujK3clLskesD81QwxwuX3I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9P189MB079044
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:08:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251958
Content-Type: text/plain; charset="utf-8"

Override test_nlist_CFLAGS with $(CFLAGS) so test-nlist gets the debug
prefix maps; the binary is bit-identical.

AI-Generated: Uses Kiro CLI (claude-opus-5.5)
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../elfutils/elfutils_0.197.bb                |  6 +++--
 ...m-compile-test_nlist-with-standard-C.patch | 27 -------------------
 2 files changed, 4 insertions(+), 29 deletions(-)
 delete mode 100644 meta/recipes-devtools/elfutils/files/0001-tests-Makefil=
e.am-compile-test_nlist-with-standard-C.patch

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipe=
s-devtools/elfutils/elfutils_0.197.bb
index bccbedb0330..07b74bc1e45 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -16,7 +16,6 @@ SRC_URI =3D "https://sourceware.org/elfutils/ftp/${PV}/${=
BP}.tar.bz2 \
            file://0003-fixheadercheck.patch \
            file://0001-libelf-elf_end.c-check-data_list.data.d.d_buf-befor=
e.patch \
            file://ptest.patch \
-           file://0001-tests-Makefile.am-compile-test_nlist-with-standard-=
C.patch \
            file://0001-tests-run-stackprof-system-.sh-run-stackprof-with-t=
i.patch \
            "
 SRC_URI:append:libc-musl =3D " \
@@ -59,7 +58,10 @@ do_compile_ptest() {
 	# so pass the configured flags plus -Wno-error, which come after AM_CFLAG=
S
 	cflags=3D"$(makefile-getvar Makefile CFLAGS) -Wno-error"
 	cxxflags=3D"$(makefile-getvar Makefile CXXFLAGS) -Wno-error"
-	oe_runmake buildtest-TESTS oecheck "CFLAGS=3D$cflags" "CXXFLAGS=3D$cxxfla=
gs"
+	# test-nlist has a custom rule using test_nlist_CFLAGS (-g -O0), which la=
cks
+	# the debug prefix maps and leaks build paths; use the standard CFLAGS
+	oe_runmake buildtest-TESTS oecheck "CFLAGS=3D$cflags" "CXXFLAGS=3D$cxxfla=
gs" \
+		'test_nlist_CFLAGS=3D$(CFLAGS)'
 }
 PTEST_PARALLEL_MAKE =3D ""
=20
diff --git a/meta/recipes-devtools/elfutils/files/0001-tests-Makefile.am-co=
mpile-test_nlist-with-standard-C.patch b/meta/recipes-devtools/elfutils/fil=
es/0001-tests-Makefile.am-compile-test_nlist-with-standard-C.patch
deleted file mode 100644
index d5a1f281b0e..00000000000
--- a/meta/recipes-devtools/elfutils/files/0001-tests-Makefile.am-compile-t=
est_nlist-with-standard-C.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 4af78e885d764bcc4078ccf810c125159ad327f2 Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex.kanavin@gmail.com>
-Date: Tue, 23 Jun 2020 07:49:35 +0000
-Subject: [PATCH] tests/Makefile.am: compile test_nlist with standard CFLAG=
S
-
-Otherwise, it will contain build paths in it and wont
-be reproducible.
-
-Upstream-Status: Inappropriate [oe-core specific]
-Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
----
- tests/Makefile.am | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index bb36d3a..3e98162 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -122,7 +122,7 @@ endif
- test-nlist$(EXEEXT): test-nlist.c
- 	$(AM_V_CC)$(CC) $(DEFS) $(DEFAULT_INCLUDES) $(INCLUDES) \
- 	  $(AM_CPPFLAGS) $(CPPFLAGS) \
--	  $(test_nlist_CFLAGS) $(GCOV_FLAGS) -o $@ $< $(test_nlist_LDADD)
-+	  $(CFLAGS) $(GCOV_FLAGS) -o $@ $< $(test_nlist_LDADD)
-=20
- TESTS =3D run-arextract.sh run-arsymtest.sh run-ar.sh newfile test-nlist =
\
- 	run-ar-N.sh \
