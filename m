Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2627.1797623027416476814
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 11:43:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=ZkjgwYKY;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6812680f5c=venkata.navuduri@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJRm9H231874
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 19:43:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=ZLreQ8/Om
	orPt8HvitfJ5M8wfF/lCBAcdGT9k1x/e8I=; b=ZkjgwYKYFFnlvJ6TQxycZqiY5
	TgMhGEDOg5Ai7n4ppd5XMqd0G69YhSZJqh5WcvC/gAx6mtj4Y4UrCdfqo+R5DFRr
	Y3210g5sJ2JGnYaQZCPfKQPu3713xNGT7VVyhpeBYam5J9anIhxd85PBEkIwIa/M
	PxZ3juVmUBK7ZCglHCl9c2zwj1BeVdyJdbIJWPSropj5wGSJeKqme7TsMv64UFDb
	g50KCLcjJWQrZscioasA9tJE4Gw0ZL7c6Q07dbdABb48SDknRsDs+ZqNQ+8LDgke
	k5+qY/WvLCgi83gYVQOdvlDIEOkioW2tpgg3T2mk2R4KyXYjglHf0glWnunlw==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgycg1b8r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 19:43:46 +0000 (GMT)
Received: from ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Fri, 18 Dec 2026 11:43:45 -0800
Received: from oak-lpgbuild12.wrs.com (10.11.232.110) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Fri, 18 Dec 2026 11:43:45 -0800
From: Venkata Adhitya Navuduri <Venkata.Navuduri@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <Randy.MacLeod@windriver.com>, <sumanth.gavini@windriver.com>,
        <Rachit.Sharma@windriver.com>,
        Venkata Adhitya Navuduri
	<Venkata.Navuduri@windriver.com>
Subject: [PATCH] valgrind: upgrade 3.28.0 -> 3.28.1
Date: Fri, 18 Dec 2026 19:43:43 +0000
Message-ID: <20261218194343.3171496-1-Venkata.Navuduri@windriver.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Cc+dd7rl c=1 sm=1 tr=0 ts=6b258cf2 cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=klDOsUkWDRETUCZYPvoE:22 a=vMm7aj2tAAAA:8 a=CCpqsmhAAAAA:8 a=t7CeM3EgAAAA:8
 a=cmWlzMUdAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=6ohNodAXAAAA:8
 a=QyXUC8HyAAAA:8 a=d0DrKYrB6cmGMpM7DCcA:9 a=VY_5OJhKa67Qvev7:21
 a=r6sWxlpsa93XciTrHfvA:22 a=ul9cdbp4aOFLsgKbc677:22 a=FdTzh2GWekK77mhwV6Dw:22
 a=93ApFmx_MQ_BoSUK457J:22 a=0gLUg1G2xj6MhZ7RLP3J:22
X-Proofpoint-GUID: KGtdwWaNWinFH_FHlnoSVjjC0-7upycp
X-Proofpoint-ORIG-GUID: KGtdwWaNWinFH_FHlnoSVjjC0-7upycp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3OCBTYWx0ZWRfX7tmpwnPfBJhe
 HksaIqifecPg2JpcJFv+1ffP6rh7JM24qwXnvIYQ8CFCpstKSNOWCpy2vcCJkB7pCEdWj7jMNKK
 p+ccS3e5wN5XxKDq+XDOJgxWe1j/5yyC7zV6W6abqRXOVT70OKs5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3OCBTYWx0ZWRfX6kYKI4stl6Hc
 df7ifeL/jvHVmiPyJAfiSqRQFxikLAg+V9YoNKyLuhOgLgjRijvQQrkKugXO+63xEtG2vAk/b8R
 FcVSyTwumc9kMG+2ZvFth2sBTFKpQwbwxrDlIErUcGDlhuXp7W/JHjpyhnMahWMJuI5zRxuh4A9
 c5CG1T9jtvuw/7jiyA7Gruc4gI+LHDJQAEKRTMCCic8fyxPVJeJ7tnyyuIvOQhvlihcwvlSWVZF
 YgpDXh01PwROHsaj3WF8mSLov4flEREEa/HmybhWzJcPusxs6J35slRa/JR8vfvAxgFbOFvGvsO
 PWZMDuuny0M9pzT1dWK1xgREzc9fA0xNp7k8C5830jFZACz2DiOp63vIPTNTQOnQB4IPJlfT1t6
 PtW9FSBn/+odDnoeIvAk6zIKSYGVCfAroJOGkuxGFYTKYKQXrNvugcTpnUJxWlx2OY7CR0knKnE
 dvBiiIfrVBV/uoXoScA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0 suspectscore=0
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180078
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 19:43:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253331
Content-Type: text/plain; charset="utf-8"

Release notes: https://valgrind.org/docs/manual/dist.news.html

3.28.1 is a point release with bug fixes and a new "target valgrind" GDB wrapper. The package now
also ships /usr/libexec/valgrind/valgrind-vgdb.py.

Refresh the patches for the new version. The changes are only in the patch headers and hunk
offsets; no patch content changed.

Tested on qemux86-64 with core-image-minimal including valgrind: valgrind --version reports
3.28.1, and "valgrind ls /" runs with 0 errors. testimage passed.

Signed-off-by: Venkata Adhitya Navuduri <Venkata.Navuduri@windriver.com>
---
 ...-configure.ac-do-not-fail-the-arm64-test-.patch |  8 ++++----
 ...figure-Drop-setting-mcpu-cortex-a8-on-arm.patch |  4 ++--
 .../0001-docs-Disable-manual-validation.patch      |  2 +-
 ...lter.c-workaround-off64_t-not-defined-in-.patch |  2 +-
 ...rop-setting-mcpu-to-cortex-a8-on-arm-arch.patch |  2 +-
 ...1-memcheck-tests-Fix-timerfd-syscall-test.patch | 10 +++++-----
 ...check-vgtests-remove-fullpath-after-flags.patch |  2 +-
 ...s-fdleak_cmsg.stderr.exp-adjust-tmp-paths.patch |  2 +-
 .../0001-tests-arm-Use-O-instead-of-O0.patch       |  2 +-
 ...grind-filter_xml_frames-do-not-filter-usr.patch |  2 +-
 ...rrect-include-directive-path-for-config.h.patch |  2 +-
 ...4-Bug-519254-arm64-decode-RETAA-and-RETAB.patch | 14 +++++++-------
 ...-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch | 14 +++++++-------
 ...upport-for-PPC-instructions-mfatbu-mfatbl.patch |  2 +-
 ...d-neon-for-targets-which-don-t-support-it.patch |  2 +-
 .../valgrind/valgrind/fixed-perl-path.patch        |  2 +-
 ...opriate-march-mcpu-mfpu-for-ARM-test-apps.patch |  2 +-
 ...-make-ld-XXX.so-strlen-intercept-optional.patch |  2 +-
 .../{valgrind_3.28.0.bb => valgrind_3.28.1.bb}     |  2 +-
 19 files changed, 39 insertions(+), 39 deletions(-)
 rename meta/recipes-devtools/valgrind/{valgrind_3.28.0.bb => valgrind_3.28.1.bb} (98%)

diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-Bug-5277723-configure.ac-do-not-fail-the-arm64-test-.patch b/meta/recipes-devtools/valgrind/valgrind/0001-Bug-5277723-configure.ac-do-not-fail-the-arm64-test-.patch
index 01cc6eec4c..5a1ec0e7e0 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-Bug-5277723-configure.ac-do-not-fail-the-arm64-test-.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-Bug-5277723-configure.ac-do-not-fail-the-arm64-test-.patch
@@ -1,4 +1,4 @@
-From c40ce55b02b89b31a0bed9e0d2586be80681de64 Mon Sep 17 00:00:00 2001
+From f57ccb817f6ea36be2851a865cd6e0a0615d80c7 Mon Sep 17 00:00:00 2001
 From: Rudi Heitbaum <rudi@heitbaum.com>
 Date: Sat, 24 Oct 2026 12:00:00 +1100
 Subject: [PATCH] Bug 5277723 - configure.ac: do not fail the arm64 test probes
@@ -24,10 +24,10 @@ Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
  1 file changed, 6 insertions(+)
 
 diff --git a/configure.ac b/configure.ac
-index 60c3861da..c1dbcbab7 100644
+index 1733a89..dd0b11e 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -4144,6 +4144,9 @@ AC_MSG_RESULT([yes])
+@@ -4164,6 +4164,9 @@ AC_MSG_RESULT([yes])
  ], [
  ac_have_armv82_dotprod_feature=no
  AC_MSG_RESULT([no])
@@ -37,7 +37,7 @@ index 60c3861da..c1dbcbab7 100644
  ])
  CFLAGS="$save_CFLAGS"
  
-@@ -4164,6 +4167,9 @@ AC_MSG_RESULT([yes])
+@@ -4184,6 +4187,9 @@ AC_MSG_RESULT([yes])
  ], [
  ac_have_armv8_crypto=no
  AC_MSG_RESULT([no])
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-configure-Drop-setting-mcpu-cortex-a8-on-arm.patch b/meta/recipes-devtools/valgrind/valgrind/0001-configure-Drop-setting-mcpu-cortex-a8-on-arm.patch
index 105a2c3995..b373c19df8 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-configure-Drop-setting-mcpu-cortex-a8-on-arm.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-configure-Drop-setting-mcpu-cortex-a8-on-arm.patch
@@ -1,4 +1,4 @@
-From d8ebc7316648ad5880ef91c58ff88a21bbf33a3b Mon Sep 17 00:00:00 2001
+From 8c525f494877b453c4ae193b7c8fe062f086a6b6 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Fri, 10 May 2024 16:27:34 -0700
 Subject: [PATCH] configure: Drop setting mcpu=cortex-a8 on arm
@@ -16,7 +16,7 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  1 file changed, 2 insertions(+), 2 deletions(-)
 
 diff --git a/configure.ac b/configure.ac
-index 60c3861..fcfe8e2 100644
+index 93447d6..47b471c 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -309,13 +309,13 @@ case "${host_cpu}" in
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-docs-Disable-manual-validation.patch b/meta/recipes-devtools/valgrind/valgrind/0001-docs-Disable-manual-validation.patch
index 0111d5708e..264a111c7e 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-docs-Disable-manual-validation.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-docs-Disable-manual-validation.patch
@@ -1,4 +1,4 @@
-From b5f080fac99a060ff5bbd97ee6c84e8b92a57365 Mon Sep 17 00:00:00 2001
+From 3383f68f681c975db8d3bf29308edafc5b567c16 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Thu, 13 Jan 2022 18:26:02 -0800
 Subject: [PATCH] docs: Disable manual validation
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-getdents_filter.c-workaround-off64_t-not-defined-in-.patch b/meta/recipes-devtools/valgrind/valgrind/0001-getdents_filter.c-workaround-off64_t-not-defined-in-.patch
index 9889a06c62..8c004bc3ca 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-getdents_filter.c-workaround-off64_t-not-defined-in-.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-getdents_filter.c-workaround-off64_t-not-defined-in-.patch
@@ -1,4 +1,4 @@
-From 286f86a330efc0d38bb60cc47e9163cc2783f310 Mon Sep 17 00:00:00 2001
+From a3ea22a107b1c756f2f52663824516f981053413 Mon Sep 17 00:00:00 2001
 From: Alyssa Ross <hi@alyssa.is>
 Date: Sun, 2 Nov 2025 16:43:47 +0100
 Subject: [PATCH] Avoid Glibc-specific ino64_t/off64_t
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-makefiles-Drop-setting-mcpu-to-cortex-a8-on-arm-arch.patch b/meta/recipes-devtools/valgrind/valgrind/0001-makefiles-Drop-setting-mcpu-to-cortex-a8-on-arm-arch.patch
index 866dee3165..3423db241d 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-makefiles-Drop-setting-mcpu-to-cortex-a8-on-arm-arch.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-makefiles-Drop-setting-mcpu-to-cortex-a8-on-arm-arch.patch
@@ -1,4 +1,4 @@
-From 95f0afde244178821847030ea3efd1996c9f9142 Mon Sep 17 00:00:00 2001
+From 13fbad7ac3f51c0674a5cfac51e2b2c45d7f90a1 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Thu, 20 Apr 2017 10:11:16 -0700
 Subject: [PATCH] makefiles: Drop setting -mcpu to cortex-a8 on arm
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-memcheck-tests-Fix-timerfd-syscall-test.patch b/meta/recipes-devtools/valgrind/valgrind/0001-memcheck-tests-Fix-timerfd-syscall-test.patch
index e362ae6f88..cb3610580f 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-memcheck-tests-Fix-timerfd-syscall-test.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-memcheck-tests-Fix-timerfd-syscall-test.patch
@@ -1,4 +1,4 @@
-From 7676a737160ddd450b2d22f7f96d7f445c65cabb Mon Sep 17 00:00:00 2001
+From 5877377cae321416d1f1012d2d4df05805e770b5 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Mon, 9 Mar 2020 16:30:19 -0700
 Subject: [PATCH] memcheck/tests: Fix timerfd syscall test
@@ -16,10 +16,10 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  3 files changed, 15 insertions(+), 3 deletions(-)
 
 diff --git a/config.h.in b/config.h.in
-index 7db71e8..8800fc9 100644
+index ce2a985..536a7a2 100644
 --- a/config.h.in
 +++ b/config.h.in
-@@ -442,6 +442,9 @@
+@@ -445,6 +445,9 @@
  /* Define to 1 if you have the <sys/sysnvl.h> header file. */
  #undef HAVE_SYS_SYSNVL_H
  
@@ -30,10 +30,10 @@ index 7db71e8..8800fc9 100644
  #undef HAVE_SYS_TIME_H
  
 diff --git a/configure.ac b/configure.ac
-index fcfe8e2..33acca6 100644
+index 47b471c..1733a89 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -5334,6 +5334,7 @@ AC_CHECK_HEADERS([       \
+@@ -5370,6 +5370,7 @@ AC_CHECK_HEADERS([       \
          sys/syscall.h    \
          sys/sysnvl.h     \
          sys/time.h       \
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-memcheck-vgtests-remove-fullpath-after-flags.patch b/meta/recipes-devtools/valgrind/valgrind/0001-memcheck-vgtests-remove-fullpath-after-flags.patch
index 3d6f80c6c2..8a8fe9c847 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-memcheck-vgtests-remove-fullpath-after-flags.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-memcheck-vgtests-remove-fullpath-after-flags.patch
@@ -1,4 +1,4 @@
-From 2ebd36d1190bb16ff537ab2189802c025803b116 Mon Sep 17 00:00:00 2001
+From cfbbd68d12fef8286a828039103192033a13fbd6 Mon Sep 17 00:00:00 2001
 From: Stacy Gaikovaia <Stacy.Gaikovaia@windriver.com>
 Date: Wed, 16 Sep 2020 13:45:07 -0400
 Subject: [PATCH] memcheck vgtests remove fullpath-after flags
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-none-tests-fdleak_cmsg.stderr.exp-adjust-tmp-paths.patch b/meta/recipes-devtools/valgrind/valgrind/0001-none-tests-fdleak_cmsg.stderr.exp-adjust-tmp-paths.patch
index 9e2f179252..81dd01cf52 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-none-tests-fdleak_cmsg.stderr.exp-adjust-tmp-paths.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-none-tests-fdleak_cmsg.stderr.exp-adjust-tmp-paths.patch
@@ -1,4 +1,4 @@
-From e0efed171478290f06a186b809b4de1d30b69035 Mon Sep 17 00:00:00 2001
+From 807b1bf4663c70be075420e54dc9e3cdbe141795 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Fri, 24 Jan 2020 17:55:39 +0100
 Subject: [PATCH] none/tests/fdleak_cmsg.stderr.exp: adjust /tmp paths
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-tests-arm-Use-O-instead-of-O0.patch b/meta/recipes-devtools/valgrind/valgrind/0001-tests-arm-Use-O-instead-of-O0.patch
index b1a27dfee3..603e672c70 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-tests-arm-Use-O-instead-of-O0.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-tests-arm-Use-O-instead-of-O0.patch
@@ -1,4 +1,4 @@
-From 12fec29880ae4b1ce8ac98f6fa54323264ecdd11 Mon Sep 17 00:00:00 2001
+From 76401db70621f8a6fd7d33f1825f8b9cb4a9597f Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Fri, 10 May 2024 17:44:47 -0700
 Subject: [PATCH] tests/arm: Use -O instead of -O0
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-valgrind-filter_xml_frames-do-not-filter-usr.patch b/meta/recipes-devtools/valgrind/valgrind/0001-valgrind-filter_xml_frames-do-not-filter-usr.patch
index 686f6b2692..078a3f29e2 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-valgrind-filter_xml_frames-do-not-filter-usr.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-valgrind-filter_xml_frames-do-not-filter-usr.patch
@@ -1,4 +1,4 @@
-From 0965cb629d9fe745e4b903510345178c81523118 Mon Sep 17 00:00:00 2001
+From a19314dcc95742121c79fead059d874c028412d6 Mon Sep 17 00:00:00 2001
 From: Randy MacLeod <Randy.MacLeod@windriver.com>
 Date: Mon, 13 May 2019 17:12:21 -0400
 Subject: [PATCH] valgrind: filter_xml_frames: do not filter /usr
diff --git a/meta/recipes-devtools/valgrind/valgrind/0003-correct-include-directive-path-for-config.h.patch b/meta/recipes-devtools/valgrind/valgrind/0003-correct-include-directive-path-for-config.h.patch
index 71196df8a3..a5e19eebd5 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0003-correct-include-directive-path-for-config.h.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0003-correct-include-directive-path-for-config.h.patch
@@ -1,4 +1,4 @@
-From 3dcfafff80f37b65153f100bccf09ac8092dced1 Mon Sep 17 00:00:00 2001
+From efd98494d31eb6ff4f0b83a4476a6408c13139fe Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 10 Jun 2017 01:03:17 -0700
 Subject: [PATCH] correct include directive path for config.h
diff --git a/meta/recipes-devtools/valgrind/valgrind/0004-Bug-519254-arm64-decode-RETAA-and-RETAB.patch b/meta/recipes-devtools/valgrind/valgrind/0004-Bug-519254-arm64-decode-RETAA-and-RETAB.patch
index 552eae8075..03af2ce8a3 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0004-Bug-519254-arm64-decode-RETAA-and-RETAB.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0004-Bug-519254-arm64-decode-RETAA-and-RETAB.patch
@@ -1,7 +1,7 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From 0b3a2d8b5ea58def6c5b91d81117b7b9c625e556 Mon Sep 17 00:00:00 2001
 From: Tyler Baker <tyler.baker@oss.qualcomm.com>
 Date: Thu, 3 Dec 2026 07:43:46 +0000
-Subject: [PATCH 1/2] Bug 519254 - arm64: decode RETAA and RETAB
+Subject: [PATCH] Bug 519254 - arm64: decode RETAA and RETAB
 
 With -mbranch-protection=pac-ret and Armv8.3-A or later, GCC returns
 through RETAA or RETAB instead of AUTIASP; RET. OpenEmbedded builds
@@ -41,7 +41,7 @@ Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
  create mode 100644 none/tests/arm64/pac_ret.vgtest
 
 diff --git a/VEX/priv/guest_arm64_toIR.c b/VEX/priv/guest_arm64_toIR.c
-index a4770b86e..048b68b6b 100644
+index a4770b8..048b68b 100644
 --- a/VEX/priv/guest_arm64_toIR.c
 +++ b/VEX/priv/guest_arm64_toIR.c
 @@ -7476,6 +7476,20 @@ Bool dis_ARM64_branch_etc(/*MB_OUT*/DisResult* dres, UInt insn,
@@ -66,7 +66,7 @@ index a4770b86e..048b68b6b 100644
     /* sf 011 010 1 imm19 Rt   CBNZ Xt|Wt, (PC + sxTo64(imm19 << 2))
        sf 011 010 0 imm19 Rt   CBZ  Xt|Wt, (PC + sxTo64(imm19 << 2))
 diff --git a/none/tests/arm64/Makefile.am b/none/tests/arm64/Makefile.am
-index 3d31aa08c..b7b48f775 100644
+index 3d31aa0..b7b48f7 100644
 --- a/none/tests/arm64/Makefile.am
 +++ b/none/tests/arm64/Makefile.am
 @@ -25,6 +25,7 @@ EXTRA_DIST = \
@@ -89,7 +89,7 @@ index 3d31aa08c..b7b48f775 100644
    check_PROGRAMS += crc32
 diff --git a/none/tests/arm64/pac_ret.c b/none/tests/arm64/pac_ret.c
 new file mode 100644
-index 000000000..c489974db
+index 0000000..c489974
 --- /dev/null
 +++ b/none/tests/arm64/pac_ret.c
 @@ -0,0 +1,36 @@
@@ -131,7 +131,7 @@ index 000000000..c489974db
 +}
 diff --git a/none/tests/arm64/pac_ret.stdout.exp b/none/tests/arm64/pac_ret.stdout.exp
 new file mode 100644
-index 000000000..29567877e
+index 0000000..2956787
 --- /dev/null
 +++ b/none/tests/arm64/pac_ret.stdout.exp
 @@ -0,0 +1,2 @@
@@ -139,7 +139,7 @@ index 000000000..29567877e
 +retab 42
 diff --git a/none/tests/arm64/pac_ret.vgtest b/none/tests/arm64/pac_ret.vgtest
 new file mode 100644
-index 000000000..dbdab8e09
+index 0000000..dbdab8e
 --- /dev/null
 +++ b/none/tests/arm64/pac_ret.vgtest
 @@ -0,0 +1,2 @@
diff --git a/meta/recipes-devtools/valgrind/valgrind/0005-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch b/meta/recipes-devtools/valgrind/valgrind/0005-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch
index b326871048..91135be92a 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0005-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0005-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch
@@ -1,7 +1,7 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From 0125320cabfb2cb6fb27099b575de36f9a1d160d Mon Sep 17 00:00:00 2001
 From: Tyler Baker <tyler.baker@oss.qualcomm.com>
 Date: Thu, 3 Dec 2026 00:23:56 +0000
-Subject: [PATCH 2/2] Bug 519254 - arm64: decode STLUR and LDAPUR
+Subject: [PATCH] Bug 519254 - arm64: decode STLUR and LDAPUR
 
 With RETAA and RETAB decoded, the same ld.so dies next on an FEAT_LRCPC2
 unscaled-offset store-release:
@@ -38,7 +38,7 @@ Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
  create mode 100644 none/tests/arm64/lrcpc2.vgtest
 
 diff --git a/VEX/priv/guest_arm64_toIR.c b/VEX/priv/guest_arm64_toIR.c
-index 048b68b6b..9d995371f 100644
+index 048b68b..9d99537 100644
 --- a/VEX/priv/guest_arm64_toIR.c
 +++ b/VEX/priv/guest_arm64_toIR.c
 @@ -7096,6 +7096,52 @@ Bool dis_ARM64_load_store(/*MB_OUT*/DisResult* dres, UInt insn,
@@ -95,7 +95,7 @@ index 048b68b6b..9d995371f 100644
        prefetch operation) which are not allowed by the documentation.
        This should be looked into. */
 diff --git a/none/tests/arm64/Makefile.am b/none/tests/arm64/Makefile.am
-index b7b48f775..1f50f9097 100644
+index b7b48f7..1f50f90 100644
 --- a/none/tests/arm64/Makefile.am
 +++ b/none/tests/arm64/Makefile.am
 @@ -25,6 +25,7 @@ EXTRA_DIST = \
@@ -116,7 +116,7 @@ index b7b48f775..1f50f9097 100644
  if BUILD_ARMV8_CRC_TESTS
 diff --git a/none/tests/arm64/lrcpc2.c b/none/tests/arm64/lrcpc2.c
 new file mode 100644
-index 000000000..f753b8261
+index 0000000..f753b82
 --- /dev/null
 +++ b/none/tests/arm64/lrcpc2.c
 @@ -0,0 +1,77 @@
@@ -199,7 +199,7 @@ index 000000000..f753b8261
 +}
 diff --git a/none/tests/arm64/lrcpc2.stdout.exp b/none/tests/arm64/lrcpc2.stdout.exp
 new file mode 100644
-index 000000000..d7fd42388
+index 0000000..d7fd423
 --- /dev/null
 +++ b/none/tests/arm64/lrcpc2.stdout.exp
 @@ -0,0 +1,14 @@
@@ -219,7 +219,7 @@ index 000000000..d7fd42388
 +stlur/ldapur [sp, #8]    fedcba9876543210
 diff --git a/none/tests/arm64/lrcpc2.vgtest b/none/tests/arm64/lrcpc2.vgtest
 new file mode 100644
-index 000000000..eb6216772
+index 0000000..eb62167
 --- /dev/null
 +++ b/none/tests/arm64/lrcpc2.vgtest
 @@ -0,0 +1,2 @@
diff --git a/meta/recipes-devtools/valgrind/valgrind/Added-support-for-PPC-instructions-mfatbu-mfatbl.patch b/meta/recipes-devtools/valgrind/valgrind/Added-support-for-PPC-instructions-mfatbu-mfatbl.patch
index f6589fffdb..d26549ddf4 100644
--- a/meta/recipes-devtools/valgrind/valgrind/Added-support-for-PPC-instructions-mfatbu-mfatbl.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/Added-support-for-PPC-instructions-mfatbu-mfatbl.patch
@@ -1,4 +1,4 @@
-From 492d4c3cfcd57edd5610ab355ab9f9ba901c6edc Mon Sep 17 00:00:00 2001
+From e72dd531e52eb24d5e5c5921e838b11fd8755695 Mon Sep 17 00:00:00 2001
 From: Aneesh Bansal <aneesh.bansal@freescale.com>
 Date: Mon, 21 Nov 2011 17:31:39 +0530
 Subject: [PATCH] Added support for PPC instructions mfatbu, mfatbl.
diff --git a/meta/recipes-devtools/valgrind/valgrind/avoid-neon-for-targets-which-don-t-support-it.patch b/meta/recipes-devtools/valgrind/valgrind/avoid-neon-for-targets-which-don-t-support-it.patch
index 57c242dddc..0f0a9b5580 100644
--- a/meta/recipes-devtools/valgrind/valgrind/avoid-neon-for-targets-which-don-t-support-it.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/avoid-neon-for-targets-which-don-t-support-it.patch
@@ -1,4 +1,4 @@
-From 0bd621fdd5a211369c30136b4b1408e5ea3748d3 Mon Sep 17 00:00:00 2001
+From 74d15b6392c2535a6ea40b23780f89828e716f6b Mon Sep 17 00:00:00 2001
 From: Andre McCurdy <armccurdy@gmail.com>
 Date: Tue, 19 Jan 2016 16:42:36 -0800
 Subject: [PATCH] avoid neon for targets which don't support it
diff --git a/meta/recipes-devtools/valgrind/valgrind/fixed-perl-path.patch b/meta/recipes-devtools/valgrind/valgrind/fixed-perl-path.patch
index 4f9c74efdb..2b95798c6a 100644
--- a/meta/recipes-devtools/valgrind/valgrind/fixed-perl-path.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/fixed-perl-path.patch
@@ -1,4 +1,4 @@
-From d39ee9960e306aabe707f3a8a1416e39b983ab79 Mon Sep 17 00:00:00 2001
+From 3a2868ee9f76da0b2366fa5797ce4744d6dd035d Mon Sep 17 00:00:00 2001
 From: Qing He <qing.he@intel.com>
 Date: Tue, 31 Aug 2010 22:51:58 +0800
 Subject: [PATCH] valgrind: fix perl scripts
diff --git a/meta/recipes-devtools/valgrind/valgrind/use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch b/meta/recipes-devtools/valgrind/valgrind/use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch
index a258eba914..5c6ed124d4 100644
--- a/meta/recipes-devtools/valgrind/valgrind/use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch
@@ -1,4 +1,4 @@
-From 9578dae640073ae06df6a1c2c77c9263f2d0b85b Mon Sep 17 00:00:00 2001
+From f830283e94280def437ad419e88fadc78e2bfef5 Mon Sep 17 00:00:00 2001
 From: Andre McCurdy <armccurdy@gmail.com>
 Date: Tue, 19 Jan 2016 16:00:00 -0800
 Subject: [PATCH] use appropriate -march/-mcpu/-mfpu for ARM test apps
diff --git a/meta/recipes-devtools/valgrind/valgrind/valgrind-make-ld-XXX.so-strlen-intercept-optional.patch b/meta/recipes-devtools/valgrind/valgrind/valgrind-make-ld-XXX.so-strlen-intercept-optional.patch
index 73c386ce44..d7031cff75 100644
--- a/meta/recipes-devtools/valgrind/valgrind/valgrind-make-ld-XXX.so-strlen-intercept-optional.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/valgrind-make-ld-XXX.so-strlen-intercept-optional.patch
@@ -1,4 +1,4 @@
-From 5726038404bbfd795d4878a77b07f5154bede977 Mon Sep 17 00:00:00 2001
+From 8a17201c2e1386ce5cabb0984d0f5a015218b72b Mon Sep 17 00:00:00 2001
 From: Andre McCurdy <armccurdy@gmail.com>
 Date: Tue, 13 Dec 2016 11:29:55 +0800
 Subject: [PATCH] make ld-XXX.so strlen intercept optional
diff --git a/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb b/meta/recipes-devtools/valgrind/valgrind_3.28.1.bb
similarity index 98%
rename from meta/recipes-devtools/valgrind/valgrind_3.28.0.bb
rename to meta/recipes-devtools/valgrind/valgrind_3.28.1.bb
index 2ff6be8292..8d57f74434 100644
--- a/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb
+++ b/meta/recipes-devtools/valgrind/valgrind_3.28.1.bb
@@ -29,7 +29,7 @@ SRC_URI = "https://sourceware.org/pub/valgrind/valgrind-${PV}.tar.bz2 \
            file://0005-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch \
            "
 
-SRC_URI[sha256sum] = "9f7a18d128f05d3a80fea53e6953f34aad7200a425ceaee46099a8a798a7dd9c"
+SRC_URI[sha256sum] = "7e3b7a78a2a98bb66152568307c6ada34fa792f5a284d4b684b8dabae508edcb"
 UPSTREAM_CHECK_REGEX = "valgrind-(?P<pver>\d+(\.\d+)+)\.tar"
 
 COMPATIBLE_HOST = '(i.86|x86_64|arm|aarch64|mips|powerpc|powerpc64|riscv64).*-linux'
