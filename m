Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.24])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6037.1796383101655827006
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 03:18:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=VmNRO0PF;
 spf=pass (domain: est.tech, ip: 52.101.72.24, mailfrom: pratik.farkase@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uokjHnFWwISG3OOzBDpYq/2AjxZDq+eGc5NbBKVStAqqV5YBfcddpXUheKIJXs96rtd1PlMLt7thUF+QMzEAOtkj6vaDHSsHfwISMbL5TwrR5wIK9BBrASQNP9r5I9EGvBT3bTL0okRGRCSRTlz4yBD1QcCcLuRHpk49BJHE1O1wJHQppENkmO9w4r6GklKr8NF4LXdZ4cpilwSwI2ZmxfV72z8a1fkClePOq4OEd7CinIxzdbGbDMW5v5cbFa6OnI24nSyuuRdzkG/Iy4tIzan1++gSTCOxfizqaxliQEvM8PiOAnCtvtf0/MW65g2kQlvrm5W7RrNQaY2/7LcVQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ue1Nzc/CkiZkvbRejoVYHF9v06o8o6MMlkzKDqKMz4=;
 b=fxcfYf8VO/48TNewaROTUWEhgMtcmHDWQY8lPM2av5Olvmm3m5kC5qubxpkKMJKHMt6yWm/3KGgefgF5m+myVz1c9juC2luWKrPOXGSjBjmF2M1kaWf9OjOXiCAR/XqjooF+q35i+TjtIZKalZA8bC+shAsR+FlyyI9R8EM0j/PC9w+OEzgMJ4FdqNceXYUEvogJUto8rOqDwWl+HDwYU6k1vupF6y+gstAl4XoPdnF0bb47apD4molXTHTQhl2CSpoQ/X/dQYy4et/8jCdwQdIVLXMTSPHeNU4+UWuRPika8B3LrzlOzSzb//S9ccUvdtb7HNPtHte1RLLJXInhjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5ue1Nzc/CkiZkvbRejoVYHF9v06o8o6MMlkzKDqKMz4=;
 b=VmNRO0PFt8KLOwJUf9D+NLTOKQmhIDxUENDpUpEwy/0pBzEyb0RI/JnwMZb83aZp6o4Hxo//9ia5zm/02mEZkWTHY1qnf324ZiEoISRiUCQ+FIx/g2j2DbX6FvwzGnPqtVM0DmE3QraWkgYI8PHkEHWFt8rWUawQCh2JTkui4O2eFpG2+yyhT22t2esj591ajnDubmhx4VkG3s6CPyA6P5hxkZhwJEkcnBIrPhvys2yAr0WuNK9tfEJHXs4ZTnclLj4ZABgqu8YRnl5L2oJtQoOuXOJO/spT2saTFqnaZR0DxxCqFi4s2GAmQvVJF5lxS4Uh6CvpwCXrP9J/GogLBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from PA3P189MB3239.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:4d4::5)
 by GV2P189MB3055.EURP189.PROD.OUTLOOK.COM (2603:10a6:150:26b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:18:14 +0000
Received: from PA3P189MB3239.EURP189.PROD.OUTLOOK.COM
 ([fe80::117b:a2e5:ceb1:7a91]) by PA3P189MB3239.EURP189.PROD.OUTLOOK.COM
 ([fe80::117b:a2e5:ceb1:7a91%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:18:14 +0000
From: Pratik Farkase <pratik.farkase@est.tech>
To: openembedded-core@lists.openembedded.org
CC: pratik.farkase@ericsson.com,
	Pratik Farkase <pratik.farkase@est.tech>
Subject: [OE-core][PATCH v2] libxcrypt: add ptest support
Date: Fri,  4 Dec 2026 12:18:08 +0100
Message-ID: <20261204111808.29339-1-pratik.farkase@est.tech>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202140420.1557412-1-pratik.farkase@est.tech>
References: <20261202140420.1557412-1-pratik.farkase@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP250CA0003.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:5ba::35) To PA3P189MB3239.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:4d4::5)
Return-Path: pratik.farkase@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3P189MB3239:EE_|GV2P189MB3055:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f669412-c631-415e-7cce-08df51f849c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|6133799003|22082099003|18002099003|3023799007|10067099003|11063799006|260925021911599003|56012099006|260925022911599003|260925021311599003|261022105027099003|261026140227099003|261022115727099003|261021121427099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: kTfUe8n7d2hs7B32CMzOeWGrF6Rx20f7X4G1Qa+/8dzn6XT0UpXlN2GzkECfKuDcWyCYNuXD7XIjD34RTkiokqVEEw65Ad+irNpRi5am/koyQme+rxd/D8dVk5/Su+G074epdqebxLsi7pygm6kuzB2RP3x5VoOHv0pFFF9/UZKnt2fkaiKPrGNpTja6NZJy/UZ6iycahg9yWOfGSLNhARRjyG/Y5wi55T6f6buIm4E/TnUY53nrc1WHnyiyo44puoXuCm+B+ziw4l/sUFdD/hP5XjFgGOjbjR27hei4LpKqWojqOxQ77KP62yiOh2FiuTrnHrnrYwpP/B6PPVZobN5mx/F5rBc7q2ehwD29EvMGjjflETlzSMglo1wfnTu/OEc1A6SCz/MhyN9i4pUZ66NDUV5T+P9esMEilCZr4UFUV/i6SdoKtj/esBeIe9hJ1zcKGeAHspEVjVOq+YnXETjP/CQizrKw+34ba/fVUs/X5ClasWqdA9VmhDV0e+jNQRs1YanSchjAlRTakB5xbHublbr8hB640pszg3Tj2oNuBzTzFMK13fRdb+eLpImGtOYbBBOl0UgF8BxzQGD/IeP9up27Fpn8XNeeEK8ePDOc99s+tgS06lsulc0tIJlcBTHIOXrycFLXmsqHBY79rbZp3Cms/aqVc+ZegRUkork=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA3P189MB3239.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(11063799006)(260925021911599003)(56012099006)(260925022911599003)(260925021311599003)(261022105027099003)(261026140227099003)(261022115727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?62aMEuvrtidhsCQsdEza5cp/g3w7tzsp+W9Ba7Ow2a7dIjf9mmUUD3beVTsH?=
 =?us-ascii?Q?/45RAm3uDw/8xA07mm7bbWDyyzlo0ULJN/n4L1aQ4feEVike1vTA9bYrAHww?=
 =?us-ascii?Q?MKiUxgsNTaEXUgOBmx+mpMyFobFwxoDQ7oH8XR9MFaoiA7kqv55XFkqFXjGW?=
 =?us-ascii?Q?B5PjBF1L92iRqM7qSd0u755tSTQn56Hs+5yDkWoF6oF487JoUm6ksY2Wf0n2?=
 =?us-ascii?Q?1WEJBAlQEFusILHNsiaYHlCeA6P6HyURY0S/NcSW0E0KINKEvDvWTPB3Z1wC?=
 =?us-ascii?Q?vuP/750WhQaLEPHTLmqeEuRnveTe/4Jdv7cvx3Ob4gi1Z+H2S4qtwqBcLxrR?=
 =?us-ascii?Q?ddI5bJgpbEpoPNQ+gVwpJReAuUq0Ks92ggZ4059B93dg74PpURagw766vB1R?=
 =?us-ascii?Q?eBs9rLbyCbQbyA687UZn+BOhd7y9RD3+9wim7Vo9J7OAWB+/3SQAp3rYPtQh?=
 =?us-ascii?Q?HB7dKhxF2k9Gf6gUYT98hcfoYWwzLMxW0VR4vPEoVANW17J97+Xdorjfe6zq?=
 =?us-ascii?Q?0MaizgqeOUGHksIlLM6prGQ+aqurw4hrU6Z/6djDNUvvdqQ7xJx1dHAe0+L5?=
 =?us-ascii?Q?MJTScqMTwrP5LS3Vf9rLaPeQk+my2S0/IvrhMup5ytYml+lJfXRGItbYPrNp?=
 =?us-ascii?Q?lFXc2sNIR3a/RZeJ4jt71QB+ukqik+k6alSsUcW5uNXA2pHo3dy0ckBn5XVv?=
 =?us-ascii?Q?FARqHKVCbygmWydkFWtnMq2hHX3hE/jGedyH/IpBGT+0mUWqfoAe7d0mRFuL?=
 =?us-ascii?Q?1cyj5j+6qlj2x+Wi8ZtH549thWoRL38aOeHGJdaxN8aD8Wk+5t94Rg/jaTzb?=
 =?us-ascii?Q?0RQgqRRc9yLNaMoUoSw5BcqXIpQBIw3tAj/g7km9D1wpMtUdJeyW7mKzGg+Z?=
 =?us-ascii?Q?Du1/9hwCizTRGJpp99L5bItfFzqbJ0xJkBK0Qmc+WWWKFCeteAd/EMkCKg8H?=
 =?us-ascii?Q?QWhvzP0AnlMU5f01nv4GeYBKEHz0sJCo0sXWiJyS4VMqEpxreMaMYPiIgOcH?=
 =?us-ascii?Q?u4WsTvvPF13nAxN/egG5R6eXJSBM3PaWzpakUBRLY0ufn00TW8iqMs7S7NZk?=
 =?us-ascii?Q?LxdOPK6y/lXNzlUdbVJOt/3n/G5xft1YtIYAHQTwL9WxjkciD2+zQBVVXhkf?=
 =?us-ascii?Q?RkdrAztCTyeJI9hk4G+KjHl+j4a6WC+NxGLxVaiHeTlc3YNSCb1yWqRWa/3e?=
 =?us-ascii?Q?beY6M80QsJHHRLl6eZ5pVKsV9oaAdO5Sxn5xeTrhO2YC40jsphf1006qfQr4?=
 =?us-ascii?Q?mjIiQXtJznsFd1b5CAtJ3VfAnAeG+stK1mI19Vyeb29rCNXIUO7YjQZUopT8?=
 =?us-ascii?Q?cUd0tFvGSnK95HME76gh0ZEk9JTAyT5l1ciV2+UIQsAMHKFRLFzEdPBPVOxZ?=
 =?us-ascii?Q?hSrnhEKQOTVrkx6R5NNRIF1TlyTaXH2E+y19pdSNLsk1WbsyScpyqiDpof25?=
 =?us-ascii?Q?ULjuJN90jQloceeK2YaJG3oWPURg1Onp8o9ByAYDMsjws2FKMzt5TtqPIZrR?=
 =?us-ascii?Q?xTn/x2aZRFEt5tuZZPup4k214qywKpOs/5Sc60IWHH+s7dtnscv767JF1NBh?=
 =?us-ascii?Q?pDFprlpJGvK29oh6UPsndVNoP3X6o+ZVYU3DAeOw2fxLJjG/DxFnx/1hWLTn?=
 =?us-ascii?Q?hJcLtIHJYyAfN+jbwns24rDISPnx5NzCvkNS+ALrTuSJBkwhnyaedp9lNi/z?=
 =?us-ascii?Q?rhz/JZcKCLtotlLpCCVYzbVCsgixYrFVXuBp7gJAJBU0b26SbhRyIFDz14u1?=
 =?us-ascii?Q?EwuqC4kAbw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f669412-c631-415e-7cce-08df51f849c8
X-MS-Exchange-CrossTenant-AuthSource: PA3P189MB3239.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:18:14.2581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Dic6dQWUhA2Kd9EHmToMCDPczAlxzuZpN6cp2Fnp7+eBK/vtQSYhi4zJmYeFS4bpFG8bN3M3nEOtRjvVAy59Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB3055
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 11:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251953
Content-Type: text/plain; charset="utf-8"

Build libxcrypt's upstream test programs and run them under ptest. The
test list is taken from the TESTS variable of the build's Makefile, so
tests added upstream are picked up without a recipe change. Each test's
output is captured and printed only when the test fails, because several
tests print their own PASS:/FAIL: lines that would otherwise be counted
as extra results.

Skip alg-yescrypt. It allocates about 1 GiB for its scrypt known-answer
test and 256 MiB for its ROM test, which fail on the 1 GiB ptest image,
and it then crashes reading the uninitialised ROM [1].

The suite takes about 7.5 minutes on qemuriscv64, which is over the
default 450s timeout, so raise the timeout to 900s and list libxcrypt
in PTESTS_SLOW.

[1] https://github.com/besser82/libxcrypt/issues/165

Tested with testimage on qemuriscv64: 50 passed, 1 skipped
(getrandom-fallbacks), 0 failed.

Signed-off-by: Pratik Farkase <pratik.farkase@est.tech>
---

Notes:
    v2: Remove libxcrypt from PTESTS_SLOW on musl, where it is not built
        because virtual/crypt is provided by musl.

 .../distro/include/ptest-packagelists.inc     |  2 ++
 meta/recipes-core/images/core-image-ptest.bb  |  1 +
 meta/recipes-core/libxcrypt/files/run-ptest   | 12 +++++++++++
 .../recipes-core/libxcrypt/libxcrypt_4.5.2.bb | 20 +++++++++++++++++++
 4 files changed, 35 insertions(+)
 create mode 100644 meta/recipes-core/libxcrypt/files/run-ptest

diff --git a/meta/conf/distro/include/ptest-packagelists.inc b/meta/conf/di=
stro/include/ptest-packagelists.inc
index 351913226e..aaa736811f 100644
--- a/meta/conf/distro/include/ptest-packagelists.inc
+++ b/meta/conf/distro/include/ptest-packagelists.inc
@@ -149,6 +149,7 @@ PTESTS_SLOW =3D "\
     libpcap \
     libpng \
     libsoup \
+    libxcrypt \
     ${@bb.utils.contains('DISTRO_FEATURES', 'seccomp', 'libseccomp', '',d)=
} \
     lttng-tools \
     lz4 \
@@ -173,6 +174,7 @@ PTESTS_SLOW =3D "\
 PTESTS_SLOW:remove:riscv32 =3D "lttng-tools strace "
 PTESTS_PROBLEMS:append:riscv32 =3D " lttng-tools strace"
 PTESTS_SLOW:append:libc-musl =3D " libc-test"
+PTESTS_SLOW:remove:libc-musl =3D "libxcrypt"
=20
 # These tests don't yet pass for riscv64
 PTESTS_SLOW:remove:riscv64 =3D "tcl python3-cffi lttng-tools python3-numpy=
 perl glib-2.0 zstd libpcap"
diff --git a/meta/recipes-core/images/core-image-ptest.bb b/meta/recipes-co=
re/images/core-image-ptest.bb
index 9b8af9b93a..852ea036c7 100644
--- a/meta/recipes-core/images/core-image-ptest.bb
+++ b/meta/recipes-core/images/core-image-ptest.bb
@@ -12,6 +12,7 @@ PTESTS =3D "${PTESTS_SLOW} ${PTESTS_FAST}"
 PTEST_RUNNER_TIMEOUT:virtclass-mcextend-python3-cffi =3D "600"
 PTEST_RUNNER_TIMEOUT:virtclass-mcextend-go =3D "4800"
 PTEST_RUNNER_TIMEOUT:virtclass-mcextend-icu =3D "2400"
+PTEST_RUNNER_TIMEOUT:virtclass-mcextend-libxcrypt =3D "900"
=20
 IMAGE_INSTALL:append =3D " ${MCNAME}-ptest openssh"
=20
diff --git a/meta/recipes-core/libxcrypt/files/run-ptest b/meta/recipes-cor=
e/libxcrypt/files/run-ptest
new file mode 100644
index 0000000000..24c056ba90
--- /dev/null
+++ b/meta/recipes-core/libxcrypt/files/run-ptest
@@ -0,0 +1,12 @@
+#!/bin/sh
+
+cd "$(dirname "$0")/test" || exit 1
+
+for t in *; do
+    out=3D$(./"$t" 2>&1)
+    case $? in
+        0) echo "PASS: $t" ;;
+        77) echo "SKIP: $t" ;;
+        *) echo "FAIL: $t"; echo "$out" | sed 's/^/    /' ;;
+    esac
+done
diff --git a/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb b/meta/recipes-=
core/libxcrypt/libxcrypt_4.5.2.bb
index 79dba2f6dc..3178e1674b 100644
--- a/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb
+++ b/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb
@@ -1,2 +1,22 @@
 require libxcrypt.inc
=20
+inherit ptest
+
+SRC_URI +=3D "file://run-ptest"
+
+do_compile_ptest() {
+    oe_runmake check TESTS=3D
+}
+
+LIBXCRYPT_PTEST_SKIP =3D "test/alg-yescrypt"
+
+do_install_ptest() {
+    install -d ${D}${PTEST_PATH}/test
+    for t in $(makefile-getvar ${B}/Makefile TESTS); do
+        case " ${LIBXCRYPT_PTEST_SKIP} " in
+        *" $t "*) continue ;;
+        esac
+        ${B}/libtool --mode=3Dinstall install -m 0755 ${B}/$t ${D}${PTEST_=
PATH}/test/
+    done
+}
+
--=20
2.43.0

