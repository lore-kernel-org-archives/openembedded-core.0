Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.70])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6776.1796386113637373529
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:08:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Y9pi9hVs;
 spf=pass (domain: est.tech, ip: 52.101.72.70, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ICbCj9+//bCaQDUycmECOtnpQJR9kec41hzYYqsXKCGCz3wUlviiwTtEE7nSmAoLvCc/CVjx+1RWWfONZDWJFMUttBR6J3hqhhXtueCiOYeAeV3QgS9j7jDEK/Rd60wKVSEfDU2VsaWTZ1wT5L+UncokBWSDNx/FiekxLz4CGeDDxT4NvGOJwhMLEtsNIFxZxXpuBhgkOQV0Hm6cOddOMSXJfMvMHo1xRjIKiaWjoRCg5d4as7GNlQYirSAdA5FML+Wy96BoEuwjDbHczwWcFjKE/q19rd2cBssVz93XNDrGzZWnW/lKgO/79aU2zoiRfPPQdewICwu8RMiN0c5BhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kRDHWuK07TtZdzqjiFdxuyHWSNPStLyUnKI0VzlBst8=;
 b=oEu81Wj1b10v2SRbUnMDjfvqVKFY/h9Mr4aNYRf5RqXOHD1Euq+iZY8R+8KXwwT2qo8FV1wrNKZDm3CpxPls97LLeYrADqSiczTCp4tYDyxCmsiOjYpPry9qeT//bLmZhNZgZhl3q26vVEm5fl5xLMucGKDomg13jkLRD+o/MJMTUDj8O1sIJXrl1Ts9fwyNq9HtuK8ik5AH2BzZzcUvEWNkfctMs7D0rw6bivtZpDGaK/daHXCgRdrsmv1jDNZ97UuST4/WYt8k7DVPSYE/M0r+1RZWddZoA+bG7nIIdK1ywM3TJQfvdOyb/2H70JI9U46j7BEXLZizYuoCOwveww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kRDHWuK07TtZdzqjiFdxuyHWSNPStLyUnKI0VzlBst8=;
 b=Y9pi9hVsf3K2KBl997lMvDIhNvyLlYpCU1EpO+kegwQ/ZPByfvQvPugQr7C9YnGRxl1y+1F8KMiDITE6izU7Yj4u3sprjXIHKvfxNXx0l3llRx9xk1gmvjnI9ljq35pJS5HytpV2hNTAmgWCm+hTcwRN+p6CLlfF+ESydJba3aV7p2MKvJnrz7KiFft0arYgv2f1zYUSP3aGWhgVHhRPlfTqkg0hPXvAv6BN2enqkF4turvN9gnYSTVVBKMUUfUisSNixT5Mm3Yd8QU9pWl6Ww3Pa+ASBtcR3IwWjjB4AQlR9n+ILDfpXvE8bAkwE92zsVn5MxOM3uLiDVz9wvxyaw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by MI9P189MB079044.EURP189.PROD.OUTLOOK.COM (2603:10a6:290:bb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 12:08:29 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:08:29 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/5] elfutils: replace do-not-force-Werror patch with a ptest-only -Wno-error
Date: Fri,  4 Dec 2026 13:08:19 +0100
Message-ID: <20261204120821.88472-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
References: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0325.eurprd04.prod.outlook.com
 (2603:10a6:10:2b5::30) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|MI9P189MB079044:EE_
X-MS-Office365-Filtering-Correlation-Id: afc8599b-db21-425d-e277-08df51ff4e99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|10067099003|56012099006|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|12006099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: R8750QVrzK4e8cS1NvfYQ0qGaebDVuPCNktBnnwnb4BzZxkvkG+zNNZWEcqGVRySo8jqLbD/kWImjqDd9yym0EFO5VHDu13UYTCPQ53KtIngRHM7GCmVr05qmN+dLFJn5OFf7+ByKE3Gm5QrDGMT5qKcJ+FH8LxC1H3cuNb1bJf568Zoh5TJ7wuyAoMagl/DH1r1iZIIu4kIYYKeVCizcK18EYscWzMU5CiujaM3gtT5NRU6zqvFivQp6iz/5+sc9V5Gcoesq+YMb5AiYEaldZ7nKV7dGzafP8/j601xLju4Eme5qF9QzGIfc9xNWYBMUSPNaSJRxfM19v7lApk8hUrTY6zjgRrSx/RC3d/XAGphzuJIVVI8pa6MpgjfrmBvmwPbjNXsB1DpJELK2RoT+b5UjH4kQQs2ZxutKeEZADw35rkZS07zNYfONmhVPy9Dflp677rG8yi23PssEm4mfLP2vR9vhSB0MBPjKPHyQZ56pUGfqisZjgTfiKTEjZiqaE+8eDiQ7tQeLZGqZwhS7D65m9OP9md5tSlU0YuARYD+bdWnVysgNF7uaYIE+BgwsXJzAGn9CO+tMM68rMc2vIhpYD2jXLuWr5hPMY2JIUX8kGA4cNI6SZ9EuvE5Fgeg
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(12006099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ekeks2toRullq5EJIugg1/5N7Hw4hR7SIzsXTiVosc6KbLrHqvv7yXw0ipWO?=
 =?us-ascii?Q?8DLIZw/VV3Egi83srfajT6JjR6PK2HBsTCFztSyDxKuwuGq89z4x+2Um4DMu?=
 =?us-ascii?Q?ILGQA/+MhqTVTVf2NaAAok5xv/U2MB08j8EV6gMFs7tHJvHpKDPaFohevbQD?=
 =?us-ascii?Q?XS59trBAjRbHb5b9FWySTDDOLi0Hkbv03g7YBnHhph1DOGUFNabH8qDppOiV?=
 =?us-ascii?Q?nK1cDep4IYdnejECxcNIA2SqioHZsWZaHFHAXIJ893KIjMPpy0xXs23z1IdA?=
 =?us-ascii?Q?c9jLR8vo76obyGsRZZb9eytAIgmXRvGQf7nlpBSb3BfH/yD90S+ZxIVrIfPS?=
 =?us-ascii?Q?8qUHLMeasYbqez9LzrQRZfbof/W+CXt2iP9uuQO84P1d7IzYF2Da2kX84QD9?=
 =?us-ascii?Q?VajjxZRQEI4aKPiVIhHRoDsS/fx3VxkRkGc2HF2PAgXBJFxGnLiQEFhUkFIy?=
 =?us-ascii?Q?3+/Bl5EHJWAABhXcAzTV2NHC/eIOljN5u4+EcbYwNTEgUpTBYenI8fNShu1C?=
 =?us-ascii?Q?P1aBhTJR76+3y6adgfdc+p/Hc8Xw0uVjIOfYoRV1iJYXTJWYfI5sVaAnhOg8?=
 =?us-ascii?Q?vKt8us/ZmqQrHpx25tbbatE7o1mmG5zlEL0WshOjvy9gjhpLb0s6B718ZpmA?=
 =?us-ascii?Q?MdOz76vt3Yi9aSfrqi2I1uAwbE3KxgaXEcddSkB87y917DLBeVK2EPi/x2rZ?=
 =?us-ascii?Q?pmEZjqf+ODMH9Ygzn4XKlDuxi0WEtGMrUdbTmkeFJ4tZbrwGxP8sjx7SUu0O?=
 =?us-ascii?Q?nwvyj9PHorHvLDrZrEjNgfPG6xjlrgoTK4uvZ3zNJhZ9TV6oXVUTP/ksKeN/?=
 =?us-ascii?Q?9gZcw/Oy0DeqiJlGvbCde2remYEAIoBRymQev1gtRpFSQaQdn/j0WEEDNIrs?=
 =?us-ascii?Q?qJQhnT8PPlMP5KHWHYJpiQRiGZzn35zsifzGPmix/+zgeBAIJJPPZ+dxjPjq?=
 =?us-ascii?Q?tRi9XQ7lncr1MISPVwUYE4EiaswQ+JWo5l01l5FXWgMGXtz16iDv7Wj4OUK5?=
 =?us-ascii?Q?boDUtMJuZpeY4PqtUpFXro4dwZuorM49f/50UH2soR6o3ZrkuEOEY6wlpYGv?=
 =?us-ascii?Q?F4f3v21miRcnk9SyatJvzMXh470/svb61XfOJlQFauMTAT1UVDXGHmrPhWx3?=
 =?us-ascii?Q?dPkODZ4vz9ayh8NMHclMVb1hS/HRrpW10jxA43gZvifA4+2OMglDxXn/iDVU?=
 =?us-ascii?Q?nNROSaEfFsPJekdvhtnod6Xoo+WW9t78NCTRtp22Pth4ibv4BU/7XU6FgQp0?=
 =?us-ascii?Q?etuxLHP4eXZj9b3n7ZzVHdMrZzIHSXucj72738/C3JjwKwLRElt1CuZtDLIv?=
 =?us-ascii?Q?sK9WBJHNr9Cftr4R3wL2rfeafW+ggBCWOV+G+gobHmExM/Caf8MJep8AySCe?=
 =?us-ascii?Q?+TELh3eXOCKyXWT69/YUuQjPNH5P7/dbi/HlnFeIIxvyYyill2CPr4iMcc8P?=
 =?us-ascii?Q?/whmoH2bQUicxw7/+9cZjLRHFLYl+QdrbpLaWpYsNhP/CawldUoPXRNkgiCW?=
 =?us-ascii?Q?tyhkh7CigXVTXslDw6ccVx+soCD2tblMesOnDL/XZT//V8hSg3jLkEseqi+4?=
 =?us-ascii?Q?St2pTQNyEfzZCVgJ/5yIU0asL4kni+TOkJUn4iWqnUxyUYJKNsHPWiZq5hc6?=
 =?us-ascii?Q?j5FVNpw2D4JnBnnTrbhlWPLjtClOLdZ6Fvmzm13HBYp17yCEisa0wHCrWVTt?=
 =?us-ascii?Q?Ha6gKoIixjM+euDfMZuQV56rpf9mtcCH3RoXPfQVZWLUnXir4wL9JcwINiad?=
 =?us-ascii?Q?83NqXCIxBg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: afc8599b-db21-425d-e277-08df51ff4e99
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:08:28.9614
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6J0O3VzouGbhhz5iNv+jUX7LYA6MduXs4vyI/5zKu+6BRPKRAoON0cZ/GIH0wB3gzCWPBoYbMfV4E2zKqWbHx/X1VKacO5PZDJkVJ1PAH5Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9P189MB079044
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:08:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251957
Content-Type: text/plain; charset="utf-8"

Only the tests trip warnings (varlocs.c with clang, musl's <error.h>),
so keep upstream's -Werror for the library and tools.

Tested with gcc on x86, arm, mips, ppc, musl, native and nativesdk, and
clang on x86-64.

AI-Generated: Uses Kiro CLI (claude-opus-5.5)
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../elfutils/elfutils_0.197.bb                |  7 ++--
 ...001-config-eu.am-do-not-force-Werror.patch | 34 -------------------
 2 files changed, 5 insertions(+), 36 deletions(-)
 delete mode 100644 meta/recipes-devtools/elfutils/files/0001-config-eu.am-=
do-not-force-Werror.patch

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipe=
s-devtools/elfutils/elfutils_0.197.bb
index 3ae0ec85e82..bccbedb0330 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -17,7 +17,6 @@ SRC_URI =3D "https://sourceware.org/elfutils/ftp/${PV}/${=
BP}.tar.bz2 \
            file://0001-libelf-elf_end.c-check-data_list.data.d.d_buf-befor=
e.patch \
            file://ptest.patch \
            file://0001-tests-Makefile.am-compile-test_nlist-with-standard-=
C.patch \
-           file://0001-config-eu.am-do-not-force-Werror.patch \
            file://0001-tests-run-stackprof-system-.sh-run-stackprof-with-t=
i.patch \
            "
 SRC_URI:append:libc-musl =3D " \
@@ -56,7 +55,11 @@ INSANE_SKIP:${PN}-ptest =3D "debug-deps dev-deps"
=20
 do_compile_ptest() {
 	cd ${B}/tests
-	oe_runmake buildtest-TESTS oecheck
+	# config/eu.am forces -Werror; the tests trip warnings with clang and mus=
l,
+	# so pass the configured flags plus -Wno-error, which come after AM_CFLAG=
S
+	cflags=3D"$(makefile-getvar Makefile CFLAGS) -Wno-error"
+	cxxflags=3D"$(makefile-getvar Makefile CXXFLAGS) -Wno-error"
+	oe_runmake buildtest-TESTS oecheck "CFLAGS=3D$cflags" "CXXFLAGS=3D$cxxfla=
gs"
 }
 PTEST_PARALLEL_MAKE =3D ""
=20
diff --git a/meta/recipes-devtools/elfutils/files/0001-config-eu.am-do-not-=
force-Werror.patch b/meta/recipes-devtools/elfutils/files/0001-config-eu.am=
-do-not-force-Werror.patch
deleted file mode 100644
index d145c9e820a..00000000000
--- a/meta/recipes-devtools/elfutils/files/0001-config-eu.am-do-not-force-W=
error.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 645351e3057b76d9a76495c7e021b3449cd5cae5 Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex@linutronix.de>
-Date: Fri, 22 Nov 2024 12:50:48 +0100
-Subject: [PATCH] config/eu.am: do not force -Werror
-
-This is undesirable when compiler versions may not be the same
-as what upstream is using for their own testing.
-
-Upstream-Status: Inappropriate [oe-core specific]
-Signed-off-by: Alexander Kanavin <alex@linutronix.de>
----
- config/eu.am | 2 --
- 1 file changed, 2 deletions(-)
-
-diff --git a/config/eu.am b/config/eu.am
-index 4ea7251..2b688b3 100644
---- a/config/eu.am
-+++ b/config/eu.am
-@@ -135,7 +135,6 @@ AM_CFLAGS =3D -Wall -Wshadow -Wformat=3D2 \
- 	    $(NULL_DEREFERENCE_WARNING) $(IMPLICIT_FALLTHROUGH_WARNING) \
- 	    $(USE_AFTER_FREE3_WARNING) $(MISSING_PARAMETER_NAME_WARNING) \
- 	    $(DEPRECATED_NON_PROTOTYPE_WARNING) $(FREE_LABELS_WARNING) \
--	    $(if $($(*F)_no_Werror),,-Werror) \
- 	    $(if $($(*F)_no_Wunused),,-Wunused -Wextra) \
- 	    $(if $($(*F)_no_Wstack_usage),,$(STACK_USAGE_WARNING)) \
- 	    $(if $($(*F)_no_Wpacked_not_aligned),$(NO_PACKED_NOT_ALIGNED_WARNING=
),) \
-@@ -145,7 +144,6 @@ AM_CXXFLAGS =3D -std=3Dc++11 -Wall -Wshadow \
- 	   $(TRAMPOLINES_WARNING) \
- 	   $(LOGICAL_OP_WARNING) $(DUPLICATED_COND_WARNING) \
- 	   $(NULL_DEREFERENCE_WARNING) $(IMPLICIT_FALLTHROUGH_WARNING) \
--	   $(if $($(*F)_no_Werror),,-Werror) \
- 	   $(if $($(*F)_no_Wunused),,-Wunused -Wextra) \
- 	   $(if $($(*F)_no_Wstack_usage),,$(STACK_USAGE_WARNING)) \
- 	   $(if $($(*F)_no_Wpacked_not_aligned),$(NO_PACKED_NOT_ALIGNED_WARNING)=
,) \
