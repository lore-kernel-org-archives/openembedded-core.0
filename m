Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10905.1797661072947176986
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 22:17:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=dpVHnO9e;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=bt7vXZ0V;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a28cf31ad5-2069f499-8fd0-4893-84a0-4c04004ceb34-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797661072;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=zXN5xhzt8ilmIf2+ib0w+12Q2WLyeXL+p1/dPOYwWBA=;
	b=dpVHnO9eq2utqPqqzYM7zf9RNBZLWpvVDCVtpFgtflJ3IrDfB5LXA+SiODpei95+
	nrOtG3irBJsWdcspymcz1BUBOrhBcBlLeX/0fht9FtN0KZi7uvNCXlk8KrrD2WS9RKj
	nkHb3gjHBnqxNFt7sQWnkOJkE5UPaMTNmpCTozJI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797661072;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=zXN5xhzt8ilmIf2+ib0w+12Q2WLyeXL+p1/dPOYwWBA=;
	b=bt7vXZ0Voy0/tWDz2V3hSAx764pzL+Dw7cWYC3mQBSPduI0RxYoam0FDctUvei/X
	O/JCZINxuv7OPQsc8X99gcbM/tSsggpChAvUeOdMDCgk+mt+PhIRRIR2N4BPjFekHIG
	wGNcud4mVYxrylbc+xZ4S72RIgbWrpdwNX3hruo0=
Content-Type: multipart/mixed; boundary="===============2426227249243244361=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] glib-2.0-initial,glib-2.0: upgrading to 2.90.3 SUCCEEDED
Message-ID: <010101a28cf31ad5-2069f499-8fd0-4893-84a0-4c04004ceb34-000000@us-west-2.amazonses.com>
Date: Sat, 19 Dec 2026 06:17:52 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 06:17:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253354

--===============2426227249243244361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *glib-2.0-initial,glib-2.0* to *2.90.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-glib-2.0-initial-glib-2.0-upgrade-2.90.2-2.90.3.patch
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
From 48b6b686985953adf993a6f411619113fae7eb86 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 19 Dec 2026 05:16:09 +0000
Subject: [PATCH] glib-2.0-initial,glib-2.0: upgrade 2.90.2 -> 2.90.3

Overview of changes in GLib 2.90.3, 2026-12-18
==============================================
---
 .../0001-Do-not-write-bindir-into-pkg-config-files.patch  | 2 +-
 .../files/0001-Fix-DATADIRNAME-on-uclibc-Linux.patch      | 2 +-
 ...0001-Install-gio-querymodules-as-libexec_PROGRAM.patch | 2 +-
 ...ve-the-warning-about-deprecated-paths-in-schemas.patch | 2 +-
 ...ersion-warning-on-arm64-OpenBSD-in-GString-tests.patch | 4 ++--
 ...tests-resources.c-comment-out-a-build-host-only-.patch | 2 +-
 ...ository-Only-prepend-library-path-for-g-ir-scann.patch | 2 +-
 .../0001-meson-Run-atomics-test-on-clang-as-well.patch    | 4 ++--
 ...n.build-do-not-enable-pidfd-features-on-native-g.patch | 4 ++--
 ...s-Allow-1us-rounding-difference-in-ready-time-ch.patch | 8 ++------
 ...s-gdbus-server-auth-Create-the-long-path-inside-.patch | 2 +-
 ...0-Do-not-hardcode-python-path-into-various-tools.patch | 2 +-
 meta/recipes-core/glib-2.0/files/relocate-modules.patch   | 2 +-
 .../glib-2.0/files/skip-monotonic-time-similar.patch      | 2 +-
 meta/recipes-core/glib-2.0/files/skip-timeout.patch       | 2 +-
 ...b-2.0-initial_2.90.2.bb => glib-2.0-initial_2.90.3.bb} | 0
 .../glib-2.0/{glib-2.0_2.90.2.bb => glib-2.0_2.90.3.bb}   | 0
 meta/recipes-core/glib-2.0/glib.inc                       | 2 +-
 18 files changed, 20 insertions(+), 24 deletions(-)
 rename meta/recipes-core/glib-2.0/{glib-2.0-initial_2.90.2.bb => glib-2.0-initial_2.90.3.bb} (100%)
 rename meta/recipes-core/glib-2.0/{glib-2.0_2.90.2.bb => glib-2.0_2.90.3.bb} (100%)

diff --git a/meta/recipes-core/glib-2.0/files/0001-Do-not-write-bindir-into-pkg-config-files.patch b/meta/recipes-core/glib-2.0/files/0001-Do-not-write-bindir-into-pkg-config-files.patch
index a78f38abca..e7c35ed458 100644
--- a/meta/recipes-core/glib-2.0/files/0001-Do-not-write-bindir-into-pkg-config-files.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-Do-not-write-bindir-into-pkg-config-files.patch
@@ -1,4 +1,4 @@
-From 0033fbdc95e9d60ae14b6b4e3f6d73fa8a12418b Mon Sep 17 00:00:00 2001
+From d7c34f40f3f3d90c6e59000b57d7d0ba1d783c09 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Fri, 15 Feb 2019 11:17:27 +0100
 Subject: [PATCH] Do not prefix executables with $bindir in pkg-config files
diff --git a/meta/recipes-core/glib-2.0/files/0001-Fix-DATADIRNAME-on-uclibc-Linux.patch b/meta/recipes-core/glib-2.0/files/0001-Fix-DATADIRNAME-on-uclibc-Linux.patch
index 11da164de3..e02adf2d35 100644
--- a/meta/recipes-core/glib-2.0/files/0001-Fix-DATADIRNAME-on-uclibc-Linux.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-Fix-DATADIRNAME-on-uclibc-Linux.patch
@@ -1,4 +1,4 @@
-From f72a5af09b12f8c6174c1501ad733c7317d607c5 Mon Sep 17 00:00:00 2001
+From 3ebb547e4c0653d5e844a1703e8c523c6f86689a Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 15 Mar 2014 22:42:29 -0700
 Subject: [PATCH] Fix DATADIRNAME on uclibc/Linux
diff --git a/meta/recipes-core/glib-2.0/files/0001-Install-gio-querymodules-as-libexec_PROGRAM.patch b/meta/recipes-core/glib-2.0/files/0001-Install-gio-querymodules-as-libexec_PROGRAM.patch
index 9e375f0649..22c6465206 100644
--- a/meta/recipes-core/glib-2.0/files/0001-Install-gio-querymodules-as-libexec_PROGRAM.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-Install-gio-querymodules-as-libexec_PROGRAM.patch
@@ -1,4 +1,4 @@
-From 149fed7d30536a4e24135fba045c52319c7ea98f Mon Sep 17 00:00:00 2001
+From 26842d549c1b80a8454442bb938168b489c4eb63 Mon Sep 17 00:00:00 2001
 From: Jussi Kukkonen <jussi.kukkonen@intel.com>
 Date: Tue, 22 Mar 2016 15:14:58 +0200
 Subject: [PATCH] Install gio-querymodules as libexec_PROGRAM
diff --git a/meta/recipes-core/glib-2.0/files/0001-Remove-the-warning-about-deprecated-paths-in-schemas.patch b/meta/recipes-core/glib-2.0/files/0001-Remove-the-warning-about-deprecated-paths-in-schemas.patch
index 6335d5b92d..73c5906efe 100644
--- a/meta/recipes-core/glib-2.0/files/0001-Remove-the-warning-about-deprecated-paths-in-schemas.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-Remove-the-warning-about-deprecated-paths-in-schemas.patch
@@ -1,4 +1,4 @@
-From dead929dceca382d2b5bdb1e41fa4c3a20662995 Mon Sep 17 00:00:00 2001
+From 86a4d19471cd551b0df13b404fa4d2a4119eb5ae Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Fri, 12 Jun 2015 17:08:46 +0300
 Subject: [PATCH] Remove the warning about deprecated paths in schemas
diff --git a/meta/recipes-core/glib-2.0/files/0001-Wsign-conversion-warning-on-arm64-OpenBSD-in-GString-tests.patch b/meta/recipes-core/glib-2.0/files/0001-Wsign-conversion-warning-on-arm64-OpenBSD-in-GString-tests.patch
index 056b22695d..acb057008c 100644
--- a/meta/recipes-core/glib-2.0/files/0001-Wsign-conversion-warning-on-arm64-OpenBSD-in-GString-tests.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-Wsign-conversion-warning-on-arm64-OpenBSD-in-GString-tests.patch
@@ -1,4 +1,4 @@
-From 29fb84735c9c1ce0c3b72d3fc21bdf9744e37f64 Mon Sep 17 00:00:00 2001
+From 8394380e144775a9b855cfe826abcf48cfc1210e Mon Sep 17 00:00:00 2001
 From: Antoine Jacoutot <ajacoutot@openbsd.org>
 Date: Sun, 25 Oct 2026 19:33:56 +0000
 Subject: [PATCH] -Wsign-conversion warning on arm64 OpenBSD in GString tests
@@ -16,7 +16,7 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/glib/tests/string.c b/glib/tests/string.c
-index 3d922961692..73a125d4116 100644
+index 3d92296..73a125d 100644
 --- a/glib/tests/string.c
 +++ b/glib/tests/string.c
 @@ -348,7 +348,7 @@ test_string_prepend_c (void)
diff --git a/meta/recipes-core/glib-2.0/files/0001-gio-tests-resources.c-comment-out-a-build-host-only-.patch b/meta/recipes-core/glib-2.0/files/0001-gio-tests-resources.c-comment-out-a-build-host-only-.patch
index 27bff8f201..4057237333 100644
--- a/meta/recipes-core/glib-2.0/files/0001-gio-tests-resources.c-comment-out-a-build-host-only-.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-gio-tests-resources.c-comment-out-a-build-host-only-.patch
@@ -1,4 +1,4 @@
-From bb673c6765b359663b56a6a4f0fedf59e1a486cb Mon Sep 17 00:00:00 2001
+From cf850591e8d583314d173b4840b95a3e6f7db7a1 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Wed, 8 Jan 2020 18:22:46 +0100
 Subject: [PATCH] gio/tests/resources.c: comment out a build host-only test
diff --git a/meta/recipes-core/glib-2.0/files/0001-girepository-Only-prepend-library-path-for-g-ir-scann.patch b/meta/recipes-core/glib-2.0/files/0001-girepository-Only-prepend-library-path-for-g-ir-scann.patch
index dcdb1182eb..eac1fe0497 100644
--- a/meta/recipes-core/glib-2.0/files/0001-girepository-Only-prepend-library-path-for-g-ir-scann.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-girepository-Only-prepend-library-path-for-g-ir-scann.patch
@@ -1,4 +1,4 @@
-From 4f7bb786ffe78798f280016af462f0848b7e3e47 Mon Sep 17 00:00:00 2001
+From 1c16262c2daeb2617a5f1bd19ca3a7152fa9b229 Mon Sep 17 00:00:00 2001
 From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
 Date: Thu, 26 Nov 2026 10:06:40 +0000
 Subject: [PATCH] girepository: Only prepend library path for g-ir-scanner when
diff --git a/meta/recipes-core/glib-2.0/files/0001-meson-Run-atomics-test-on-clang-as-well.patch b/meta/recipes-core/glib-2.0/files/0001-meson-Run-atomics-test-on-clang-as-well.patch
index c619f851bb..3b92391573 100644
--- a/meta/recipes-core/glib-2.0/files/0001-meson-Run-atomics-test-on-clang-as-well.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-meson-Run-atomics-test-on-clang-as-well.patch
@@ -1,4 +1,4 @@
-From 848e07eebb615172cf6313ce9ffec4d6e5860fa0 Mon Sep 17 00:00:00 2001
+From 9f8cb395d424bdd0442e273a67a5a304c618bd28 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 12 Oct 2019 17:46:26 -0700
 Subject: [PATCH] meson: Run atomics test on clang as well
@@ -14,7 +14,7 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/meson.build b/meson.build
-index 9f07362..2f081e3 100644
+index 84ad299..a080feb 100644
 --- a/meson.build
 +++ b/meson.build
 @@ -2101,7 +2101,7 @@ atomicdefine = '''
diff --git a/meta/recipes-core/glib-2.0/files/0001-meson.build-do-not-enable-pidfd-features-on-native-g.patch b/meta/recipes-core/glib-2.0/files/0001-meson.build-do-not-enable-pidfd-features-on-native-g.patch
index 60796371d9..f60d3b57a9 100644
--- a/meta/recipes-core/glib-2.0/files/0001-meson.build-do-not-enable-pidfd-features-on-native-g.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-meson.build-do-not-enable-pidfd-features-on-native-g.patch
@@ -1,4 +1,4 @@
-From 91051ca15d974f50c627724b878718579f4d28c7 Mon Sep 17 00:00:00 2001
+From 00890b238c9c98d2962fda1c4545a4ab9c8e22c8 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Sat, 16 Sep 2023 22:28:27 +0200
 Subject: [PATCH] meson.build: do not enable pidfd features on native glib
@@ -14,7 +14,7 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 2 insertions(+), 1 deletion(-)
 
 diff --git a/meson.build b/meson.build
-index 2f081e3..5a66ed5 100644
+index a080feb..9358aa3 100644
 --- a/meson.build
 +++ b/meson.build
 @@ -1095,7 +1095,8 @@ if cc.links('''#include <sys/syscall.h>
diff --git a/meta/recipes-core/glib-2.0/files/0001-tests-Allow-1us-rounding-difference-in-ready-time-ch.patch b/meta/recipes-core/glib-2.0/files/0001-tests-Allow-1us-rounding-difference-in-ready-time-ch.patch
index ed7986f62b..c51b18ce57 100644
--- a/meta/recipes-core/glib-2.0/files/0001-tests-Allow-1us-rounding-difference-in-ready-time-ch.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-tests-Allow-1us-rounding-difference-in-ready-time-ch.patch
@@ -1,8 +1,7 @@
-From 088366a3847204d9c28aa37caf9c22955ef66045 Mon Sep 17 00:00:00 2001
+From ab64a3749c21924351a6935332981c4c4eac82fd Mon Sep 17 00:00:00 2001
 From: Dimitriy Ryazantcev <dimitriy.ryazantcev@gmail.com>
 Date: Tue, 10 Nov 2026 19:13:05 +0200
 Subject: [PATCH] tests: Allow 1us rounding difference in ready-time check
-X-ARM-No-Footer: NoDisclaimer
 
 g_source_get_ready_time() rounds up to microseconds while
 g_source_get_time() rounds down, so with a nanosecond-resolution clock
@@ -15,7 +14,7 @@ Signed-off-by: Ross Burton <ross.burton@arm.com>
  1 file changed, 3 insertions(+), 1 deletion(-)
 
 diff --git a/glib/tests/mainloop.c b/glib/tests/mainloop.c
-index 28f67d1ed..ebc02409f 100644
+index 28f67d1..ebc0240 100644
 --- a/glib/tests/mainloop.c
 +++ b/glib/tests/mainloop.c
 @@ -1258,7 +1258,9 @@ clear_ready_time_dispatch (GSource     *source,
@@ -29,6 +28,3 @@ index 28f67d1ed..ebc02409f 100644
    g_assert_true (g_source_get_ready_time_ns (source, &ready_time_ns));
    g_assert_cmpuint (ready_time_ns, <=, g_source_get_time_ns (source));
  
--- 
-2.43.0
-
diff --git a/meta/recipes-core/glib-2.0/files/0001-tests-gdbus-server-auth-Create-the-long-path-inside-.patch b/meta/recipes-core/glib-2.0/files/0001-tests-gdbus-server-auth-Create-the-long-path-inside-.patch
index 7d4918b841..99f6b6510b 100644
--- a/meta/recipes-core/glib-2.0/files/0001-tests-gdbus-server-auth-Create-the-long-path-inside-.patch
+++ b/meta/recipes-core/glib-2.0/files/0001-tests-gdbus-server-auth-Create-the-long-path-inside-.patch
@@ -1,4 +1,4 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From 9f4880b2b1eae9c71b0f9c309803d1af69f4f374 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 10 Oct 2026 10:10:22 -0700
 Subject: [PATCH] tests/gdbus-server-auth: Create the long path inside the tmp
diff --git a/meta/recipes-core/glib-2.0/files/0010-Do-not-hardcode-python-path-into-various-tools.patch b/meta/recipes-core/glib-2.0/files/0010-Do-not-hardcode-python-path-into-various-tools.patch
index c56e5b6d10..fbb636a2cd 100644
--- a/meta/recipes-core/glib-2.0/files/0010-Do-not-hardcode-python-path-into-various-tools.patch
+++ b/meta/recipes-core/glib-2.0/files/0010-Do-not-hardcode-python-path-into-various-tools.patch
@@ -1,4 +1,4 @@
-From 15a922f474cb3fb8d0af9330f4de0a678317210c Mon Sep 17 00:00:00 2001
+From 6b68e8a8fb0f8929b02631d52fd49d9a2e0e2f89 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Tue, 3 Oct 2017 10:45:55 +0300
 Subject: [PATCH] Do not hardcode python path into various tools
diff --git a/meta/recipes-core/glib-2.0/files/relocate-modules.patch b/meta/recipes-core/glib-2.0/files/relocate-modules.patch
index 78e0bb8d85..5b11001e80 100644
--- a/meta/recipes-core/glib-2.0/files/relocate-modules.patch
+++ b/meta/recipes-core/glib-2.0/files/relocate-modules.patch
@@ -1,4 +1,4 @@
-From ee1792913173bbd7e45d51233d7524575056433f Mon Sep 17 00:00:00 2001
+From f55ffb17e28db7665ee293dca5113406191b0f49 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Fri, 11 Mar 2016 15:35:55 +0000
 Subject: [PATCH] glib-2.0: relocate the GIO module directory for native builds
diff --git a/meta/recipes-core/glib-2.0/files/skip-monotonic-time-similar.patch b/meta/recipes-core/glib-2.0/files/skip-monotonic-time-similar.patch
index 963a16788d..87413e2edb 100644
--- a/meta/recipes-core/glib-2.0/files/skip-monotonic-time-similar.patch
+++ b/meta/recipes-core/glib-2.0/files/skip-monotonic-time-similar.patch
@@ -1,4 +1,4 @@
-From 58f4c46c4c136bd332d7d22a91d0f3981675534e Mon Sep 17 00:00:00 2001
+From 54f5ac72105d37eacedfab483bce524c637e7479 Mon Sep 17 00:00:00 2001
 From: Pratik Farkase <pratik.farkase@est.tech>
 Date: Wed, 5 Aug 2026 08:00:00 +0000
 Subject: [PATCH] Skip /monotonic-time-ns/similar test
diff --git a/meta/recipes-core/glib-2.0/files/skip-timeout.patch b/meta/recipes-core/glib-2.0/files/skip-timeout.patch
index 8a45a49264..f0f9028c28 100644
--- a/meta/recipes-core/glib-2.0/files/skip-timeout.patch
+++ b/meta/recipes-core/glib-2.0/files/skip-timeout.patch
@@ -1,4 +1,4 @@
-From b98356628b38897423eb554941445f036b466e6d Mon Sep 17 00:00:00 2001
+From 1beb70b1e0b12b27b3017b2fac6168ed1f4d4934 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@arm.com>
 Date: Thu, 28 Mar 2024 16:27:09 +0000
 Subject: [PATCH] Skip /timeout/rounding test
diff --git a/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb b/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.3.bb
similarity index 100%
rename from meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb
rename to meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.3.bb
diff --git a/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb b/meta/recipes-core/glib-2.0/glib-2.0_2.90.3.bb
similarity index 100%
rename from meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb
rename to meta/recipes-core/glib-2.0/glib-2.0_2.90.3.bb
diff --git a/meta/recipes-core/glib-2.0/glib.inc b/meta/recipes-core/glib-2.0/glib.inc
index 3cdd36e52b..fea92fefe3 100644
--- a/meta/recipes-core/glib-2.0/glib.inc
+++ b/meta/recipes-core/glib-2.0/glib.inc
@@ -244,7 +244,7 @@ SRC_URI:append:class-native = " file://relocate-modules.patch \
                                 file://0001-meson.build-do-not-enable-pidfd-features-on-native-g.patch \
                               "
 
-SRC_URI[archive.sha256sum] = "edf473b4f5ee70a31d2410622ee605dc4a2c8c46dbc0ec53c9abbaf3960232fd"
+SRC_URI[archive.sha256sum] = "03210c169b2e5f122fd7e12070c7423f4fbf9139cecdeb9c6a11ef4d46773574"
 
 # Find any meson cross files in FILESPATH that are relevant for the current
 # build (using siteinfo) and add them to EXTRA_OEMESON.
-- 
2.47.1


--===============2426227249243244361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

Changes to packages/x86-64-v3-poky-linux/glib-2.0-initial (sysroot):
  /usr/lib/libgio-2.0.so.0 changed symlink target from libgio-2.0.so.0.9000.2 to libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0 changed symlink target from libgirepository-2.0.so.0.9000.2 to libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0 changed symlink target from libglib-2.0.so.0.9000.2 to libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0 changed symlink target from libgmodule-2.0.so.0.9000.2 to libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0 changed symlink target from libgobject-2.0.so.0.9000.2 to libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0 changed symlink target from libgthread-2.0.so.0.9000.2 to libgthread-2.0.so.0.9000.3
  /usr/lib/libgio-2.0.so.0.9000.2 moved to /usr/lib/libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0.9000.2 moved to /usr/lib/libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0.9000.2 moved to /usr/lib/libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0.9000.2 moved to /usr/lib/libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0.9000.2 moved to /usr/lib/libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0.9000.2 moved to /usr/lib/libgthread-2.0.so.0.9000.3
  /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.2-gdb.py moved to /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.3-gdb.py
  /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.2-gdb.py moved to /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.3-gdb.py
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-bash-completion: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-bash-completion: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-codegen: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-codegen: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-dbg: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-dbg: FILELIST: removed "/usr/lib/.debug/libgthread-2.0.so.0.9000.2 /usr/lib/.debug/libgobject-2.0.so.0.9000.2 /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.2-gdb.py /usr/lib/.debug/libgirepository-2.0.so.0.9000.2 /usr/lib/.debug/libgio-2.0.so.0.9000.2 /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.2-gdb.py /usr/lib/.debug/libgmodule-2.0.so.0.9000.2 /usr/lib/.debug/libglib-2.0.so.0.9000.2", added "/usr/lib/.debug/libgthread-2.0.so.0.9000.3 /usr/lib/.debug/libgobject-2.0.so.0.9000.3 /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.3-gdb.py /usr/lib/.debug/libgirepository-2.0.so.0.9000.3 /usr/lib/.debug/libgio-2.0.so.0.9000.3 /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.3-gdb.py /usr/lib/.debug/libgmodule-2.0.so.0.9000.3 /usr/lib/.debug/libglib-2.0.so.0.9000.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-dbg: PKGSIZE changed from 40809794 to 40820450 (+0%)
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-dbg: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-dev: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-dev: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-doc: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-doc: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ab: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ab: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-af: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-af: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-am: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-am: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-an: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-an: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ar: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ar: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-as: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-as: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ast: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ast: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-az: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-az: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-be+latin: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-be+latin: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-be: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-be: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bg: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bg: PKGSIZE changed from 187640 to 187634 (-0%)
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bg: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bn-in: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bn-in: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bn: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bn: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bs: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-bs: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ca+valencia: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ca+valencia: PKGSIZE changed from 130719 to 149078 (+14%)
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ca+valencia: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ca: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ca: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-cs: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-cs: PKGSIZE changed from 143137 to 142884 (-0%)
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-cs: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-cy: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-cy: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-da: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-da: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-de: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-de: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-dz: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-dz: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-el: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-el: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-en+shaw: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-en+shaw: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-en-ca: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-en-ca: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-en-gb: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-en-gb: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-eo: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-eo: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-es: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-es: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-et: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-et: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-eu: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-eu: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-fa: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-fa: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-fi: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-fi: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-fr: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-fr: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-fur: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-fur: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ga: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ga: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-gd: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-gd: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-gl: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-gl: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-gu: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-gu: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-he: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-he: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-hi: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-hi: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-hr: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-hr: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-hu: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-hu: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-hy: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-hy: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-id: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-id: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ie: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ie: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-is: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-is: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-it: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-it: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ja: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ja: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ka: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ka: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-kab: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-kab: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-kk: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-kk: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-kn: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-kn: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ko: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ko: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ku: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ku: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-lt: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-lt: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-lv: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-lv: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mai: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mai: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mg: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mg: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mk: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mk: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ml: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ml: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mn: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mn: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mr: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-mr: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ms: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ms: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-nb: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-nb: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-nds: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-nds: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ne: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ne: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-nl: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-nl: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-nn: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-nn: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-oc: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-oc: PKGSIZE changed from 149702 to 149594 (-0%)
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-oc: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-or: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-or: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-pa: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-pa: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-pl: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-pl: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ps: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ps: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-pt-br: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-pt-br: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-pt: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-pt: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ro: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ro: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ru: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ru: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-rw: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-rw: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sat: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sat: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-si: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-si: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sk: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sk: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sl: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sl: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sq: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sq: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sr+ije: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sr+ije: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sr+latin: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sr+latin: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sr: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sr: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sv: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-sv: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ta: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ta: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-te: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-te: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-tg: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-tg: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-th: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-th: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-tl: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-tl: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-tr: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-tr: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-tt: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-tt: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ug: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ug: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-uk: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-uk: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-vi: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-vi: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-wa: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-wa: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-xh: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-xh: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-yi: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-yi: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-zh-cn: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-zh-cn: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-zh-hk: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-zh-hk: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-zh-tw: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-zh-tw: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-ptest: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-ptest: PKGSIZE changed from 14296241 to 14296729 (+0%)
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-ptest: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-src: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-src: FILELIST: directory renamed /usr/src/debug/glib-2.0/2.90.2/gio/tests/modules -> /usr/src/debug/glib-2.0/2.90.3/gio/tests/modules, directory renamed /usr/src/debug/glib-2.0/2.90.2/girepository -> /usr/src/debug/glib-2.0/2.90.3/girepository, directory renamed /usr/src/debug/glib-2.0/2.90.2/gio -> /usr/src/debug/glib-2.0/2.90.3/gio, directory renamed /usr/src/debug/glib-2.0/2.90.2/girepository/tests -> /usr/src/debug/glib-2.0/2.90.3/girepository/tests, directory renamed /usr/src/debug/glib-2.0/2.90.2/gio/xdgmime -> /usr/src/debug/glib-2.0/2.90.3/gio/xdgmime, directory renamed /usr/src/debug/glib-2.0/2.90.2/gmodule -> /usr/src/debug/glib-2.0/2.90.3/gmodule, directory renamed /usr/src/debug/glib-2.0/2.90.2/girepository/cmph -> /usr/src/debug/glib-2.0/2.90.3/girepository/cmph, directory renamed /usr/src/debug/glib-2.0/2.90.2/gmodule/tests -> /usr/src/debug/glib-2.0/2.90.3/gmodule/tests, directory renamed /usr/src/debug/glib-2.0/2.90.2/gi
 o/tests/gdbus-object-manager-example -> /usr/src/debug/glib-2.0/2.90.3/gio/tests/gdbus-object-manager-example, directory renamed /usr/src/debug/glib-2.0/2.90.2/glib/libcharset -> /usr/src/debug/glib-2.0/2.90.3/glib/libcharset, directory renamed /usr/src/debug/glib-2.0/2.90.2/girepository/compiler -> /usr/src/debug/glib-2.0/2.90.3/girepository/compiler, directory renamed /usr/src/debug/glib-2.0/2.90.2/girepository/decompiler -> /usr/src/debug/glib-2.0/2.90.3/girepository/decompiler, directory renamed /usr/src/debug/glib-2.0/2.90.2/gio/tests -> /usr/src/debug/glib-2.0/2.90.3/gio/tests, directory renamed /usr/src/debug/glib-2.0/2.90.2/glib -> /usr/src/debug/glib-2.0/2.90.3/glib, directory renamed /usr/src/debug/glib-2.0/2.90.2/subprojects/gvdb/gvdb -> /usr/src/debug/glib-2.0/2.90.3/subprojects/gvdb/gvdb, directory renamed /usr/src/debug/glib-2.0/2.90.2/gobject/tests -> /usr/src/debug/glib-2.0/2.90.3/gobject/tests, directory renamed /usr/src/debug/glib-2.0/2.90.2/gthread -> /usr/src/deb
 ug/glib-2.0/2.90.3/gthread, directory renamed /usr/src/debug/glib-2.0/2.90.2/glib/tests -> /usr/src/debug/glib-2.0/2.90.3/glib/tests, directory renamed /usr/src/debug/glib-2.0/2.90.2/gobject/tests/performance -> /usr/src/debug/glib-2.0/2.90.3/gobject/tests/performance, directory renamed /usr/src/debug/glib-2.0/2.90.2/gthread/tests -> /usr/src/debug/glib-2.0/2.90.3/gthread/tests, directory renamed /usr/src/debug/glib-2.0/2.90.2/girepository/inspector -> /usr/src/debug/glib-2.0/2.90.3/girepository/inspector, directory renamed /usr/src/debug/glib-2.0/2.90.2/glib/deprecated -> /usr/src/debug/glib-2.0/2.90.3/glib/deprecated, directory renamed /usr/src/debug/glib-2.0/2.90.2/gobject -> /usr/src/debug/glib-2.0/2.90.3/gobject, directory renamed /usr/src/debug/glib-2.0/2.90.2/glib/tests/path-test-subdir -> /usr/src/debug/glib-2.0/2.90.3/glib/tests/path-test-subdir, directory renamed /usr/src/debug/glib-2.0/2.90.2/gio/inotify -> /usr/src/debug/glib-2.0/2.90.3/gio/inotify
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-src: PKGSIZE changed from 26124103 to 26133007 (+0%)
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-src: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-staticdev: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-staticdev: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-utils: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-utils: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0: FILELIST: removed "/usr/lib/libglib-2.0.so.0.9000.2 /usr/lib/libgthread-2.0.so.0.9000.2 /usr/lib/libgobject-2.0.so.0.9000.2 /usr/lib/libgio-2.0.so.0.9000.2 /usr/lib/libgirepository-2.0.so.0.9000.2 /usr/lib/libgmodule-2.0.so.0.9000.2", added "/usr/lib/libglib-2.0.so.0.9000.3 /usr/lib/libgthread-2.0.so.0.9000.3 /usr/lib/libgobject-2.0.so.0.9000.3 /usr/lib/libgio-2.0.so.0.9000.3 /usr/lib/libgirepository-2.0.so.0.9000.3 /usr/lib/libgmodule-2.0.so.0.9000.3"
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0: PV changed from "2.90.2" to "2.90.3"
packages/x86-64-v3-poky-linux/glib-2.0: PKGV changed from 2.90.2 [default] to 2.90.3 [default]
packages/x86-64-v3-poky-linux/glib-2.0: SRC_URI changed from "https://download.gnome.org/sources//glib/2.90/glib-2.90.2.tar.xz;name=archive file://run-ptest file://0001-Fix-DATADIRNAME-on-uclibc-Linux.patch file://0001-Remove-the-warning-about-deprecated-paths-in-schemas.patch file://0001-Install-gio-querymodules-as-libexec_PROGRAM.patch file://0001-Do-not-write-bindir-into-pkg-config-files.patch file://0001-meson-Run-atomics-test-on-clang-as-well.patch file://0001-gio-tests-resources.c-comment-out-a-build-host-only-.patch file://0010-Do-not-hardcode-python-path-into-various-tools.patch file://skip-timeout.patch file://skip-monotonic-time-similar.patch file://0001-tests-gdbus-server-auth-Create-the-long-path-inside-.patch file://0001-girepository-Only-prepend-library-path-for-g-ir-scann.patch file://0001-Wsign-conversion-warning-on-arm64-OpenBSD-in-GString-tests.patch file://0001-tests-Allow-1us-rounding-difference-in-ready-time-ch.patch" to "https://download.gnome.org/sources//glib/
 2.90/glib-2.90.3.tar.xz;name=archive file://run-ptest file://0001-Fix-DATADIRNAME-on-uclibc-Linux.patch file://0001-Remove-the-warning-about-deprecated-paths-in-schemas.patch file://0001-Install-gio-querymodules-as-libexec_PROGRAM.patch file://0001-Do-not-write-bindir-into-pkg-config-files.patch file://0001-meson-Run-atomics-test-on-clang-as-well.patch file://0001-gio-tests-resources.c-comment-out-a-build-host-only-.patch file://0010-Do-not-hardcode-python-path-into-various-tools.patch file://skip-timeout.patch file://skip-monotonic-time-similar.patch file://0001-tests-gdbus-server-auth-Create-the-long-path-inside-.patch file://0001-girepository-Only-prepend-library-path-for-g-ir-scann.patch file://0001-Wsign-conversion-warning-on-arm64-OpenBSD-in-GString-tests.patch file://0001-tests-Allow-1us-rounding-difference-in-ready-time-ch.patch"
packages/x86-64-v3-poky-linux/glib-2.0: PV changed from "2.90.2" to "2.90.3"
Changes to packages/x86-64-v3-poky-linux/glib-2.0 (sysroot):
  /usr/lib/libgio-2.0.so.0 changed symlink target from libgio-2.0.so.0.9000.2 to libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0 changed symlink target from libgirepository-2.0.so.0.9000.2 to libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0 changed symlink target from libglib-2.0.so.0.9000.2 to libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0 changed symlink target from libgmodule-2.0.so.0.9000.2 to libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0 changed symlink target from libgobject-2.0.so.0.9000.2 to libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0 changed symlink target from libgthread-2.0.so.0.9000.2 to libgthread-2.0.so.0.9000.3
  /usr/lib/libgio-2.0.so.0.9000.2 moved to /usr/lib/libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0.9000.2 moved to /usr/lib/libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0.9000.2 moved to /usr/lib/libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0.9000.2 moved to /usr/lib/libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0.9000.2 moved to /usr/lib/libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0.9000.2 moved to /usr/lib/libgthread-2.0.so.0.9000.3
  /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.2-gdb.py moved to /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.3-gdb.py
  /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.2-gdb.py moved to /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.3-gdb.py
Changes to packages/x86_64-linux/glib-2.0-native (sysroot):
  /usr/lib/libgio-2.0.so.0 changed symlink target from libgio-2.0.so.0.9000.2 to libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0 changed symlink target from libgirepository-2.0.so.0.9000.2 to libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0 changed symlink target from libglib-2.0.so.0.9000.2 to libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0 changed symlink target from libgmodule-2.0.so.0.9000.2 to libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0 changed symlink target from libgobject-2.0.so.0.9000.2 to libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0 changed symlink target from libgthread-2.0.so.0.9000.2 to libgthread-2.0.so.0.9000.3
  /usr/lib/libgio-2.0.so.0.9000.2 moved to /usr/lib/libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0.9000.2 moved to /usr/lib/libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0.9000.2 moved to /usr/lib/libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0.9000.2 moved to /usr/lib/libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0.9000.2 moved to /usr/lib/libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0.9000.2 moved to /usr/lib/libgthread-2.0.so.0.9000.3

--===============2426227249243244361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

Changes to packages/x86-64-v3-poky-linux/glib-2.0-initial (sysroot):
  /usr/lib/libgio-2.0.so.0 changed symlink target from libgio-2.0.so.0.9000.2 to libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0 changed symlink target from libgirepository-2.0.so.0.9000.2 to libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0 changed symlink target from libglib-2.0.so.0.9000.2 to libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0 changed symlink target from libgmodule-2.0.so.0.9000.2 to libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0 changed symlink target from libgobject-2.0.so.0.9000.2 to libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0 changed symlink target from libgthread-2.0.so.0.9000.2 to libgthread-2.0.so.0.9000.3
  /usr/lib/libgio-2.0.so.0.9000.2 moved to /usr/lib/libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0.9000.2 moved to /usr/lib/libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0.9000.2 moved to /usr/lib/libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0.9000.2 moved to /usr/lib/libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0.9000.2 moved to /usr/lib/libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0.9000.2 moved to /usr/lib/libgthread-2.0.so.0.9000.3
  /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.2-gdb.py moved to /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.3-gdb.py
  /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.2-gdb.py moved to /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.3-gdb.py
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0-locale-ca+valencia: PKGSIZE changed from 130719 to 149078 (+14%)
packages/x86-64-v3-poky-linux/glib-2.0/glib-2.0: FILELIST: removed "/usr/lib/libgio-2.0.so.0.9000.2 /usr/lib/libgmodule-2.0.so.0.9000.2 /usr/lib/libgthread-2.0.so.0.9000.2 /usr/lib/libglib-2.0.so.0.9000.2 /usr/lib/libgobject-2.0.so.0.9000.2 /usr/lib/libgirepository-2.0.so.0.9000.2", added "/usr/lib/libgio-2.0.so.0.9000.3 /usr/lib/libgmodule-2.0.so.0.9000.3 /usr/lib/libglib-2.0.so.0.9000.3 /usr/lib/libgthread-2.0.so.0.9000.3 /usr/lib/libgobject-2.0.so.0.9000.3 /usr/lib/libgirepository-2.0.so.0.9000.3"
Changes to packages/x86-64-v3-poky-linux/glib-2.0 (sysroot):
  /usr/lib/libgio-2.0.so.0 changed symlink target from libgio-2.0.so.0.9000.2 to libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0 changed symlink target from libgirepository-2.0.so.0.9000.2 to libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0 changed symlink target from libglib-2.0.so.0.9000.2 to libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0 changed symlink target from libgmodule-2.0.so.0.9000.2 to libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0 changed symlink target from libgobject-2.0.so.0.9000.2 to libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0 changed symlink target from libgthread-2.0.so.0.9000.2 to libgthread-2.0.so.0.9000.3
  /usr/lib/libgio-2.0.so.0.9000.2 moved to /usr/lib/libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0.9000.2 moved to /usr/lib/libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0.9000.2 moved to /usr/lib/libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0.9000.2 moved to /usr/lib/libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0.9000.2 moved to /usr/lib/libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0.9000.2 moved to /usr/lib/libgthread-2.0.so.0.9000.3
  /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.2-gdb.py moved to /usr/share/gdb/auto-load/usr/lib/libglib-2.0.so.0.9000.3-gdb.py
  /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.2-gdb.py moved to /usr/share/gdb/auto-load/usr/lib/libgobject-2.0.so.0.9000.3-gdb.py
Changes to packages/x86_64-linux/glib-2.0-native (sysroot):
  /usr/lib/libgio-2.0.so.0 changed symlink target from libgio-2.0.so.0.9000.2 to libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0 changed symlink target from libgirepository-2.0.so.0.9000.2 to libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0 changed symlink target from libglib-2.0.so.0.9000.2 to libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0 changed symlink target from libgmodule-2.0.so.0.9000.2 to libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0 changed symlink target from libgobject-2.0.so.0.9000.2 to libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0 changed symlink target from libgthread-2.0.so.0.9000.2 to libgthread-2.0.so.0.9000.3
  /usr/lib/libgio-2.0.so.0.9000.2 moved to /usr/lib/libgio-2.0.so.0.9000.3
  /usr/lib/libgirepository-2.0.so.0.9000.2 moved to /usr/lib/libgirepository-2.0.so.0.9000.3
  /usr/lib/libglib-2.0.so.0.9000.2 moved to /usr/lib/libglib-2.0.so.0.9000.3
  /usr/lib/libgmodule-2.0.so.0.9000.2 moved to /usr/lib/libgmodule-2.0.so.0.9000.3
  /usr/lib/libgobject-2.0.so.0.9000.2 moved to /usr/lib/libgobject-2.0.so.0.9000.3
  /usr/lib/libgthread-2.0.so.0.9000.2 moved to /usr/lib/libgthread-2.0.so.0.9000.3

--===============2426227249243244361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="glib-2.0-changelog.txt"

Overview of changes in GLib 2.90.3, 2026-12-18
==============================================

--===============2426227249243244361==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="glib-2.0-initial-changelog.txt"

Overview of changes in GLib 2.90.3, 2026-12-18
==============================================

--===============2426227249243244361==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-glib-2.0-initial-glib-2.0-upgrade-2.90.2-2.90.3.patch"

RnJvbSA0OGI2YjY4Njk4NTk1M2FkZjk5M2E2ZjQxMTYxOTExM2ZhZTdlYjg2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTkgRGVjIDIwMjYgMDU6MTY6MDkgKzAwMDAKU3ViamVjdDogW1BBVENIXSBn
bGliLTIuMC1pbml0aWFsLGdsaWItMi4wOiB1cGdyYWRlIDIuOTAuMiAtPiAyLjkwLjMKCk92ZXJ2
aWV3IG9mIGNoYW5nZXMgaW4gR0xpYiAyLjkwLjMsIDIwMjYtMTItMTgKPT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQotLS0KIC4uLi8wMDAxLURvLW5vdC13cml0
ZS1iaW5kaXItaW50by1wa2ctY29uZmlnLWZpbGVzLnBhdGNoICB8IDIgKy0KIC4uLi9maWxlcy8w
MDAxLUZpeC1EQVRBRElSTkFNRS1vbi11Y2xpYmMtTGludXgucGF0Y2ggICAgICB8IDIgKy0KIC4u
LjAwMDEtSW5zdGFsbC1naW8tcXVlcnltb2R1bGVzLWFzLWxpYmV4ZWNfUFJPR1JBTS5wYXRjaCB8
IDIgKy0KIC4uLnZlLXRoZS13YXJuaW5nLWFib3V0LWRlcHJlY2F0ZWQtcGF0aHMtaW4tc2NoZW1h
cy5wYXRjaCB8IDIgKy0KIC4uLmVyc2lvbi13YXJuaW5nLW9uLWFybTY0LU9wZW5CU0QtaW4tR1N0
cmluZy10ZXN0cy5wYXRjaCB8IDQgKystLQogLi4udGVzdHMtcmVzb3VyY2VzLmMtY29tbWVudC1v
dXQtYS1idWlsZC1ob3N0LW9ubHktLnBhdGNoIHwgMiArLQogLi4ub3NpdG9yeS1Pbmx5LXByZXBl
bmQtbGlicmFyeS1wYXRoLWZvci1nLWlyLXNjYW5uLnBhdGNoIHwgMiArLQogLi4uLzAwMDEtbWVz
b24tUnVuLWF0b21pY3MtdGVzdC1vbi1jbGFuZy1hcy13ZWxsLnBhdGNoICAgIHwgNCArKy0tCiAu
Li5uLmJ1aWxkLWRvLW5vdC1lbmFibGUtcGlkZmQtZmVhdHVyZXMtb24tbmF0aXZlLWcucGF0Y2gg
fCA0ICsrLS0KIC4uLnMtQWxsb3ctMXVzLXJvdW5kaW5nLWRpZmZlcmVuY2UtaW4tcmVhZHktdGlt
ZS1jaC5wYXRjaCB8IDggKystLS0tLS0KIC4uLnMtZ2RidXMtc2VydmVyLWF1dGgtQ3JlYXRlLXRo
ZS1sb25nLXBhdGgtaW5zaWRlLS5wYXRjaCB8IDIgKy0KIC4uLjAtRG8tbm90LWhhcmRjb2RlLXB5
dGhvbi1wYXRoLWludG8tdmFyaW91cy10b29scy5wYXRjaCB8IDIgKy0KIG1ldGEvcmVjaXBlcy1j
b3JlL2dsaWItMi4wL2ZpbGVzL3JlbG9jYXRlLW1vZHVsZXMucGF0Y2ggICB8IDIgKy0KIC4uLi9n
bGliLTIuMC9maWxlcy9za2lwLW1vbm90b25pYy10aW1lLXNpbWlsYXIucGF0Y2ggICAgICB8IDIg
Ky0KIG1ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzL3NraXAtdGltZW91dC5wYXRjaCAg
ICAgICB8IDIgKy0KIC4uLmItMi4wLWluaXRpYWxfMi45MC4yLmJiID0+IGdsaWItMi4wLWluaXRp
YWxfMi45MC4zLmJifSB8IDAKIC4uLi9nbGliLTIuMC97Z2xpYi0yLjBfMi45MC4yLmJiID0+IGds
aWItMi4wXzIuOTAuMy5iYn0gICB8IDAKIG1ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2dsaWIu
aW5jICAgICAgICAgICAgICAgICAgICAgICB8IDIgKy0KIDE4IGZpbGVzIGNoYW5nZWQsIDIwIGlu
c2VydGlvbnMoKyksIDI0IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1jb3JlL2ds
aWItMi4wL3tnbGliLTIuMC1pbml0aWFsXzIuOTAuMi5iYiA9PiBnbGliLTIuMC1pbml0aWFsXzIu
OTAuMy5iYn0gKDEwMCUpCiByZW5hbWUgbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAve2dsaWIt
Mi4wXzIuOTAuMi5iYiA9PiBnbGliLTIuMF8yLjkwLjMuYmJ9ICgxMDAlKQoKZGlmZiAtLWdpdCBh
L21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtRG8tbm90LXdyaXRlLWJpbmRp
ci1pbnRvLXBrZy1jb25maWctZmlsZXMucGF0Y2ggYi9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIu
MC9maWxlcy8wMDAxLURvLW5vdC13cml0ZS1iaW5kaXItaW50by1wa2ctY29uZmlnLWZpbGVzLnBh
dGNoCmluZGV4IGE3OGYzOGFiY2EuLmU3YzM1ZWQ0NTggMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBl
cy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtRG8tbm90LXdyaXRlLWJpbmRpci1pbnRvLXBrZy1j
b25maWctZmlsZXMucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMv
MDAwMS1Eby1ub3Qtd3JpdGUtYmluZGlyLWludG8tcGtnLWNvbmZpZy1maWxlcy5wYXRjaApAQCAt
MSw0ICsxLDQgQEAKLUZyb20gMDAzM2ZiZGM5NWU5ZDYwYWUxNGI2YjRlM2Y2ZDczZmE4YTEyNDE4
YiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gZDdjMzRmNDBmM2YzZDkwYzZlNTkwMDBi
NTdkN2QwYmExZDc4M2MwOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEFsZXhhbmRl
ciBLYW5hdmluIDxhbGV4LmthbmF2aW5AZ21haWwuY29tPgogRGF0ZTogRnJpLCAxNSBGZWIgMjAx
OSAxMToxNzoyNyArMDEwMAogU3ViamVjdDogW1BBVENIXSBEbyBub3QgcHJlZml4IGV4ZWN1dGFi
bGVzIHdpdGggJGJpbmRpciBpbiBwa2ctY29uZmlnIGZpbGVzCmRpZmYgLS1naXQgYS9tZXRhL3Jl
Y2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAxLUZpeC1EQVRBRElSTkFNRS1vbi11Y2xpYmMt
TGludXgucGF0Y2ggYi9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAxLUZpeC1E
QVRBRElSTkFNRS1vbi11Y2xpYmMtTGludXgucGF0Y2gKaW5kZXggMTFkYTE2NGRlMy4uZTAyYWRm
MmQzNSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvMDAwMS1G
aXgtREFUQURJUk5BTUUtb24tdWNsaWJjLUxpbnV4LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1j
b3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtRml4LURBVEFESVJOQU1FLW9uLXVjbGliYy1MaW51eC5w
YXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gZjcyYTVhZjA5YjEyZjhjNjE3NGMxNTAxYWQ3MzNj
NzMxN2Q2MDdjNSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gM2ViYjU0N2U0YzA2NTNk
NWU4NDRhMTcwM2U4YzUyM2M2Zjg2Njg5YSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206
IEtoZW0gUmFqIDxyYWoua2hlbUBnbWFpbC5jb20+CiBEYXRlOiBTYXQsIDE1IE1hciAyMDE0IDIy
OjQyOjI5IC0wNzAwCiBTdWJqZWN0OiBbUEFUQ0hdIEZpeCBEQVRBRElSTkFNRSBvbiB1Y2xpYmMv
TGludXgKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEt
SW5zdGFsbC1naW8tcXVlcnltb2R1bGVzLWFzLWxpYmV4ZWNfUFJPR1JBTS5wYXRjaCBiL21ldGEv
cmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtSW5zdGFsbC1naW8tcXVlcnltb2R1bGVz
LWFzLWxpYmV4ZWNfUFJPR1JBTS5wYXRjaAppbmRleCA5ZTM3NWYwNjQ5Li4yMmM2NDY1MjA2IDEw
MDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAxLUluc3RhbGwt
Z2lvLXF1ZXJ5bW9kdWxlcy1hcy1saWJleGVjX1BST0dSQU0ucGF0Y2gKKysrIGIvbWV0YS9yZWNp
cGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvMDAwMS1JbnN0YWxsLWdpby1xdWVyeW1vZHVsZXMtYXMt
bGliZXhlY19QUk9HUkFNLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAxNDlmZWQ3ZDMwNTM2
YTRlMjQxMzVmYmEwNDVjNTIzMTljN2VhOThmIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJv
bSAyNjg0MmQ1NDljMWI4MGE4NDU0NDQyYmI5MzgxNjhiNDg5YzRlYjYzIE1vbiBTZXAgMTcgMDA6
MDA6MDAgMjAwMQogRnJvbTogSnVzc2kgS3Vra29uZW4gPGp1c3NpLmt1a2tvbmVuQGludGVsLmNv
bT4KIERhdGU6IFR1ZSwgMjIgTWFyIDIwMTYgMTU6MTQ6NTggKzAyMDAKIFN1YmplY3Q6IFtQQVRD
SF0gSW5zdGFsbCBnaW8tcXVlcnltb2R1bGVzIGFzIGxpYmV4ZWNfUFJPR1JBTQpkaWZmIC0tZ2l0
IGEvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvMDAwMS1SZW1vdmUtdGhlLXdhcm5p
bmctYWJvdXQtZGVwcmVjYXRlZC1wYXRocy1pbi1zY2hlbWFzLnBhdGNoIGIvbWV0YS9yZWNpcGVz
LWNvcmUvZ2xpYi0yLjAvZmlsZXMvMDAwMS1SZW1vdmUtdGhlLXdhcm5pbmctYWJvdXQtZGVwcmVj
YXRlZC1wYXRocy1pbi1zY2hlbWFzLnBhdGNoCmluZGV4IDYzMzVkNWI5MmQuLjczYzU5MDZlZmUg
MTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtUmVtb3Zl
LXRoZS13YXJuaW5nLWFib3V0LWRlcHJlY2F0ZWQtcGF0aHMtaW4tc2NoZW1hcy5wYXRjaAorKysg
Yi9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAxLVJlbW92ZS10aGUtd2Fybmlu
Zy1hYm91dC1kZXByZWNhdGVkLXBhdGhzLWluLXNjaGVtYXMucGF0Y2gKQEAgLTEsNCArMSw0IEBA
Ci1Gcm9tIGRlYWQ5MjlkY2VjYTM4MmQyYjViZGIxZTQxZmE0YzNhMjA2NjI5OTUgTW9uIFNlcCAx
NyAwMDowMDowMCAyMDAxCitGcm9tIDg2YTRkMTk0NzFjZDU1MWIwZGYxM2I0MDRmYTRkMmE0MTE5
ZWI1YWUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbGV4YW5kZXIgS2FuYXZpbiA8
YWxleC5rYW5hdmluQGdtYWlsLmNvbT4KIERhdGU6IEZyaSwgMTIgSnVuIDIwMTUgMTc6MDg6NDYg
KzAzMDAKIFN1YmplY3Q6IFtQQVRDSF0gUmVtb3ZlIHRoZSB3YXJuaW5nIGFib3V0IGRlcHJlY2F0
ZWQgcGF0aHMgaW4gc2NoZW1hcwpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0y
LjAvZmlsZXMvMDAwMS1Xc2lnbi1jb252ZXJzaW9uLXdhcm5pbmctb24tYXJtNjQtT3BlbkJTRC1p
bi1HU3RyaW5nLXRlc3RzLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMv
MDAwMS1Xc2lnbi1jb252ZXJzaW9uLXdhcm5pbmctb24tYXJtNjQtT3BlbkJTRC1pbi1HU3RyaW5n
LXRlc3RzLnBhdGNoCmluZGV4IDA1NmIyMjY5NWQuLmFjYjA1NzAwOGMgMTAwNjQ0Ci0tLSBhL21l
dGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtV3NpZ24tY29udmVyc2lvbi13YXJu
aW5nLW9uLWFybTY0LU9wZW5CU0QtaW4tR1N0cmluZy10ZXN0cy5wYXRjaAorKysgYi9tZXRhL3Jl
Y2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAxLVdzaWduLWNvbnZlcnNpb24td2FybmluZy1v
bi1hcm02NC1PcGVuQlNELWluLUdTdHJpbmctdGVzdHMucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1G
cm9tIDI5ZmI4NDczNWM5YzFjZTBjM2I3MmQzZmMyMWJkZjk3NDRlMzdmNjQgTW9uIFNlcCAxNyAw
MDowMDowMCAyMDAxCitGcm9tIDgzOTQzODBlMTQ0Nzc1YTliODU1Y2ZlODI2YWJjZjQ4Y2ZjMTIx
MGUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbnRvaW5lIEphY291dG90IDxhamFj
b3V0b3RAb3BlbmJzZC5vcmc+CiBEYXRlOiBTdW4sIDI1IE9jdCAyMDI2IDE5OjMzOjU2ICswMDAw
CiBTdWJqZWN0OiBbUEFUQ0hdIC1Xc2lnbi1jb252ZXJzaW9uIHdhcm5pbmcgb24gYXJtNjQgT3Bl
bkJTRCBpbiBHU3RyaW5nIHRlc3RzCkBAIC0xNiw3ICsxNiw3IEBAIFNpZ25lZC1vZmYtYnk6IEto
ZW0gUmFqIDxraGVtLnJhakBvc3MucXVhbGNvbW0uY29tPgogIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogCiBkaWZmIC0tZ2l0IGEvZ2xpYi90ZXN0cy9zdHJp
bmcuYyBiL2dsaWIvdGVzdHMvc3RyaW5nLmMKLWluZGV4IDNkOTIyOTYxNjkyLi43M2ExMjVkNDEx
NiAxMDA2NDQKK2luZGV4IDNkOTIyOTYuLjczYTEyNWQgMTAwNjQ0CiAtLS0gYS9nbGliL3Rlc3Rz
L3N0cmluZy5jCiArKysgYi9nbGliL3Rlc3RzL3N0cmluZy5jCiBAQCAtMzQ4LDcgKzM0OCw3IEBA
IHRlc3Rfc3RyaW5nX3ByZXBlbmRfYyAodm9pZCkKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1j
b3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtZ2lvLXRlc3RzLXJlc291cmNlcy5jLWNvbW1lbnQtb3V0
LWEtYnVpbGQtaG9zdC1vbmx5LS5wYXRjaCBiL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2Zp
bGVzLzAwMDEtZ2lvLXRlc3RzLXJlc291cmNlcy5jLWNvbW1lbnQtb3V0LWEtYnVpbGQtaG9zdC1v
bmx5LS5wYXRjaAppbmRleCAyN2JmZjhmMjAxLi40MDU3MjM3MzMzIDEwMDY0NAotLS0gYS9tZXRh
L3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAxLWdpby10ZXN0cy1yZXNvdXJjZXMuYy1j
b21tZW50LW91dC1hLWJ1aWxkLWhvc3Qtb25seS0ucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWNv
cmUvZ2xpYi0yLjAvZmlsZXMvMDAwMS1naW8tdGVzdHMtcmVzb3VyY2VzLmMtY29tbWVudC1vdXQt
YS1idWlsZC1ob3N0LW9ubHktLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBiYjY3M2M2NzY1
YjM1OTY2M2I1NmE2YTRmMGZlZGY1OWUxYTQ4NmNiIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQor
RnJvbSBjZjg1MDU5MWU4ZDU4MzMxNGQxNzNiNDg0MGI5NWEzZTZmN2RiN2ExIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQogRnJvbTogQWxleGFuZGVyIEthbmF2aW4gPGFsZXgua2FuYXZpbkBnbWFp
bC5jb20+CiBEYXRlOiBXZWQsIDggSmFuIDIwMjAgMTg6MjI6NDYgKzAxMDAKIFN1YmplY3Q6IFtQ
QVRDSF0gZ2lvL3Rlc3RzL3Jlc291cmNlcy5jOiBjb21tZW50IG91dCBhIGJ1aWxkIGhvc3Qtb25s
eSB0ZXN0CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAx
LWdpcmVwb3NpdG9yeS1Pbmx5LXByZXBlbmQtbGlicmFyeS1wYXRoLWZvci1nLWlyLXNjYW5uLnBh
dGNoIGIvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvMDAwMS1naXJlcG9zaXRvcnkt
T25seS1wcmVwZW5kLWxpYnJhcnktcGF0aC1mb3ItZy1pci1zY2Fubi5wYXRjaAppbmRleCBkY2Ri
MTE4MmViLi5lYWMxZmUwNDk3IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIu
MC9maWxlcy8wMDAxLWdpcmVwb3NpdG9yeS1Pbmx5LXByZXBlbmQtbGlicmFyeS1wYXRoLWZvci1n
LWlyLXNjYW5uLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAw
MDEtZ2lyZXBvc2l0b3J5LU9ubHktcHJlcGVuZC1saWJyYXJ5LXBhdGgtZm9yLWctaXItc2Nhbm4u
cGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDRmN2JiNzg2ZmZlNzg3OThmMjgwMDE2YWY0NjJm
MDg0OGI3ZTNlNDcgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDFjMTYyNjJjMmRhZWIy
NjE3YTVmMWJkMTljYTNhNzE1MmZhOWIyMjkgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9t
OiBKYWlwYXVsIENoZWVybmFtIDxqYWlwYXVsLmNoZWVybmFtQGVzdC50ZWNoPgogRGF0ZTogVGh1
LCAyNiBOb3YgMjAyNiAxMDowNjo0MCArMDAwMAogU3ViamVjdDogW1BBVENIXSBnaXJlcG9zaXRv
cnk6IE9ubHkgcHJlcGVuZCBsaWJyYXJ5IHBhdGggZm9yIGctaXItc2Nhbm5lciB3aGVuCmRpZmYg
LS1naXQgYS9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAxLW1lc29uLVJ1bi1h
dG9taWNzLXRlc3Qtb24tY2xhbmctYXMtd2VsbC5wYXRjaCBiL21ldGEvcmVjaXBlcy1jb3JlL2ds
aWItMi4wL2ZpbGVzLzAwMDEtbWVzb24tUnVuLWF0b21pY3MtdGVzdC1vbi1jbGFuZy1hcy13ZWxs
LnBhdGNoCmluZGV4IGM2MTlmODUxYmIuLjNiOTIzOTE1NzMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtbWVzb24tUnVuLWF0b21pY3MtdGVzdC1vbi1j
bGFuZy1hcy13ZWxsLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVz
LzAwMDEtbWVzb24tUnVuLWF0b21pY3MtdGVzdC1vbi1jbGFuZy1hcy13ZWxsLnBhdGNoCkBAIC0x
LDQgKzEsNCBAQAotRnJvbSA4NDhlMDdlZWJiNjE1MTcyY2Y2MzEzY2U5ZmZlYzRkNmU1ODYwZmEw
IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA5ZjhjYjM5NWQ0MjRiZGQwNDQyZTI3M2E2
N2E1YTMwNGM2MThiZDI4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogS2hlbSBSYWog
PHJhai5raGVtQGdtYWlsLmNvbT4KIERhdGU6IFNhdCwgMTIgT2N0IDIwMTkgMTc6NDY6MjYgLTA3
MDAKIFN1YmplY3Q6IFtQQVRDSF0gbWVzb246IFJ1biBhdG9taWNzIHRlc3Qgb24gY2xhbmcgYXMg
d2VsbApAQCAtMTQsNyArMTQsNyBAQCBTaWduZWQtb2ZmLWJ5OiBLaGVtIFJhaiA8cmFqLmtoZW1A
Z21haWwuY29tPgogIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigt
KQogCiBkaWZmIC0tZ2l0IGEvbWVzb24uYnVpbGQgYi9tZXNvbi5idWlsZAotaW5kZXggOWYwNzM2
Mi4uMmYwODFlMyAxMDA2NDQKK2luZGV4IDg0YWQyOTkuLmEwODBmZWIgMTAwNjQ0CiAtLS0gYS9t
ZXNvbi5idWlsZAogKysrIGIvbWVzb24uYnVpbGQKIEBAIC0yMTAxLDcgKzIxMDEsNyBAQCBhdG9t
aWNkZWZpbmUgPSAnJycKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2Zp
bGVzLzAwMDEtbWVzb24uYnVpbGQtZG8tbm90LWVuYWJsZS1waWRmZC1mZWF0dXJlcy1vbi1uYXRp
dmUtZy5wYXRjaCBiL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtbWVzb24u
YnVpbGQtZG8tbm90LWVuYWJsZS1waWRmZC1mZWF0dXJlcy1vbi1uYXRpdmUtZy5wYXRjaAppbmRl
eCA2MDc5NjM3MWQ5Li5mNjBkM2I1N2E5IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtY29yZS9n
bGliLTIuMC9maWxlcy8wMDAxLW1lc29uLmJ1aWxkLWRvLW5vdC1lbmFibGUtcGlkZmQtZmVhdHVy
ZXMtb24tbmF0aXZlLWcucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmls
ZXMvMDAwMS1tZXNvbi5idWlsZC1kby1ub3QtZW5hYmxlLXBpZGZkLWZlYXR1cmVzLW9uLW5hdGl2
ZS1nLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSA5MTA1MWNhMTVkOTc0ZjUwYzYyNzcyNGI4
Nzg3MTg1NzlmNGQyOGM3IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSAwMDg5MGIyMzhj
OWM5OGQyOTYyZmRhMWM0NTQ1YTRhYjljOGUyMmM4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQog
RnJvbTogQWxleGFuZGVyIEthbmF2aW4gPGFsZXhAbGludXRyb25peC5kZT4KIERhdGU6IFNhdCwg
MTYgU2VwIDIwMjMgMjI6Mjg6MjcgKzAyMDAKIFN1YmplY3Q6IFtQQVRDSF0gbWVzb24uYnVpbGQ6
IGRvIG5vdCBlbmFibGUgcGlkZmQgZmVhdHVyZXMgb24gbmF0aXZlIGdsaWIKQEAgLTE0LDcgKzE0
LDcgQEAgU2lnbmVkLW9mZi1ieTogQWxleGFuZGVyIEthbmF2aW4gPGFsZXhAbGludXRyb25peC5k
ZT4KICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiAKIGRp
ZmYgLS1naXQgYS9tZXNvbi5idWlsZCBiL21lc29uLmJ1aWxkCi1pbmRleCAyZjA4MWUzLi41YTY2
ZWQ1IDEwMDY0NAoraW5kZXggYTA4MGZlYi4uOTM1OGFhMyAxMDA2NDQKIC0tLSBhL21lc29uLmJ1
aWxkCiArKysgYi9tZXNvbi5idWlsZAogQEAgLTEwOTUsNyArMTA5NSw4IEBAIGlmIGNjLmxpbmtz
KCcnJyNpbmNsdWRlIDxzeXMvc3lzY2FsbC5oPgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWNv
cmUvZ2xpYi0yLjAvZmlsZXMvMDAwMS10ZXN0cy1BbGxvdy0xdXMtcm91bmRpbmctZGlmZmVyZW5j
ZS1pbi1yZWFkeS10aW1lLWNoLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmls
ZXMvMDAwMS10ZXN0cy1BbGxvdy0xdXMtcm91bmRpbmctZGlmZmVyZW5jZS1pbi1yZWFkeS10aW1l
LWNoLnBhdGNoCmluZGV4IGVkNzk4NmY2MmIuLmM1MWIxOGNlNTcgMTAwNjQ0Ci0tLSBhL21ldGEv
cmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMDEtdGVzdHMtQWxsb3ctMXVzLXJvdW5kaW5n
LWRpZmZlcmVuY2UtaW4tcmVhZHktdGltZS1jaC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtY29y
ZS9nbGliLTIuMC9maWxlcy8wMDAxLXRlc3RzLUFsbG93LTF1cy1yb3VuZGluZy1kaWZmZXJlbmNl
LWluLXJlYWR5LXRpbWUtY2gucGF0Y2gKQEAgLTEsOCArMSw3IEBACi1Gcm9tIDA4ODM2NmEzODQ3
MjA0ZDljMjhhYTM3Y2FmOWMyMjk1NWVmNjYwNDUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitG
cm9tIGFiNjRhMzc0OWMyMTkyNDM1MWE2OTM1MzMyOTgxYzRjNGVhYzgyZmQgTW9uIFNlcCAxNyAw
MDowMDowMCAyMDAxCiBGcm9tOiBEaW1pdHJpeSBSeWF6YW50Y2V2IDxkaW1pdHJpeS5yeWF6YW50
Y2V2QGdtYWlsLmNvbT4KIERhdGU6IFR1ZSwgMTAgTm92IDIwMjYgMTk6MTM6MDUgKzAyMDAKIFN1
YmplY3Q6IFtQQVRDSF0gdGVzdHM6IEFsbG93IDF1cyByb3VuZGluZyBkaWZmZXJlbmNlIGluIHJl
YWR5LXRpbWUgY2hlY2sKLVgtQVJNLU5vLUZvb3RlcjogTm9EaXNjbGFpbWVyCiAKIGdfc291cmNl
X2dldF9yZWFkeV90aW1lKCkgcm91bmRzIHVwIHRvIG1pY3Jvc2Vjb25kcyB3aGlsZQogZ19zb3Vy
Y2VfZ2V0X3RpbWUoKSByb3VuZHMgZG93biwgc28gd2l0aCBhIG5hbm9zZWNvbmQtcmVzb2x1dGlv
biBjbG9jawpAQCAtMTUsNyArMTQsNyBAQCBTaWduZWQtb2ZmLWJ5OiBSb3NzIEJ1cnRvbiA8cm9z
cy5idXJ0b25AYXJtLmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pCiAKIGRpZmYgLS1naXQgYS9nbGliL3Rlc3RzL21haW5sb29wLmMgYi9nbGliL3Rl
c3RzL21haW5sb29wLmMKLWluZGV4IDI4ZjY3ZDFlZC4uZWJjMDI0MDlmIDEwMDY0NAoraW5kZXgg
MjhmNjdkMS4uZWJjMDI0MCAxMDA2NDQKIC0tLSBhL2dsaWIvdGVzdHMvbWFpbmxvb3AuYwogKysr
IGIvZ2xpYi90ZXN0cy9tYWlubG9vcC5jCiBAQCAtMTI1OCw3ICsxMjU4LDkgQEAgY2xlYXJfcmVh
ZHlfdGltZV9kaXNwYXRjaCAoR1NvdXJjZSAgICAgKnNvdXJjZSwKQEAgLTI5LDYgKzI4LDMgQEAg
aW5kZXggMjhmNjdkMWVkLi5lYmMwMjQwOWYgMTAwNjQ0CiAgICBnX2Fzc2VydF90cnVlIChnX3Nv
dXJjZV9nZXRfcmVhZHlfdGltZV9ucyAoc291cmNlLCAmcmVhZHlfdGltZV9ucykpOwogICAgZ19h
c3NlcnRfY21wdWludCAocmVhZHlfdGltZV9ucywgPD0sIGdfc291cmNlX2dldF90aW1lX25zIChz
b3VyY2UpKTsKICAKLS0tIAotMi40My4wCi0KZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1jb3Jl
L2dsaWItMi4wL2ZpbGVzLzAwMDEtdGVzdHMtZ2RidXMtc2VydmVyLWF1dGgtQ3JlYXRlLXRoZS1s
b25nLXBhdGgtaW5zaWRlLS5wYXRjaCBiL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVz
LzAwMDEtdGVzdHMtZ2RidXMtc2VydmVyLWF1dGgtQ3JlYXRlLXRoZS1sb25nLXBhdGgtaW5zaWRl
LS5wYXRjaAppbmRleCA3ZDQ5MThiODQxLi45OWY2YjY1MTBiIDEwMDY0NAotLS0gYS9tZXRhL3Jl
Y2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDAxLXRlc3RzLWdkYnVzLXNlcnZlci1hdXRoLUNy
ZWF0ZS10aGUtbG9uZy1wYXRoLWluc2lkZS0ucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWNvcmUv
Z2xpYi0yLjAvZmlsZXMvMDAwMS10ZXN0cy1nZGJ1cy1zZXJ2ZXItYXV0aC1DcmVhdGUtdGhlLWxv
bmctcGF0aC1pbnNpZGUtLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJv
bSA5ZjQ4ODBiMmIxZWFlOWM3MWIwZjljMzA5ODAzZDFhZjY5ZjRmMzc0IE1vbiBTZXAgMTcgMDA6
MDA6MDAgMjAwMQogRnJvbTogS2hlbSBSYWogPHJhai5raGVtQGdtYWlsLmNvbT4KIERhdGU6IFNh
dCwgMTAgT2N0IDIwMjYgMTA6MTA6MjIgLTA3MDAKIFN1YmplY3Q6IFtQQVRDSF0gdGVzdHMvZ2Ri
dXMtc2VydmVyLWF1dGg6IENyZWF0ZSB0aGUgbG9uZyBwYXRoIGluc2lkZSB0aGUgdG1wCmRpZmYg
LS1naXQgYS9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy8wMDEwLURvLW5vdC1oYXJk
Y29kZS1weXRob24tcGF0aC1pbnRvLXZhcmlvdXMtdG9vbHMucGF0Y2ggYi9tZXRhL3JlY2lwZXMt
Y29yZS9nbGliLTIuMC9maWxlcy8wMDEwLURvLW5vdC1oYXJkY29kZS1weXRob24tcGF0aC1pbnRv
LXZhcmlvdXMtdG9vbHMucGF0Y2gKaW5kZXggYzU2ZTViNmQxMC4uZmJiNjM2YTJjZCAxMDA2NDQK
LS0tIGEvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvMDAxMC1Eby1ub3QtaGFyZGNv
ZGUtcHl0aG9uLXBhdGgtaW50by12YXJpb3VzLXRvb2xzLnBhdGNoCisrKyBiL21ldGEvcmVjaXBl
cy1jb3JlL2dsaWItMi4wL2ZpbGVzLzAwMTAtRG8tbm90LWhhcmRjb2RlLXB5dGhvbi1wYXRoLWlu
dG8tdmFyaW91cy10b29scy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMTVhOTIyZjQ3NGNi
M2ZiOGQwYWY5MzMwZjRkZTBhNjc4MzE3MjEwYyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zy
b20gNmI2OGU4YThmYjBmODkyOWIwMjYzMWQ1MmZkNDlkOWEyZTBlMmY4OSBNb24gU2VwIDE3IDAw
OjAwOjAwIDIwMDEKIEZyb206IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4LmthbmF2aW5AZ21haWwu
Y29tPgogRGF0ZTogVHVlLCAzIE9jdCAyMDE3IDEwOjQ1OjU1ICswMzAwCiBTdWJqZWN0OiBbUEFU
Q0hdIERvIG5vdCBoYXJkY29kZSBweXRob24gcGF0aCBpbnRvIHZhcmlvdXMgdG9vbHMKZGlmZiAt
LWdpdCBhL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzL3JlbG9jYXRlLW1vZHVsZXMu
cGF0Y2ggYi9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy9yZWxvY2F0ZS1tb2R1bGVz
LnBhdGNoCmluZGV4IDc4ZTBiYjhkODUuLjViMTEwMDFlODAgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzL3JlbG9jYXRlLW1vZHVsZXMucGF0Y2gKKysrIGIvbWV0
YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvcmVsb2NhdGUtbW9kdWxlcy5wYXRjaApAQCAt
MSw0ICsxLDQgQEAKLUZyb20gZWUxNzkyOTEzMTczYmJkN2U0NWQ1MTIzM2Q3NTI0NTc1MDU2NDMz
ZiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gZjU1ZmZiMTdlMjhkYjc2NjVlZTI5M2Rj
YTUxMTM0MDYxOTFiMGY0OSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFJvc3MgQnVy
dG9uIDxyb3NzLmJ1cnRvbkBpbnRlbC5jb20+CiBEYXRlOiBGcmksIDExIE1hciAyMDE2IDE1OjM1
OjU1ICswMDAwCiBTdWJqZWN0OiBbUEFUQ0hdIGdsaWItMi4wOiByZWxvY2F0ZSB0aGUgR0lPIG1v
ZHVsZSBkaXJlY3RvcnkgZm9yIG5hdGl2ZSBidWlsZHMKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBl
cy1jb3JlL2dsaWItMi4wL2ZpbGVzL3NraXAtbW9ub3RvbmljLXRpbWUtc2ltaWxhci5wYXRjaCBi
L21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ZpbGVzL3NraXAtbW9ub3RvbmljLXRpbWUtc2lt
aWxhci5wYXRjaAppbmRleCA5NjNhMTY3ODhkLi44NzQxM2UyZWRiIDEwMDY0NAotLS0gYS9tZXRh
L3JlY2lwZXMtY29yZS9nbGliLTIuMC9maWxlcy9za2lwLW1vbm90b25pYy10aW1lLXNpbWlsYXIu
cGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvc2tpcC1tb25vdG9u
aWMtdGltZS1zaW1pbGFyLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSA1OGY0YzQ2YzRjMTM2
YmQzMzJkN2QyMmE5MWQwZjM5ODE2NzU1MzRlIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJv
bSA1NGY1YWM3MjEwNWQzN2VhY2VkZmFiNDgzYmNlNTI0YzYzN2U3NDc5IE1vbiBTZXAgMTcgMDA6
MDA6MDAgMjAwMQogRnJvbTogUHJhdGlrIEZhcmthc2UgPHByYXRpay5mYXJrYXNlQGVzdC50ZWNo
PgogRGF0ZTogV2VkLCA1IEF1ZyAyMDI2IDA4OjAwOjAwICswMDAwCiBTdWJqZWN0OiBbUEFUQ0hd
IFNraXAgL21vbm90b25pYy10aW1lLW5zL3NpbWlsYXIgdGVzdApkaWZmIC0tZ2l0IGEvbWV0YS9y
ZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvc2tpcC10aW1lb3V0LnBhdGNoIGIvbWV0YS9yZWNp
cGVzLWNvcmUvZ2xpYi0yLjAvZmlsZXMvc2tpcC10aW1lb3V0LnBhdGNoCmluZGV4IDhhNDVhNDky
NjQuLmYwZjkwMjhjMjggMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2Zp
bGVzL3NraXAtdGltZW91dC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9m
aWxlcy9za2lwLXRpbWVvdXQucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIGI5ODM1NjYyOGIz
ODg5NzQyM2ViNTU0OTQxNDQ1ZjAzNmI0NjZlNmQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitG
cm9tIDFiZWI3MGIxZTBiMTJiMjdiMzAxN2IyZmFjNjE2OGVkMWY0ZDQ5MzQgTW9uIFNlcCAxNyAw
MDowMDowMCAyMDAxCiBGcm9tOiBSb3NzIEJ1cnRvbiA8cm9zcy5idXJ0b25AYXJtLmNvbT4KIERh
dGU6IFRodSwgMjggTWFyIDIwMjQgMTY6Mjc6MDkgKzAwMDAKIFN1YmplY3Q6IFtQQVRDSF0gU2tp
cCAvdGltZW91dC9yb3VuZGluZyB0ZXN0CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtY29yZS9n
bGliLTIuMC9nbGliLTIuMC1pbml0aWFsXzIuOTAuMi5iYiBiL21ldGEvcmVjaXBlcy1jb3JlL2ds
aWItMi4wL2dsaWItMi4wLWluaXRpYWxfMi45MC4zLmJiCnNpbWlsYXJpdHkgaW5kZXggMTAwJQpy
ZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtY29yZS9nbGliLTIuMC9nbGliLTIuMC1pbml0aWFsXzIu
OTAuMi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZ2xpYi0yLjAtaW5p
dGlhbF8yLjkwLjMuYmIKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2ds
aWItMi4wXzIuOTAuMi5iYiBiL21ldGEvcmVjaXBlcy1jb3JlL2dsaWItMi4wL2dsaWItMi4wXzIu
OTAuMy5iYgpzaW1pbGFyaXR5IGluZGV4IDEwMCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWNv
cmUvZ2xpYi0yLjAvZ2xpYi0yLjBfMi45MC4yLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtY29y
ZS9nbGliLTIuMC9nbGliLTIuMF8yLjkwLjMuYmIKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1j
b3JlL2dsaWItMi4wL2dsaWIuaW5jIGIvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAvZ2xpYi5p
bmMKaW5kZXggM2NkZDM2ZTUyYi4uZmVhOTJmZWZlMyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LWNvcmUvZ2xpYi0yLjAvZ2xpYi5pbmMKKysrIGIvbWV0YS9yZWNpcGVzLWNvcmUvZ2xpYi0yLjAv
Z2xpYi5pbmMKQEAgLTI0NCw3ICsyNDQsNyBAQCBTUkNfVVJJOmFwcGVuZDpjbGFzcy1uYXRpdmUg
PSAiIGZpbGU6Ly9yZWxvY2F0ZS1tb2R1bGVzLnBhdGNoIFwKICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgZmlsZTovLzAwMDEtbWVzb24uYnVpbGQtZG8tbm90LWVuYWJsZS1waWRmZC1m
ZWF0dXJlcy1vbi1uYXRpdmUtZy5wYXRjaCBcCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAiCiAKLVNSQ19VUklbYXJjaGl2ZS5zaGEyNTZzdW1dID0gImVkZjQ3M2I0ZjVlZTcwYTMxZDI0
MTA2MjJlZTYwNWRjNGEyYzhjNDZkYmMwZWM1M2M5YWJiYWYzOTYwMjMyZmQiCitTUkNfVVJJW2Fy
Y2hpdmUuc2hhMjU2c3VtXSA9ICIwMzIxMGMxNjliMmU1ZjEyMmZkN2UxMjA3MGM3NDIzZjRmYmY5
MTM5Y2VjZGViOWM2YTExZWY0ZDQ2NzczNTc0IgogCiAjIEZpbmQgYW55IG1lc29uIGNyb3NzIGZp
bGVzIGluIEZJTEVTUEFUSCB0aGF0IGFyZSByZWxldmFudCBmb3IgdGhlIGN1cnJlbnQKICMgYnVp
bGQgKHVzaW5nIHNpdGVpbmZvKSBhbmQgYWRkIHRoZW0gdG8gRVhUUkFfT0VNRVNPTi4KLS0gCjIu
NDcuMQoK

--===============2426227249243244361==--
