Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.34])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8574.1796720388365810458
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 00:59:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Mxt2PFx9;
 spf=pass (domain: est.tech, ip: 40.107.130.34, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pcGEH0mp37oGDoqGV6HqsAkgzwPeQUjuuLDNiZLZ6/2ZhZ/RW7S/euaHNAQdm+ITtDdAdC1HXJQei+6aWpaUYd4XpXknmIMFLoydM5l5HFfy0ktFrzPpvMtbbIKkikayKAjtJrpCPoo9g6gqYdmDJmarES7UXfCPtpb82MQiCj4ntyJbM8Adi1aJ8ewYq7PFZcYMJj/av5Sd6Xjn9yfq6PIJCGaUka7iCFkDWPHY6dA3dbdv25BYVtzLa2CqfqA0Iuh/vXR99c/DRDMX/dSSvP7HidUDJGAECg/3yI6GMfzjtLi03jsjvjmagGAPrL3rV/UAzH0DO1jg/K1VNiYj2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2dFKmvigRcdYl9SNUfuexZEwoZb6WugaT5r5/F8BUtw=;
 b=UBmz25xbyBAVibQQWHjIFtgEeUdnoFgn+1QVVs1czn7Cwkl5J7CaUdjrVzXVONZsi2nmRD2P6IgbPW7VZ7K4LV6x1Pn63fUGAOq22m9FXtu+Q/0DXvzw6Gco72NWUPxw6OQarjxoW2NQGkVlx/jE4OuEMds0wVpOZ2jL41nQycZUuLEByRVDmepSlGIaAtydfGXbEPFjtKoVKvGAh9A2ExeMmhTom3UNPCMquRngcEzqTMtBH2NXi8R8Hm5qDm2ioP8l7cJgH8u/sxd607TYY1QW9DY1YxJezEh2gbQmAb2uf6AhHnLIttFjUhuDdM1QMZE57JePLUrjlfzOMjPBcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2dFKmvigRcdYl9SNUfuexZEwoZb6WugaT5r5/F8BUtw=;
 b=Mxt2PFx9uxnu9OwdTngSmyY58DfM+JCNSnuuaVl83n0W6WWVO1zdgPBwTKIdyic4gRlyan+5FpuL94Y38Vc5kvUI//vHOkzD5aHHrTzQ8YtxfF0gALHS0kSaw2mSkRLeYimcTf672ARqLCMu0K+p11LOn1VIpO1qrPw4cNnRkhhhhQeJWi4tOCDxxIm5+uHM+0QEzihSzZd3+7e8bzsPzroKULUr0Bqj1uG1WaKcZ4cV9RzR7gJKhOHvG6NuwV0RCKqnPGa+g5w81q6dt9C50lKAd1ZIxUnq85bjlIN1o36UEDbFdVM7jwjHkQHX6L/qrAdP4Ryrra44uxzrT5QhFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI6PPFE34326B42.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec
 2026 08:59:42 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:59:42 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2] flex: upgrade 2.6.4 -> 2.7.15
Date: Tue,  8 Dec 2026 09:59:39 +0100
Message-ID: <20261208085939.16225-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-3-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-3-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB3PR08CA0018.eurprd08.prod.outlook.com (2603:10a6:8::29)
 To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI6PPFE34326B42:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4ce65b85-cc47-4f2c-8400-09a69d450d50
request-id: d6ff733b-a52a-4c73-9fbf-08df550998e6
X-MS-Office365-Filtering-Correlation-Id: d6ff733b-a52a-4c73-9fbf-08df550998e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|261102130727099003|260925021911599003|260925022911599003|56012099006|260925021311599003|261022113327099003|261102124527099003|261102123227099003|261022105027099003|261009223027099003|10067099003|261022075727099003|261021123027099003|261021130227099003|261026140227099003|261028144727099003|261026121527099003|261022115727099003|261021121427099003|29003799003|25016099003|22082099003|18002099003|11063799006|5023799004|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: B2ct8lwdmGk/oJPXJXDjsWQTBbK5gRYxS7U+ndHMnGcvjahBbfPo0s2rXTrBvF7rxKnIXQg5PP1Dd3pqNQBaT/nqN68594ngsjL+Cn3cCp6cAc7GVywaQiEhR/5ykwNcl6f1tYfBmvelutVzJ6AtCKcCosxkIWNI7OpC/WLCTl8gXo/9ITp7KdzPcmhp6AMDoe0IuQSJrqzUajmk2UmJq/8hbzpPLKO6Dw75ZNtnounvco15ImfhrdLVPnB7smNaMHVqnpqnGaeIhK1JnBml5YDEuH7hUDX6HPAdvlTuu/+X8CjdaUlpEu/5mPMKOfCzOqgeQcU+HzF5u6ur4lzVZKbNM4IiZMbB1ToQsjcUUhr4/jN5n9gPGIaGTAYlmW8XXXQ5M/oBiB16wOgcKmm+dNwo3IM6Em6ikk0HSx8nmFKDajBPGNxQqDhzytmgZ5ULDd6Wk2By0/pgVEG96jJyJ1k3UXddQu99UB2rrirEsiZ+FRyEotd5wIWCE13AoQWJBxXNTFG5jjhsEngZ/htoZ/2mCDQQP61FBEX53B8B5FIa7+sAi/xcyTJb71GvZi1L/N4JcFGtzagIaZxcESMvPaDHMoRHNcxSjAEIh5ir6Im6BaGofx2kTu6NDtGk7SEY
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261102130727099003)(260925021911599003)(260925022911599003)(56012099006)(260925021311599003)(261022113327099003)(261102124527099003)(261102123227099003)(261022105027099003)(261009223027099003)(10067099003)(261022075727099003)(261021123027099003)(261021130227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022115727099003)(261021121427099003)(29003799003)(25016099003)(22082099003)(18002099003)(11063799006)(5023799004)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YuX7W9s9JvKuSYUNPVhqz9y+CIZA58uzPU04cYFwQW5+9RIev0rs/Oedqik0?=
 =?us-ascii?Q?gX97tpaihiVSsWSGjbLqq2r2KC1PgGXXt+x+VO9DstTw4595WNhY10dsWJnu?=
 =?us-ascii?Q?NDoYRHqvhWFLPgKnxfzeFbIBUJELD2HbIyEZwyKDruFBnb6y5QFu5nBj8e/c?=
 =?us-ascii?Q?ldf6L5Hfs+d4QisZC5C/c4geLQQXgtr1Ik7jt3aLRNbGEjii/VOoO2MG1Inh?=
 =?us-ascii?Q?d9PFQH6yxVdYKJ1HD+Ek9iheMZ8m7ioYMEShT07fKqgtY6eboywBh+oOy9uC?=
 =?us-ascii?Q?mwIh6k8mEIa73gxzgTpkD5oDS3ktziDv4wfWpjXzgyMndVVDaZHN9gl+UIwH?=
 =?us-ascii?Q?357tYnGvYdrqb7M4S0xsS5BSQMPRuMiArtMT2J7N1b/zLquv6dieotICtZJx?=
 =?us-ascii?Q?ZTkQAdKiKBkhqG68ULN6HPNH4a5U09AvFE0Z/EIOkwiZXOd/XrPqfgnSqIE1?=
 =?us-ascii?Q?cjPvxO/VLw8I4RtuUZ8nfVM96i8KqP3oM30W5i0jBl1xcO0k600ceyLfN986?=
 =?us-ascii?Q?JpFygQYRyg78F7B62FpJ5s8XiH5d/2NdWrH1y7Yzdcm46zlKoLfIZGJ83LCp?=
 =?us-ascii?Q?Im9k+MY7nhs8hmM4TTkpfRE2nJ4/fFQy5ofHXB+mz3Xnar2LoMwzv2UdEHiL?=
 =?us-ascii?Q?t0uaUfTfw4TLi1X20bPJUqqvUG0qiSs3PGmOqXudyDFIo8id681pIIP8ppGO?=
 =?us-ascii?Q?G8YMYL3+hU5xYYgi1+nmHm562DCNIWWL/elUsfdTeS09QJvc1RFEKyWoMORc?=
 =?us-ascii?Q?JR6L8fhw4D3X7sRUUxqRyoGRx2i6jlfpC0kEUgYEB06CKcUkY20vWFp3CHJe?=
 =?us-ascii?Q?bumlHt4KvQeJLNPv3zPXaidXlHJ20IqbACMO3RyjywxzyquoBt9ZRDfLpQp0?=
 =?us-ascii?Q?k/S15roKQOQHtS4QTm7FHtvoP03GiIzU8CmlgM11k5OgU5rq8O+aHFwazdeS?=
 =?us-ascii?Q?vvcKalv0ssu+Pf88W29zmy59t7vM5Q5RV/Y6O4m4W+gam7O4TlK3oaesyHlt?=
 =?us-ascii?Q?I5kxVkwJ2ajkC6nAiOnt62Zb4LepeaLE0gBz26gKT1/P8UHpfa2X/k99UrGu?=
 =?us-ascii?Q?+vwoJjcO7w5FvCqALlnUyJxzl+2fzY2AoyYNDyzbkvnKeuU2oLi0maX9fM1L?=
 =?us-ascii?Q?tVeoT4EXMmGK98XRsqH+MNsPm8F8JEoKXuqXzDIZErPIGam7bs+RAHLUh6TA?=
 =?us-ascii?Q?lsCOztvqHAJ1mYSEAWkCa9g/g4/AsXO6RO73+xJ85iKevWULt6rWcUr84xoo?=
 =?us-ascii?Q?QwuA0YNrvio4fLuZlV9FXNG9SJ9meV5CkRUUKPb0xwxkcqsMmwwx0wf5qI7S?=
 =?us-ascii?Q?P/IOk04CwtaeAOZ4RsiKgR+lRLtSRBxTlL2zc13P6Kj/9tsL1rlNGv0v8W05?=
 =?us-ascii?Q?OC8PMCwvMaHxWjyZptvN69AbacjbMxLj/6XuocvnSYBjSRILfJ7TBrRL0jir?=
 =?us-ascii?Q?JsBXHvg3NMxTR4KwOkLdLHQXXhUhmG+icj0kNyLF1E8VuyEGna2BFGk1136D?=
 =?us-ascii?Q?9hjHEeqauITCO4okpLQtLmJ0Qg41rh3xg0wuKfX5nuJV/Ttt9G+w8u7M52H+?=
 =?us-ascii?Q?f9TcAhY9kvA+xMI8CgNDaS/dkT3UPpj3R880iqiGxbaHhc8bX20Hya98NvYG?=
 =?us-ascii?Q?bk5ptUZKiSdEtm3phK9Sj1XLs0jo0LuKnSfXupSFGtOTK5r90czAWONcLeJQ?=
 =?us-ascii?Q?nFXUySmCq9500/YU4hcGmYvsoU+MZGwzDrSIn53idE3WU+5vrmpmocz3GoZ5?=
 =?us-ascii?Q?NRmxY46pDOv2M1Xscn08+2BV5Qd18ZE=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d6ff733b-a52a-4c73-9fbf-08df550998e6
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:59:42.0963
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wsm7a/nbZrPrfUCIqlXoVn0BOD9x51xD6CPi60UaS5kXA2HRf75jaYhVxBbFVOZ+NVzjB6BnsXR+pt4oS6iOvQhC68gpgGwJeQRvJ7EmD6k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPFE34326B42
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 08:59:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252244
Content-Type: text/plain; charset="utf-8"

ReleaseNotes: [1]

Dropped patches, included in this release:
- 0001-Match-malloc-signature-to-its-use.patch
- 0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch
- 0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch
- 0001-build-tests-add-missing-parser-scanner-dependencies.patch
- check-funcs.patch

Dropped patches, obsolete as upstream code changed:
- 0001-Emit-no-line-directives-if-gen_line_dirs-is-false.patch
  (buf_linedir() was removed, line_directive_out() handles it correctly) [2=
]

Replace 0001-tests-add-a-target-for-building-tests-without-runnin.patch
with "check TESTS=3D" in do_compile_ptest.

New ptests compile scanners on target, so add the toolchain to ptest
RDEPENDS, install FlexLexer.h and fix the flex path in test-yydecl-*.sh.

stage1flex runs on the build host with the target /usr/bin/m4 baked in, and
flex 2.6.5 dropped its $PATH fallback [3], so pass M4=3D<native m4> to make=
.

Drop M4:class-native, as ${bindir} already is ${STAGING_BINDIR_NATIVE}
for native.

License-Update: copyright years and skeleton exception wording updated
in COPYING, no license change. [4]

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
Testsuite summary for the fast lexical analyser generator 2.7.15
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
# TOTAL: 288
# PASS:  288
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D

[1] https://github.com/westes/flex/releases/tag/v2.7.15
[2] https://github.com/westes/flex/commit/64cf0328063cd97dec09536a8f2bb35ce=
7350ffe
[3] https://github.com/westes/flex/commit/dada40b50f6b5121ce439245815216d52=
afb537e
[4] https://github.com/westes/flex/commit/b7bc5ab40bd33d94d0d869ab03984d0d1=
71b674b
    https://github.com/westes/flex/commit/1cf6161e2f831836609c578e018720c55=
4e16fe3

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
Changes in v2:
  - pass M4=3D<native m4> to make so the bootstrap stage1flex doesn't exec
    the target /usr/bin/m4 on the build host (autobuilder failure on hosts
    without m4); tested with the baked-in m4 set to a nonexistent path
  - drop redundant M4:class-native

 ...directives-if-gen_line_dirs-is-false.patch | 32 ---------
 ...01-Match-malloc-signature-to-its-use.patch | 25 -------
 ...uild-Support-ac_-cv_-build_prog_cc_s.patch | 52 --------------
 ...SE_SYSTEM_EXTENSIONS-in-configure.ac.patch | 32 ---------
 ...-missing-parser-scanner-dependencies.patch | 51 --------------
 ...et-for-building-tests-without-runnin.patch | 28 --------
 .../flex/flex/check-funcs.patch               | 67 -------------------
 .../flex/{flex_2.6.4.bb =3D> flex_2.7.15.bb}    | 29 ++++----
 8 files changed, 17 insertions(+), 299 deletions(-)
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-Emit-no-line-direc=
tives-if-gen_line_dirs-is-false.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-Match-malloc-signa=
ture-to-its-use.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-ax_prog_cc_for_bui=
ld-Support-ac_-cv_-build_prog_cc_s.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-build-AC_USE_SYSTE=
M_EXTENSIONS-in-configure.ac.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-build-tests-add-mi=
ssing-parser-scanner-dependencies.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-tests-add-a-target=
-for-building-tests-without-runnin.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/check-funcs.patch
 rename meta/recipes-devtools/flex/{flex_2.6.4.bb =3D> flex_2.7.15.bb} (70%=
)

diff --git a/meta/recipes-devtools/flex/flex/0001-Emit-no-line-directives-i=
f-gen_line_dirs-is-false.patch b/meta/recipes-devtools/flex/flex/0001-Emit-=
no-line-directives-if-gen_line_dirs-is-false.patch
deleted file mode 100644
index c8202b6bd5..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-Emit-no-line-directives-if-gen_l=
ine_dirs-is-false.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 440f3f55739468cd26e22f31871eca8cbbd53294 Mon Sep 17 00:00:00 2001
-From: Oleksiy Obitotskyy <oobitots@cisco.com>
-Date: Wed, 6 Jan 2021 06:12:14 -0800
-Subject: [PATCH] Emit no #line directives if gen_line_dirs is false
-
-If we set --noline we should not print line directives.
-But setting --noline means gen_line_dirs is false.
-
-Upstream-Status: Submitted
-Signed-off-by: Oleksiy Obitotskyy <oobitots@cisco.com>
----
- src/buf.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/buf.c b/src/buf.c
-index 185083c..4439e28 100644
---- a/src/buf.c
-+++ b/src/buf.c
-@@ -95,8 +95,8 @@ struct Buf *buf_linedir (struct Buf *buf, const char* fi=
lename, int lineno)
-     const char *src;
-     size_t tsz;
-=20
--    if (gen_line_dirs)
--	return buf;
-+    if (!gen_line_dirs)
-+        return buf;
-=20
-     tsz =3D strlen("#line \"\"\n")                +   /* constant parts *=
/
-                2 * strlen (filename)            +   /* filename with poss=
ibly all backslashes escaped */
---=20
-2.26.2.Cisco
-
diff --git a/meta/recipes-devtools/flex/flex/0001-Match-malloc-signature-to=
-its-use.patch b/meta/recipes-devtools/flex/flex/0001-Match-malloc-signatur=
e-to-its-use.patch
deleted file mode 100644
index fc3b8c563d..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-Match-malloc-signature-to-its-us=
e.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From cec508013706ef06dbac036905a90cbe075fa03d Mon Sep 17 00:00:00 2001
-From: Richard Barnes <rbarnes@umn.edu>
-Date: Wed, 2 Oct 2024 10:35:09 -0700
-Subject: [PATCH] Match `malloc` signature to its use
-
-Upstream-Status: Submitted [https://github.com/westes/flex/pull/674]
-
-Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
----
- lib/malloc.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/lib/malloc.c b/lib/malloc.c
-index 75e8ef9..701b9b3 100755
---- a/lib/malloc.c
-+++ b/lib/malloc.c
-@@ -3,7 +3,7 @@
-     =20
-      #include <sys/types.h>
-     =20
--     void *malloc ();
-+     void *malloc (size_t n);
-     =20
-      /* Allocate an N-byte block of memory from the heap.
-         If N is zero, allocate a 1-byte block.  */
diff --git a/meta/recipes-devtools/flex/flex/0001-ax_prog_cc_for_build-Supp=
ort-ac_-cv_-build_prog_cc_s.patch b/meta/recipes-devtools/flex/flex/0001-ax=
_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch
deleted file mode 100644
index be7cc5ff5d..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-ax_prog_cc_for_build-Support-ac_=
-cv_-build_prog_cc_s.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-From 41f4c52fa5661551842c5a57a2b6f93382176bd6 Mon Sep 17 00:00:00 2001
-From: Kang-Che Sung <explorer09@gmail.com>
-Date: Wed, 16 Oct 2024 21:56:44 +0800
-Subject: [PATCH] ax_prog_cc_for_build: Support ac_{,cv_}build_prog_cc_stdc
-
-Improve compatibility with Autoconf 2.70 and later. Add support for
-these variables for indicating build compiler capabilities:
-* ac_cv_build_prog_cc_stdc (corresponding to ac_cv_prog_cc_stdc;
-  Autoconf 2.70)
-* ac_build_prog_cc_stdc (corresponding to ac_prog_cc_stdc;
-  Autoconf 2.70)
-* ac_cv_build_prog_cc_c23 (corresponding to ac_cv_prog_cc_c23;
-  Autoconf 2.73)
-
-Upstream-Status: Backport [https://github.com/autoconf-archive/autoconf-ar=
chive/commit/8a970ce96721f516fef4226e5eca8da341159765]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- m4/ax_prog_cc_for_build.m4 | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/m4/ax_prog_cc_for_build.m4 b/m4/ax_prog_cc_for_build.m4
-index 77fd346..d48e622 100644
---- a/m4/ax_prog_cc_for_build.m4
-+++ b/m4/ax_prog_cc_for_build.m4
-@@ -45,9 +45,12 @@ dnl Use the standard macros, but make them use other va=
riable names
- dnl
- pushdef([ac_cv_prog_CPP], ac_cv_build_prog_CPP)dnl
- pushdef([ac_cv_prog_gcc], ac_cv_build_prog_gcc)dnl
-+pushdef([ac_cv_prog_cc_c23], ac_cv_build_prog_cc_c23)dnl
-+pushdef([ac_cv_prog_cc_stdc], ac_cv_build_prog_cc_stdc)dnl
- pushdef([ac_cv_prog_cc_works], ac_cv_build_prog_cc_works)dnl
- pushdef([ac_cv_prog_cc_cross], ac_cv_build_prog_cc_cross)dnl
- pushdef([ac_cv_prog_cc_g], ac_cv_build_prog_cc_g)dnl
-+pushdef([ac_prog_cc_stdc], ac_build_prog_cc_stdc)dnl
- pushdef([ac_cv_exeext], ac_cv_build_exeext)dnl
- pushdef([ac_cv_objext], ac_cv_build_objext)dnl
- pushdef([ac_exeext], ac_build_exeext)dnl
-@@ -105,11 +108,14 @@ popdef([CPP])dnl
- popdef([CC])dnl
- popdef([ac_objext])dnl
- popdef([ac_exeext])dnl
-+popdef([ac_prog_cc_stdc])dnl
- popdef([ac_cv_objext])dnl
- popdef([ac_cv_exeext])dnl
- popdef([ac_cv_prog_cc_g])dnl
- popdef([ac_cv_prog_cc_cross])dnl
- popdef([ac_cv_prog_cc_works])dnl
-+popdef([ac_cv_prog_cc_stdc])dnl
-+popdef([ac_cv_prog_cc_c23])dnl
- popdef([ac_cv_prog_gcc])dnl
- popdef([ac_cv_prog_CPP])dnl
-
diff --git a/meta/recipes-devtools/flex/flex/0001-build-AC_USE_SYSTEM_EXTEN=
SIONS-in-configure.ac.patch b/meta/recipes-devtools/flex/flex/0001-build-AC=
_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch
deleted file mode 100644
index 60bf7ce8cf..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-build-AC_USE_SYSTEM_EXTENSIONS-i=
n-configure.ac.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From ed1f7e9de0d6a1d5a9e581e02a63593d22cf1e52 Mon Sep 17 00:00:00 2001
-From: Explorer09 <explorer09@gmail.com>
-Date: Mon, 4 Sep 2017 10:47:33 +0800
-Subject: [PATCH] build: AC_USE_SYSTEM_EXTENSIONS in configure.ac.
-
-This would, e.g. define _GNU_SOURCE in config.h, enabling the
-reallocarray() prototype in glibc 2.26+ on Linux systems with that
-version of glibc.
-
-Fixes #241.
-
-Upstream-Status: Backport
-Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
----
- configure.ac | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/configure.ac b/configure.ac
-index 55e774b..c879fe1 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -25,8 +25,10 @@
- # autoconf requirements and initialization
-=20
- AC_INIT([the fast lexical analyser generator],[2.6.4],[flex-help@lists.so=
urceforge.net],[flex])
-+AC_PREREQ([2.60])
- AC_CONFIG_SRCDIR([src/scan.l])
- AC_CONFIG_AUX_DIR([build-aux])
-+AC_USE_SYSTEM_EXTENSIONS
- LT_INIT
- AM_INIT_AUTOMAKE([1.11.3 -Wno-portability foreign check-news std-options =
dist-lzip parallel-tests subdir-objects])
- AC_CONFIG_HEADER([src/config.h])
diff --git a/meta/recipes-devtools/flex/flex/0001-build-tests-add-missing-p=
arser-scanner-dependencies.patch b/meta/recipes-devtools/flex/flex/0001-bui=
ld-tests-add-missing-parser-scanner-dependencies.patch
deleted file mode 100644
index 130eccc9b4..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-build-tests-add-missing-parser-s=
canner-dependencies.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-From 47e3916842ffefd7def84ae85758fdcceeb77839 Mon Sep 17 00:00:00 2001
-From: Ross Burton <ross.burton@arm.com>
-Date: Thu, 20 Mar 2025 12:16:50 +0000
-Subject: [PATCH] build(tests): add missing parser->scanner dependencies
-
-With sufficient parallelism and `make --shuffle` to reorder builds the
-test suite occasionally fails to build with errors like this:
-
- tests/bison_yylval_parser.y:36:10: fatal error: bison_yylval_scanner.h: N=
o such file or directory
-    36 | #include "bison_yylval_scanner.h"
-
-Solve this by adding the missing dependencies to the *_parser.o targets
-on the _scanner.h files.
-
-Upstream-Status: Submitted [https://github.com/westes/flex/pull/702]
-Signed-off-by: Ross Burton <ross.burton@arm.com>
----
- tests/Makefile.am | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 2cb51df..d0c199d 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -343,6 +343,7 @@ FLEX =3D $(top_builddir)/src/flex
-=20
- bison_nr_main.$(OBJEXT): bison_nr_parser.h bison_nr_scanner.h
- bison_nr_scanner.$(OBJEXT): bison_nr_parser.h
-+bison_nr_parser.$(OBJEXT): bison_nr_scanner.h
-=20
- bison_nr_scanner.h: bison_nr_scanner.c
- 	@if test ! -f $@; then rm -f $<; else :; fi
-@@ -350,6 +351,7 @@ bison_nr_scanner.h: bison_nr_scanner.c
-=20
- bison_yylloc_main.$(OBJEXT): bison_yylloc_parser.h bison_yylloc_scanner.h
- bison_yylloc_scanner.$(OBJEXT): bison_yylloc_parser.h
-+bison_yylloc_parser.$(OBJEXT): bison_yylloc_scanner.h
-=20
- bison_yylloc_scanner.h: bison_yylloc_scanner.c
- 	@if test ! -f $@; then rm -f $<; else :; fi
-@@ -357,6 +359,7 @@ bison_yylloc_scanner.h: bison_yylloc_scanner.c
-=20
- bison_yylval_main.$(OBJEXT): bison_yylval_parser.h bison_yylval_scanner.h
- bison_yylval_scanner.$(OBJEXT): bison_yylval_parser.h
-+bison_yylval_parser.$(OBJEXT): bison_yylval_scanner.h
-=20
- bison_yylval_scanner.h: bison_yylval_scanner.c
- 	@if test ! -f $@; then rm -f $<; else :; fi
---=20
-2.43.0
-
diff --git a/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-bu=
ilding-tests-without-runnin.patch b/meta/recipes-devtools/flex/flex/0001-te=
sts-add-a-target-for-building-tests-without-runnin.patch
deleted file mode 100644
index 556c240b24..0000000000
--- a/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-=
tests-without-runnin.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From b4aa18d939fc0c8825fa584dfcee1a7da61099cf Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex.kanavin@gmail.com>
-Date: Thu, 10 Dec 2015 16:09:26 +0200
-Subject: [PATCH] tests: add a target for building tests without running th=
em
-
-Upstream-Status: Inappropriate [oe specific]
-Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
----
- tests/Makefile.am | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 4ac3c17..0025cfe 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -21,6 +21,9 @@
-=20
- TESTS =3D $(check_PROGRAMS) options.cn
-=20
-+# This allows building tests without running them
-+buildtests: $(TESTS)
-+
- # The script testwrapper.sh will run most tests as is. A couple tests
- # in the suite end in .reject, .table and the like so that we can pass
- # different arguments to the test runner. We list those extensions so
---=20
-2.6.2
-
diff --git a/meta/recipes-devtools/flex/flex/check-funcs.patch b/meta/recip=
es-devtools/flex/flex/check-funcs.patch
deleted file mode 100644
index 762275e7f8..0000000000
--- a/meta/recipes-devtools/flex/flex/check-funcs.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-Subject: build: Move dnl comments out of AC_CHECK_FUNCS
-
-Due to a bug, autoheader (2.69) will treat M4 dnl comments in a quoted
-argument of AC_CHECK_FUNCS as function tokens and generate a lot of
-redundant and useless HAVE_* macros in config.h.in.
-(Examples: HAVE_DNL, HAVE_AVAILABLE_, HAVE_BY)
-
-It seems to be this commit dbb4e94dc7bacbcfd4acef4f085ef752fe1aa03f of
-mine that revealed this autoheader bug, and the affected config.h.in
-had been shipped within flex-2.6.4 release tarball.
-
-I have reported the autoheader bug here:
-<https://lists.gnu.org/archive/html/bug-autoconf/2018-02/msg00005.html>
-
-As a workaround, let's move comments out of AC_CHECK_FUNCS.
-
-Upstream-Status: Backport
-Signed-off-by: Ross Burton <ross.burton@arm.com>
-
-Signed-off-by: Kang-Che Sung <explorer09@gmail.com>
-Signed-off-by: Zang Ruochen <zangrc.fnst@cn.fujitsu.com>
----
- configure.ac | 28 +++++++++++++---------------
- 1 file changed, 13 insertions(+), 15 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index 55e774b..5ea3a93 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -153,21 +153,19 @@ AC_FUNC_REALLOC
- AS_IF([test "$cross_compiling" =3D yes],
-    AC_MSG_WARN([result $ac_cv_func_realloc_0_nonnull guessed because of c=
ross compilation]))
-=20
--AC_CHECK_FUNCS([dup2 dnl
--memset dnl
--regcomp dnl
--strcasecmp dnl
--strchr dnl
--strdup dnl
--strtol dnl
--], [], [AC_MSG_ERROR(required library function not found on your system)]=
)
--
--# Optional library functions
--AC_CHECK_FUNCS([dnl
--pow dnl           Used only by "examples/manual/expr"
--setlocale dnl     Needed only if NLS is enabled
--reallocarray dnl  OpenBSD function. We have replacement if not available.
--])
-+dnl Autoheader (<=3D 2.69) bug: "dnl" comments in a quoted argument of
-+dnl AC_CHECK_FUNCS will expand wierdly in config.h.in.
-+dnl (https://lists.gnu.org/archive/html/bug-autoconf/2018-02/msg00005.htm=
l)
-+
-+AC_CHECK_FUNCS([dup2 memset regcomp strcasecmp strchr strdup strtol], [],
-+  [AC_MSG_ERROR(required library function not found on your system)])
-+
-+# Optional library functions:
-+# pow - Used only by "examples/manual/expr".
-+# setlocale - Needed only if NLS is enabled.
-+# reallocarr - NetBSD function. Use reallocarray if not available.
-+# reallocarray - OpenBSD function. We have replacement if not available.
-+AC_CHECK_FUNCS([pow setlocale reallocarr reallocarray])
-=20
- AC_CONFIG_FILES(
- Makefile
---=20
-2.25.1
-
diff --git a/meta/recipes-devtools/flex/flex_2.6.4.bb b/meta/recipes-devtoo=
ls/flex/flex_2.7.15.bb
similarity index 70%
rename from meta/recipes-devtools/flex/flex_2.6.4.bb
rename to meta/recipes-devtools/flex/flex_2.7.15.bb
index ca040442af..9d89543698 100644
--- a/meta/recipes-devtools/flex/flex_2.6.4.bb
+++ b/meta/recipes-devtools/flex/flex_2.7.15.bb
@@ -9,21 +9,14 @@ LICENSE:${PN}-libfl =3D "BSD-3-Clause"
 DEPENDS =3D "${@bb.utils.contains('PTEST_ENABLED', '1', 'bison-native flex=
-native', '', d)}"
 BBCLASSEXTEND =3D "native nativesdk"
=20
-LIC_FILES_CHKSUM =3D "file://COPYING;md5=3De4742cf92e89040b39486a6219b6806=
7 \
+LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D2bd5c4986acf2ffb98ed66dc59d8e96=
7 \
                     file://src/gettext.h;beginline=3D1;endline=3D17;md5=3D=
9c05dda2f58d89b850c399cf22e1a00c"
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/flex-${PV}.tar.gz \
            file://run-ptest \
-           file://0001-tests-add-a-target-for-building-tests-without-runni=
n.patch \
-           file://0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patc=
h \
-           file://check-funcs.patch \
-           file://0001-Emit-no-line-directives-if-gen_line_dirs-is-false.p=
atch \
-           file://0001-build-tests-add-missing-parser-scanner-dependencies=
.patch \
-           file://0001-Match-malloc-signature-to-its-use.patch \
-		   file://0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patc=
h \
            "
=20
-SRC_URI[sha256sum] =3D "e87aae032bf07c26f85ac0ed3250998c37621d95f8bd748b31=
f15b33c45ee995"
+SRC_URI[sha256sum] =3D "662a46fe197e40ce32b88ee562f06e407237b6c45c3b865000=
8c3d0326be3aa3"
=20
 GITHUB_BASE_URI =3D "https://github.com/westes/flex/releases"
=20
@@ -35,10 +28,13 @@ parser, not running it, effectively similar to a compil=
er ICE. Upstream no plans
 inherit autotools gettext texinfo ptest github-releases
=20
 M4 =3D "${bindir}/m4"
-M4:class-native =3D "${STAGING_BINDIR_NATIVE}/m4"
 EXTRA_OECONF +=3D "ac_cv_path_M4=3D${M4} ac_cv_func_reallocarray=3Dno"
=20
-EXTRA_OEMAKE +=3D "m4=3D${STAGING_BINDIR_NATIVE}/m4"
+# Use the native m4 at build time:
+# - m4 is passed by the Makefile to mkskel.sh to generate the skeletons
+# - M4 is exported by make to the environment; stage1flex runs on the buil=
d
+#   host but has the target ${bindir}/m4 baked in, and flex prefers $M4
+EXTRA_OEMAKE +=3D "m4=3D${STAGING_BINDIR_NATIVE}/m4 M4=3D${STAGING_BINDIR_=
NATIVE}/m4"
=20
 EXTRA_OEMAKE +=3D "${@bb.utils.contains('PTEST_ENABLED', '1', 'FLEX=3D${ST=
AGING_BINDIR_NATIVE}/flex', '', d)}"
=20
@@ -56,9 +52,12 @@ FILES:${PN}-libfl =3D "${libdir}/libfl.so.* ${libdir}/li=
bfl_pic.so.*"
=20
 RDEPENDS:${PN} +=3D "m4"
 RDEPENDS:${PN}-ptest +=3D "bash gawk make"
+# Some tests compile generated scanners on the target with $(CC)/$(CXX)
+RDEPENDS:${PN}-ptest +=3D "binutils gcc gcc-symlinks g++ g++-symlinks virt=
ual-libc-dev libstdc++-dev"
+INSANE_SKIP:${PN}-ptest +=3D "dev-deps"
=20
 do_compile_ptest() {
-	oe_runmake -C ${B}/tests buildtests
+	oe_runmake -C ${B}/tests check TESTS=3D
 }
=20
 do_install_ptest() {
@@ -76,6 +75,12 @@ do_install_ptest() {
 	    -e 's/^builddir =3D \(.*\)/builddir =3D ./' -e 's/^top_builddir =3D \=
(.*\)/top_builddir =3D ./' \
 	    -e 's:${UNINATIVE_LOADER}:${base_bindir}/false:g' \
 	    -i ${D}${PTEST_PATH}/Makefile
+	# The generated test-yydecl-*.sh scripts embed the absolute path of the
+	# flex used at build time; point them at the target flex instead
+	sed -i -e 's:${STAGING_BINDIR_NATIVE}/flex:${bindir}/flex:g' \
+	    ${D}${PTEST_PATH}/test-yydecl-*.sh
+	# bufsiz.bs and flexlexer_header.hdr look for FlexLexer.h in $(top_srcdir=
)/src
+	install -D -m 0644 ${S}/src/FlexLexer.h ${D}${PTEST_PATH}/src/FlexLexer.h
 }
 # The uninative loader is different on i386 & x86_64 hosts. Since it is on=
ly
 # being replaced with /bin/false anyway, it doesn't need to be part of the=
 task
