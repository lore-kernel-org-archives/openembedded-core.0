Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15856.1796649789701353651
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ffLc8piE;
 spf=pass (domain: est.tech, ip: 40.107.162.23, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yz2iU4zs97gHAR57BxsZiztJpPOd64vlpi2Yv/yBUJRTZQKVF33fKt0nBlOUUAen71jPej9lnxs9x7+tn8Aq0ez+3h9WdmajUeCXrInNieF4GY3QORVIPIKI97ZvHBgJ1a3LyJB+/bAPwLe9q2/QdirxToil44um640SD2iAH0o/RJgH7dexJmfXw88HLM9EnfVTVlZ6mR2jEgIuyqCb2coWgPuPULn7yGk+GkMNFbiTcWMmPivhxJ0Gb5405LZcK/Qq6tc5g7yLfbMUZHZZgjfNmATv/qAGYQ6do8E0/k9O/ysjKWisLPx8AWuNdhLFXCAOFJ9ZqxGjN3i8AV/YRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4dY9Bq7bjHMkl+t+lfg5LQWPSzu91CGQjxOi535H+h0=;
 b=Qsr+dZ4N7DNFOzcueM+r0tpaHFh0rpDowS2QSiWf5AheBqyknryhJnUiKloMnHL1/86HLBe7fv2rlkrv6Y5krB1kRhkShAn2dP1dnI3x9oh6TeAttf5Uaj+nYKmQO8d6CW+z1enhtB2o51x6BaW5WhQcIdOh7tUAmqrkE3YJfiTyC6ealFERPkr4cO3ypdewGIm7+i8z5sPU6AHRABcPHjxrzxZ+q7ewy/Rny942Jr3qb4nqFfKb/KyxkpTN/yFPSUGnF+rc0zVAIz189HnP83G4Mzwe7SBPGxdXQY+D/dca/Zglk6XUrG9geVXNaS2BAJ5Oijh3iY2GKgzPzJajAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4dY9Bq7bjHMkl+t+lfg5LQWPSzu91CGQjxOi535H+h0=;
 b=ffLc8piEPk0+n11fhOFaip8TQH7Hh6BSYuKIRAWN2HN3yqiMB154NrAAwYD4ePvJolk7HqtM2t3Cyf2uFi5c2AyHxzH6iJEfXiVhRoztbgnZtqfv+tkT2R/mkjJ+9+8thZSINg6u9JNoRzAHhW7l/2k4nCzvYtd1P2ZTsx/A33LaJEuVExgaqiiV7CWJabd3mtvN6wfxs1OJwvQI3mkBHfFFbpTXQHsvveny5UMy6db5m9PfxWa9v58HF7TlIKwXVDbafaeXLhSlb2OCAsYtQ+2PDwwphU3byBEILTpMI1YoQy5c+0JRDhEZSK3ucHwYw0n90TQItSQ4xGvPy52crQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB1176.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 13:23:06 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:06 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/8] util-linux: drop serial-tests patch
Date: Mon,  7 Dec 2026 14:22:55 +0100
Message-ID: <20261207132301.12424-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
References: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0322.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:197::21) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB1176:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9e9bc14b-dd49-48c5-99a7-aca9da208807
request-id: 65668b8f-1141-446d-4576-08df54653a71
X-MS-Office365-Filtering-Correlation-Id: 65668b8f-1141-446d-4576-08df54653a71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261022105027099003|261102124527099003|261102123227099003|261022115727099003|261022075727099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Cv5cN3QcrftMXiLA3kt80KLUtgSujmGU5iS0gjJ+VPgcRbWizLbc8PXoXuGALUbqIN820K1esurQGpRTh6CNXGnzNiyo8+Bgvr+cugnTDdzi5KZwCBhoZTwzy+WRRb6etHvviZH6U+JoMqFg8oAPo4Y26S2hn+JkzvuNyVskELmGit1/H5qAWWiLX9xgBCMEd3f1rv6sVnAhAXPCmjOaJOcGmxMVtLS/jIp9KcZW3I0DiebomnKKiJB6lbswnfPD340UiwBvbG0X+Vc0LBJDVhta+hqyc/Vb+Xq4muaIuS1Os8KkNU3IneuF5uUg4CMtsN18WbEAFNsH5mX4bFu2eYVcq7qrnhQZtol7bp2lPEsw5T8CWk+l7jU8Xe35jtraoCGPFfzYwNsoGrJgOwc9oN2BbwXAQc0I5w/5L3VM6gY1it7Z/Lks3mC52AkAY/Oxogb28Qetl4tXlW0s1FjWdb4GL1Rd1fChNGa0prFZ5kSA+1XIAwvZrzOkCE3+O52LrhwQxkrffkJ68CIfKQvYIDVW/7S4ci+FUjThd3Tu3T9ise0MSgPlKMloU8FFGwsWw4wZIEwsdmjm0hyNsQkyYCNlXT6Yh/mB9PdOcAD3w6ZowzTdWo7z9ClVH2avroJEg8nKJkp5pbuC3mtz/vK+UVrS/qu6sVnWYABqWETQWTU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261022105027099003)(261102124527099003)(261102123227099003)(261022115727099003)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NBRNAotXCQSQhUciv/PvqCZOaMk+9R7J/jpEQitnVLPo33xXo8NYZc6wpUiz?=
 =?us-ascii?Q?9KaIppSPWbNAqa9mu7Km7Fn5geHrSddmtZmzAICu4NUWGv1JQEESzyglM1TH?=
 =?us-ascii?Q?8yo0984ttutxmz6uhzcdJJ2NOP+iGIK4CAx6ZIzpjqWyb/02kobuaeqzllOP?=
 =?us-ascii?Q?XaUdHEwFSiNKXRMYEBiQ8nArVC+5y7oh/S+uYCkulIQA9kKe2BXqusKfJ1j4?=
 =?us-ascii?Q?JMvKc6H++G5K/wpef+8e9wJzfRZUcPiOURpz7mBkkNhYIAXhwemwYlf7X2hX?=
 =?us-ascii?Q?JLvRkL8VGcodP3MI2hhuWbOklWaHlVzROeeJmwzXtSXI34anZrAcUHvOle+2?=
 =?us-ascii?Q?h0kZWEsEL53E2k6cWRwErDGIhBvwVBoVZsFBlh5wDY14egAC6tirGBkX/FDE?=
 =?us-ascii?Q?L3e3oON6wjvz2IEFR+55LB2at4U7Gf6zLwTY8zd52dP8cAn7lMduuE7tw1U/?=
 =?us-ascii?Q?cjErV0anREsrzQvBP/t9F3a7IFGxEMTKS6n0HYbXDMBy58af151rpRePi+OO?=
 =?us-ascii?Q?2/Xw+vA41m6+MYLxh7O3lmV8aq4v25VrbY5YZUyI3u60eRf0F0Lt1Y/ilPB4?=
 =?us-ascii?Q?68NZg3uLi7cbkEsg1Coshw1IJhMlUWkpnSfW7jRfxkjEYjdwRT81G8EkYdDV?=
 =?us-ascii?Q?//H2gQRhDHKU7Ec9OqFt6zk8KG3ygAVfKThASRQJNhyj8+9aVN/XwHpDG37n?=
 =?us-ascii?Q?vS+HZ5LDCqjJN+/bhxdddtaaz0mw3Y9w475evO06GHR1F5y1l1XsTYmkTDxV?=
 =?us-ascii?Q?eCJE6sc4ycPkLuEqnCuu4zbwQ2aBJu8Smc7hyNVNCcH1Hn+mTrI6s0nRjDJM?=
 =?us-ascii?Q?3tpMirxIgFbIUIJAmGL6wig1wUdvmxGfHKoXfAV0bbv3y2OH7mCpNAzvktg7?=
 =?us-ascii?Q?McSWZV2gbg6oR2bvazg4baeH5voxDaOYEAqCf21ZwC0bJ0b3mO+sgVbeVCZ7?=
 =?us-ascii?Q?5CeW6okF8zLiMuToGPtXvQQ0OaGQ/MZfj2aiORflm4qGk0GqU0+ZZkuAyVvP?=
 =?us-ascii?Q?w7Fg1cH2blqBxX48IjfQwKvGXlfbkA7GN9vMSHo3fFW8/X0i1Kq7JnfwdIdO?=
 =?us-ascii?Q?LA7bQci6VhZjLIyEqqLShG62T4t70uQ5KYkDEO+nyEgW39drvOVgInoJunCj?=
 =?us-ascii?Q?d/i3vt2s80eM2qOa2mthlIxsa7mmIFh4ST/v9LyLnldBSUKTHA4RLSa65G7Y?=
 =?us-ascii?Q?8lSs9Qhryr9cVOg8MJ++wdTzs3/UCRzFxTmRq2+JFqULIbsAlpCYS4C/zUOI?=
 =?us-ascii?Q?9JSWRIp/a+YqLCmxhPKE5S45l9Aa6Z6rXFt1OnyNHQttjcjSnvM7bUeZL6iO?=
 =?us-ascii?Q?NlC/eJ7Wd/WZ5J19BpVUiROnfRpQH6E7lzA5gKd67oo/b9sq8C5Qu0Z5RVHh?=
 =?us-ascii?Q?/AJIVDVzAu+4Sosct9Vz7uq6dhIPdDZxeSlpDw8LBjo081dHy/s0ZvO9ArTE?=
 =?us-ascii?Q?wl6oirfNnWOynHptf3SLptvpXBcqGCZ6HAbjHcbR4BKSmtE1xYCLyHJz1CWr?=
 =?us-ascii?Q?LLjdZMBAw/NCRaBN102FcrQDvIug4w8K+g/DHkQFHp8YGEbg4HHPC4tmEJkN?=
 =?us-ascii?Q?ClElN/I18m3VUYIMRCEfcqENTt35OTX7GAnwrcMI9l7i5QQSYpxSnqAAd4oW?=
 =?us-ascii?Q?a7kikWRsbMbVu5hEgv/hrj2CPtPxKJIwIRhfvX6YCx/WlWb3RizrUlz/LgQ6?=
 =?us-ascii?Q?zmeDZ8oLmd5I9EkDOrzrtyxxp96mytd/czp/r07jr6U+DOcYR84J7YktyhbK?=
 =?us-ascii?Q?IJxDpUADjyTP58JoxtstGerMf8qCZpY=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 65668b8f-1141-446d-4576-08df54653a71
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:06.0122
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lULdLzXYerNYNOP6j9W//+pHMFrqmJ2lFT2hQUGw/kqeoh4v4UClW/o27YV4XUowVeec+l3vg5ARHMXAMuwVIVGgGj9byySRtP9PVE9POP0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB1176
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252200
Content-Type: text/plain; charset="utf-8"

serial-tests patch is no longer needed.
run-ptest uses tests/run.sh to execute the tests.

Verified with core-image-ptest-util-linux on qemux86-64.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-core/util-linux/util-linux.inc   |  1 -
 .../util-linux/avoid_parallel_tests.patch     | 28 -------------------
 .../util-linux/util-linux_2.42.4.bb           |  3 +-
 3 files changed, 2 insertions(+), 30 deletions(-)
 delete mode 100644 meta/recipes-core/util-linux/util-linux/avoid_parallel_=
tests.patch

diff --git a/meta/recipes-core/util-linux/util-linux.inc b/meta/recipes-cor=
e/util-linux/util-linux.inc
index 6529104e28..d65cc36da6 100644
--- a/meta/recipes-core/util-linux/util-linux.inc
+++ b/meta/recipes-core/util-linux/util-linux.inc
@@ -15,7 +15,6 @@ SRC_URI =3D "${KERNELORG_MIRROR}/linux/utils/util-linux/v=
${MAJOR_VERSION}/util-lin
            file://ptest.patch \
            file://run-ptest \
            file://display_testname_for_subtest.patch \
-           file://avoid_parallel_tests.patch \
            file://0001-tests-script-Disable-size-option-test.patch \
            file://0006-tests-lsfd-accept-rw-mode-for-mmap-ed-packet-socket=
-.patch \
            file://0001-tests-flock-increase-wait-for-flock-child-timeout.p=
atch \
diff --git a/meta/recipes-core/util-linux/util-linux/avoid_parallel_tests.p=
atch b/meta/recipes-core/util-linux/util-linux/avoid_parallel_tests.patch
deleted file mode 100644
index a762e2cb32..0000000000
--- a/meta/recipes-core/util-linux/util-linux/avoid_parallel_tests.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From f9657110b4a6d7ec87b03c33b078941a4550d7b9 Mon Sep 17 00:00:00 2001
-From: Tudor Florea <tudor.florea@enea.com>
-Date: Mon, 14 Jun 2021 14:00:31 +0200
-Subject: [PATCH] util-linux: Add ptest
-
-Ptest needs buildtest-TESTS and runtest-TESTS targets.
-serial-tests is required to generate those targets.
-Revert run.sh script accordingly to serialize running tests
-
-Signed-off-by: Tudor Florea  <tudor.florea@enea.com>
-Upstream-Status: Inappropriate
----
- configure.ac | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/configure.ac b/configure.ac
-index ea3875e..9e0377e 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -11,7 +11,7 @@ AC_CONFIG_MACRO_DIR([m4])
- dnl AC_USE_SYSTEM_EXTENSIONS must be called before any macros that run
- dnl the compiler (like LT_INIT) to avoid autoconf errors.
- AC_USE_SYSTEM_EXTENSIONS
--AM_INIT_AUTOMAKE([-Wall -Wno-portability foreign 1.10 tar-pax no-dist-gzi=
p dist-xz subdir-objects])
-+AM_INIT_AUTOMAKE([-Wall -Wno-portability foreign 1.10 tar-pax no-dist-gzi=
p dist-xz subdir-objects serial-tests])
-=20
- m4_ifdef([AM_SILENT_RULES], [AM_SILENT_RULES([yes])],
- 			    [AC_SUBST([AM_DEFAULT_VERBOSITY], [1])])
diff --git a/meta/recipes-core/util-linux/util-linux_2.42.4.bb b/meta/recip=
es-core/util-linux/util-linux_2.42.4.bb
index 65577e6e6c..3f44e5e6d9 100644
--- a/meta/recipes-core/util-linux/util-linux_2.42.4.bb
+++ b/meta/recipes-core/util-linux/util-linux_2.42.4.bb
@@ -387,8 +387,9 @@ ALTERNATIVE_LINK_NAME[wall.1] =3D "${mandir}/man1/wall.=
1"
 BBCLASSEXTEND =3D "native nativesdk"
=20
 PTEST_BINDIR =3D "1"
+
 do_compile_ptest() {
-    oe_runmake buildtest-TESTS
+    oe_runmake $(makefile-getvar ${B}/Makefile check_PROGRAMS)
 }
=20
 do_install_ptest() {
