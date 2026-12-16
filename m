Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5355.1797404084382778742
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=W/EPsUOr;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=QNeLOflu;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a27da1c606-10267076-d8b8-4247-8218-230f308709bf-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404083;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=V2pbL52mGF7tt+Jc16bg7eMXO5++nX61KrILpOdw/6M=;
	b=W/EPsUOr3/58ZIK+gVam2gVm/Zm0/X1GPSFy1NzQEAm+Kh7tstABUF8nTtjrnVTp
	kACyC3jRs9/nFu8XAGOvIPRal+CbhA9R1pfDehegrC8b9B3yV8zdxnMn8AXkP8VXbP4
	lFQZULSzCdmMW5Ia6nrwbxeX41JyLdNf1QjRWnFk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404083;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=V2pbL52mGF7tt+Jc16bg7eMXO5++nX61KrILpOdw/6M=;
	b=QNeLOfluVjVbC1CQrXtoQbhbDVjkD7aqaKF5VMEKdApzC1ylcquK20LIGPzYGmQb
	qU57JrBuGYjYtKZglTfr2IO4YPHvaNACBVTJ1vibLNixlk8ht7aPJwd1CsKebNbLhkv
	wqTW+IVu9go63sZ6/iGRFBsRqKAIQ7mVJsFAcgxs=
Content-Type: multipart/mixed; boundary="===============6566195194843943744=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] vulkan-volk: upgrading to 1.4.370.0 SUCCEEDED
Message-ID: <010101a27da1c606-10267076-d8b8-4247-8218-230f308709bf-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253052

--===============6566195194843943744==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *vulkan-volk* to *1.4.370.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-vulkan-volk-upgrade-1.4.363.0-1.4.370.0.patch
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
From 22b45936eedf3bf98f114fc4583e4ecbf2b67306 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:41:02 +0000
Subject: [PATCH] vulkan-volk: upgrade 1.4.363.0 -> 1.4.370.0

Merge pull request #319 from zeux/update/370
Update to 1.4.370
Merge pull request #318 from zeux/update/369
Update to 1.4.369
Fix include guard closing comment in volk.h
Merge pull request #316 from zeux/update/368
Update to 1.4.368
Merge pull request #315 from zeux/update/367
Update to 1.4.367
Merge pull request #314 from zeux/update/366
Update to 1.4.366
Merge pull request #313 from zeux/update/365
Update to 1.4.365
Merge pull request #312 from zeux/update/364
Update to 1.4.364
---
 .../{vulkan-volk_1.4.363.0.bb => vulkan-volk_1.4.370.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-volk_1.4.363.0.bb => vulkan-volk_1.4.370.0.bb} (95%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-volk_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb
similarity index 95%
rename from meta/recipes-graphics/vulkan/vulkan-volk_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb
index b336428595..78339d5cba 100644
--- a/meta/recipes-graphics/vulkan/vulkan-volk_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb
@@ -10,7 +10,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=cfcbdd69e15396e371f639c69acf40bf"
 
 SRC_URI = "git://github.com/zeux/volk.git;branch=master;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "54fc0d7a72887cbfc5b030d26897b2b40ac53fb8"
+SRCREV = "14a0f437cd0991f7615044b0664d2fc297e95363"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.47.1


--===============6566195194843943744==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/vulkan-volk: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-volk: SRC_URI changed from "git://github.com/zeux/volk.git;branch=master;protocol=https;tag=vulkan-sdk-1.4.363.0" to "git://github.com/zeux/volk.git;branch=master;protocol=https;tag=vulkan-sdk-1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-dbg: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-dbg: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-dev: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-dev: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-dev: PKGSIZE changed from 551469 to 556737 (+1%)
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-doc: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-doc: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-locale: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-locale: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-src: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-src: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-src: FILELIST: directory renamed /usr/src/debug/vulkan-volk/1.4.363.0 -> /usr/src/debug/vulkan-volk/1.4.370.0
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-src: PKGSIZE changed from 543356 to 548624 (+1%)
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-staticdev: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-staticdev: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk-staticdev: PKGSIZE changed from 857534 to 857702 (+0%)
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk: PV changed from "1.4.363.0" to "1.4.370.0"
packages/x86-64-v3-poky-linux/vulkan-volk/vulkan-volk: PKGV changed from 1.4.363.0 [default] to 1.4.370.0 [default]

--===============6566195194843943744==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2018 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-01e2f043469d91fd4f11ae6b17e7e1130a772620"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:01e2f043469d91fd4f11ae6b17e7e1130a772620"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 149 Local 131 Mirrors 0 Missed 18 Current 233 (87% match, 95% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 246 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_populate_lic_setscene)
NOTE: Running setscene task 329 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 335 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_populate_lic_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 884 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_fetch)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_populate_lic_setscene: Succeeded
NOTE: Running task 885 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_recipe_qa)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 337 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 338 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 339 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 340 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_fetch: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_recipe_qa: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 341 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: Running setscene task 342 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 344 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_recipe_qa: Succeeded
NOTE: Running task 886 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_fetch)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_fetch: Succeeded
NOTE: Running task 887 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_unpack)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_fetch: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 345 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 346 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 347 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 348 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running setscene task 349 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_unpack: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 351 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 352 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 354 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 355 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 356 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 357 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 358 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_fetch: Succeeded
NOTE: Running task 888 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_unpack)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 360 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 361 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 362 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_unpack: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 363 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 364 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: Running task 899 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_recipe_spdx)
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 371 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 373 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 374 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 375 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 378 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 380 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_unpack: Succeeded
NOTE: Running task 918 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_patch)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 919 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_create_recipe_spdx)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 382 of 382 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_patch: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_unpack: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 937 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_patch)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_patch: Succeeded
NOTE: Running task 939 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 940 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_generate_toolchain_file)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_patch: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 998 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_generate_toolchain_file: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_patch: Succeeded
NOTE: Running task 1004 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 1005 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_generate_toolchain_file)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_generate_toolchain_file: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_deploy_source_date_epoch unihash changed to f575383a8ed851628cf951af1a5dd16e89c8702a99e0fc811c61a1618a3b4881
NOTE: Setscene tasks completed
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1007 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_configure)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_configure: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_configure: Succeeded
NOTE: Running task 1008 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_compile)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_compile: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_compile: Succeeded
NOTE: Running task 1009 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_install)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_install: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_install: Succeeded
NOTE: Running task 1010 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_package)
NOTE: Running task 1011 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_package: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot unihash changed to 6ba050eaa61af7bdebc127e153e0b5e953f42bdec1d05285486975d10d2e15ed
NOTE: Setscene tasks completed
NOTE: Running task 1012 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1013 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_configure)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_configure: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_configure: Succeeded
NOTE: Running task 1014 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_compile)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_compile: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_package: Succeeded
NOTE: Running task 1015 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_packagedata)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_compile: Succeeded
NOTE: Running task 1016 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_install)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_install: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_install: Succeeded
NOTE: Running task 1017 of 1027 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb:do_populate_sysroot)
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_populate_sysroot: Started
NOTE: recipe vulkan-volk-1.4.370.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata: Failed
NOTE: Tasks Summary: Attempted 1017 tasks of which 992 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216064046.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261216064046.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/vulkan-headers/1.4.363.0/temp/log.do_packagedata.2064606
Summary: There were 8 ERROR messages, returning a non-zero exit code.
ERROR: vulkan-headers-1.4.363.0-r0 do_packagedata: QA Issue: Package version for package vulkan-headers-src went backwards which would break package feeds (from 0:1.4.370.0-r0 to 0:1.4.363.0-r0) [version-going-backwards]
ERROR: vulkan-headers-1.4.363.0-r0 do_packagedata: QA Issue: Package version for package vulkan-headers-dbg went backwards which would break package feeds (from 0:1.4.370.0-r0 to 0:1.4.363.0-r0) [version-going-backwards]
ERROR: vulkan-headers-1.4.363.0-r0 do_packagedata: QA Issue: Package version for package vulkan-headers-staticdev went backwards which would break package feeds (from 0:1.4.370.0-r0 to 0:1.4.363.0-r0) [version-going-backwards]
ERROR: vulkan-headers-1.4.363.0-r0 do_packagedata: QA Issue: Package version for package vulkan-headers-dev went backwards which would break package feeds (from 0:1.4.370.0-r0 to 0:1.4.363.0-r0) [version-going-backwards]
ERROR: vulkan-headers-1.4.363.0-r0 do_packagedata: QA Issue: Package version for package vulkan-headers-doc went backwards which would break package feeds (from 0:1.4.370.0-r0 to 0:1.4.363.0-r0) [version-going-backwards]
ERROR: vulkan-headers-1.4.363.0-r0 do_packagedata: QA Issue: Package version for package vulkan-headers-locale went backwards which would break package feeds (from 0:1.4.370.0-r0 to 0:1.4.363.0-r0) [version-going-backwards]
ERROR: vulkan-headers-1.4.363.0-r0 do_packagedata: QA Issue: Package version for package vulkan-headers went backwards which would break package feeds (from 0:1.4.370.0-r0 to 0:1.4.363.0-r0) [version-going-backwards]
ERROR: vulkan-headers-1.4.363.0-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/vulkan-headers/1.4.363.0/temp/log.do_packagedata.2064606
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_packagedata) failed with exit code '1'

--===============6566195194843943744==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="vulkan-volk-changelog.txt"

Merge pull request #319 from zeux/update/370
Update to 1.4.370
Merge pull request #318 from zeux/update/369
Update to 1.4.369
Fix include guard closing comment in volk.h
Merge pull request #316 from zeux/update/368
Update to 1.4.368
Merge pull request #315 from zeux/update/367
Update to 1.4.367
Merge pull request #314 from zeux/update/366
Update to 1.4.366
Merge pull request #313 from zeux/update/365
Update to 1.4.365
Merge pull request #312 from zeux/update/364
Update to 1.4.364

--===============6566195194843943744==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-vulkan-volk-upgrade-1.4.363.0-1.4.370.0.patch"

RnJvbSAyMmI0NTkzNmVlZGYzYmY5OGYxMTRmYzQ1ODNlNGVjYmYyYjY3MzA2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6NDE6MDIgKzAwMDAKU3ViamVjdDogW1BBVENIXSB2
dWxrYW4tdm9sazogdXBncmFkZSAxLjQuMzYzLjAgLT4gMS40LjM3MC4wCgpNZXJnZSBwdWxsIHJl
cXVlc3QgIzMxOSBmcm9tIHpldXgvdXBkYXRlLzM3MApVcGRhdGUgdG8gMS40LjM3MApNZXJnZSBw
dWxsIHJlcXVlc3QgIzMxOCBmcm9tIHpldXgvdXBkYXRlLzM2OQpVcGRhdGUgdG8gMS40LjM2OQpG
aXggaW5jbHVkZSBndWFyZCBjbG9zaW5nIGNvbW1lbnQgaW4gdm9say5oCk1lcmdlIHB1bGwgcmVx
dWVzdCAjMzE2IGZyb20gemV1eC91cGRhdGUvMzY4ClVwZGF0ZSB0byAxLjQuMzY4Ck1lcmdlIHB1
bGwgcmVxdWVzdCAjMzE1IGZyb20gemV1eC91cGRhdGUvMzY3ClVwZGF0ZSB0byAxLjQuMzY3Ck1l
cmdlIHB1bGwgcmVxdWVzdCAjMzE0IGZyb20gemV1eC91cGRhdGUvMzY2ClVwZGF0ZSB0byAxLjQu
MzY2Ck1lcmdlIHB1bGwgcmVxdWVzdCAjMzEzIGZyb20gemV1eC91cGRhdGUvMzY1ClVwZGF0ZSB0
byAxLjQuMzY1Ck1lcmdlIHB1bGwgcmVxdWVzdCAjMzEyIGZyb20gemV1eC91cGRhdGUvMzY0ClVw
ZGF0ZSB0byAxLjQuMzY0Ci0tLQogLi4uL3t2dWxrYW4tdm9sa18xLjQuMzYzLjAuYmIgPT4gdnVs
a2FuLXZvbGtfMS40LjM3MC4wLmJifSAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3Z1
bGthbi97dnVsa2FuLXZvbGtfMS40LjM2My4wLmJiID0+IHZ1bGthbi12b2xrXzEuNC4zNzAuMC5i
Yn0gKDk1JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGth
bi12b2xrXzEuNC4zNjMuMC5iYiBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2Fu
LXZvbGtfMS40LjM3MC4wLmJiCnNpbWlsYXJpdHkgaW5kZXggOTUlCnJlbmFtZSBmcm9tIG1ldGEv
cmVjaXBlcy1ncmFwaGljcy92dWxrYW4vdnVsa2FuLXZvbGtfMS40LjM2My4wLmJiCnJlbmFtZSB0
byBtZXRhL3JlY2lwZXMtZ3JhcGhpY3MvdnVsa2FuL3Z1bGthbi12b2xrXzEuNC4zNzAuMC5iYgpp
bmRleCBiMzM2NDI4NTk1Li43ODMzOWQ1Y2JhIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZ3Jh
cGhpY3MvdnVsa2FuL3Z1bGthbi12b2xrXzEuNC4zNjMuMC5iYgorKysgYi9tZXRhL3JlY2lwZXMt
Z3JhcGhpY3MvdnVsa2FuL3Z1bGthbi12b2xrXzEuNC4zNzAuMC5iYgpAQCAtMTAsNyArMTAsNyBA
QCBMSUNFTlNFID0gIk1JVCIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VOU0UubWQ7
bWQ1PWNmY2JkZDY5ZTE1Mzk2ZTM3MWY2MzljNjlhY2Y0MGJmIgogCiBTUkNfVVJJID0gImdpdDov
L2dpdGh1Yi5jb20vemV1eC92b2xrLmdpdDticmFuY2g9bWFzdGVyO3Byb3RvY29sPWh0dHBzO3Rh
Zz12dWxrYW4tc2RrLSR7UFZ9IgotU1JDUkVWID0gIjU0ZmMwZDdhNzI4ODdjYmZjNWIwMzBkMjY4
OTdiMmI0MGFjNTNmYjgiCitTUkNSRVYgPSAiMTRhMGY0MzdjZDA5OTFmNzYxNTA0NGIwNjY0ZDJm
YzI5N2U5NTM2MyIKIAogUkVRVUlSRURfRElTVFJPX0ZFQVRVUkVTID0gInZ1bGthbiIKIAotLSAK
Mi40Ny4xCgo=

--===============6566195194843943744==--
