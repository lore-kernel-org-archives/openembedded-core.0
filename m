Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.21])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6667.1796809669078291593
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:47:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=KHannibN;
 spf=pass (domain: est.tech, ip: 52.101.84.21, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KCzNOe7+vK0mJhLiOnITlOUWP23J5Z8UkDucLuiRwFS0Y9dR+kjIvizcc0tAElg8DOdcyfiiM7iUG7YJeT3x8W4WyCcckXisXjmjw6gm2ykyMdM6SoIV1zcrehnvJ1qNfcf99dk6dT2lTDDB+l503mMzPWAeQo2BnHzqsAEZrDGqo0xEQlIxmH/hF/3/Srz1mLkp028rLGLBYrwJsjCEpJUE5xo4AZB67HeZqhkyJFZ9OevjoKf/96r/LR5yvwrO2nmyAznH7wcV9AsNgayGFBOXNlwLA0PDvx417OVv78NXgoJjy5gqbMjL22F60MvrTJe9r3+ydqxF281ccvXYeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=084LfGJtF5gkzo3euFXuKkD5zqcyZNAkCMAHZfRGqkE=;
 b=Qi4j4/bIrJ75uMD6PxRJWlp+pU4KQURNJjaJ4igBrsudQbHBTrnNHCEk8AuMGHfZiSfOO48duFO+U49Wag+hmErbnwkBwuERslHye8/TbCYGV8Upiwa5InWvaw7Gl57bKN0/Cv327b7aWUOCgBg3s9e+V/6do9bZ/aVd0FkwugA7HmRLTMT1cJhrXWbrCCmgF/BHZ0o7fphP3Tvsx2VdTjUGJ69ippgRch4LPfgRX0i/+lCO0M5v+D+3NZE78APAts5GroUNERQOcMT5TrJw7sRsoE5tH4zTjhk8QJRW85vm2T8N7saxLYHlt5wx0y70TpYrDRpFPRPG9yWeYoSzHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=084LfGJtF5gkzo3euFXuKkD5zqcyZNAkCMAHZfRGqkE=;
 b=KHannibNOAZRJx3xVnCAWRcOnUknI5+jthOgBF2B5Ekc3xyUV8XhOPs1tIZLuFAFLfqgSih94gDc9eoKkE0ISWJd+CiRuDfBTVCSR+gtMEMuQaU70W40uflc/40JwyavyGWMznf3tjX/UdKd5PT5dh5QTuruemF0zW5s86U2aV25u9g9letwnfgnHUBfPqhutwwvYt/xZQ3i4Bm9HALtxJ1brjv9UWuVqlGTeePw6iO93A54k/7rlkTPMc7UHPzEny1lgdeFtjomvpnu7Ai2gLdcEwptT+ySiLs8+BsM2h5zrlQrWTO87prpUMjM8Gy0qXi2DPBez9dpn77Ol6nqHw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PRAP189MB1825.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 09:47:44 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:47:44 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 2/5] strace: use ptest-skip-executable for the skipped ptests
Date: Wed,  9 Dec 2026 10:47:37 +0100
Message-ID: <20261209094740.36789-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
References: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB7PR05CA0080.eurprd05.prod.outlook.com
 (2603:10a6:10:36::41) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PRAP189MB1825:EE_
X-MS-PublicTrafficType: Email
client-request-id: 678794e2-78a2-49f9-8671-1a50bc32a047
request-id: badb496b-3dfb-441b-687c-08df55d97983
X-MS-Office365-Filtering-Correlation-Id: badb496b-3dfb-441b-687c-08df55d97983
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261102130727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|18002099003|56012099006|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: KKFRj3lIR2UHrdbecdGT1ee/P+jOQua0GFutHOIz6tnyijhxEBIWajN8WfEAAu71xGbx7J3jNTouf993YI29mfY8By8g2LZPgMMaHNtdRWEoZVm3cPgWP7VQcBTyIu2J7eeUjwwSFc80MtkVX+nBkivRem5RlqgwaJOOtBjLNgldcgKQD13wcmTudGlFpKd+3ps4X2loC7KQWIcbFtQrjtWWadGylYwKKSj1pNl+UUbNr3zKQkSG9RjTI2WjASb1B6C7BLHRnciUu6bLwIXfbiep5vczwWI3IH0OBtWAuYhSGLDzxNcvVtB/i3dl2i+HmOCOQUMBtln1Szdrhv91ngWLim3PHPcpKOxLkD1U/HILuc8bie+JFB9jvpSfWuyO4fJiRviV+fUAxZ4iQkj39dTtJTTMDuf7mc5Lv96zeGjec7hji0/j1LoRciuk4aklSfkAdmPAr9q+aMplS6/mdkQ/EzyQBL6bRk9po/6x48svd5Zniy3CsX5jmPyCmfpNEQ07IjOdvLzB3XoxgqjDlfbiiGzPtENJMK0xM4aeDeTeexB9TBtJuJPO4HQ4LZWZZIEnwC3xkkjCUX8kqJirNCqstbJ0aJIG+7ya2EOHHfiWkgLvRco4aS1O9wtHS0j0hPN482LBWwzXCti13SC9/HA4iAqWQzsjIGUCCKFcW1E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261102130727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LAKzhoY2a8Ka/OiaG1PZK9hfLA1SOikgv9yNKpQW1yM0RRd51EJ6t3DpGVal?=
 =?us-ascii?Q?BM/+L8rUDpsIj31/P4d1Y8ifOOBWfzayaN3+bpyBhbkynB5TsVLu5Z6KDoFa?=
 =?us-ascii?Q?Vu5RbqxYuM0O5C15qg8iqwXs+77nbnaKRTcG1BQJNCFB0nUIasT3LW/D5gKE?=
 =?us-ascii?Q?wDRznjCxl5ALLzFuluXPhKbK7WIYl/3wNZD9HwtA7FYSzn+gmrjdIupMqMOM?=
 =?us-ascii?Q?p9CoT9n/JILJKkfxRSKsfYT7QbFFX3mAv9AevlnPuY+CZ1CgaCD2Py8RraTO?=
 =?us-ascii?Q?dHQ8y86X8DIdWZADdk9H3ieUYR2YKvlW4Yj1c5zwDhpottqI2srPo9T5coVN?=
 =?us-ascii?Q?CBNBZZAT1SwYJlx/2vCDlN4KXL4+DGbxo/CIqG5QTWnzK8Pmc3/pE82gCkNk?=
 =?us-ascii?Q?u/cNj4rLkTmjBaC+Ni8o6XSpVt7mFwl3pRhg0u1shDTjSeo0DQma6o7GZ4qX?=
 =?us-ascii?Q?Hybjznl32ZpMSt7yEjB2YdZwf8XGRrtcd9SqcKMAdCHo7rM56EF0Q5mxj9u/?=
 =?us-ascii?Q?zT4zxpAFGsHbOrexZD+j8aOXji1PIKzVes5Jbv3oKl67w4WguOXHRNLpGd9S?=
 =?us-ascii?Q?2RGLJBtmPsgjB7nQp5MAGNU3XrCIWIW1oIoxLBKK6h2L2lUL8Wdq+yJ72IGB?=
 =?us-ascii?Q?OU+3/X9ozSeMwo/6vSYA8yoZw6Y5AirlEWXjnENVsjWGnUfp9Nw+Mch8f0Yk?=
 =?us-ascii?Q?nJYRsoVSJLGNz8KGyxq50/xXUnzDrgIb/DknVfgz++8YDIzN4A8514IO5ZCC?=
 =?us-ascii?Q?/buvKLFupoP/OZH4EM0hC4KGXAVsrNVpLLgdPTVEnQ/S8fb0wV8Ufv+V4/Ay?=
 =?us-ascii?Q?JM+1DEYI7q8psTlKFTFUc7FkpgFWFZ/LniX4uIYy3eJbIGl4XRPZKXC38/1T?=
 =?us-ascii?Q?9q1vVQdtKSVMg7+5A4HQ4W36Eqy1BnjyvmV/waFilPNG1zoXdRyoanhtxDxG?=
 =?us-ascii?Q?VONMyv/WuTtUsGq51oWzmXHNs6qUUjCeO/ZjqkBzjlE+NPjOOu9P8p0FQx2k?=
 =?us-ascii?Q?bBxLhgArdHxbq+fGuf1soWTpMuBlPkx/BT4NZ02BBLT9uGA1unVQAAJix7yl?=
 =?us-ascii?Q?ALyJ/JDDfoYSqDRSY8uoeaV/XE5CoOUhSDgfsJLQQL3WKMt6XDmeB1SD22dq?=
 =?us-ascii?Q?0BXKokhYuaEB7d6d0XSrGMCptEqIx9V0s31KOgQjDRLZgTyKynAYKN+1kzsC?=
 =?us-ascii?Q?3wYzJXVyi/ewsZJWUWMBfj9WxAGFKxzMJBpIAVjPbsxKhoY0xdq1NoCrojSt?=
 =?us-ascii?Q?Zbuq5ukfGNcJqT1GoPLwwX/sVNxvnD8SuFcOmzsOGdT0de78edvXW18MEkq2?=
 =?us-ascii?Q?K5hAUjpIyK+XOzwwsRVRDuxDwY6BzYBEnGQ6Hx2fM+ALOJQLplwXTsyIJb9P?=
 =?us-ascii?Q?qQDh4Ny0ViknmrJPvcBf6SxGOAx50Q7XvhOZvj23GPB/+IV2MiNC8AmiN7vp?=
 =?us-ascii?Q?PhAAiGjazWf5uF7JJI/e+AYLFYBsLItjY7HVmuZX7uQ2FBbyKQAnZSUO7zDv?=
 =?us-ascii?Q?giNJAR3Dz59LarrImDfEJLfWytfUQixR9WluMn0HWhZkLpGEWdFePIoQBN4M?=
 =?us-ascii?Q?pu5n2KNSbma1kIaG8W1JYT+684Q1nm/BUdLo3OsxT2K5FFZMhlQ4GwkaDXbp?=
 =?us-ascii?Q?AEtzBYNZ44n7UmhQj+N9tyIxI1DummKtfHFhf5AihvfohpvWRW8ZENQMN0Nx?=
 =?us-ascii?Q?uPIcz73p1bPg6LsdprCWriBUup+nZbRG+6VumMGCipNA86Q4uMNghOqUaP0M?=
 =?us-ascii?Q?aBfCnAHhpA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: badb496b-3dfb-441b-687c-08df55d97983
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:47:44.6755
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R4kwg3wRyfWI2gwdLVz4XjJTkR1g9nIqSBGVov7dctW7w/GKd+Z0HuwnuDo0WelfMMS8bS+clCIN3wyn7bAiYx7zsGyuGSlgdR9ZnMT7Rxc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PRAP189MB1825
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:47:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252356
Content-Type: text/plain; charset="utf-8"

Also print the skip reasons from the per-test logs in run-ptest, as
test-driver doesn't show test output.

ptest-summary (qemux86-64):
  PASSED: 1173, SKIPPED: 352, FAILED: 0
  SKIPPED: clock_nanosleep.gen.test
  SKIPPED: delay.test
  SKIPPED: nanosleep.gen.test
  SKIPPED: strace-r.test
  delay.test: skipped by PTEST_SKIP_EXECUTABLE: Test not reliable under loa=
d
  strace--relative-timestamps.gen.test: strace-r.test: skipped by PTEST_SKI=
P_EXECUTABLE: Test not reliable under load

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-devtools/strace/strace/run-ptest | 11 ++++++++++
 meta/recipes-devtools/strace/strace_7.3.bb    | 21 +++++++++----------
 2 files changed, 21 insertions(+), 11 deletions(-)

diff --git a/meta/recipes-devtools/strace/strace/run-ptest b/meta/recipes-d=
evtools/strace/strace/run-ptest
index 568f44e8a7..658b5aad13 100755
--- a/meta/recipes-devtools/strace/strace/run-ptest
+++ b/meta/recipes-devtools/strace/strace/run-ptest
@@ -5,6 +5,17 @@ set -u
 export TIMEOUT_DURATION=3D900
 make -j4 -B -C tests -k test-suite.log
 res=3D$?
+# test-driver sends test output to per-test logs, so show why tests
+# skipped by PTEST_SKIP_EXECUTABLE were skipped. Some tests source a
+# skipped one, so prefix the line with the test that was actually run.
+for log in tests/*.log; do
+    t=3D$(basename "$log" .log).test
+    [ "$t" =3D test-suite.test ] && continue
+    awk -v t=3D"$t" '/skipped by PTEST_SKIP_EXECUTABLE/ {
+        if (index($0, t ": ") !=3D 1) $0 =3D t ": " $0
+        print "    " $0
+    }' "$log"
+done
 if [ $res -ne 0 ]; then
     cat tests/test-suite.log
 fi
diff --git a/meta/recipes-devtools/strace/strace_7.3.bb b/meta/recipes-devt=
ools/strace/strace_7.3.bb
index 8f1cc5fb93..990a7a339f 100644
--- a/meta/recipes-devtools/strace/strace_7.3.bb
+++ b/meta/recipes-devtools/strace/strace_7.3.bb
@@ -11,7 +11,6 @@ SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/strace-${=
PV}.tar.xz \
            file://run-ptest \
            file://ptest-spacesave.patch \
            file://0001-strace-fix-reproducibilty-issues.patch \
-           file://skip-load.patch \
            file://0001-configure-Use-autoconf-macro-to-detect-largefile-su=
p.patch \
            file://0002-tests-Replace-off64_t-with-off_t.patch \
            file://0001-m4-Backport-ax_prog_cc_for_build.m4-macros.patch \
@@ -20,7 +19,7 @@ SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/strace-${=
PV}.tar.xz \
            "
 SRC_URI[sha256sum] =3D "529634c40910895a9a1f3c5c1e65da2ca9ed72fb158dfc4bcc=
89efdf05e39b72"
=20
-inherit autotools github-releases ptest
+inherit autotools github-releases ptest ptest-skip-executable
=20
 # Not yet ported to rv32
 COMPATIBLE_HOST:riscv32 =3D "null"
@@ -56,17 +55,17 @@ do_install_ptest() {
 	    -i ${D}/${PTEST_PATH}/${TESTDIR}/Makefile
 }
=20
+PTEST_SKIP_EXECUTABLE_BASEDIR =3D "${PTEST_PATH}/tests"
+
+# These tests care about timing
+PTEST_SKIP_EXECUTABLE[clock_nanosleep.gen.test] =3D "Test not reliable und=
er load"
+PTEST_SKIP_EXECUTABLE[delay.test] =3D "Test not reliable under load"
+PTEST_SKIP_EXECUTABLE[nanosleep.gen.test] =3D "Test not reliable under loa=
d"
+PTEST_SKIP_EXECUTABLE[strace-r.test] =3D "Test not reliable under load"
+
 # Too long without output for ptest-runner on qemuriscv64. Keyed on riscv6=
4, as
 # strace is not machine-specific, so also skipped on riscv64 hardware.
-STRACE_PTEST_SKIP ?=3D ""
-STRACE_PTEST_SKIP:riscv64 =3D "qual_fault-syscall"
-
-do_install_ptest:append() {
-	for t in ${STRACE_PTEST_SKIP}; do
-		sed -i -e '1a . "${srcdir=3D.}/init.sh"\nskip_ "Too slow under QEMU on r=
iscv64"' \
-		    ${D}${PTEST_PATH}/${TESTDIR}/$t.test
-	done
-}
+PTEST_SKIP_EXECUTABLE[qual_fault-syscall.test] =3D "${@ptest_skip_executab=
le_if('riscv64', 'Too slow under QEMU on riscv64', d)}"
=20
 RDEPENDS:${PN}-ptest +=3D "make coreutils grep gawk sed locale-base-en-us"
=20
