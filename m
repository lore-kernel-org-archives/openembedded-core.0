Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.0])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74294.1797252570444831563
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:49:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=BnelcFS8;
 spf=pass (domain: est.tech, ip: 52.101.65.0, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nj/nO1U98ZdPwogcRDM/rKU9j8pyQKi7VSaJMgh973rzW+YVy82Wc2XiLHgv2jT2A61GN02/VIS0w0V0S2/aSq1kiBKkG6ng57tsfmebaj1kex3KfOS3tEF2SXALHRfd9kbj6jDmIksXL9dxH8C9aE6z8xWJ2QoRNOluamtbFY+BIjW5WKYMAqEAgJgfXqgv3RzZqa7BOk2MjUbYhKzIs1/ThWJzOrHaSX6UKX3cg1VZwdGkibXjco6A6P7IFkgs6kHMnQdOIaUL9m6ClZCnPAzVZaVgN+hg4s1siIX9jBPTt4glTULHiH3smbz8orIW0ToVbQGRQPQcerm1T9i24Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LUMxiz/Kj7E73mfqZcs5b3SKlETGeXLcLijyrrFpBp8=;
 b=gypP9DUpiaLlfso+MbXuGWdaJeCvJ96PghQ3o5y2+Px3Adgf8wfxVQOIwJPnz3UEth5Xep6ul3pWHQJDZPJjhVvnJe01EdmU5WwMZp+LN+j5SJPx6Jg7jTHvxZqaUKVXQlOFE2zUqZoYy2tcgAuuXtafsN4hwPPoikXHtL31uia45g1e3HNEHMzjJntU7p+qUEO4bvvHVw9UfaQNoJBpft1MWz7uG7I97zjD2wBhXKV87cSMjQ+Ur9rnORGLbIf0gUMMi8fQVx7IM7U3J02fpbghKDJ0FkA0m8Z92Gun7AR/fBpjmqHtAOLeIk53RfzxaKCicjcq0RKhflm9t/vHiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LUMxiz/Kj7E73mfqZcs5b3SKlETGeXLcLijyrrFpBp8=;
 b=BnelcFS8WdsvDiHgkoacD0KohBrO2HuaShApHRkcvCpCqN5Ce//bpVXX8wkgfTyEIAbgWJHg/AEw59c8YKplrk5NZ+CV87dEroCtriPn0afDKdCMjeiqqmJFRf8pYNyC0DPVEyUHLz7BzCwF/8RxDM3NjufeuAOoGrTpX0yaHFteWKt2yWyBpOM1pBxv1HMp+jzg5cSpUqstSNhdpqbgJGLiCdguw3dSb82XQFtlGTJFLcsXOQKdYbpHj6SH3ZIb1QL4GldaxI7xmKlmwAlH+sWOq4yX3MuONSRd3DENLbOZgQpgStzAQCFvF2b4rpLEKgO9HqW18F0WRDYS7U9pKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7PPFF7BA57FDB.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 12:49:26 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:49:25 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 00/29] Drop obsolete and OE-specific patches
Date: Mon, 14 Dec 2026 13:48:50 +0100
Message-ID: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0537.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:2c5::17) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7PPFF7BA57FDB:EE_
X-MS-PublicTrafficType: Email
client-request-id: cd265091-83bb-4ff3-8823-8cd563dbf449
request-id: 6a9e8524-3ca7-474a-ae45-08df59e0af05
X-MS-Office365-Filtering-Correlation-Id: 6a9e8524-3ca7-474a-ae45-08df59e0af05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|261009220027099003|261009223327099003|261009223027099003|261009221727099003|261021123027099003|261009221227099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261021135927099003|261022075727099003|261026140227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: YZeA9ksyJNHhCvFWzvVakyM2J2PQHWWoooo4EmpeXQYqJ3g1GA9bZAm86r+LcDKSRBeykk8Va2mXxOCL7pg3ggHljLDjyW8tgjbksriNFNW//IEGfEqkGrR1iQGPwzu+GbV60e7qej/RUlqI2izjRO61xV45bUOWSJnpViPUqcZE+oiyvAU2TFCqc/PllNtf1CDhDQVmFkXQ6hSbz1qcodQ/jKlpI7W5b5OcIxnZ666IRc0A6spV2/dfyHmPBFKYcn0F3h99EBsIyBgrNtjSgwojtOBHjyA2Jv8bED2wek2qS7O/cqnL0jMVPUXPflK0IHZKQYKTNhlIr4q8AIcctkw83NnK43Z5K7kwnkHT3q/SturgxL1ZL2/z/hXQ+QPpx3c/mqRNwPGKH/aKzu/lZtnYpptSqNH5gRF2YdqN6GBgi9mJLGJp/OcPc5jRwHN6zOMQ6EpH3XyH3iHi2TiQqwqaTfknOHE5t0tp04tIXgHaqg7oZj+wCML8BEefi3A0c14nDJhbDFUkG2M8OcYj4E1OMr1OdTA/VrNMamamo4WeN5D7NK2HHemiw1x+Bc/r1uJuRo7vrPpLHjdUdYBJ/N8XNzvuXIvP5UUULVeMFDulJuLKC6L5k9YNuUI+DoxQrDbSudx5ciqPVACU6/dZlnQCUJDemVNdkIpJw5EecGI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261021123027099003)(261009221227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021135927099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5MrA8DdsQu1qob/XjwLywebHfo2xb127qulGNXOqMho2WU384Wxgx6wT2805?=
 =?us-ascii?Q?OQdgV8OLbpRiejtQRqix40OxjC8gasl76sP3KI874tU/7ZoKTx3U0nzYKpnV?=
 =?us-ascii?Q?2AgaNleg+R7allOCLN80IcnhkaCp7n8MroCKF3gn9E3xfAdy5B3WCin/UYpm?=
 =?us-ascii?Q?DlXe2pjigAQDfAoV+tIuF8HhbfctJhVXGw/fGa3eEgrZsMwfMthImRSQ3sGl?=
 =?us-ascii?Q?hzaTt3ZE5AOee4wmQYkajMdfmkHpUsqsMLhNXWrLvOH76gEY6WwD4T2Df6eZ?=
 =?us-ascii?Q?HLQr0EVxo/qb1Sm0gZ9oI7Cn3Ggpef0nEBMzX5WaXWynBmdREj8dJh/aN1Nu?=
 =?us-ascii?Q?eTNTJj5GMyBjhx/feQCUgKTy+ba88pK8Y4ScatkXnUPwfVbSBKK88Ge2+7CI?=
 =?us-ascii?Q?5ND6XGUVXq6a7hbqbeCG5cIQOKnEGmju0zSLZFBIyvAvPHGoDeGfP9m/nOMB?=
 =?us-ascii?Q?QRAYpPE5oeT6LsXEOUpB2SXfZzTqL+QGWi2n7eMlCrO/z4JcEXfGc7c/o9Va?=
 =?us-ascii?Q?e9KrYAQqsTFQbTdcBlsNotfwEePzB57r0BasEsDyr7Ij8IwajA/nkCkgZgyy?=
 =?us-ascii?Q?68P+nDMXJdmjLMoPZlQEOr7q911LXlgIoP6BpwSfZSCr0rGajkdpgNIt6LlU?=
 =?us-ascii?Q?JRwyZSU1KmKRtwgNEBg1L87MdeFPc6Z0JX+24WejhB1yQ/KTuSCeJJfE52eo?=
 =?us-ascii?Q?8mUZBJkGZRBvufD5Dvm1Fso4nxYi+gl6ikW6RcBRbi4YbGh3agEtkvSWNeFs?=
 =?us-ascii?Q?QOD4Q1ZUkPsTh1McDPRDqACdpUUPh00skZT6FL9HmdVPnXMrtVPg9QAzIfkZ?=
 =?us-ascii?Q?ogZ0NhUjuPupkT9hpifJu3Gwgyg62g9t4f6o4tKEVsl9ibC+smScGOc6tkML?=
 =?us-ascii?Q?m4vrpe7JRlThD/vetGdqRIMFBf9hPHckXNbNZnPUgF2Yo96A7IHnfMNlaw+o?=
 =?us-ascii?Q?Ob9Ar9sd7/9KLRps/ukg6UsQYh3/a9HWZsnJkcqTnSdQAGH0MInVIL72KZaw?=
 =?us-ascii?Q?b9XJz/uvkkUpPLuPm2pnyRzVwK8PgT+mQ10obuxP3Per8QLx+rP/ckLTPFq0?=
 =?us-ascii?Q?mMfe+JmgV4dpBeyYqcSP3YkaL1LsAnkKhgWqkj+ADUHAvRzYIqoOkD9Touvy?=
 =?us-ascii?Q?C7C9kRS4veT3QraA5nqNlkctpzNW/+Kb9H+YC5/tevtKmUKBPUzYtq8Q/u31?=
 =?us-ascii?Q?0TEcz1F13BLksxUABzBSEexRpaHOy9YeI2P5f4sxVPCKCTwGo5VHuSJjMdrj?=
 =?us-ascii?Q?P6xZXAaff4GKg9cqGzML/V1VqQrY4Ysv04bdZKNe30BZ98KEZ7ZxeD/MNzSa?=
 =?us-ascii?Q?eYOn6gZhk+XMbSSMKiRNMD+WUc4NdBQHp/pidcGpztiU25w349TIRB9YNSHY?=
 =?us-ascii?Q?9Las6QYUP9NA8iWfGvPbCPZW89Qx0pjZngbFVlTzNhGreXYx2NPjTC3bKZpt?=
 =?us-ascii?Q?zib8UrfpMLLfjGL5N8lW5na27rRX38R4xoS084V0f7oP3322p1A2LG3VbdeX?=
 =?us-ascii?Q?SXotnwUR7wAqVfHXl8t3o0eCFACfhZdBkT7nfGUC9egyI+jASeCEFHFc1Ywl?=
 =?us-ascii?Q?Eb4oNgasoKDtJZO/O5HwT+sseULG49T4s1TtVjSDufXBxs1H6YXtgZhikip6?=
 =?us-ascii?Q?PLWXNrlI4/QCAWWeC1dG9xxl3Sj50SLVNRfHh01l3oRvj+c/S9fJKA80yALB?=
 =?us-ascii?Q?hsv03QrofP+Ry1e4U900T3CGNzKzDqGJiWYZmLWKFZ3gIBZeBfWOuM7VFoJM?=
 =?us-ascii?Q?v1vV6yI8yw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a9e8524-3ca7-474a-ae45-08df59e0af05
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:25.6887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8CdGA6L00gdA2lOnvMTbAs/B2CoNqg+y6IUzqmN3oda74l/gV1LsiHGIXeZjAdRAiYrRpkWMOqlLulVo5fTkhUp32XS4AIysvLO210gWTYI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPFF7BA57FDB
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:49:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252766
Content-Type: text/plain; charset="utf-8"

Drop patches that no longer change anything, or replace them with
recipe changes (makefile-getvar for ptests, configure cache variables).

Each recipe was built with and without the change, and=20
every packaged file compared; each commit notes any difference.
Affected ptests were run on qemux86-64.

Jaipaul Cheernam (29):
  e2fsprogs: drop mkdir_p.patch
  gnupg: drop 0001-Woverride-init-is-not-needed-with-gcc-9.patch
  icu: drop 0001-icu-Added-armeb-support.patch
  libxt: drop libxt_fix_for_x32.patch
  ruby: drop 0002-Obey-LDFLAGS-for-the-link-of-libruby.patch
  mtools: drop clang_UNUSED.patch
  gstreamer1.0-plugins-bad: drop maybe-uninitialized warning patch
  gstreamer1.0-plugins-base: drop viv-fb config.h patch
  libaio: drop system-linkage.patch
  make: drop getloadavg.m4 AIX patch
  valgrind: drop sigqueue musl patch
  util-linux: drop display_testname_for_subtest.patch
  docbook-xsl-stylesheets: drop no-bashism patch
  clang: drop compiler-rt Simplify-cross-compilation patch
  glibc: drop 0010-eglibc-Help-bootstrap-cross-toolchain.patch
  glibc: drop 0009-eglibc-Cross-building-and-testing-instructions.patch
  e2fsprogs: drop remove.ldconfig.call.patch
  util-linux: drop ptest.patch
  bluez5: drop buildtests patch
  nettle: drop buildtest patch
  numactl: drop 0001-define-run-test-target.patch
  gdbm: drop ptest.patch
  iw: drop separate-objdir.patch
  at: drop configure-add-enable-pam.patch
  net-tools: drop Add_missing_headers.patch
  rxvt-unicode: drop xwc.patch
  libxml2: drop install-tests.patch
  gmp: drop use-includedir.patch
  nettle: replace openssl header check patch with cache variables

 meta/recipes-connectivity/bluez5/bluez5.inc   |   3 +-
 ...et-for-building-tests-without-runnin.patch |  25 -
 .../iw/iw/separate-objdir.patch               |  50 --
 meta/recipes-connectivity/iw/iw_6.17.bb       |   3 -
 ...ss-building-and-testing-instructions.patch | 616 ------------------
 ...glibc-Help-bootstrap-cross-toolchain.patch |  97 ---
 meta/recipes-core/glibc/glibc_2.44.bb         |   2 -
 .../libxml/libxml2/install-tests.patch        |  35 -
 meta/recipes-core/libxml/libxml2_2.15.4.bb    |  10 +-
 meta/recipes-core/util-linux/util-linux.inc   |   2 -
 .../display_testname_for_subtest.patch        |  24 -
 .../util-linux/util-linux/ptest.patch         |  23 -
 ...lify-cross-compilation.-Don-t-use-na.patch |  44 --
 meta/recipes-devtools/clang/common.inc        |   1 -
 ...esheets-no-bashism-in-docbook-xsl-up.patch |  19 -
 .../docbook-xsl-stylesheets_1.79.1.bb         |   1 -
 .../e2fsprogs/e2fsprogs/mkdir_p.patch         |  28 -
 .../e2fsprogs/remove.ldconfig.call.patch      |  41 --
 .../e2fsprogs/e2fsprogs_1.47.4.bb             |   8 +-
 ...m4-restrict-AIX-specific-test-on-AIX.patch |  38 --
 meta/recipes-devtools/make/make_4.4.1.bb      |   1 -
 .../mtools/mtools/clang_UNUSED.patch          |  24 -
 meta/recipes-devtools/mtools/mtools_4.0.50.bb |   1 -
 ...Obey-LDFLAGS-for-the-link-of-libruby.patch |  24 -
 meta/recipes-devtools/ruby/ruby_4.0.10.bb     |   1 -
 ...ame-_sifields-to-__si_fields-on-musl.patch |  28 -
 .../valgrind/valgrind_3.28.0.bb               |   1 -
 .../at/at/configure-add-enable-pam.patch      |  25 -
 meta/recipes-extended/at/at_3.2.5.bb          |   3 +-
 .../libaio/libaio/system-linkage.patch        |  33 -
 .../recipes-extended/libaio/libaio_0.3.113.bb |   1 -
 .../net-tools/Add_missing_headers.patch       |  15 -
 .../net-tools/net-tools_2.10.bb               |   1 -
 .../xorg-lib/libxt/libxt_fix_for_x32.patch    |  28 -
 meta/recipes-graphics/xorg-lib/libxt_1.3.1.bb |   2 -
 ...ialized-warnings-when-compiling-with.patch |  25 -
 .../gstreamer1.0-plugins-bad_1.28.9.bb        |   1 -
 ...iv-fb-Make-sure-config.h-is-included.patch |  29 -
 .../gstreamer1.0-plugins-base_1.28.9.bb       |   1 -
 .../rxvt-unicode/rxvt-unicode.inc             |   1 -
 .../rxvt-unicode/rxvt-unicode/xwc.patch       |  35 -
 meta/recipes-support/gdbm/files/ptest.patch   |  42 --
 meta/recipes-support/gdbm/gdbm_1.26.bb        |  13 +-
 .../gmp/gmp/use-includedir.patch              |  18 -
 meta/recipes-support/gmp/gmp_6.3.0.bb         |   1 -
 ...erride-init-is-not-needed-with-gcc-9.patch |  31 -
 meta/recipes-support/gnupg/gnupg_2.5.24.bb    |   1 -
 .../icu/0001-icu-Added-armeb-support.patch    |  27 -
 meta/recipes-support/icu/icu_79.1.bb          |   1 -
 ...get-to-only-build-tests-not-run-them.patch |  49 --
 ...der-files-of-openssl-only-if-enable_.patch |  43 --
 meta/recipes-support/nettle/nettle_4.0.bb     |   9 +-
 .../numactl/0001-define-run-test-target.patch |  33 -
 .../recipes-support/numactl/numactl_2.0.19.bb |   3 +-
 54 files changed, 32 insertions(+), 1589 deletions(-)
 delete mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-tests-add-=
a-target-for-building-tests-without-runnin.patch
 delete mode 100644 meta/recipes-connectivity/iw/iw/separate-objdir.patch
 delete mode 100644 meta/recipes-core/glibc/glibc/0009-eglibc-Cross-buildin=
g-and-testing-instructions.patch
 delete mode 100644 meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstra=
p-cross-toolchain.patch
 delete mode 100644 meta/recipes-core/libxml/libxml2/install-tests.patch
 delete mode 100644 meta/recipes-core/util-linux/util-linux/display_testnam=
e_for_subtest.patch
 delete mode 100644 meta/recipes-core/util-linux/util-linux/ptest.patch
 delete mode 100644 meta/recipes-devtools/clang/clang/0001-compiler-rt-Simp=
lify-cross-compilation.-Don-t-use-na.patch
 delete mode 100644 meta/recipes-devtools/docbook-xml/docbook-xsl-styleshee=
ts/docbook-xsl-stylesheets-no-bashism-in-docbook-xsl-up.patch
 delete mode 100644 meta/recipes-devtools/e2fsprogs/e2fsprogs/mkdir_p.patch
 delete mode 100644 meta/recipes-devtools/e2fsprogs/e2fsprogs/remove.ldconf=
ig.call.patch
 delete mode 100644 meta/recipes-devtools/make/make/0001-m4-getloadavg.m4-r=
estrict-AIX-specific-test-on-AIX.patch
 delete mode 100644 meta/recipes-devtools/mtools/mtools/clang_UNUSED.patch
 delete mode 100644 meta/recipes-devtools/ruby/ruby/0002-Obey-LDFLAGS-for-t=
he-link-of-libruby.patch
 delete mode 100644 meta/recipes-devtools/valgrind/valgrind/0001-sigqueue-R=
ename-_sifields-to-__si_fields-on-musl.patch
 delete mode 100644 meta/recipes-extended/at/at/configure-add-enable-pam.pa=
tch
 delete mode 100644 meta/recipes-extended/libaio/libaio/system-linkage.patc=
h
 delete mode 100644 meta/recipes-extended/net-tools/net-tools/Add_missing_h=
eaders.patch
 delete mode 100644 meta/recipes-graphics/xorg-lib/libxt/libxt_fix_for_x32.=
patch
 delete mode 100644 meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-=
bad/0001-fix-maybe-uninitialized-warnings-when-compiling-with.patch
 delete mode 100644 meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-=
base/0003-viv-fb-Make-sure-config.h-is-included.patch
 delete mode 100644 meta/recipes-sato/rxvt-unicode/rxvt-unicode/xwc.patch
 delete mode 100644 meta/recipes-support/gdbm/files/ptest.patch
 delete mode 100644 meta/recipes-support/gmp/gmp/use-includedir.patch
 delete mode 100644 meta/recipes-support/gnupg/gnupg/0001-Woverride-init-is=
-not-needed-with-gcc-9.patch
 delete mode 100644 meta/recipes-support/icu/icu/0001-icu-Added-armeb-suppo=
rt.patch
 delete mode 100644 meta/recipes-support/nettle/nettle/Add-target-to-only-b=
uild-tests-not-run-them.patch
 delete mode 100644 meta/recipes-support/nettle/nettle/check-header-files-o=
f-openssl-only-if-enable_.patch
 delete mode 100644 meta/recipes-support/numactl/numactl/0001-define-run-te=
st-target.patch

