Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36241.1796220275270698692
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:04:35 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=wEu0Lr3X;
 spf=pass (domain: est.tech, ip: 52.101.65.52, mailfrom: pratik.farkase@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ayu5IbJl+gMh6xtes9QJX0ohPikCx/yBtRYEYkEPPz4vQbRPybGSFJh5zzQFNHoRICRUwQBAPQuz2S4HWHp6dsaAiKXRr/UhCgoFTW5SfACQL0+EfdngfK8/WKr8vB1Y7dhdU9jJC2QaAq3fsQ2PggvVQGCSPBcjM3VOR0zFvLyHoW3U6K8kNf9n7jUduVMXrhnHCvTu10+AtSBsn1Evy7gDYwXZJWKdxSwJ8hZnsC5WzEf5w6gaA+wnmpygiN9+b2TjIypgtPO3fBq2vFpMF5I9IRn5pihItlAnwsJBR+I0q7vRDRrN2nPn8EkYe6lSGYJnXXwhGUU4T1FbrgbhHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qWlSfb6IgN2nfxQIn9wrO3d5GdhgjowwbjDOLe2wKSI=;
 b=W2DSGvD6mGtmU24Y94LVDZ3zRUigH5rkcVPFXJW/AF0v4s48FPTT7clguz8vYi7liwGMPHWAuD9u59rfSL5aIFXZmkTy2ntyHQwl5/5pLkOLff90iL+C5hHNHqGbvZ9bH0t3xv3xn5psW/hWp+opSrJLa48/AMrCS5JZ3+nb1jLCKnjwS8rDskZSrfwFvSHud9o1aa/CAM1j6PPhvzY6j6CCa9WGSGkblW4+MJBqUzrWmACA2eeC9Wt4n5wwjyqltp6leBUsQUuw1SOnmM/5Pl6c98QlMe1FAAvxfwr6LXplcIC5Qgc5pewG3I8VeEPHdu0BEVHgGdPWYyBG+R+Vrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qWlSfb6IgN2nfxQIn9wrO3d5GdhgjowwbjDOLe2wKSI=;
 b=wEu0Lr3XUwiYjs3ihhkQvZ5y96V12CyKo6u0PoMJTRR3/svZL6/UIOuZThgkCgye4/Uis6JjkRahCZSUirMt/vehFvDGxqGxjJKcb/iNNTVR/5o+kmUG+6dnoSckIVFfm6f9hwhjNrj13VbimJ3//EMVKGPOUdit9b9c/PdG9I6Z1SsPXrmmM4KncziL3RSwmEBdEoKtJtfFOMEbNTmNzQVM6ZywcPQCsntWEftOizIAQLkbtUHqm8kI4ApDvVi+7vjFMCUHIRsu5Iicc2qdt4LSrpHLtJ53Yx3vwJfgQ3VTAgxgdrMm6k3oSfsHDvcPtgV9axnmJs4hC7DqhjK2BA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from PA3P189MB3239.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:4d4::5)
 by GVXP189MB2793.EURP189.PROD.OUTLOOK.COM (2603:10a6:150:1ff::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:04:28 +0000
Received: from PA3P189MB3239.EURP189.PROD.OUTLOOK.COM
 ([fe80::117b:a2e5:ceb1:7a91]) by PA3P189MB3239.EURP189.PROD.OUTLOOK.COM
 ([fe80::117b:a2e5:ceb1:7a91%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:04:28 +0000
From: Pratik Farkase <pratik.farkase@est.tech>
To: openembedded-core@lists.openembedded.org
CC: pratik.farkase@ericsson.com,
	Pratik Farkase <pratik.farkase@est.tech>
Subject: [OE-core][PATCH] libxcrypt: add ptest support
Date: Wed,  2 Dec 2026 15:04:20 +0100
Message-ID: <20261202140420.1557412-1-pratik.farkase@est.tech>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0084.eurprd04.prod.outlook.com
 (2603:10a6:10:232::29) To PA3P189MB3239.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:4d4::5)
Return-Path: pratik.farkase@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3P189MB3239:EE_|GVXP189MB2793:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d8e4a8f-075f-4696-e1b9-08df507d2df0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261022115727099003|261026121527099003|261026140227099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lAsQqX4UFo0uWi30QGaKNu3ME1vvYw7zZF88g3d3q51HgPwgsfCURYc3FIxCNXmYd417uqTty77JCLMJjq8UHL9NxkdWBhMmASpuny8sYdUWMBbDQJBPiz1vWQJJtfaeMx70ayjddboHvUDrPLpqRrVQ8wiecoSyC3FN4ZEqECcqm7NqqHqdyR8YtWPyqEqiTNT0rRCoTCy751GdPGlznFdzUa4CZtwg+sIFSKBp7dxf1d2FeLoGNwgvCvRXuPU+XmpnFdkODBHoYFD7B1oyHC4VKRjyHINjTq/Qtr9MfkOsgaktSeWdQO+sW12rNbVVgEyKJEHDI9jbue2kkDE1OTRJVh8o5jMSdtPBISO+ov1bVwceEQBWjhAAsC5eHSkPajiq0gUoyTm4xwjBIb3hdup7LdPUi1P/7yQLFKP4bG5CKbUhxQQS+EDAtCbumhTwK6st5K1EPq04+TRQo5DljtK/kfgHq/Xtu6nH4j7lBMiExtXcOarjArj1oMmEZGfSF/0X85OD23irhl7yq9NHbqg852nLBmGGKTUeLcSLNPUFDc37kPZDzhJvJmrFxugZjlQ/H/pmavYuyNtXr4nsJvZo6fW24DcuyihdGdH0rFiJN16nWuGXaSi9V3ra7qjXCj+6T+J+56VmbU+HRB79pHHo8NsLHFTP271zKqHro1E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA3P189MB3239.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026140227099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JLiElBWrVspX4NDmOHtRbWPIsYpTP9w+Y7qmwaklF3l2vFQ0oeEOt/SUptgz?=
 =?us-ascii?Q?uGhML5d97v61FkyXxZqK+jQozRdOCi0yc39BQmxJ+SfR+u2bV79My2nUnupe?=
 =?us-ascii?Q?MraY75ihsPNb0N4GUq+jS+7mCmdIifv+u3RN2hxppva5zVVNRAG4dAsZTAKl?=
 =?us-ascii?Q?87ppv6J7SiDo0MNPt+EDMQBBT7I7oczS7obOjLjGRYeCgGbyJgGWQa+RSier?=
 =?us-ascii?Q?haU0sSZpvJD+HFOYbB670nMjbJXfWqB+0PFCqeF34YxnNRVF2dOZ9wXu9Wjj?=
 =?us-ascii?Q?bnHGANdiPybDs/fIIgfvvO+u+gIbl0ZA5PIbL51L2talu+dI0zwWy2jpoVwL?=
 =?us-ascii?Q?oAjGtc0gebtTh/313nweut3sYqRs6GiRR3r02fhKg3EXuAUW6udqIzN3Nxq8?=
 =?us-ascii?Q?Cp09BriPffNXj2QuCJqciQeJmDFzmg92tP55vLca5kzyCnmQi00Q+W84cmMr?=
 =?us-ascii?Q?rQRGa8/g5KCFQjvsSvCTwOsqCA11VCDH4aYekaiqMQ2zKOq9/7br+o8LajBg?=
 =?us-ascii?Q?KI82AA1/xyxq+kX/28l6GtUstrBYV4QbNNXfJW/H/YYYpm+gHibCE627vmVd?=
 =?us-ascii?Q?Q3QBT1Uwn5SwSYzYQ6eXR2LM2sbemzNDP694aKUz/b9tFR+doK4TZagUcfsj?=
 =?us-ascii?Q?MlH7PYXWL8+ahNouNCNL2n+89U0jjsnppHdjvZXl3zSb+FJt31eKXQuMtbLJ?=
 =?us-ascii?Q?ho/OktRWFAsjFDKrQtC8PrcvgmwP/3vxo0D6MZurI0wr/bnZD4Ee+zrYAYs2?=
 =?us-ascii?Q?I4Pixrn+EHYx+4GJge8PgPL5rLKVvfkj85bmN2gUG/yw0aKNdUgexmk9RK8I?=
 =?us-ascii?Q?HS9Zi07UuN6Vcv5Rt1cskkn24DADbF4txrJlnmioTdlBVAHZTJ2IBKM/NhHU?=
 =?us-ascii?Q?03t5sry1iM5xDlhyf3K247MECS/5aXPDsd/t4pq1sKHwxuDyJGeweN56NgMR?=
 =?us-ascii?Q?xfaZhhvKDJZPvLLa8+WtUl75i0QbwWS2JBAVK5Ht4pXlRIyXs0GG4368a+cW?=
 =?us-ascii?Q?mv0tMr2u3xO1s6zT4c9nIJS9R9Z9h0/GCyPsKlxaqTEOhEb6F14RrMPOqe4A?=
 =?us-ascii?Q?De/KCQIdDtup42I4KGiVU17kw8CFufLqVOi446j/8Qyc/9nv2bP/WXV7ip5L?=
 =?us-ascii?Q?EAVWHtm289EdEe0y8VICrEMerxaCGPRL2hM8e1R3LuCGEXQ/bvJUlGe8kXwI?=
 =?us-ascii?Q?di9UK4/kDY+ge90Ll50h+hJNKDdHhO9NQJV4VfJk+wcKZhCMpD4ZnLqQFC9L?=
 =?us-ascii?Q?ZfDEjA6H+ExBdPQbkzZpfdI+QPLfXpfDRr3NYxWJhLQ9lr3cls7MdYy9Rqdj?=
 =?us-ascii?Q?2jQQiSKJE60nI2+jV7mH6AIjbv5gs/fAwY/uPD63ej/Fwuc3dtBjLT7Isomj?=
 =?us-ascii?Q?FOaea4abFqsCPH47wOeI8Z7F6KdCotRIj5NKMLHdQDYv4VwowZbZASl/67H1?=
 =?us-ascii?Q?lDTgJS+Z8m+eGkK77gY1sI0eH1ElmwRCUXwzt4SyRwLZQE07ztcKDrP+ykMq?=
 =?us-ascii?Q?Jjn+k9yfu1HSogCeRSqO1DSPVrWGCyEV2t/Xl/SNOJHCgNVGAHLXv9gbwJ5w?=
 =?us-ascii?Q?ym6CARe/xsBHqImYt6IN2lEpBdfNJoZsiePWrh+SADacvx3dKSRvNE5Q+9+p?=
 =?us-ascii?Q?QVuMmFvuDrPuy+uZ3eGaHoK9ZWwR5PgYPiRlKJMKh9cKV2S99qWMopj58SRG?=
 =?us-ascii?Q?smx6tCbmWqrRdonxYqu+kSllDOOebrd1+FFHAnbFvuF0Y/ZSds/hKmSrJfOw?=
 =?us-ascii?Q?qdbZ8IpZ2g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d8e4a8f-075f-4696-e1b9-08df507d2df0
X-MS-Exchange-CrossTenant-AuthSource: PA3P189MB3239.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:04:28.3075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1Cnzt2Kg2sfbcbl32RihRxvKbuDv5CUxrnBZAoHNVDdb9ihSSDRDcc+iKmMsbHrBIadx4GjDrFU/NbpdFcTrjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP189MB2793
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 14:04:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251835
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
 .../distro/include/ptest-packagelists.inc     |  1 +
 meta/recipes-core/images/core-image-ptest.bb  |  1 +
 meta/recipes-core/libxcrypt/files/run-ptest   | 12 +++++++++++
 .../recipes-core/libxcrypt/libxcrypt_4.5.2.bb | 20 +++++++++++++++++++
 4 files changed, 34 insertions(+)
 create mode 100644 meta/recipes-core/libxcrypt/files/run-ptest

diff --git a/meta/conf/distro/include/ptest-packagelists.inc b/meta/conf/di=
stro/include/ptest-packagelists.inc
index 6c8ff85fd0..9fe1ca062d 100644
--- a/meta/conf/distro/include/ptest-packagelists.inc
+++ b/meta/conf/distro/include/ptest-packagelists.inc
@@ -147,6 +147,7 @@ PTESTS_SLOW =3D "\
     libpcap \
     libpng \
     libsoup \
+    libxcrypt \
     ${@bb.utils.contains('DISTRO_FEATURES', 'seccomp', 'libseccomp', '',d)=
} \
     lttng-tools \
     lz4 \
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

