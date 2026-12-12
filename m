Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29194.1797055143032479705
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 21:59:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=YKLECmxC;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=P+23gOpa;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a268d559d0-ba47f8d5-3bff-4079-83ef-65bda1c6555c-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797055142;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=l7EDP1w4kPTan6R2TXKyQXjVYMqDkk7b+RgcJlBgUIE=;
	b=YKLECmxCX73YKt6thXdZXYD88LMxRRWDL3kw7GOcWjzuBt963aEbYcxO300sKuDU
	kwcdOMragQgRGIdHUBXxFAv8z0pYCFDQ+iBXlUuhpoSyDDiAvMqg+Y9mQ0lZfSOy69V
	RnHqAtWz6UQuqWeb11NZOe1iphbN9KwPUGqUIkxM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797055142;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=l7EDP1w4kPTan6R2TXKyQXjVYMqDkk7b+RgcJlBgUIE=;
	b=P+23gOpampfuTb5aw+R1rAJ1hbtKGPYcnZzbw87L1PPosiMUgjmA0FFIDatVygUH
	g9HH/A63f1tCt51QnPL8eUVNCsb44GwJrsITvudZo7pLMnPICmv6WEbO2TCIdFhHoS5
	WXUfFpnpT8JIocr3I72fwxJ19Yh7PB/rStt9o/iQ=
Content-Type: multipart/mixed; boundary="===============3680245637346776737=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Venkata Adhitya Navuduri <venkata.navuduri@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] valgrind: upgrading to 3.28.1 SUCCEEDED
Message-ID: <010101a268d559d0-ba47f8d5-3bff-4079-83ef-65bda1c6555c-000000@us-west-2.amazonses.com>
Date: Sat, 12 Dec 2026 05:59:02 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.12-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 05:59:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252688

--===============3680245637346776737==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *valgrind* to *3.28.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-valgrind-upgrade-3.28.0-3.28.1.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 9cbe322159382a67196a6421be96479020a39e83 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 12 Dec 2026 05:37:14 +0000
Subject: [PATCH] valgrind: upgrade 3.28.0 -> 3.28.1

Release 3.28.1
~~~~~~~~~~~~~~

This point release contains various fixes and a small new feature, the
GDB target valgrind support. This point release is also the last to
ship with the experimental valgrind-di-server and the nanoMIPS/Linux
port. Both will be removed in the next major Valgrind release.

To replace the valgrind-di-server we recommend the elfutils debuginfod
server for which Valgrind contains support on the various Linux ports
since the 3.20.0 release when configured with --enable-debuginfod=yes.

The following bugs have been fixed or resolved in this point release.

380202  Assertion failure for cache line size on aarch64 (cls == 32)
398569  invalid reads reported in libarmmem memcmp when using strings
508932  mips: Fix IROps implementation
519604  Fix undeclared identifier VKI_F_ADDFILESIGS on OS X 10.8
523067  Valgrind dsymutil Command Injection via Crafted Library Path`
523068  Valgrind PDB File Search Command Injection via Crafted PE Path
527435  Add "target valgrind" wrapper
527905  fb_test_i386 fails to build on i686
528086  prctl(PR_GET_AUXV) returns the tool's auxv instead of the client's
528176  drd/tests/pth_detached3 crashes with glibc 2.43
528276  In Solaris 11.4, socketpair passed two descriptors as argument
        and not as an array of ints
528432  Path Traversal in valgrind-di-server
528534  Solaris: allow missing RW PR_LOADs in ML_(read_elf_object)
528632  Solaris: match file_buffer_malloc suppression for 64-bit libc
528741  FreeBSD: add support for sysarch 130 (AMD64_GET_GSBASE)
529369  Darwin: fix posix_spawn syscall wrapper
n-i-bz  filter_gdb: Filter switching threads with multiple digits
n-i-bz  mips64: Support Iop_CmpLE64U in the backend
n-i-bz  mips: Add missing open_tree_attr syscall definition
n-i-bz  Darwin DRD: add a couple of suppressions for 10.14
n-i-bz  Solaris DRD: add check for pthread_mutexattr_gettype
n-i-bz  FreeBSD suppression: add a couple for FreeBSD 16
n-i-bz  FreeBSD DRD: broaden fun:_Unwind_GetCFA suppression
n-i-bz  Solaris suppressions: update for getaddrinfo
n-i-bz  Solaris helgrind: make pthread_cond_timedwait wrap illumos only
n-i-bz  Fix DebugInfo storage addLoc merges
n-i-bz  arm64: Add ML_(get_CFA) support

To see details of a given bug, visit
  https://bugs.kde.org/show_bug.cgi?id=XXXXXX
where XXXXXX is the bug number as listed above.
---
 ...-configure.ac-do-not-fail-the-arm64-test-.patch |  8 ++++----
 ...figure-Drop-setting-mcpu-cortex-a8-on-arm.patch |  4 ++--
 .../0001-docs-Disable-manual-validation.patch      |  2 +-
 ...lter.c-workaround-off64_t-not-defined-in-.patch |  2 +-
 ...rop-setting-mcpu-to-cortex-a8-on-arm-arch.patch |  2 +-
 ...1-memcheck-tests-Fix-timerfd-syscall-test.patch | 10 +++++-----
 ...check-vgtests-remove-fullpath-after-flags.patch |  2 +-
 ...s-fdleak_cmsg.stderr.exp-adjust-tmp-paths.patch |  2 +-
 ...e-Rename-_sifields-to-__si_fields-on-musl.patch |  2 +-
 .../0001-tests-arm-Use-O-instead-of-O0.patch       |  2 +-
 ...grind-filter_xml_frames-do-not-filter-usr.patch |  2 +-
 ...rrect-include-directive-path-for-config.h.patch |  2 +-
 ...4-Bug-519254-arm64-decode-RETAA-and-RETAB.patch | 14 +++++++-------
 ...-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch | 14 +++++++-------
 ...upport-for-PPC-instructions-mfatbu-mfatbl.patch |  2 +-
 ...d-neon-for-targets-which-don-t-support-it.patch |  2 +-
 .../valgrind/valgrind/fixed-perl-path.patch        |  2 +-
 .../valgrind/valgrind/s390x_vec_op_t.patch         |  2 +-
 ...opriate-march-mcpu-mfpu-for-ARM-test-apps.patch |  2 +-
 ...-make-ld-XXX.so-strlen-intercept-optional.patch |  2 +-
 .../{valgrind_3.28.0.bb => valgrind_3.28.1.bb}     |  2 +-
 21 files changed, 41 insertions(+), 41 deletions(-)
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
diff --git a/meta/recipes-devtools/valgrind/valgrind/0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.patch b/meta/recipes-devtools/valgrind/valgrind/0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.patch
index a020d30ec8..2742bc06f2 100644
--- a/meta/recipes-devtools/valgrind/valgrind/0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.patch
@@ -1,4 +1,4 @@
-From 951319748b6e60615fdf12a59c6df56a25e39cdd Mon Sep 17 00:00:00 2001
+From 5ad0cc489d2a087fb4b83abc9dfee48da97102eb Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 10 Jun 2017 00:46:39 -0700
 Subject: [PATCH] sigqueue: Rename _sifields to __si_fields on musl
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
diff --git a/meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.patch b/meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.patch
index 9b4bfd2a87..098a522a68 100644
--- a/meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.patch
+++ b/meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.patch
@@ -1,4 +1,4 @@
-From dcb40da8ebf6ad6fe1ab308973c7896717f7e199 Mon Sep 17 00:00:00 2001
+From 06da457f0e0438d0fe15c8c05529efdf1257394d Mon Sep 17 00:00:00 2001
 From: Yi Fan Yu <yifan.yu@windriver.com>
 Date: Wed, 17 Mar 2021 12:16:31 -0400
 Subject: [PATCH] remove s390x_vec_op_t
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
index 94802267c8..0404ff52e2 100644
--- a/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb
+++ b/meta/recipes-devtools/valgrind/valgrind_3.28.1.bb
@@ -31,7 +31,7 @@ SRC_URI = "https://sourceware.org/pub/valgrind/valgrind-${PV}.tar.bz2 \
            file://0005-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch \
            "
 
-SRC_URI[sha256sum] = "9f7a18d128f05d3a80fea53e6953f34aad7200a425ceaee46099a8a798a7dd9c"
+SRC_URI[sha256sum] = "7e3b7a78a2a98bb66152568307c6ada34fa792f5a284d4b684b8dabae508edcb"
 UPSTREAM_CHECK_REGEX = "valgrind-(?P<pver>\d+(\.\d+)+)\.tar"
 
 COMPATIBLE_HOST = '(i.86|x86_64|arm|aarch64|mips|powerpc|powerpc64|riscv64).*-linux'
-- 
2.47.1


--===============3680245637346776737==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/valgrind/valgrind: FILELIST: added "/usr/libexec/valgrind/valgrind-vgdb.py"

--===============3680245637346776737==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="valgrind-changelog.txt"

Release 3.28.1
~~~~~~~~~~~~~~

This point release contains various fixes and a small new feature, the
GDB target valgrind support. This point release is also the last to
ship with the experimental valgrind-di-server and the nanoMIPS/Linux
port. Both will be removed in the next major Valgrind release.

To replace the valgrind-di-server we recommend the elfutils debuginfod
server for which Valgrind contains support on the various Linux ports
since the 3.20.0 release when configured with --enable-debuginfod=yes.

The following bugs have been fixed or resolved in this point release.

380202  Assertion failure for cache line size on aarch64 (cls == 32)
398569  invalid reads reported in libarmmem memcmp when using strings
508932  mips: Fix IROps implementation
519604  Fix undeclared identifier VKI_F_ADDFILESIGS on OS X 10.8
523067  Valgrind dsymutil Command Injection via Crafted Library Path`
523068  Valgrind PDB File Search Command Injection via Crafted PE Path
527435  Add "target valgrind" wrapper
527905  fb_test_i386 fails to build on i686
528086  prctl(PR_GET_AUXV) returns the tool's auxv instead of the client's
528176  drd/tests/pth_detached3 crashes with glibc 2.43
528276  In Solaris 11.4, socketpair passed two descriptors as argument
        and not as an array of ints
528432  Path Traversal in valgrind-di-server
528534  Solaris: allow missing RW PR_LOADs in ML_(read_elf_object)
528632  Solaris: match file_buffer_malloc suppression for 64-bit libc
528741  FreeBSD: add support for sysarch 130 (AMD64_GET_GSBASE)
529369  Darwin: fix posix_spawn syscall wrapper
n-i-bz  filter_gdb: Filter switching threads with multiple digits
n-i-bz  mips64: Support Iop_CmpLE64U in the backend
n-i-bz  mips: Add missing open_tree_attr syscall definition
n-i-bz  Darwin DRD: add a couple of suppressions for 10.14
n-i-bz  Solaris DRD: add check for pthread_mutexattr_gettype
n-i-bz  FreeBSD suppression: add a couple for FreeBSD 16
n-i-bz  FreeBSD DRD: broaden fun:_Unwind_GetCFA suppression
n-i-bz  Solaris suppressions: update for getaddrinfo
n-i-bz  Solaris helgrind: make pthread_cond_timedwait wrap illumos only
n-i-bz  Fix DebugInfo storage addLoc merges
n-i-bz  arm64: Add ML_(get_CFA) support

To see details of a given bug, visit
  https://bugs.kde.org/show_bug.cgi?id=XXXXXX
where XXXXXX is the bug number as listed above.

--===============3680245637346776737==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/valgrind: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind: SRC_URI changed from "https://sourceware.org/pub/valgrind/valgrind-3.28.0.tar.bz2 file://fixed-perl-path.patch file://Added-support-for-PPC-instructions-mfatbu-mfatbl.patch file://use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch file://avoid-neon-for-targets-which-don-t-support-it.patch file://0001-configure-Drop-setting-mcpu-cortex-a8-on-arm.patch file://valgrind-make-ld-XXX.so-strlen-intercept-optional.patch file://0001-makefiles-Drop-setting-mcpu-to-cortex-a8-on-arm-arch.patch file://0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.patch file://0003-correct-include-directive-path-for-config.h.patch file://0001-valgrind-filter_xml_frames-do-not-filter-usr.patch file://0001-memcheck-vgtests-remove-fullpath-after-flags.patch file://s390x_vec_op_t.patch file://0001-none-tests-fdleak_cmsg.stderr.exp-adjust-tmp-paths.patch file://0001-memcheck-tests-Fix-timerfd-syscall-test.patch file://0001-docs-Disable-manual-validation.patch file://
 0001-tests-arm-Use-O-instead-of-O0.patch file://0001-getdents_filter.c-workaround-off64_t-not-defined-in-.patch file://0001-Bug-5277723-configure.ac-do-not-fail-the-arm64-test-.patch file://0004-Bug-519254-arm64-decode-RETAA-and-RETAB.patch file://0005-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch" to "https://sourceware.org/pub/valgrind/valgrind-3.28.1.tar.bz2 file://fixed-perl-path.patch file://Added-support-for-PPC-instructions-mfatbu-mfatbl.patch file://use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch file://avoid-neon-for-targets-which-don-t-support-it.patch file://0001-configure-Drop-setting-mcpu-cortex-a8-on-arm.patch file://valgrind-make-ld-XXX.so-strlen-intercept-optional.patch file://0001-makefiles-Drop-setting-mcpu-to-cortex-a8-on-arm-arch.patch file://0001-sigqueue-Rename-_sifields-to-__si_fields-on-musl.patch file://0003-correct-include-directive-path-for-config.h.patch file://0001-valgrind-filter_xml_frames-do-not-filter-usr.patch file://0001-memcheck-vgtests-r
 emove-fullpath-after-flags.patch file://s390x_vec_op_t.patch file://0001-none-tests-fdleak_cmsg.stderr.exp-adjust-tmp-paths.patch file://0001-memcheck-tests-Fix-timerfd-syscall-test.patch file://0001-docs-Disable-manual-validation.patch file://0001-tests-arm-Use-O-instead-of-O0.patch file://0001-getdents_filter.c-workaround-off64_t-not-defined-in-.patch file://0001-Bug-5277723-configure.ac-do-not-fail-the-arm64-test-.patch file://0004-Bug-519254-arm64-decode-RETAA-and-RETAB.patch file://0005-Bug-519254-arm64-decode-STLUR-and-LDAPUR.patch"
packages/x86-64-v3-poky-linux/valgrind/valgrind-cachegrind: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-cachegrind: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind-callgrind: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-callgrind: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind-dbg: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-dbg: PKGSIZE changed from 111692984 to 111717368 (+0%)
packages/x86-64-v3-poky-linux/valgrind/valgrind-dbg: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind-dev: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-dev: PKGSIZE changed from 2391328 to 2392617 (+0%)
packages/x86-64-v3-poky-linux/valgrind/valgrind-dev: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind-doc: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-doc: PKGSIZE changed from 20507164 to 20505906 (-0%)
packages/x86-64-v3-poky-linux/valgrind/valgrind-doc: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind-locale: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-locale: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind-massif: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-massif: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind-src: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-src: PKGSIZE changed from 24330456 to 24336331 (+0%)
packages/x86-64-v3-poky-linux/valgrind/valgrind-src: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind-src: FILELIST: directory renamed /usr/src/debug/valgrind/3.28.0/include/vki -> /usr/src/debug/valgrind/3.28.1/include/vki, directory renamed /usr/src/debug/valgrind/3.28.0/VEX/priv -> /usr/src/debug/valgrind/3.28.1/VEX/priv, directory renamed /usr/src/debug/valgrind/3.28.0/exp-bbv -> /usr/src/debug/valgrind/3.28.1/exp-bbv, directory renamed /usr/src/debug/valgrind/3.28.0/lackey -> /usr/src/debug/valgrind/3.28.1/lackey, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_debuginfo -> /usr/src/debug/valgrind/3.28.1/coregrind/m_debuginfo, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind -> /usr/src/debug/valgrind/3.28.1/coregrind, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_sigframe -> /usr/src/debug/valgrind/3.28.1/coregrind/m_sigframe, directory renamed /usr/src/debug/valgrind/3.28.0/VEX/pub -> /usr/src/debug/valgrind/3.28.1/VEX/pub, directory renamed /usr/src/debug/valgrind/3.28.0/helgrind -> /usr/src
 /debug/valgrind/3.28.1/helgrind, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_extension -> /usr/src/debug/valgrind/3.28.1/coregrind/m_extension, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_dispatch -> /usr/src/debug/valgrind/3.28.1/coregrind/m_dispatch, directory renamed /usr/src/debug/valgrind/3.28.0/cachegrind -> /usr/src/debug/valgrind/3.28.1/cachegrind, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_aspacemgr -> /usr/src/debug/valgrind/3.28.1/coregrind/m_aspacemgr, directory renamed /usr/src/debug/valgrind/3.28.0/none -> /usr/src/debug/valgrind/3.28.1/none, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_scheduler -> /usr/src/debug/valgrind/3.28.1/coregrind/m_scheduler, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_syswrap -> /usr/src/debug/valgrind/3.28.1/coregrind/m_syswrap, directory renamed /usr/src/debug/valgrind/3.28.0/shared -> /usr/src/debug/valgrind/3.28.1/shared, directory renamed /usr/src/debug
 /valgrind/3.28.0/memcheck -> /usr/src/debug/valgrind/3.28.1/memcheck, directory renamed /usr/src/debug/valgrind/3.28.0/massif -> /usr/src/debug/valgrind/3.28.1/massif, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_demangle -> /usr/src/debug/valgrind/3.28.1/coregrind/m_demangle, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_ume -> /usr/src/debug/valgrind/3.28.1/coregrind/m_ume, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_initimg -> /usr/src/debug/valgrind/3.28.1/coregrind/m_initimg, directory renamed /usr/src/debug/valgrind/3.28.0/dhat -> /usr/src/debug/valgrind/3.28.1/dhat, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_replacemalloc -> /usr/src/debug/valgrind/3.28.1/coregrind/m_replacemalloc, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_gdbserver -> /usr/src/debug/valgrind/3.28.1/coregrind/m_gdbserver, directory renamed /usr/src/debug/valgrind/3.28.0/drd -> /usr/src/debug/valgrind/3.28.1/drd, directory ren
 amed /usr/src/debug/valgrind/3.28.0/VEX/priv/objdump -> /usr/src/debug/valgrind/3.28.1/VEX/priv/objdump, directory renamed /usr/src/debug/valgrind/3.28.0/callgrind -> /usr/src/debug/valgrind/3.28.1/callgrind, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_gdbserver/gdb -> /usr/src/debug/valgrind/3.28.1/coregrind/m_gdbserver/gdb, directory renamed /usr/src/debug/valgrind/3.28.0/auxprogs -> /usr/src/debug/valgrind/3.28.1/auxprogs, directory renamed /usr/src/debug/valgrind/3.28.0/coregrind/m_coredump -> /usr/src/debug/valgrind/3.28.1/coregrind/m_coredump, directory renamed /usr/src/debug/valgrind/3.28.0/include -> /usr/src/debug/valgrind/3.28.1/include
packages/x86-64-v3-poky-linux/valgrind/valgrind-staticdev: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind-staticdev: PKGSIZE changed from 48921694 to 48928894 (+0%)
packages/x86-64-v3-poky-linux/valgrind/valgrind-staticdev: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind: PKGV changed from 3.28.0 [default] to 3.28.1 [default]
packages/x86-64-v3-poky-linux/valgrind/valgrind: PKGSIZE changed from 28511900 to 28529840 (+0%)
packages/x86-64-v3-poky-linux/valgrind/valgrind: PV changed from "3.28.0" to "3.28.1"
packages/x86-64-v3-poky-linux/valgrind/valgrind: FILELIST: added "/usr/libexec/valgrind/valgrind-vgdb.py"

--===============3680245637346776737==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-valgrind-upgrade-3.28.0-3.28.1.patch"

RnJvbSA5Y2JlMzIyMTU5MzgyYTY3MTk2YTY0MjFiZTk2NDc5MDIwYTM5ZTgzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTIgRGVjIDIwMjYgMDU6Mzc6MTQgKzAwMDAKU3ViamVjdDogW1BBVENIXSB2
YWxncmluZDogdXBncmFkZSAzLjI4LjAgLT4gMy4yOC4xCgpSZWxlYXNlIDMuMjguMQp+fn5+fn5+
fn5+fn5+fgoKVGhpcyBwb2ludCByZWxlYXNlIGNvbnRhaW5zIHZhcmlvdXMgZml4ZXMgYW5kIGEg
c21hbGwgbmV3IGZlYXR1cmUsIHRoZQpHREIgdGFyZ2V0IHZhbGdyaW5kIHN1cHBvcnQuIFRoaXMg
cG9pbnQgcmVsZWFzZSBpcyBhbHNvIHRoZSBsYXN0IHRvCnNoaXAgd2l0aCB0aGUgZXhwZXJpbWVu
dGFsIHZhbGdyaW5kLWRpLXNlcnZlciBhbmQgdGhlIG5hbm9NSVBTL0xpbnV4CnBvcnQuIEJvdGgg
d2lsbCBiZSByZW1vdmVkIGluIHRoZSBuZXh0IG1ham9yIFZhbGdyaW5kIHJlbGVhc2UuCgpUbyBy
ZXBsYWNlIHRoZSB2YWxncmluZC1kaS1zZXJ2ZXIgd2UgcmVjb21tZW5kIHRoZSBlbGZ1dGlscyBk
ZWJ1Z2luZm9kCnNlcnZlciBmb3Igd2hpY2ggVmFsZ3JpbmQgY29udGFpbnMgc3VwcG9ydCBvbiB0
aGUgdmFyaW91cyBMaW51eCBwb3J0cwpzaW5jZSB0aGUgMy4yMC4wIHJlbGVhc2Ugd2hlbiBjb25m
aWd1cmVkIHdpdGggLS1lbmFibGUtZGVidWdpbmZvZD15ZXMuCgpUaGUgZm9sbG93aW5nIGJ1Z3Mg
aGF2ZSBiZWVuIGZpeGVkIG9yIHJlc29sdmVkIGluIHRoaXMgcG9pbnQgcmVsZWFzZS4KCjM4MDIw
MiAgQXNzZXJ0aW9uIGZhaWx1cmUgZm9yIGNhY2hlIGxpbmUgc2l6ZSBvbiBhYXJjaDY0IChjbHMg
PT0gMzIpCjM5ODU2OSAgaW52YWxpZCByZWFkcyByZXBvcnRlZCBpbiBsaWJhcm1tZW0gbWVtY21w
IHdoZW4gdXNpbmcgc3RyaW5ncwo1MDg5MzIgIG1pcHM6IEZpeCBJUk9wcyBpbXBsZW1lbnRhdGlv
bgo1MTk2MDQgIEZpeCB1bmRlY2xhcmVkIGlkZW50aWZpZXIgVktJX0ZfQURERklMRVNJR1Mgb24g
T1MgWCAxMC44CjUyMzA2NyAgVmFsZ3JpbmQgZHN5bXV0aWwgQ29tbWFuZCBJbmplY3Rpb24gdmlh
IENyYWZ0ZWQgTGlicmFyeSBQYXRoYAo1MjMwNjggIFZhbGdyaW5kIFBEQiBGaWxlIFNlYXJjaCBD
b21tYW5kIEluamVjdGlvbiB2aWEgQ3JhZnRlZCBQRSBQYXRoCjUyNzQzNSAgQWRkICJ0YXJnZXQg
dmFsZ3JpbmQiIHdyYXBwZXIKNTI3OTA1ICBmYl90ZXN0X2kzODYgZmFpbHMgdG8gYnVpbGQgb24g
aTY4Ngo1MjgwODYgIHByY3RsKFBSX0dFVF9BVVhWKSByZXR1cm5zIHRoZSB0b29sJ3MgYXV4diBp
bnN0ZWFkIG9mIHRoZSBjbGllbnQncwo1MjgxNzYgIGRyZC90ZXN0cy9wdGhfZGV0YWNoZWQzIGNy
YXNoZXMgd2l0aCBnbGliYyAyLjQzCjUyODI3NiAgSW4gU29sYXJpcyAxMS40LCBzb2NrZXRwYWly
IHBhc3NlZCB0d28gZGVzY3JpcHRvcnMgYXMgYXJndW1lbnQKICAgICAgICBhbmQgbm90IGFzIGFu
IGFycmF5IG9mIGludHMKNTI4NDMyICBQYXRoIFRyYXZlcnNhbCBpbiB2YWxncmluZC1kaS1zZXJ2
ZXIKNTI4NTM0ICBTb2xhcmlzOiBhbGxvdyBtaXNzaW5nIFJXIFBSX0xPQURzIGluIE1MXyhyZWFk
X2VsZl9vYmplY3QpCjUyODYzMiAgU29sYXJpczogbWF0Y2ggZmlsZV9idWZmZXJfbWFsbG9jIHN1
cHByZXNzaW9uIGZvciA2NC1iaXQgbGliYwo1Mjg3NDEgIEZyZWVCU0Q6IGFkZCBzdXBwb3J0IGZv
ciBzeXNhcmNoIDEzMCAoQU1ENjRfR0VUX0dTQkFTRSkKNTI5MzY5ICBEYXJ3aW46IGZpeCBwb3Np
eF9zcGF3biBzeXNjYWxsIHdyYXBwZXIKbi1pLWJ6ICBmaWx0ZXJfZ2RiOiBGaWx0ZXIgc3dpdGNo
aW5nIHRocmVhZHMgd2l0aCBtdWx0aXBsZSBkaWdpdHMKbi1pLWJ6ICBtaXBzNjQ6IFN1cHBvcnQg
SW9wX0NtcExFNjRVIGluIHRoZSBiYWNrZW5kCm4taS1ieiAgbWlwczogQWRkIG1pc3Npbmcgb3Bl
bl90cmVlX2F0dHIgc3lzY2FsbCBkZWZpbml0aW9uCm4taS1ieiAgRGFyd2luIERSRDogYWRkIGEg
Y291cGxlIG9mIHN1cHByZXNzaW9ucyBmb3IgMTAuMTQKbi1pLWJ6ICBTb2xhcmlzIERSRDogYWRk
IGNoZWNrIGZvciBwdGhyZWFkX211dGV4YXR0cl9nZXR0eXBlCm4taS1ieiAgRnJlZUJTRCBzdXBw
cmVzc2lvbjogYWRkIGEgY291cGxlIGZvciBGcmVlQlNEIDE2Cm4taS1ieiAgRnJlZUJTRCBEUkQ6
IGJyb2FkZW4gZnVuOl9VbndpbmRfR2V0Q0ZBIHN1cHByZXNzaW9uCm4taS1ieiAgU29sYXJpcyBz
dXBwcmVzc2lvbnM6IHVwZGF0ZSBmb3IgZ2V0YWRkcmluZm8Kbi1pLWJ6ICBTb2xhcmlzIGhlbGdy
aW5kOiBtYWtlIHB0aHJlYWRfY29uZF90aW1lZHdhaXQgd3JhcCBpbGx1bW9zIG9ubHkKbi1pLWJ6
ICBGaXggRGVidWdJbmZvIHN0b3JhZ2UgYWRkTG9jIG1lcmdlcwpuLWktYnogIGFybTY0OiBBZGQg
TUxfKGdldF9DRkEpIHN1cHBvcnQKClRvIHNlZSBkZXRhaWxzIG9mIGEgZ2l2ZW4gYnVnLCB2aXNp
dAogIGh0dHBzOi8vYnVncy5rZGUub3JnL3Nob3dfYnVnLmNnaT9pZD1YWFhYWFgKd2hlcmUgWFhY
WFhYIGlzIHRoZSBidWcgbnVtYmVyIGFzIGxpc3RlZCBhYm92ZS4KLS0tCiAuLi4tY29uZmlndXJl
LmFjLWRvLW5vdC1mYWlsLXRoZS1hcm02NC10ZXN0LS5wYXRjaCB8ICA4ICsrKystLS0tCiAuLi5m
aWd1cmUtRHJvcC1zZXR0aW5nLW1jcHUtY29ydGV4LWE4LW9uLWFybS5wYXRjaCB8ICA0ICsrLS0K
IC4uLi8wMDAxLWRvY3MtRGlzYWJsZS1tYW51YWwtdmFsaWRhdGlvbi5wYXRjaCAgICAgIHwgIDIg
Ky0KIC4uLmx0ZXIuYy13b3JrYXJvdW5kLW9mZjY0X3Qtbm90LWRlZmluZWQtaW4tLnBhdGNoIHwg
IDIgKy0KIC4uLnJvcC1zZXR0aW5nLW1jcHUtdG8tY29ydGV4LWE4LW9uLWFybS1hcmNoLnBhdGNo
IHwgIDIgKy0KIC4uLjEtbWVtY2hlY2stdGVzdHMtRml4LXRpbWVyZmQtc3lzY2FsbC10ZXN0LnBh
dGNoIHwgMTAgKysrKystLS0tLQogLi4uY2hlY2stdmd0ZXN0cy1yZW1vdmUtZnVsbHBhdGgtYWZ0
ZXItZmxhZ3MucGF0Y2ggfCAgMiArLQogLi4ucy1mZGxlYWtfY21zZy5zdGRlcnIuZXhwLWFkanVz
dC10bXAtcGF0aHMucGF0Y2ggfCAgMiArLQogLi4uZS1SZW5hbWUtX3NpZmllbGRzLXRvLV9fc2lf
ZmllbGRzLW9uLW11c2wucGF0Y2ggfCAgMiArLQogLi4uLzAwMDEtdGVzdHMtYXJtLVVzZS1PLWlu
c3RlYWQtb2YtTzAucGF0Y2ggICAgICAgfCAgMiArLQogLi4uZ3JpbmQtZmlsdGVyX3htbF9mcmFt
ZXMtZG8tbm90LWZpbHRlci11c3IucGF0Y2ggfCAgMiArLQogLi4ucnJlY3QtaW5jbHVkZS1kaXJl
Y3RpdmUtcGF0aC1mb3ItY29uZmlnLmgucGF0Y2ggfCAgMiArLQogLi4uNC1CdWctNTE5MjU0LWFy
bTY0LWRlY29kZS1SRVRBQS1hbmQtUkVUQUIucGF0Y2ggfCAxNCArKysrKysrLS0tLS0tLQogLi4u
LUJ1Zy01MTkyNTQtYXJtNjQtZGVjb2RlLVNUTFVSLWFuZC1MREFQVVIucGF0Y2ggfCAxNCArKysr
KysrLS0tLS0tLQogLi4udXBwb3J0LWZvci1QUEMtaW5zdHJ1Y3Rpb25zLW1mYXRidS1tZmF0Ymwu
cGF0Y2ggfCAgMiArLQogLi4uZC1uZW9uLWZvci10YXJnZXRzLXdoaWNoLWRvbi10LXN1cHBvcnQt
aXQucGF0Y2ggfCAgMiArLQogLi4uL3ZhbGdyaW5kL3ZhbGdyaW5kL2ZpeGVkLXBlcmwtcGF0aC5w
YXRjaCAgICAgICAgfCAgMiArLQogLi4uL3ZhbGdyaW5kL3ZhbGdyaW5kL3MzOTB4X3ZlY19vcF90
LnBhdGNoICAgICAgICAgfCAgMiArLQogLi4ub3ByaWF0ZS1tYXJjaC1tY3B1LW1mcHUtZm9yLUFS
TS10ZXN0LWFwcHMucGF0Y2ggfCAgMiArLQogLi4uLW1ha2UtbGQtWFhYLnNvLXN0cmxlbi1pbnRl
cmNlcHQtb3B0aW9uYWwucGF0Y2ggfCAgMiArLQogLi4uL3t2YWxncmluZF8zLjI4LjAuYmIgPT4g
dmFsZ3JpbmRfMy4yOC4xLmJifSAgICAgfCAgMiArLQogMjEgZmlsZXMgY2hhbmdlZCwgNDEgaW5z
ZXJ0aW9ucygrKSwgNDEgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3ZhbGdyaW5kL3t2YWxncmluZF8zLjI4LjAuYmIgPT4gdmFsZ3JpbmRfMy4yOC4xLmJifSAoOTgl
KQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC8w
MDAxLUJ1Zy01Mjc3NzIzLWNvbmZpZ3VyZS5hYy1kby1ub3QtZmFpbC10aGUtYXJtNjQtdGVzdC0u
cGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS1CdWct
NTI3NzcyMy1jb25maWd1cmUuYWMtZG8tbm90LWZhaWwtdGhlLWFybTY0LXRlc3QtLnBhdGNoCmlu
ZGV4IDAxY2M2ZWVjNGMuLjVhMWVjMGU3ZTAgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0
b29scy92YWxncmluZC92YWxncmluZC8wMDAxLUJ1Zy01Mjc3NzIzLWNvbmZpZ3VyZS5hYy1kby1u
b3QtZmFpbC10aGUtYXJtNjQtdGVzdC0ucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDEtQnVnLTUyNzc3MjMtY29uZmlndXJlLmFjLWRvLW5vdC1m
YWlsLXRoZS1hcm02NC10ZXN0LS5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gYzQwY2U1NWIw
MmI4OWIzMWEwYmVkOWUwZDI1ODZiZTgwNjgxZGU2NCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
K0Zyb20gZjU3Y2NiODE3ZjZlYTM2YmUyODUxYTg2NWNkNmUwYTA2MTVkODBjNyBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKIEZyb206IFJ1ZGkgSGVpdGJhdW0gPHJ1ZGlAaGVpdGJhdW0uY29tPgog
RGF0ZTogU2F0LCAyNCBPY3QgMjAyNiAxMjowMDowMCArMTEwMAogU3ViamVjdDogW1BBVENIXSBC
dWcgNTI3NzcyMyAtIGNvbmZpZ3VyZS5hYzogZG8gbm90IGZhaWwgdGhlIGFybTY0IHRlc3QgcHJv
YmVzCkBAIC0yNCwxMCArMjQsMTAgQEAgU2lnbmVkLW9mZi1ieTogSmFpcGF1bCBDaGVlcm5hbSA8
amFpcGF1bC5jaGVlcm5hbUBlc3QudGVjaD4KICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25z
KCspCiAKIGRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKLWluZGV4IDYw
YzM4NjFkYS4uYzFkYmNiYWI3IDEwMDY0NAoraW5kZXggMTczM2E4OS4uZGQwYjExZSAxMDA2NDQK
IC0tLSBhL2NvbmZpZ3VyZS5hYwogKysrIGIvY29uZmlndXJlLmFjCi1AQCAtNDE0NCw2ICs0MTQ0
LDkgQEAgQUNfTVNHX1JFU1VMVChbeWVzXSkKK0BAIC00MTY0LDYgKzQxNjQsOSBAQCBBQ19NU0df
UkVTVUxUKFt5ZXNdKQogIF0sIFsKICBhY19oYXZlX2FybXY4Ml9kb3Rwcm9kX2ZlYXR1cmU9bm8K
ICBBQ19NU0dfUkVTVUxUKFtub10pCkBAIC0zNyw3ICszNyw3IEBAIGluZGV4IDYwYzM4NjFkYS4u
YzFkYmNiYWI3IDEwMDY0NAogIF0pCiAgQ0ZMQUdTPSIkc2F2ZV9DRkxBR1MiCiAgCi1AQCAtNDE2
NCw2ICs0MTY3LDkgQEAgQUNfTVNHX1JFU1VMVChbeWVzXSkKK0BAIC00MTg0LDYgKzQxODcsOSBA
QCBBQ19NU0dfUkVTVUxUKFt5ZXNdKQogIF0sIFsKICBhY19oYXZlX2FybXY4X2NyeXB0bz1ubwog
IEFDX01TR19SRVNVTFQoW25vXSkKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy92
YWxncmluZC92YWxncmluZC8wMDAxLWNvbmZpZ3VyZS1Ecm9wLXNldHRpbmctbWNwdS1jb3J0ZXgt
YTgtb24tYXJtLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5k
LzAwMDEtY29uZmlndXJlLURyb3Atc2V0dGluZy1tY3B1LWNvcnRleC1hOC1vbi1hcm0ucGF0Y2gK
aW5kZXggMTA1YTJjMzk5NS4uYjM3M2MxOWRmOCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDEtY29uZmlndXJlLURyb3Atc2V0dGluZy1tY3B1
LWNvcnRleC1hOC1vbi1hcm0ucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdy
aW5kL3ZhbGdyaW5kLzAwMDEtY29uZmlndXJlLURyb3Atc2V0dGluZy1tY3B1LWNvcnRleC1hOC1v
bi1hcm0ucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIGQ4ZWJjNzMxNjY0OGFkNTg4MGVmOTFj
NThmZjg4YTIxYmJmMzNhM2IgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDhjNTI1ZjQ5
NDg3N2I0NTNjNGFlMTkzYjdjOGZlMDYyZjA4NmE2YjYgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAx
CiBGcm9tOiBLaGVtIFJhaiA8cmFqLmtoZW1AZ21haWwuY29tPgogRGF0ZTogRnJpLCAxMCBNYXkg
MjAyNCAxNjoyNzozNCAtMDcwMAogU3ViamVjdDogW1BBVENIXSBjb25maWd1cmU6IERyb3Agc2V0
dGluZyBtY3B1PWNvcnRleC1hOCBvbiBhcm0KQEAgLTE2LDcgKzE2LDcgQEAgU2lnbmVkLW9mZi1i
eTogS2hlbSBSYWogPHJhai5raGVtQGdtYWlsLmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNl
cnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIv
Y29uZmlndXJlLmFjCi1pbmRleCA2MGMzODYxLi5mY2ZlOGUyIDEwMDY0NAoraW5kZXggOTM0NDdk
Ni4uNDdiNDcxYyAxMDA2NDQKIC0tLSBhL2NvbmZpZ3VyZS5hYwogKysrIGIvY29uZmlndXJlLmFj
CiBAQCAtMzA5LDEzICszMDksMTMgQEAgY2FzZSAiJHtob3N0X2NwdX0iIGluCmRpZmYgLS1naXQg
YS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS1kb2NzLURpc2Fi
bGUtbWFudWFsLXZhbGlkYXRpb24ucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3Jp
bmQvdmFsZ3JpbmQvMDAwMS1kb2NzLURpc2FibGUtbWFudWFsLXZhbGlkYXRpb24ucGF0Y2gKaW5k
ZXggMDExMWQ1NzA4ZS4uMjY0YTExMWM3ZSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDEtZG9jcy1EaXNhYmxlLW1hbnVhbC12YWxpZGF0aW9u
LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC8wMDAx
LWRvY3MtRGlzYWJsZS1tYW51YWwtdmFsaWRhdGlvbi5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZy
b20gYjVmMDgwZmFjOTlhMDYwZmY1YmJkOTdlZTZjODRlOGI5MmE1NzM2NSBNb24gU2VwIDE3IDAw
OjAwOjAwIDIwMDEKK0Zyb20gMzM4M2Y2OGY2ODFjOTc1ZGI4ZDNiZjI5MzA4ZWRhZmM1YjU2N2Mx
NiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEtoZW0gUmFqIDxyYWoua2hlbUBnbWFp
bC5jb20+CiBEYXRlOiBUaHUsIDEzIEphbiAyMDIyIDE4OjI2OjAyIC0wODAwCiBTdWJqZWN0OiBb
UEFUQ0hdIGRvY3M6IERpc2FibGUgbWFudWFsIHZhbGlkYXRpb24KZGlmZiAtLWdpdCBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC8wMDAxLWdldGRlbnRzX2ZpbHRlci5j
LXdvcmthcm91bmQtb2ZmNjRfdC1ub3QtZGVmaW5lZC1pbi0ucGF0Y2ggYi9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS1nZXRkZW50c19maWx0ZXIuYy13b3JrYXJv
dW5kLW9mZjY0X3Qtbm90LWRlZmluZWQtaW4tLnBhdGNoCmluZGV4IDk4ODlhMDZjNjIuLjhjMDA0
YmMzY2EgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmlu
ZC8wMDAxLWdldGRlbnRzX2ZpbHRlci5jLXdvcmthcm91bmQtb2ZmNjRfdC1ub3QtZGVmaW5lZC1p
bi0ucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAw
MDEtZ2V0ZGVudHNfZmlsdGVyLmMtd29ya2Fyb3VuZC1vZmY2NF90LW5vdC1kZWZpbmVkLWluLS5w
YXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMjg2Zjg2YTMzMGVmYzBkMzhiYjYwY2M0N2U5MTYz
Y2MyNzgzZjMxMCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gYTNlYTIyYTEwN2IxYzc1
NmYyZjUyNjYzODI0NTE2Zjk4MTA1MzQxMyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206
IEFseXNzYSBSb3NzIDxoaUBhbHlzc2EuaXM+CiBEYXRlOiBTdW4sIDIgTm92IDIwMjUgMTY6NDM6
NDcgKzAxMDAKIFN1YmplY3Q6IFtQQVRDSF0gQXZvaWQgR2xpYmMtc3BlY2lmaWMgaW5vNjRfdC9v
ZmY2NF90CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3Jp
bmQvMDAwMS1tYWtlZmlsZXMtRHJvcC1zZXR0aW5nLW1jcHUtdG8tY29ydGV4LWE4LW9uLWFybS1h
cmNoLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDEt
bWFrZWZpbGVzLURyb3Atc2V0dGluZy1tY3B1LXRvLWNvcnRleC1hOC1vbi1hcm0tYXJjaC5wYXRj
aAppbmRleCA4NjZkZWUzMTY1Li4zNDIzZGIyNDFkIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS1tYWtlZmlsZXMtRHJvcC1zZXR0aW5nLW1j
cHUtdG8tY29ydGV4LWE4LW9uLWFybS1hcmNoLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0
b29scy92YWxncmluZC92YWxncmluZC8wMDAxLW1ha2VmaWxlcy1Ecm9wLXNldHRpbmctbWNwdS10
by1jb3J0ZXgtYTgtb24tYXJtLWFyY2gucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDk1ZjBh
ZmRlMjQ0MTc4ODIxODQ3MDMwZWEzZWZkMTk5NmM5ZjkxNDIgTW9uIFNlcCAxNyAwMDowMDowMCAy
MDAxCitGcm9tIDEzZmJhZDdhYzNmNTFjMDY3NGE1Y2ZhYzUxZTJiMmM0NWQ3ZjkwYTEgTW9uIFNl
cCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBLaGVtIFJhaiA8cmFqLmtoZW1AZ21haWwuY29tPgog
RGF0ZTogVGh1LCAyMCBBcHIgMjAxNyAxMDoxMToxNiAtMDcwMAogU3ViamVjdDogW1BBVENIXSBt
YWtlZmlsZXM6IERyb3Agc2V0dGluZyAtbWNwdSB0byBjb3J0ZXgtYTggb24gYXJtCmRpZmYgLS1n
aXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS1tZW1jaGVj
ay10ZXN0cy1GaXgtdGltZXJmZC1zeXNjYWxsLXRlc3QucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS1tZW1jaGVjay10ZXN0cy1GaXgtdGltZXJmZC1z
eXNjYWxsLXRlc3QucGF0Y2gKaW5kZXggZTM2MmFlNmY4OC4uY2IzNjEwNTgwZiAxMDA2NDQKLS0t
IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDEtbWVtY2hlY2st
dGVzdHMtRml4LXRpbWVyZmQtc3lzY2FsbC10ZXN0LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1k
ZXZ0b29scy92YWxncmluZC92YWxncmluZC8wMDAxLW1lbWNoZWNrLXRlc3RzLUZpeC10aW1lcmZk
LXN5c2NhbGwtdGVzdC5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gNzY3NmE3MzcxNjBkZGQ0
NTBiMmQyMmY3Zjk2ZDdmNDQ1YzY1Y2FiYiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20g
NTg3NzM3N2NhZTMyMTQxNmQxZjEwMTJkMmQ0ZGYwNTgwNWU3NzBiNSBNb24gU2VwIDE3IDAwOjAw
OjAwIDIwMDEKIEZyb206IEtoZW0gUmFqIDxyYWoua2hlbUBnbWFpbC5jb20+CiBEYXRlOiBNb24s
IDkgTWFyIDIwMjAgMTY6MzA6MTkgLTA3MDAKIFN1YmplY3Q6IFtQQVRDSF0gbWVtY2hlY2svdGVz
dHM6IEZpeCB0aW1lcmZkIHN5c2NhbGwgdGVzdApAQCAtMTYsMTAgKzE2LDEwIEBAIFNpZ25lZC1v
ZmYtYnk6IEtoZW0gUmFqIDxyYWoua2hlbUBnbWFpbC5jb20+CiAgMyBmaWxlcyBjaGFuZ2VkLCAx
NSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0IGEvY29uZmlnLmgu
aW4gYi9jb25maWcuaC5pbgotaW5kZXggN2RiNzFlOC4uODgwMGZjOSAxMDA2NDQKK2luZGV4IGNl
MmE5ODUuLjUzNmE3YTIgMTAwNjQ0CiAtLS0gYS9jb25maWcuaC5pbgogKysrIGIvY29uZmlnLmgu
aW4KLUBAIC00NDIsNiArNDQyLDkgQEAKK0BAIC00NDUsNiArNDQ1LDkgQEAKICAvKiBEZWZpbmUg
dG8gMSBpZiB5b3UgaGF2ZSB0aGUgPHN5cy9zeXNudmwuaD4gaGVhZGVyIGZpbGUuICovCiAgI3Vu
ZGVmIEhBVkVfU1lTX1NZU05WTF9ICiAgCkBAIC0zMCwxMCArMzAsMTAgQEAgaW5kZXggN2RiNzFl
OC4uODgwMGZjOSAxMDA2NDQKICAjdW5kZWYgSEFWRV9TWVNfVElNRV9ICiAgCiBkaWZmIC0tZ2l0
IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCi1pbmRleCBmY2ZlOGUyLi4zM2FjY2E2IDEw
MDY0NAoraW5kZXggNDdiNDcxYy4uMTczM2E4OSAxMDA2NDQKIC0tLSBhL2NvbmZpZ3VyZS5hYwog
KysrIGIvY29uZmlndXJlLmFjCi1AQCAtNTMzNCw2ICs1MzM0LDcgQEAgQUNfQ0hFQ0tfSEVBREVS
UyhbICAgICAgIFwKK0BAIC01MzcwLDYgKzUzNzAsNyBAQCBBQ19DSEVDS19IRUFERVJTKFsgICAg
ICAgXAogICAgICAgICAgc3lzL3N5c2NhbGwuaCAgICBcCiAgICAgICAgICBzeXMvc3lzbnZsLmgg
ICAgIFwKICAgICAgICAgIHN5cy90aW1lLmggICAgICAgXApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDEtbWVtY2hlY2stdmd0ZXN0cy1yZW1v
dmUtZnVsbHBhdGgtYWZ0ZXItZmxhZ3MucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFs
Z3JpbmQvdmFsZ3JpbmQvMDAwMS1tZW1jaGVjay12Z3Rlc3RzLXJlbW92ZS1mdWxscGF0aC1hZnRl
ci1mbGFncy5wYXRjaAppbmRleCAzZDZmODBjNmMyLi44YThmZTljODQ3IDEwMDY0NAotLS0gYS9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS1tZW1jaGVjay12Z3Rl
c3RzLXJlbW92ZS1mdWxscGF0aC1hZnRlci1mbGFncy5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS1tZW1jaGVjay12Z3Rlc3RzLXJlbW92ZS1m
dWxscGF0aC1hZnRlci1mbGFncy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMmViZDM2ZDEx
OTBiYjE2ZmY1MzdhYjIxODk4MDJjMDI1ODAzYjExNiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
K0Zyb20gY2ZiYmQ2OGQxMmZlZjgyODZhODI4MDM5MTAzMTkyMDMzYTEzZmJkNiBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKIEZyb206IFN0YWN5IEdhaWtvdmFpYSA8U3RhY3kuR2Fpa292YWlhQHdp
bmRyaXZlci5jb20+CiBEYXRlOiBXZWQsIDE2IFNlcCAyMDIwIDEzOjQ1OjA3IC0wNDAwCiBTdWJq
ZWN0OiBbUEFUQ0hdIG1lbWNoZWNrIHZndGVzdHMgcmVtb3ZlIGZ1bGxwYXRoLWFmdGVyIGZsYWdz
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAw
MS1ub25lLXRlc3RzLWZkbGVha19jbXNnLnN0ZGVyci5leHAtYWRqdXN0LXRtcC1wYXRocy5wYXRj
aCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC8wMDAxLW5vbmUtdGVz
dHMtZmRsZWFrX2Ntc2cuc3RkZXJyLmV4cC1hZGp1c3QtdG1wLXBhdGhzLnBhdGNoCmluZGV4IDll
MmYxNzkyNTIuLjgxZGQwMWNmNTIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy92
YWxncmluZC92YWxncmluZC8wMDAxLW5vbmUtdGVzdHMtZmRsZWFrX2Ntc2cuc3RkZXJyLmV4cC1h
ZGp1c3QtdG1wLXBhdGhzLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmlu
ZC92YWxncmluZC8wMDAxLW5vbmUtdGVzdHMtZmRsZWFrX2Ntc2cuc3RkZXJyLmV4cC1hZGp1c3Qt
dG1wLXBhdGhzLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBlMGVmZWQxNzE0NzgyOTBmMDZh
MTg2YjgwOWI0ZGUxZDMwYjY5MDM1IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA4MDdi
MWJmNDY2M2M3MGJlMDc1NDIwZTU0ZGM5ZTNjZGJlMTQxNzk1IE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQogRnJvbTogQWxleGFuZGVyIEthbmF2aW4gPGFsZXgua2FuYXZpbkBnbWFpbC5jb20+CiBE
YXRlOiBGcmksIDI0IEphbiAyMDIwIDE3OjU1OjM5ICswMTAwCiBTdWJqZWN0OiBbUEFUQ0hdIG5v
bmUvdGVzdHMvZmRsZWFrX2Ntc2cuc3RkZXJyLmV4cDogYWRqdXN0IC90bXAgcGF0aHMKZGlmZiAt
LWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC8wMDAxLXNpZ3F1
ZXVlLVJlbmFtZS1fc2lmaWVsZHMtdG8tX19zaV9maWVsZHMtb24tbXVzbC5wYXRjaCBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC8wMDAxLXNpZ3F1ZXVlLVJlbmFtZS1f
c2lmaWVsZHMtdG8tX19zaV9maWVsZHMtb24tbXVzbC5wYXRjaAppbmRleCBhMDIwZDMwZWM4Li4y
NzQyYmMwNmYyIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFs
Z3JpbmQvMDAwMS1zaWdxdWV1ZS1SZW5hbWUtX3NpZmllbGRzLXRvLV9fc2lfZmllbGRzLW9uLW11
c2wucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAw
MDEtc2lncXVldWUtUmVuYW1lLV9zaWZpZWxkcy10by1fX3NpX2ZpZWxkcy1vbi1tdXNsLnBhdGNo
CkBAIC0xLDQgKzEsNCBAQAotRnJvbSA5NTEzMTk3NDhiNmU2MDYxNWZkZjEyYTU5YzZkZjU2YTI1
ZTM5Y2RkIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA1YWQwY2M0ODlkMmEwODdmYjRi
ODNhYmM5ZGZlZTQ4ZGE5NzEwMmViIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogS2hl
bSBSYWogPHJhai5raGVtQGdtYWlsLmNvbT4KIERhdGU6IFNhdCwgMTAgSnVuIDIwMTcgMDA6NDY6
MzkgLTA3MDAKIFN1YmplY3Q6IFtQQVRDSF0gc2lncXVldWU6IFJlbmFtZSBfc2lmaWVsZHMgdG8g
X19zaV9maWVsZHMgb24gbXVzbApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3Zh
bGdyaW5kL3ZhbGdyaW5kLzAwMDEtdGVzdHMtYXJtLVVzZS1PLWluc3RlYWQtb2YtTzAucGF0Y2gg
Yi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS10ZXN0cy1hcm0t
VXNlLU8taW5zdGVhZC1vZi1PMC5wYXRjaAppbmRleCBiMWEyN2RmZWUzLi42MDNlNjcyYzcwIDEw
MDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS10
ZXN0cy1hcm0tVXNlLU8taW5zdGVhZC1vZi1PMC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMS10ZXN0cy1hcm0tVXNlLU8taW5zdGVhZC1vZi1P
MC5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMTJmZWMyOTg4MGFlNGIxY2U4YWM5OGY2ZmE1
NDMyMzI2NGVjZGQxMSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNzY0MDFkYjcwNjIx
ZjhhNmZkN2QzM2YxODI1ZjhiOWNiNGE5NTk3ZiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZy
b206IEtoZW0gUmFqIDxyYWoua2hlbUBnbWFpbC5jb20+CiBEYXRlOiBGcmksIDEwIE1heSAyMDI0
IDE3OjQ0OjQ3IC0wNzAwCiBTdWJqZWN0OiBbUEFUQ0hdIHRlc3RzL2FybTogVXNlIC1PIGluc3Rl
YWQgb2YgLU8wCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFs
Z3JpbmQvMDAwMS12YWxncmluZC1maWx0ZXJfeG1sX2ZyYW1lcy1kby1ub3QtZmlsdGVyLXVzci5w
YXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC8wMDAxLXZhbGdy
aW5kLWZpbHRlcl94bWxfZnJhbWVzLWRvLW5vdC1maWx0ZXItdXNyLnBhdGNoCmluZGV4IDY4NmY2
YjI2OTIuLjA3OGEzZjI5ZTIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxn
cmluZC92YWxncmluZC8wMDAxLXZhbGdyaW5kLWZpbHRlcl94bWxfZnJhbWVzLWRvLW5vdC1maWx0
ZXItdXNyLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmlu
ZC8wMDAxLXZhbGdyaW5kLWZpbHRlcl94bWxfZnJhbWVzLWRvLW5vdC1maWx0ZXItdXNyLnBhdGNo
CkBAIC0xLDQgKzEsNCBAQAotRnJvbSAwOTY1Y2I2MjlkOWZlNzQ1ZTRiOTAzNTEwMzQ1MTc4Yzgx
NTIzMTE4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSBhMTkzMTRkY2M5NTc0MjEyMWM3
OWZlYWQwNTlkODc0YzAyODQxMmQ2IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogUmFu
ZHkgTWFjTGVvZCA8UmFuZHkuTWFjTGVvZEB3aW5kcml2ZXIuY29tPgogRGF0ZTogTW9uLCAxMyBN
YXkgMjAxOSAxNzoxMjoyMSAtMDQwMAogU3ViamVjdDogW1BBVENIXSB2YWxncmluZDogZmlsdGVy
X3htbF9mcmFtZXM6IGRvIG5vdCBmaWx0ZXIgL3VzcgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDMtY29ycmVjdC1pbmNsdWRlLWRpcmVjdGl2
ZS1wYXRoLWZvci1jb25maWcuaC5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmlu
ZC92YWxncmluZC8wMDAzLWNvcnJlY3QtaW5jbHVkZS1kaXJlY3RpdmUtcGF0aC1mb3ItY29uZmln
LmgucGF0Y2gKaW5kZXggNzExOTZkZjhhMy4uYTVlMTllZWJkNSAxMDA2NDQKLS0tIGEvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDMtY29ycmVjdC1pbmNsdWRlLWRp
cmVjdGl2ZS1wYXRoLWZvci1jb25maWcuaC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvdmFsZ3JpbmQvdmFsZ3JpbmQvMDAwMy1jb3JyZWN0LWluY2x1ZGUtZGlyZWN0aXZlLXBhdGgt
Zm9yLWNvbmZpZy5oLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAzZGNmYWZmZjgwZjM3YjY1
MTUzZjEwMGJjY2YwOWFjODA5MmRjZWQxIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSBl
ZmQ5ODQ5NGQzMWViNmZmNGYwYjgzYTQ0NzZhNjQwOGMxMzEzOWZlIE1vbiBTZXAgMTcgMDA6MDA6
MDAgMjAwMQogRnJvbTogS2hlbSBSYWogPHJhai5raGVtQGdtYWlsLmNvbT4KIERhdGU6IFNhdCwg
MTAgSnVuIDIwMTcgMDE6MDM6MTcgLTA3MDAKIFN1YmplY3Q6IFtQQVRDSF0gY29ycmVjdCBpbmNs
dWRlIGRpcmVjdGl2ZSBwYXRoIGZvciBjb25maWcuaApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAwMDQtQnVnLTUxOTI1NC1hcm02NC1kZWNvZGUt
UkVUQUEtYW5kLVJFVEFCLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3Zh
bGdyaW5kLzAwMDQtQnVnLTUxOTI1NC1hcm02NC1kZWNvZGUtUkVUQUEtYW5kLVJFVEFCLnBhdGNo
CmluZGV4IDU1MmVhZTgwNzUuLjAzYWYyY2U4YTMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1k
ZXZ0b29scy92YWxncmluZC92YWxncmluZC8wMDA0LUJ1Zy01MTkyNTQtYXJtNjQtZGVjb2RlLVJF
VEFBLWFuZC1SRVRBQi5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQv
dmFsZ3JpbmQvMDAwNC1CdWctNTE5MjU0LWFybTY0LWRlY29kZS1SRVRBQS1hbmQtUkVUQUIucGF0
Y2gKQEAgLTEsNyArMSw3IEBACi1Gcm9tIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDBiM2EyZDhiNWVhNThkZWY2
YzViOTFkODExMTdiN2I5YzYyNWU1NTYgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBU
eWxlciBCYWtlciA8dHlsZXIuYmFrZXJAb3NzLnF1YWxjb21tLmNvbT4KIERhdGU6IFRodSwgMyBE
ZWMgMjAyNiAwNzo0Mzo0NiArMDAwMAotU3ViamVjdDogW1BBVENIIDEvMl0gQnVnIDUxOTI1NCAt
IGFybTY0OiBkZWNvZGUgUkVUQUEgYW5kIFJFVEFCCitTdWJqZWN0OiBbUEFUQ0hdIEJ1ZyA1MTky
NTQgLSBhcm02NDogZGVjb2RlIFJFVEFBIGFuZCBSRVRBQgogCiBXaXRoIC1tYnJhbmNoLXByb3Rl
Y3Rpb249cGFjLXJldCBhbmQgQXJtdjguMy1BIG9yIGxhdGVyLCBHQ0MgcmV0dXJucwogdGhyb3Vn
aCBSRVRBQSBvciBSRVRBQiBpbnN0ZWFkIG9mIEFVVElBU1A7IFJFVC4gT3BlbkVtYmVkZGVkIGJ1
aWxkcwpAQCAtNDEsNyArNDEsNyBAQCBTaWduZWQtb2ZmLWJ5OiBUeWxlciBCYWtlciA8dHlsZXIu
YmFrZXJAb3NzLnF1YWxjb21tLmNvbT4KICBjcmVhdGUgbW9kZSAxMDA2NDQgbm9uZS90ZXN0cy9h
cm02NC9wYWNfcmV0LnZndGVzdAogCiBkaWZmIC0tZ2l0IGEvVkVYL3ByaXYvZ3Vlc3RfYXJtNjRf
dG9JUi5jIGIvVkVYL3ByaXYvZ3Vlc3RfYXJtNjRfdG9JUi5jCi1pbmRleCBhNDc3MGI4NmUuLjA0
OGI2OGI2YiAxMDA2NDQKK2luZGV4IGE0NzcwYjguLjA0OGI2OGIgMTAwNjQ0CiAtLS0gYS9WRVgv
cHJpdi9ndWVzdF9hcm02NF90b0lSLmMKICsrKyBiL1ZFWC9wcml2L2d1ZXN0X2FybTY0X3RvSVIu
YwogQEAgLTc0NzYsNiArNzQ3NiwyMCBAQCBCb29sIGRpc19BUk02NF9icmFuY2hfZXRjKC8qTUJf
T1VUKi9EaXNSZXN1bHQqIGRyZXMsIFVJbnQgaW5zbiwKQEAgLTY2LDcgKzY2LDcgQEAgaW5kZXgg
YTQ3NzBiODZlLi4wNDhiNjhiNmIgMTAwNjQ0CiAgICAgLyogc2YgMDExIDAxMCAxIGltbTE5IFJ0
ICAgQ0JOWiBYdHxXdCwgKFBDICsgc3hUbzY0KGltbTE5IDw8IDIpKQogICAgICAgIHNmIDAxMSAw
MTAgMCBpbW0xOSBSdCAgIENCWiAgWHR8V3QsIChQQyArIHN4VG82NChpbW0xOSA8PCAyKSkKIGRp
ZmYgLS1naXQgYS9ub25lL3Rlc3RzL2FybTY0L01ha2VmaWxlLmFtIGIvbm9uZS90ZXN0cy9hcm02
NC9NYWtlZmlsZS5hbQotaW5kZXggM2QzMWFhMDhjLi5iN2I0OGY3NzUgMTAwNjQ0CitpbmRleCAz
ZDMxYWEwLi5iN2I0OGY3IDEwMDY0NAogLS0tIGEvbm9uZS90ZXN0cy9hcm02NC9NYWtlZmlsZS5h
bQogKysrIGIvbm9uZS90ZXN0cy9hcm02NC9NYWtlZmlsZS5hbQogQEAgLTI1LDYgKzI1LDcgQEAg
RVhUUkFfRElTVCA9IFwKQEAgLTg5LDcgKzg5LDcgQEAgaW5kZXggM2QzMWFhMDhjLi5iN2I0OGY3
NzUgMTAwNjQ0CiAgICBjaGVja19QUk9HUkFNUyArPSBjcmMzMgogZGlmZiAtLWdpdCBhL25vbmUv
dGVzdHMvYXJtNjQvcGFjX3JldC5jIGIvbm9uZS90ZXN0cy9hcm02NC9wYWNfcmV0LmMKIG5ldyBm
aWxlIG1vZGUgMTAwNjQ0Ci1pbmRleCAwMDAwMDAwMDAuLmM0ODk5NzRkYgoraW5kZXggMDAwMDAw
MC4uYzQ4OTk3NAogLS0tIC9kZXYvbnVsbAogKysrIGIvbm9uZS90ZXN0cy9hcm02NC9wYWNfcmV0
LmMKIEBAIC0wLDAgKzEsMzYgQEAKQEAgLTEzMSw3ICsxMzEsNyBAQCBpbmRleCAwMDAwMDAwMDAu
LmM0ODk5NzRkYgogK30KIGRpZmYgLS1naXQgYS9ub25lL3Rlc3RzL2FybTY0L3BhY19yZXQuc3Rk
b3V0LmV4cCBiL25vbmUvdGVzdHMvYXJtNjQvcGFjX3JldC5zdGRvdXQuZXhwCiBuZXcgZmlsZSBt
b2RlIDEwMDY0NAotaW5kZXggMDAwMDAwMDAwLi4yOTU2Nzg3N2UKK2luZGV4IDAwMDAwMDAuLjI5
NTY3ODcKIC0tLSAvZGV2L251bGwKICsrKyBiL25vbmUvdGVzdHMvYXJtNjQvcGFjX3JldC5zdGRv
dXQuZXhwCiBAQCAtMCwwICsxLDIgQEAKQEAgLTEzOSw3ICsxMzksNyBAQCBpbmRleCAwMDAwMDAw
MDAuLjI5NTY3ODc3ZQogK3JldGFiIDQyCiBkaWZmIC0tZ2l0IGEvbm9uZS90ZXN0cy9hcm02NC9w
YWNfcmV0LnZndGVzdCBiL25vbmUvdGVzdHMvYXJtNjQvcGFjX3JldC52Z3Rlc3QKIG5ldyBmaWxl
IG1vZGUgMTAwNjQ0Ci1pbmRleCAwMDAwMDAwMDAuLmRiZGFiOGUwOQoraW5kZXggMDAwMDAwMC4u
ZGJkYWI4ZQogLS0tIC9kZXYvbnVsbAogKysrIGIvbm9uZS90ZXN0cy9hcm02NC9wYWNfcmV0LnZn
dGVzdAogQEAgLTAsMCArMSwyIEBACmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMv
dmFsZ3JpbmQvdmFsZ3JpbmQvMDAwNS1CdWctNTE5MjU0LWFybTY0LWRlY29kZS1TVExVUi1hbmQt
TERBUFVSLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kLzAw
MDUtQnVnLTUxOTI1NC1hcm02NC1kZWNvZGUtU1RMVVItYW5kLUxEQVBVUi5wYXRjaAppbmRleCBi
MzI2ODcxMDQ4Li45MTEzNWJlOTJhIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMv
dmFsZ3JpbmQvdmFsZ3JpbmQvMDAwNS1CdWctNTE5MjU0LWFybTY0LWRlY29kZS1TVExVUi1hbmQt
TERBUFVSLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmlu
ZC8wMDA1LUJ1Zy01MTkyNTQtYXJtNjQtZGVjb2RlLVNUTFVSLWFuZC1MREFQVVIucGF0Y2gKQEAg
LTEsNyArMSw3IEBACi1Gcm9tIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDAxMjUzMjBjYWJmYjJjYjZmYjI3MDk5
YjU3NWRlMzZmOWExZDE2MGQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBUeWxlciBC
YWtlciA8dHlsZXIuYmFrZXJAb3NzLnF1YWxjb21tLmNvbT4KIERhdGU6IFRodSwgMyBEZWMgMjAy
NiAwMDoyMzo1NiArMDAwMAotU3ViamVjdDogW1BBVENIIDIvMl0gQnVnIDUxOTI1NCAtIGFybTY0
OiBkZWNvZGUgU1RMVVIgYW5kIExEQVBVUgorU3ViamVjdDogW1BBVENIXSBCdWcgNTE5MjU0IC0g
YXJtNjQ6IGRlY29kZSBTVExVUiBhbmQgTERBUFVSCiAKIFdpdGggUkVUQUEgYW5kIFJFVEFCIGRl
Y29kZWQsIHRoZSBzYW1lIGxkLnNvIGRpZXMgbmV4dCBvbiBhbiBGRUFUX0xSQ1BDMgogdW5zY2Fs
ZWQtb2Zmc2V0IHN0b3JlLXJlbGVhc2U6CkBAIC0zOCw3ICszOCw3IEBAIFNpZ25lZC1vZmYtYnk6
IFR5bGVyIEJha2VyIDx0eWxlci5iYWtlckBvc3MucXVhbGNvbW0uY29tPgogIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBub25lL3Rlc3RzL2FybTY0L2xyY3BjMi52Z3Rlc3QKIAogZGlmZiAtLWdpdCBhL1ZF
WC9wcml2L2d1ZXN0X2FybTY0X3RvSVIuYyBiL1ZFWC9wcml2L2d1ZXN0X2FybTY0X3RvSVIuYwot
aW5kZXggMDQ4YjY4YjZiLi45ZDk5NTM3MWYgMTAwNjQ0CitpbmRleCAwNDhiNjhiLi45ZDk5NTM3
IDEwMDY0NAogLS0tIGEvVkVYL3ByaXYvZ3Vlc3RfYXJtNjRfdG9JUi5jCiArKysgYi9WRVgvcHJp
di9ndWVzdF9hcm02NF90b0lSLmMKIEBAIC03MDk2LDYgKzcwOTYsNTIgQEAgQm9vbCBkaXNfQVJN
NjRfbG9hZF9zdG9yZSgvKk1CX09VVCovRGlzUmVzdWx0KiBkcmVzLCBVSW50IGluc24sCkBAIC05
NSw3ICs5NSw3IEBAIGluZGV4IDA0OGI2OGI2Yi4uOWQ5OTUzNzFmIDEwMDY0NAogICAgICAgIHBy
ZWZldGNoIG9wZXJhdGlvbikgd2hpY2ggYXJlIG5vdCBhbGxvd2VkIGJ5IHRoZSBkb2N1bWVudGF0
aW9uLgogICAgICAgIFRoaXMgc2hvdWxkIGJlIGxvb2tlZCBpbnRvLiAqLwogZGlmZiAtLWdpdCBh
L25vbmUvdGVzdHMvYXJtNjQvTWFrZWZpbGUuYW0gYi9ub25lL3Rlc3RzL2FybTY0L01ha2VmaWxl
LmFtCi1pbmRleCBiN2I0OGY3NzUuLjFmNTBmOTA5NyAxMDA2NDQKK2luZGV4IGI3YjQ4ZjcuLjFm
NTBmOTAgMTAwNjQ0CiAtLS0gYS9ub25lL3Rlc3RzL2FybTY0L01ha2VmaWxlLmFtCiArKysgYi9u
b25lL3Rlc3RzL2FybTY0L01ha2VmaWxlLmFtCiBAQCAtMjUsNiArMjUsNyBAQCBFWFRSQV9ESVNU
ID0gXApAQCAtMTE2LDcgKzExNiw3IEBAIGluZGV4IGI3YjQ4Zjc3NS4uMWY1MGY5MDk3IDEwMDY0
NAogIGlmIEJVSUxEX0FSTVY4X0NSQ19URVNUUwogZGlmZiAtLWdpdCBhL25vbmUvdGVzdHMvYXJt
NjQvbHJjcGMyLmMgYi9ub25lL3Rlc3RzL2FybTY0L2xyY3BjMi5jCiBuZXcgZmlsZSBtb2RlIDEw
MDY0NAotaW5kZXggMDAwMDAwMDAwLi5mNzUzYjgyNjEKK2luZGV4IDAwMDAwMDAuLmY3NTNiODIK
IC0tLSAvZGV2L251bGwKICsrKyBiL25vbmUvdGVzdHMvYXJtNjQvbHJjcGMyLmMKIEBAIC0wLDAg
KzEsNzcgQEAKQEAgLTE5OSw3ICsxOTksNyBAQCBpbmRleCAwMDAwMDAwMDAuLmY3NTNiODI2MQog
K30KIGRpZmYgLS1naXQgYS9ub25lL3Rlc3RzL2FybTY0L2xyY3BjMi5zdGRvdXQuZXhwIGIvbm9u
ZS90ZXN0cy9hcm02NC9scmNwYzIuc3Rkb3V0LmV4cAogbmV3IGZpbGUgbW9kZSAxMDA2NDQKLWlu
ZGV4IDAwMDAwMDAwMC4uZDdmZDQyMzg4CitpbmRleCAwMDAwMDAwLi5kN2ZkNDIzCiAtLS0gL2Rl
di9udWxsCiArKysgYi9ub25lL3Rlc3RzL2FybTY0L2xyY3BjMi5zdGRvdXQuZXhwCiBAQCAtMCww
ICsxLDE0IEBACkBAIC0yMTksNyArMjE5LDcgQEAgaW5kZXggMDAwMDAwMDAwLi5kN2ZkNDIzODgK
ICtzdGx1ci9sZGFwdXIgW3NwLCAjOF0gICAgZmVkY2JhOTg3NjU0MzIxMAogZGlmZiAtLWdpdCBh
L25vbmUvdGVzdHMvYXJtNjQvbHJjcGMyLnZndGVzdCBiL25vbmUvdGVzdHMvYXJtNjQvbHJjcGMy
LnZndGVzdAogbmV3IGZpbGUgbW9kZSAxMDA2NDQKLWluZGV4IDAwMDAwMDAwMC4uZWI2MjE2Nzcy
CitpbmRleCAwMDAwMDAwLi5lYjYyMTY3CiAtLS0gL2Rldi9udWxsCiArKysgYi9ub25lL3Rlc3Rz
L2FybTY0L2xyY3BjMi52Z3Rlc3QKIEBAIC0wLDAgKzEsMiBAQApkaWZmIC0tZ2l0IGEvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kL0FkZGVkLXN1cHBvcnQtZm9yLVBQQy1p
bnN0cnVjdGlvbnMtbWZhdGJ1LW1mYXRibC5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92
YWxncmluZC92YWxncmluZC9BZGRlZC1zdXBwb3J0LWZvci1QUEMtaW5zdHJ1Y3Rpb25zLW1mYXRi
dS1tZmF0YmwucGF0Y2gKaW5kZXggZjY1ODlmZmZkYi4uZDI2NTQ5ZGRmNCAxMDA2NDQKLS0tIGEv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kL0FkZGVkLXN1cHBvcnQtZm9y
LVBQQy1pbnN0cnVjdGlvbnMtbWZhdGJ1LW1mYXRibC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvQWRkZWQtc3VwcG9ydC1mb3ItUFBDLWluc3RydWN0
aW9ucy1tZmF0YnUtbWZhdGJsLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSA0OTJkNGMzY2Zj
ZDU3ZWRkNTYxMGFiMzU1YWI5ZjliYTkwMWM2ZWRjIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQor
RnJvbSBlNzJkZDUzMWU1MmViMjRkNWU1YzU5MjFlODM4YjExZmQ4NzU1Njk1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQogRnJvbTogQW5lZXNoIEJhbnNhbCA8YW5lZXNoLmJhbnNhbEBmcmVlc2Nh
bGUuY29tPgogRGF0ZTogTW9uLCAyMSBOb3YgMjAxMSAxNzozMTozOSArMDUzMAogU3ViamVjdDog
W1BBVENIXSBBZGRlZCBzdXBwb3J0IGZvciBQUEMgaW5zdHJ1Y3Rpb25zIG1mYXRidSwgbWZhdGJs
LgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kL2F2
b2lkLW5lb24tZm9yLXRhcmdldHMtd2hpY2gtZG9uLXQtc3VwcG9ydC1pdC5wYXRjaCBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC9hdm9pZC1uZW9uLWZvci10YXJnZXRz
LXdoaWNoLWRvbi10LXN1cHBvcnQtaXQucGF0Y2gKaW5kZXggNTdjMjQyZGRkYy4uMGYwYTliNTU4
MCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kL2F2
b2lkLW5lb24tZm9yLXRhcmdldHMtd2hpY2gtZG9uLXQtc3VwcG9ydC1pdC5wYXRjaAorKysgYi9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvYXZvaWQtbmVvbi1mb3ItdGFy
Z2V0cy13aGljaC1kb24tdC1zdXBwb3J0LWl0LnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAw
YmQ2MjFmZGQ1YTIxMTM2OWMzMDEzNmI0YjE0MDhlNWVhMzc0OGQzIE1vbiBTZXAgMTcgMDA6MDA6
MDAgMjAwMQorRnJvbSA3NGQxNWI2MzkyYzI1MzVhNmVhNDBiMjM3ODBmODk4MjhlNzE2ZjZiIE1v
biBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogQW5kcmUgTWNDdXJkeSA8YXJtY2N1cmR5QGdt
YWlsLmNvbT4KIERhdGU6IFR1ZSwgMTkgSmFuIDIwMTYgMTY6NDI6MzYgLTA4MDAKIFN1YmplY3Q6
IFtQQVRDSF0gYXZvaWQgbmVvbiBmb3IgdGFyZ2V0cyB3aGljaCBkb24ndCBzdXBwb3J0IGl0CmRp
ZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvZml4ZWQt
cGVybC1wYXRoLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5k
L2ZpeGVkLXBlcmwtcGF0aC5wYXRjaAppbmRleCA0ZjljNzRlZmRiLi4yYjk1Nzk4YzZhIDEwMDY0
NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvZml4ZWQtcGVy
bC1wYXRoLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmlu
ZC9maXhlZC1wZXJsLXBhdGgucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIGQzOWVlOTk2MGUz
MDZhYWJlNzA3ZjNhOGExNDE2ZTM5Yjk4M2FiNzkgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitG
cm9tIDNhMjg2OGVlOWY3NmRhMGIyMzY2ZmE1Nzk3Y2U0NzQ0ZDZkZDAzNWQgTW9uIFNlcCAxNyAw
MDowMDowMCAyMDAxCiBGcm9tOiBRaW5nIEhlIDxxaW5nLmhlQGludGVsLmNvbT4KIERhdGU6IFR1
ZSwgMzEgQXVnIDIwMTAgMjI6NTE6NTggKzA4MDAKIFN1YmplY3Q6IFtQQVRDSF0gdmFsZ3JpbmQ6
IGZpeCBwZXJsIHNjcmlwdHMKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxn
cmluZC92YWxncmluZC9zMzkweF92ZWNfb3BfdC5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy92YWxncmluZC92YWxncmluZC9zMzkweF92ZWNfb3BfdC5wYXRjaAppbmRleCA5YjRiZmQyYTg3
Li4wOThhNTIyYTY4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQv
dmFsZ3JpbmQvczM5MHhfdmVjX29wX3QucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3ZhbGdyaW5kL3ZhbGdyaW5kL3MzOTB4X3ZlY19vcF90LnBhdGNoCkBAIC0xLDQgKzEsNCBAQAot
RnJvbSBkY2I0MGRhOGViZjZhZDZmZTFhYjMwODk3M2M3ODk2NzE3ZjdlMTk5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQorRnJvbSAwNmRhNDU3ZjBlMDQzOGQwZmUxNWM4YzA1NTI5ZWZkZjEyNTcz
OTRkIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogWWkgRmFuIFl1IDx5aWZhbi55dUB3
aW5kcml2ZXIuY29tPgogRGF0ZTogV2VkLCAxNyBNYXIgMjAyMSAxMjoxNjozMSAtMDQwMAogU3Vi
amVjdDogW1BBVENIXSByZW1vdmUgczM5MHhfdmVjX29wX3QKZGlmZiAtLWdpdCBhL21ldGEvcmVj
aXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC91c2UtYXBwcm9wcmlhdGUtbWFyY2gtbWNw
dS1tZnB1LWZvci1BUk0tdGVzdC1hcHBzLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3Zh
bGdyaW5kL3ZhbGdyaW5kL3VzZS1hcHByb3ByaWF0ZS1tYXJjaC1tY3B1LW1mcHUtZm9yLUFSTS10
ZXN0LWFwcHMucGF0Y2gKaW5kZXggYTI1OGViYTkxNC4uNWM2ZWQxMjRkNCAxMDA2NDQKLS0tIGEv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kL3VzZS1hcHByb3ByaWF0ZS1t
YXJjaC1tY3B1LW1mcHUtZm9yLUFSTS10ZXN0LWFwcHMucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kL3VzZS1hcHByb3ByaWF0ZS1tYXJjaC1tY3B1LW1m
cHUtZm9yLUFSTS10ZXN0LWFwcHMucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDk1NzhkYWU2
NDAwNzNhZTA2ZGY2YTFjMmM3N2M5MjYzZjJkMGI4NWIgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAx
CitGcm9tIGY4MzAyODNlOTQyODBkZWY0MzdhZDQxOWU4OGZhZGM3OGUyYmZlZjUgTW9uIFNlcCAx
NyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbmRyZSBNY0N1cmR5IDxhcm1jY3VyZHlAZ21haWwuY29t
PgogRGF0ZTogVHVlLCAxOSBKYW4gMjAxNiAxNjowMDowMCAtMDgwMAogU3ViamVjdDogW1BBVENI
XSB1c2UgYXBwcm9wcmlhdGUgLW1hcmNoLy1tY3B1Ly1tZnB1IGZvciBBUk0gdGVzdCBhcHBzCmRp
ZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3JpbmQvdmFsZ3Jp
bmQtbWFrZS1sZC1YWFguc28tc3RybGVuLWludGVyY2VwdC1vcHRpb25hbC5wYXRjaCBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC92YWxncmluZC1tYWtlLWxkLVhYWC5z
by1zdHJsZW4taW50ZXJjZXB0LW9wdGlvbmFsLnBhdGNoCmluZGV4IDczYzM4NmNlNDQuLmQ3MDMx
Y2ZmNzUgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmlu
ZC92YWxncmluZC1tYWtlLWxkLVhYWC5zby1zdHJsZW4taW50ZXJjZXB0LW9wdGlvbmFsLnBhdGNo
CisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZC92YWxncmluZC1t
YWtlLWxkLVhYWC5zby1zdHJsZW4taW50ZXJjZXB0LW9wdGlvbmFsLnBhdGNoCkBAIC0xLDQgKzEs
NCBAQAotRnJvbSA1NzI2MDM4NDA0YmJmZDc5NWQ0ODc4YTc3YjA3ZjUxNTRiZWRlOTc3IE1vbiBT
ZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA4YTE3MjAxYzJlMTM4NmNlNWNhYmIwOTg0ZDBmNWEw
MTUyMThiNzJiIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogQW5kcmUgTWNDdXJkeSA8
YXJtY2N1cmR5QGdtYWlsLmNvbT4KIERhdGU6IFR1ZSwgMTMgRGVjIDIwMTYgMTE6Mjk6NTUgKzA4
MDAKIFN1YmplY3Q6IFtQQVRDSF0gbWFrZSBsZC1YWFguc28gc3RybGVuIGludGVyY2VwdCBvcHRp
b25hbApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5k
XzMuMjguMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmluZF8zLjI4
LjEuYmIKc2ltaWxhcml0eSBpbmRleCA5OCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3ZhbGdyaW5kL3ZhbGdyaW5kXzMuMjguMC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3ZhbGdyaW5kL3ZhbGdyaW5kXzMuMjguMS5iYgppbmRleCA5NDgwMjI2N2M4Li4wNDA0
ZmY1MmUyIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvdmFsZ3JpbmQvdmFsZ3Jp
bmRfMy4yOC4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy92YWxncmluZC92YWxncmlu
ZF8zLjI4LjEuYmIKQEAgLTMxLDcgKzMxLDcgQEAgU1JDX1VSSSA9ICJodHRwczovL3NvdXJjZXdh
cmUub3JnL3B1Yi92YWxncmluZC92YWxncmluZC0ke1BWfS50YXIuYnoyIFwKICAgICAgICAgICAg
ZmlsZTovLzAwMDUtQnVnLTUxOTI1NC1hcm02NC1kZWNvZGUtU1RMVVItYW5kLUxEQVBVUi5wYXRj
aCBcCiAgICAgICAgICAgICIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjlmN2ExOGQxMjhmMDVk
M2E4MGZlYTUzZTY5NTNmMzRhYWQ3MjAwYTQyNWNlYWVlNDYwOTlhOGE3OThhN2RkOWMiCitTUkNf
VVJJW3NoYTI1NnN1bV0gPSAiN2UzYjdhNzhhMmE5OGJiNjYxNTI1NjgzMDdjNmFkYTM0ZmE3OTJm
NWEyODRkNGI2ODRiOGRhYmFlNTA4ZWRjYiIKIFVQU1RSRUFNX0NIRUNLX1JFR0VYID0gInZhbGdy
aW5kLSg/UDxwdmVyPlxkKyhcLlxkKykrKVwudGFyIgogCiBDT01QQVRJQkxFX0hPU1QgPSAnKGku
ODZ8eDg2XzY0fGFybXxhYXJjaDY0fG1pcHN8cG93ZXJwY3xwb3dlcnBjNjR8cmlzY3Y2NCkuKi1s
aW51eCcKLS0gCjIuNDcuMQoK

--===============3680245637346776737==--
