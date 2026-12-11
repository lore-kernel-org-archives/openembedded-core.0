Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6574.1796970923263366394
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 22:35:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=nfUejvPA;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=iag6xeUF;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a263d04273-7baa3c7a-f10b-4775-a4ed-e4b3ec7fe3f5-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796970922;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=URl3fy6rmjdXiPdB/vVIJwI7Ptm8rNgmSYLmzL/8J/Y=;
	b=nfUejvPAF3RohWPfDXqYIyji5DqR6ca4JAXpPyLdJiqgyD/jdkWj46rFqE78N8+v
	fMk8bqeB/zpdjQCbToYN0AUtqhZyK9FgnSIOPoyer3iNCJi3pYKQvLjebPOtNrQvWQe
	kr//f8lCPCJJwfNRODsLBBwqXbilHcYZeREdt8AA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796970922;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=URl3fy6rmjdXiPdB/vVIJwI7Ptm8rNgmSYLmzL/8J/Y=;
	b=iag6xeUFiGzYkBSOfkhZRqkTRUTPo104bYvVFejBeOzj285Eo8KZMfNx/UCJaQgA
	5LJ45Bc3l6jtQT+rK9fvTYMBUwizFaUsawr4vKlsR35eQ8/IK5lqyoc67DkB+SeBw07
	u1zDrmrkPbgrF/P5RLNoZiDs6NYaYjXP3PHNzQD4=
Content-Type: multipart/mixed; boundary="===============4292881800984191987=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] gtk-update-icon-cache-native: upgrading to 4.25.1 FAILED
Message-ID: <010101a263d04273-7baa3c7a-f10b-4775-a4ed-e4b3ec7fe3f5-000000@us-west-2.amazonses.com>
Date: Fri, 11 Dec 2026 06:35:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:35:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252594

--===============4292881800984191987==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *gtk-update-icon-cache-native* to *4.25.1* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-gtk-update-icon-cache-native-upgrade-3.24.52-4.25.1.patch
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
From ecc8e836c8aa8d57271593876916d3511bdb8a49 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 11 Dec 2026 06:01:15 +0000
Subject: [PATCH] gtk-update-icon-cache-native: upgrade 3.24.52 -> 4.25.1

Overview of Changes in 4.25.1, 19-11-2026
=========================================

Overview of Changes in 4.25.0, 05-11-2026
=========================================

Overview of Changes in 4.24.1, 01-10-2026
=========================================

Overview of Changes in 4.24.0, 11-09-2026
=========================================

Overview of Changes in 4.23.4, 01-09-2026
=========================================

Overview of Changes in 4.23.3, 02-08-2026
=========================================

Overview of Changes in 4.23.2, 27-06-2026
=========================================

Overview of Changes in 4.23.1, 29-05-2026
=========================================

Overview of Changes in 4.23.0, 14-04-2026
=========================================

Overview of Changes in 4.22.0, 06-03-2026
=========================================

Overview of Changes in 4.21.6, 27-02-2026
=========================================

Overview of Changes in 4.21.5, 30-01-2026
=========================================

Overview of Changes in 4.21.4, 05-01-2026
=========================================

Overview of Changes in 4.21.3, 24-11-2025
=========================================

This is quick follow-up release to address some memory leaks and
other issues with the new backdrop-filter functionality.

Overview of Changes in 4.21.2, 20-11-2025
=========================================

Overview of Changes in 4.21.1, 29-10-2025
=========================================

  https://docs.gtk.org/gtk4/icon-format.html
  GDK_DEBUG=session-mgmt

Overview of Changes in 4.20.1, 08-09-2025
=========================================

Overview of Changes in 4.20.0, 29-08-2025
=========================================

Overview of Changes in 4.19.4, 18-08-2025
=========================================

Overview of Changes in 4.19.3, 03-08-2025
=========================================

Overview of Changes in 4.19.2, 27-06-2025
=========================================

Note: This release makes GTK rely on the Wayland text protocol
for input method support. For compositors without that protocol,
you can manually set GTK_IM_MODULE=simple to get back support for
X11-style compose sequences and dead keys.

   GDK_DISABLE=d3d11,d3d12,dcomp

Overview of Changes in 4.19.1, 02-05-2025
=========================================

Overview of Changes in 4.19.0, 06-04-2025
=========================================

Overview of Changes in 4.18.3, 29-03-2025
=========================================

Overview of Changes in 4.18.2, 16-03-2025
=========================================

Overview of Changes in 4.18.1, 14-03-2025
=========================================

Note: This release makes the use of the Wayland color-management protocol
opt-in, since our code is not quite ready for being used by default yet.
To enable the color management protocol, use GDK_DEBUG=color-mgmt.

Overview of Changes in 4.17.6, 04-03-2025
=========================================

Note: The buffer sizing fixes in this release are known to
not work with fractional scales on macOS. This will hopefully
be fixed soon. In the meantime, you can use the cairo renderer.

Overview of Changes in 4.17.5, 23-02-2025
=========================================

Overview of Changes in 4.17.4, 01-02-2025
=========================================

This release introduces a new backend, which allows running
GTK applications on Android phones. It is still considered
experimental. Feedback and improvements are welcome!

We have a ci job that produces signed apks for gtk4-demo,
to make it easy to try this out.

Overview of Changes in 4.17.3, 16-01-2025
=========================================

Overview of Changes in 4.16.2, 09-25-2024
=========================================

We believe that most of the problems reported with the new renderers
during the 4.13 and 4.15 development cycles have been addressed by now.

But the new renderers and dmabuf support are using graphics drivers
in different ways than the old gl renderer, and trigger new driver bugs.
Therefore, it is recommended to use the latest mesa release (24.2)
with the new renderers.

Overview of Changes in 4.11.4, 03-07-2023
=========================================

Overview of Changes in 4.9.4, 12-02-2023
========================================

Overview of Changes in 4.7.1, 12-07-2022
========================================

Overview of Changes in 4.1.1
============================
---
 ...=> gtk-update-icon-cache-native_4.25.1.bb} | 44 +++++++++++++++++--
 1 file changed, 40 insertions(+), 4 deletions(-)
 rename meta/recipes-gnome/gtk+/{gtk-update-icon-cache-native_3.24.52.bb => gtk-update-icon-cache-native_4.25.1.bb} (49%)

diff --git a/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_3.24.52.bb b/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb
similarity index 49%
rename from meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_3.24.52.bb
rename to meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb
index 276b1981e9..a0edb00548 100644
--- a/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_3.24.52.bb
+++ b/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb
@@ -1,3 +1,38 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- gtk/gtk.h
+# +++ gtk/gtk.h
+# @@ -22,4 +22,4 @@
+#   * GTK+ at ftp://ftp.gtk.org/pub/gtk/.
+#   */
+#  
+# -#ifndef __GTK_H__
+# +#pragma once
+# --- gdk/gdk.h
+# +++ gdk/gdk.h
+# @@ -22,4 +22,4 @@
+#   * GTK+ at ftp://ftp.gtk.org/pub/gtk/.
+#   */
+#  
+# -#ifndef __GDK_H__
+# +#pragma once
+# --- tests/testgtk.c
+# +++ tests/testgtk.c
+# @@ -1,4 +1,4 @@
+# -/* GTK - The GIMP Toolkit
+# +  /* GTK - The GIMP Toolkit
+#   * Copyright (C) 1995-1997 Peter Mattis, Spencer Kimball and Josh MacDonald
+#   *
+#   * This library is free software; you can redistribute it and/or
+# 
+#
+
 SUMMARY = "Tool to create GTK icon caches"
 HOMEPAGE = "http://www.gtk.org"
 DEPENDS = "gdk-pixbuf-native glib-2.0-native"
@@ -8,11 +43,12 @@ DEPENDS = "gdk-pixbuf-native glib-2.0-native"
 
 LICENSE = "LGPL-2.0-only AND LGPL-2.0-or-later AND LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=5f30f0716dfdd0d91eb439ebec522ec2 \
-                    file://gtk/gtk.h;endline=25;md5=1d8dc0fccdbfa26287a271dce88af737 \
-                    file://gdk/gdk.h;endline=25;md5=c920ce39dc88c6f06d3e7c50e08086f2 \
-                    file://tests/testgtk.c;endline=25;md5=cb732daee1d82af7a2bf953cf3cf26f1"
+                    file://gtk/gtk.h;endline=25;md5=61900d77e8d5bc67cf15ad93de9a3490 \
+                    file://gdk/gdk.h;endline=25;md5=a0fb26c1f6b94e66d148279e192c333f \
+                    file://tests/testgtk.c;endline=25;md5=49d06770681b8322466b52ed19d29fb2 \
+                    "
 
-SRC_URI[archive.sha256sum] = "80931fa472a77b9a164f6740e3c0b444fac6770054632d35a7ff9d679e5e7b9f"
+SRC_URI[archive.sha256sum] = "223e0aaa0b483e65660bbddea2b2ffb278868d954b7558cc794cd7a847b3a158"
 
 GNOMEBN = "gtk"
 S = "${UNPACKDIR}/${GNOMEBN}-${PV}"
-- 
2.47.1


--===============4292881800984191987==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the x86_64 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-52b22d97b6ba4813754ca4e0dc63f05dadaf8359"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:52b22d97b6ba4813754ca4e0dc63f05dadaf8359"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 67 Local 60 Mirrors 0 Missed 7 Current 214 (89% match, 97% complete)
done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 624 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_recipe_qa)
NOTE: Running task 689 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_create_recipe_spdx)
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_recipe_qa: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_recipe_qa: Succeeded
NOTE: Running task 690 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_fetch)
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_fetch: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_fetch: Succeeded
NOTE: Running task 691 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_unpack)
NOTE: Running task 692 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_unpack: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_unpack: Succeeded
NOTE: Running task 693 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_patch)
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_patch: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_patch: Succeeded
NOTE: Running task 694 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 695 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_populate_lic)
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_populate_lic: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_populate_lic: Succeeded
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 696 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_configure)
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_configure: Started
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_configure: Succeeded
NOTE: Running task 697 of 702 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_compile)
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_compile: Started
Log data follows:
| DEBUG: Executing shell function do_compile
| cc1: fatal error: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/sources/gtk-4.25.1/gtk/updateiconcache.c: No such file or directory
| compilation terminated.
| WARNING: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/temp/run.do_compile.568273:143 exit 1 from 'gcc -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/recipe-sysroot-native/usr/include -isystem/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/recipe-sysroot-native/usr/include -O2 -pipe -L/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/recipe-sysroot-native/usr/lib -L/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/recipe-sysroot-native/lib -Wl,--enable-new-dtags -Wl,-rpath-link,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/recipe-sysroot-native/usr/lib -Wl,-rpath-link,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-
 native/4.25.1/recipe-sysroot-native/lib -Wl,-rpath,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/recipe-sysroot-native/usr/lib -Wl,-rpath,/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/recipe-sysroot-native/lib -Wl,-O1 -Wl,--allow-shlib-undefined -Wl,--dynamic-linker=/srv/pokybuild/yocto-worker/auh/build/build/tmp/sysroots-uninative/x86_64-linux/lib/ld-linux-x86-64.so.2 -pthread /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/sources/gtk-4.25.1/gtk/updateiconcache.c -o /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/gtk-update-icon-cache -I/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/sources/gtk-4.25.1 -DGETTEXT_PACKAGE=\"gtk30\" $(pkg-config --cflags --libs glib-2.0 gdk-pixbuf-2.0)'
| WARNING: Backtrace (BB generated script):
| 	#1: do_compile, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/temp/run.do_compile.568273, line 143
| 	#2: main, /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/temp/run.do_compile.568273, line 150
NOTE: recipe gtk-update-icon-cache-native-4.25.1-r0: task do_compile: Failed
NOTE: Tasks Summary: Attempted 697 tasks of which 687 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261211060102.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261211060102.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_compile
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/temp/log.do_compile.568273
Summary: There was 1 ERROR message, returning a non-zero exit code.
ERROR: gtk-update-icon-cache-native-4.25.1-r0 do_compile: Execution of '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/temp/run.do_compile.568273' failed with exit code 1
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86_64-linux/gtk-update-icon-cache-native/4.25.1/temp/log.do_compile.568273
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_4.25.1.bb:do_compile) failed with exit code '1'

--===============4292881800984191987==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-gtk-update-icon-cache-native-upgrade-3.24.52-4.25.1.patch"

RnJvbSBlY2M4ZTgzNmM4YWE4ZDU3MjcxNTkzODc2OTE2ZDM1MTFiZGI4YTQ5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMTEgRGVjIDIwMjYgMDY6MDE6MTUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBn
dGstdXBkYXRlLWljb24tY2FjaGUtbmF0aXZlOiB1cGdyYWRlIDMuMjQuNTIgLT4gNC4yNS4xCgpP
dmVydmlldyBvZiBDaGFuZ2VzIGluIDQuMjUuMSwgMTktMTEtMjAyNgo9PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PQoKT3ZlcnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjI1LjAs
IDA1LTExLTIwMjYKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KCk92
ZXJ2aWV3IG9mIENoYW5nZXMgaW4gNC4yNC4xLCAwMS0xMC0yMDI2Cj09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09CgpPdmVydmlldyBvZiBDaGFuZ2VzIGluIDQuMjQuMCwg
MTEtMDktMjAyNgo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQoKT3Zl
cnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjIzLjQsIDAxLTA5LTIwMjYKPT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT0KCk92ZXJ2aWV3IG9mIENoYW5nZXMgaW4gNC4yMy4zLCAw
Mi0wOC0yMDI2Cj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CgpPdmVy
dmlldyBvZiBDaGFuZ2VzIGluIDQuMjMuMiwgMjctMDYtMjAyNgo9PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PQoKT3ZlcnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjIzLjEsIDI5
LTA1LTIwMjYKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KCk92ZXJ2
aWV3IG9mIENoYW5nZXMgaW4gNC4yMy4wLCAxNC0wNC0yMDI2Cj09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09CgpPdmVydmlldyBvZiBDaGFuZ2VzIGluIDQuMjIuMCwgMDYt
MDMtMjAyNgo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQoKT3ZlcnZp
ZXcgb2YgQ2hhbmdlcyBpbiA0LjIxLjYsIDI3LTAyLTIwMjYKPT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT0KCk92ZXJ2aWV3IG9mIENoYW5nZXMgaW4gNC4yMS41LCAzMC0w
MS0yMDI2Cj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CgpPdmVydmll
dyBvZiBDaGFuZ2VzIGluIDQuMjEuNCwgMDUtMDEtMjAyNgo9PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PQoKT3ZlcnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjIxLjMsIDI0LTEx
LTIwMjUKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KClRoaXMgaXMg
cXVpY2sgZm9sbG93LXVwIHJlbGVhc2UgdG8gYWRkcmVzcyBzb21lIG1lbW9yeSBsZWFrcyBhbmQK
b3RoZXIgaXNzdWVzIHdpdGggdGhlIG5ldyBiYWNrZHJvcC1maWx0ZXIgZnVuY3Rpb25hbGl0eS4K
Ck92ZXJ2aWV3IG9mIENoYW5nZXMgaW4gNC4yMS4yLCAyMC0xMS0yMDI1Cj09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09CgpPdmVydmlldyBvZiBDaGFuZ2VzIGluIDQuMjEu
MSwgMjktMTAtMjAyNQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQoK
ICBodHRwczovL2RvY3MuZ3RrLm9yZy9ndGs0L2ljb24tZm9ybWF0Lmh0bWwKICBHREtfREVCVUc9
c2Vzc2lvbi1tZ210CgpPdmVydmlldyBvZiBDaGFuZ2VzIGluIDQuMjAuMSwgMDgtMDktMjAyNQo9
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQoKT3ZlcnZpZXcgb2YgQ2hh
bmdlcyBpbiA0LjIwLjAsIDI5LTA4LTIwMjUKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT0KCk92ZXJ2aWV3IG9mIENoYW5nZXMgaW4gNC4xOS40LCAxOC0wOC0yMDI1Cj09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CgpPdmVydmlldyBvZiBDaGFu
Z2VzIGluIDQuMTkuMywgMDMtMDgtMjAyNQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PQoKT3ZlcnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjE5LjIsIDI3LTA2LTIwMjUKPT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KCk5vdGU6IFRoaXMgcmVsZWFz
ZSBtYWtlcyBHVEsgcmVseSBvbiB0aGUgV2F5bGFuZCB0ZXh0IHByb3RvY29sCmZvciBpbnB1dCBt
ZXRob2Qgc3VwcG9ydC4gRm9yIGNvbXBvc2l0b3JzIHdpdGhvdXQgdGhhdCBwcm90b2NvbCwKeW91
IGNhbiBtYW51YWxseSBzZXQgR1RLX0lNX01PRFVMRT1zaW1wbGUgdG8gZ2V0IGJhY2sgc3VwcG9y
dCBmb3IKWDExLXN0eWxlIGNvbXBvc2Ugc2VxdWVuY2VzIGFuZCBkZWFkIGtleXMuCgogICBHREtf
RElTQUJMRT1kM2QxMSxkM2QxMixkY29tcAoKT3ZlcnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjE5LjEs
IDAyLTA1LTIwMjUKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KCk92
ZXJ2aWV3IG9mIENoYW5nZXMgaW4gNC4xOS4wLCAwNi0wNC0yMDI1Cj09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09CgpPdmVydmlldyBvZiBDaGFuZ2VzIGluIDQuMTguMywg
MjktMDMtMjAyNQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQoKT3Zl
cnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjE4LjIsIDE2LTAzLTIwMjUKPT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT0KCk92ZXJ2aWV3IG9mIENoYW5nZXMgaW4gNC4xOC4xLCAx
NC0wMy0yMDI1Cj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CgpOb3Rl
OiBUaGlzIHJlbGVhc2UgbWFrZXMgdGhlIHVzZSBvZiB0aGUgV2F5bGFuZCBjb2xvci1tYW5hZ2Vt
ZW50IHByb3RvY29sCm9wdC1pbiwgc2luY2Ugb3VyIGNvZGUgaXMgbm90IHF1aXRlIHJlYWR5IGZv
ciBiZWluZyB1c2VkIGJ5IGRlZmF1bHQgeWV0LgpUbyBlbmFibGUgdGhlIGNvbG9yIG1hbmFnZW1l
bnQgcHJvdG9jb2wsIHVzZSBHREtfREVCVUc9Y29sb3ItbWdtdC4KCk92ZXJ2aWV3IG9mIENoYW5n
ZXMgaW4gNC4xNy42LCAwNC0wMy0yMDI1Cj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09CgpOb3RlOiBUaGUgYnVmZmVyIHNpemluZyBmaXhlcyBpbiB0aGlzIHJlbGVhc2Ug
YXJlIGtub3duIHRvCm5vdCB3b3JrIHdpdGggZnJhY3Rpb25hbCBzY2FsZXMgb24gbWFjT1MuIFRo
aXMgd2lsbCBob3BlZnVsbHkKYmUgZml4ZWQgc29vbi4gSW4gdGhlIG1lYW50aW1lLCB5b3UgY2Fu
IHVzZSB0aGUgY2Fpcm8gcmVuZGVyZXIuCgpPdmVydmlldyBvZiBDaGFuZ2VzIGluIDQuMTcuNSwg
MjMtMDItMjAyNQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQoKT3Zl
cnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjE3LjQsIDAxLTAyLTIwMjUKPT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT0KClRoaXMgcmVsZWFzZSBpbnRyb2R1Y2VzIGEgbmV3IGJh
Y2tlbmQsIHdoaWNoIGFsbG93cyBydW5uaW5nCkdUSyBhcHBsaWNhdGlvbnMgb24gQW5kcm9pZCBw
aG9uZXMuIEl0IGlzIHN0aWxsIGNvbnNpZGVyZWQKZXhwZXJpbWVudGFsLiBGZWVkYmFjayBhbmQg
aW1wcm92ZW1lbnRzIGFyZSB3ZWxjb21lIQoKV2UgaGF2ZSBhIGNpIGpvYiB0aGF0IHByb2R1Y2Vz
IHNpZ25lZCBhcGtzIGZvciBndGs0LWRlbW8sCnRvIG1ha2UgaXQgZWFzeSB0byB0cnkgdGhpcyBv
dXQuCgpPdmVydmlldyBvZiBDaGFuZ2VzIGluIDQuMTcuMywgMTYtMDEtMjAyNQo9PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQoKT3ZlcnZpZXcgb2YgQ2hhbmdlcyBpbiA0
LjE2LjIsIDA5LTI1LTIwMjQKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT0KCldlIGJlbGlldmUgdGhhdCBtb3N0IG9mIHRoZSBwcm9ibGVtcyByZXBvcnRlZCB3aXRoIHRo
ZSBuZXcgcmVuZGVyZXJzCmR1cmluZyB0aGUgNC4xMyBhbmQgNC4xNSBkZXZlbG9wbWVudCBjeWNs
ZXMgaGF2ZSBiZWVuIGFkZHJlc3NlZCBieSBub3cuCgpCdXQgdGhlIG5ldyByZW5kZXJlcnMgYW5k
IGRtYWJ1ZiBzdXBwb3J0IGFyZSB1c2luZyBncmFwaGljcyBkcml2ZXJzCmluIGRpZmZlcmVudCB3
YXlzIHRoYW4gdGhlIG9sZCBnbCByZW5kZXJlciwgYW5kIHRyaWdnZXIgbmV3IGRyaXZlciBidWdz
LgpUaGVyZWZvcmUsIGl0IGlzIHJlY29tbWVuZGVkIHRvIHVzZSB0aGUgbGF0ZXN0IG1lc2EgcmVs
ZWFzZSAoMjQuMikKd2l0aCB0aGUgbmV3IHJlbmRlcmVycy4KCk92ZXJ2aWV3IG9mIENoYW5nZXMg
aW4gNC4xMS40LCAwMy0wNy0yMDIzCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09CgpPdmVydmlldyBvZiBDaGFuZ2VzIGluIDQuOS40LCAxMi0wMi0yMDIzCj09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KCk92ZXJ2aWV3IG9mIENoYW5nZXMgaW4g
NC43LjEsIDEyLTA3LTIwMjIKPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PQoKT3ZlcnZpZXcgb2YgQ2hhbmdlcyBpbiA0LjEuMQo9PT09PT09PT09PT09PT09PT09PT09PT09
PT09Ci0tLQogLi4uPT4gZ3RrLXVwZGF0ZS1pY29uLWNhY2hlLW5hdGl2ZV80LjI1LjEuYmJ9IHwg
NDQgKysrKysrKysrKysrKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDQwIGluc2VydGlvbnMoKyks
IDQgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWdub21lL2d0aysve2d0ay11cGRh
dGUtaWNvbi1jYWNoZS1uYXRpdmVfMy4yNC41Mi5iYiA9PiBndGstdXBkYXRlLWljb24tY2FjaGUt
bmF0aXZlXzQuMjUuMS5iYn0gKDQ5JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ25vbWUv
Z3RrKy9ndGstdXBkYXRlLWljb24tY2FjaGUtbmF0aXZlXzMuMjQuNTIuYmIgYi9tZXRhL3JlY2lw
ZXMtZ25vbWUvZ3RrKy9ndGstdXBkYXRlLWljb24tY2FjaGUtbmF0aXZlXzQuMjUuMS5iYgpzaW1p
bGFyaXR5IGluZGV4IDQ5JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZ25vbWUvZ3RrKy9ndGst
dXBkYXRlLWljb24tY2FjaGUtbmF0aXZlXzMuMjQuNTIuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBl
cy1nbm9tZS9ndGsrL2d0ay11cGRhdGUtaWNvbi1jYWNoZS1uYXRpdmVfNC4yNS4xLmJiCmluZGV4
IDI3NmIxOTgxZTkuLmEwZWRiMDA1NDggMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1nbm9tZS9n
dGsrL2d0ay11cGRhdGUtaWNvbi1jYWNoZS1uYXRpdmVfMy4yNC41Mi5iYgorKysgYi9tZXRhL3Jl
Y2lwZXMtZ25vbWUvZ3RrKy9ndGstdXBkYXRlLWljb24tY2FjaGUtbmF0aXZlXzQuMjUuMS5iYgpA
QCAtMSwzICsxLDM4IEBACisjIEZJWE1FOiB0aGUgTElDX0ZJTEVTX0NIS1NVTSB2YWx1ZXMgaGF2
ZSBiZWVuIHVwZGF0ZWQgYnkgJ2RldnRvb2wgdXBncmFkZScuCisjIFRoZSBmb2xsb3dpbmcgaXMg
dGhlIGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgb2xkIGFuZCB0aGUgbmV3IGxpY2Vuc2UgdGV4dC4K
KyMgUGxlYXNlIHVwZGF0ZSB0aGUgTElDRU5TRSB2YWx1ZSBpZiBuZWVkZWQsIGFuZCBzdW1tYXJp
emUgdGhlIGNoYW5nZXMgaW4KKyMgdGhlIGNvbW1pdCBtZXNzYWdlIHZpYSAnTGljZW5zZS1VcGRh
dGU6JyB0YWcuCisjIChleGFtcGxlOiAnTGljZW5zZS1VcGRhdGU6IGNvcHlyaWdodCB5ZWFycyB1
cGRhdGVkLicpCisjCisjIFRoZSBjaGFuZ2VzOgorIworIyAtLS0gZ3RrL2d0ay5oCisjICsrKyBn
dGsvZ3RrLmgKKyMgQEAgLTIyLDQgKzIyLDQgQEAKKyMgICAqIEdUSysgYXQgZnRwOi8vZnRwLmd0
ay5vcmcvcHViL2d0ay8uCisjICAgKi8KKyMgIAorIyAtI2lmbmRlZiBfX0dUS19IX18KKyMgKyNw
cmFnbWEgb25jZQorIyAtLS0gZ2RrL2dkay5oCisjICsrKyBnZGsvZ2RrLmgKKyMgQEAgLTIyLDQg
KzIyLDQgQEAKKyMgICAqIEdUSysgYXQgZnRwOi8vZnRwLmd0ay5vcmcvcHViL2d0ay8uCisjICAg
Ki8KKyMgIAorIyAtI2lmbmRlZiBfX0dES19IX18KKyMgKyNwcmFnbWEgb25jZQorIyAtLS0gdGVz
dHMvdGVzdGd0ay5jCisjICsrKyB0ZXN0cy90ZXN0Z3RrLmMKKyMgQEAgLTEsNCArMSw0IEBACisj
IC0vKiBHVEsgLSBUaGUgR0lNUCBUb29sa2l0CisjICsgIC8qIEdUSyAtIFRoZSBHSU1QIFRvb2xr
aXQKKyMgICAqIENvcHlyaWdodCAoQykgMTk5NS0xOTk3IFBldGVyIE1hdHRpcywgU3BlbmNlciBL
aW1iYWxsIGFuZCBKb3NoIE1hY0RvbmFsZAorIyAgICoKKyMgICAqIFRoaXMgbGlicmFyeSBpcyBm
cmVlIHNvZnR3YXJlOyB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IKKyMgCisjCisKIFNV
TU1BUlkgPSAiVG9vbCB0byBjcmVhdGUgR1RLIGljb24gY2FjaGVzIgogSE9NRVBBR0UgPSAiaHR0
cDovL3d3dy5ndGsub3JnIgogREVQRU5EUyA9ICJnZGstcGl4YnVmLW5hdGl2ZSBnbGliLTIuMC1u
YXRpdmUiCkBAIC04LDExICs0MywxMiBAQCBERVBFTkRTID0gImdkay1waXhidWYtbmF0aXZlIGds
aWItMi4wLW5hdGl2ZSIKIAogTElDRU5TRSA9ICJMR1BMLTIuMC1vbmx5IEFORCBMR1BMLTIuMC1v
ci1sYXRlciBBTkQgTEdQTC0yLjEtb3ItbGF0ZXIiCiBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6
Ly9DT1BZSU5HO21kNT01ZjMwZjA3MTZkZmRkMGQ5MWViNDM5ZWJlYzUyMmVjMiBcCi0gICAgICAg
ICAgICAgICAgICAgIGZpbGU6Ly9ndGsvZ3RrLmg7ZW5kbGluZT0yNTttZDU9MWQ4ZGMwZmNjZGJm
YTI2Mjg3YTI3MWRjZTg4YWY3MzcgXAotICAgICAgICAgICAgICAgICAgICBmaWxlOi8vZ2RrL2dk
ay5oO2VuZGxpbmU9MjU7bWQ1PWM5MjBjZTM5ZGM4OGM2ZjA2ZDNlN2M1MGUwODA4NmYyIFwKLSAg
ICAgICAgICAgICAgICAgICAgZmlsZTovL3Rlc3RzL3Rlc3RndGsuYztlbmRsaW5lPTI1O21kNT1j
YjczMmRhZWUxZDgyYWY3YTJiZjk1M2NmM2NmMjZmMSIKKyAgICAgICAgICAgICAgICAgICAgZmls
ZTovL2d0ay9ndGsuaDtlbmRsaW5lPTI1O21kNT02MTkwMGQ3N2U4ZDViYzY3Y2YxNWFkOTNkZTlh
MzQ5MCBcCisgICAgICAgICAgICAgICAgICAgIGZpbGU6Ly9nZGsvZ2RrLmg7ZW5kbGluZT0yNTtt
ZDU9YTBmYjI2YzFmNmI5NGU2NmQxNDgyNzllMTkyYzMzM2YgXAorICAgICAgICAgICAgICAgICAg
ICBmaWxlOi8vdGVzdHMvdGVzdGd0ay5jO2VuZGxpbmU9MjU7bWQ1PTQ5ZDA2NzcwNjgxYjgzMjI0
NjZiNTJlZDE5ZDI5ZmIyIFwKKyAgICAgICAgICAgICAgICAgICAgIgogCi1TUkNfVVJJW2FyY2hp
dmUuc2hhMjU2c3VtXSA9ICI4MDkzMWZhNDcyYTc3YjlhMTY0ZjY3NDBlM2MwYjQ0NGZhYzY3NzAw
NTQ2MzJkMzVhN2ZmOWQ2NzllNWU3YjlmIgorU1JDX1VSSVthcmNoaXZlLnNoYTI1NnN1bV0gPSAi
MjIzZTBhYWEwYjQ4M2U2NTY2MGJiZGRlYTJiMmZmYjI3ODg2OGQ5NTRiNzU1OGNjNzk0Y2Q3YTg0
N2IzYTE1OCIKIAogR05PTUVCTiA9ICJndGsiCiBTID0gIiR7VU5QQUNLRElSfS8ke0dOT01FQk59
LSR7UFZ9IgotLSAKMi40Ny4xCgo=

--===============4292881800984191987==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="gtk-update-icon-cache-native-changelog.txt"

Overview of Changes in 4.25.1, 19-11-2026
=========================================

Overview of Changes in 4.25.0, 05-11-2026
=========================================

Overview of Changes in 4.24.1, 01-10-2026
=========================================

Overview of Changes in 4.24.0, 11-09-2026
=========================================

Overview of Changes in 4.23.4, 01-09-2026
=========================================

Overview of Changes in 4.23.3, 02-08-2026
=========================================

Overview of Changes in 4.23.2, 27-06-2026
=========================================

Overview of Changes in 4.23.1, 29-05-2026
=========================================

Overview of Changes in 4.23.0, 14-04-2026
=========================================

Overview of Changes in 4.22.0, 06-03-2026
=========================================

Overview of Changes in 4.21.6, 27-02-2026
=========================================

Overview of Changes in 4.21.5, 30-01-2026
=========================================

Overview of Changes in 4.21.4, 05-01-2026
=========================================

Overview of Changes in 4.21.3, 24-11-2025
=========================================

This is quick follow-up release to address some memory leaks and
other issues with the new backdrop-filter functionality.

Overview of Changes in 4.21.2, 20-11-2025
=========================================

Overview of Changes in 4.21.1, 29-10-2025
=========================================

  https://docs.gtk.org/gtk4/icon-format.html
  GDK_DEBUG=session-mgmt

Overview of Changes in 4.20.1, 08-09-2025
=========================================

Overview of Changes in 4.20.0, 29-08-2025
=========================================

Overview of Changes in 4.19.4, 18-08-2025
=========================================

Overview of Changes in 4.19.3, 03-08-2025
=========================================

Overview of Changes in 4.19.2, 27-06-2025
=========================================

Note: This release makes GTK rely on the Wayland text protocol
for input method support. For compositors without that protocol,
you can manually set GTK_IM_MODULE=simple to get back support for
X11-style compose sequences and dead keys.

   GDK_DISABLE=d3d11,d3d12,dcomp

Overview of Changes in 4.19.1, 02-05-2025
=========================================

Overview of Changes in 4.19.0, 06-04-2025
=========================================

Overview of Changes in 4.18.3, 29-03-2025
=========================================

Overview of Changes in 4.18.2, 16-03-2025
=========================================

Overview of Changes in 4.18.1, 14-03-2025
=========================================

Note: This release makes the use of the Wayland color-management protocol
opt-in, since our code is not quite ready for being used by default yet.
To enable the color management protocol, use GDK_DEBUG=color-mgmt.

Overview of Changes in 4.17.6, 04-03-2025
=========================================

Note: The buffer sizing fixes in this release are known to
not work with fractional scales on macOS. This will hopefully
be fixed soon. In the meantime, you can use the cairo renderer.

Overview of Changes in 4.17.5, 23-02-2025
=========================================

Overview of Changes in 4.17.4, 01-02-2025
=========================================

This release introduces a new backend, which allows running
GTK applications on Android phones. It is still considered
experimental. Feedback and improvements are welcome!

We have a ci job that produces signed apks for gtk4-demo,
to make it easy to try this out.

Overview of Changes in 4.17.3, 16-01-2025
=========================================

Overview of Changes in 4.16.2, 09-25-2024
=========================================

We believe that most of the problems reported with the new renderers
during the 4.13 and 4.15 development cycles have been addressed by now.

But the new renderers and dmabuf support are using graphics drivers
in different ways than the old gl renderer, and trigger new driver bugs.
Therefore, it is recommended to use the latest mesa release (24.2)
with the new renderers.

Overview of Changes in 4.11.4, 03-07-2023
=========================================

Overview of Changes in 4.9.4, 12-02-2023
========================================

Overview of Changes in 4.7.1, 12-07-2022
========================================

Overview of Changes in 4.1.1
============================

--===============4292881800984191987==--
