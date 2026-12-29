Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4137.1798540829226489565
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 02:40:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=hnIFneyy;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ULz5vPFU;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2c1631e89-7b15c026-ef1e-4582-9d7b-573e8e5706b2-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798540828;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=7xsdvBPe8rReZaDpVd1u8xr0Z+C5ssML24mu1MIzmng=;
	b=hnIFneyyi2Nmm7MveAeBfEl9M1uVOrmKKmldZP3kNsK76UTE0KZxJUGFn+qv2WXj
	a8R45WbMcRXeCIFZEiUglg9DwPRKvaJ5L+fk5R1nfJQmmFqbcEpAhf2mj0vt14w9jib
	KLnOOR15Ly6LN/YnqWKCuihJJUhZGbrsLIJLgbVs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798540828;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=7xsdvBPe8rReZaDpVd1u8xr0Z+C5ssML24mu1MIzmng=;
	b=ULz5vPFUqSy8TJiUpLYVWD95UypAgMLAm4zIV89J+upvyVoGoCn0pMg+JLFb8Wu2
	yZlF0i4ephwJNGfOoC4ehZCyK1dQyJ4ypGFSVbiVbQWHbSEECdeQSfFyRNLBt3YFJF+
	1kyj1TtQGdPEF2T+1bIjcrTirOWoT0mA5BsqD3g0=
Content-Type: multipart/mixed; boundary="===============7812859733073517734=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] openssh: upgrading to 10.7p2 FAILED
Message-ID: <010101a2c1631e89-7b15c026-ef1e-4582-9d7b-573e8e5706b2-000000@us-west-2.amazonses.com>
Date: Tue, 29 Dec 2026 10:40:28 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 10:40:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253789

--===============7812859733073517734==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *openssh* to *10.7p2* has Failed(do_compile).

Detailed error information:

do_compile failed



Next steps:
    - apply the patch: git am 0001-openssh-upgrade-10.6p2-10.7p2.patch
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
From 82735f14b129e2bb4d9b5df61ccb82711ba0791a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 29 Dec 2026 09:28:58 +0000
Subject: [PATCH] openssh: upgrade 10.6p2 -> 10.7p2

---
 .../openssh/{openssh_10.6p2.bb => openssh_10.7p2.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/openssh/{openssh_10.6p2.bb => openssh_10.7p2.bb} (99%)

diff --git a/meta/recipes-connectivity/openssh/openssh_10.6p2.bb b/meta/recipes-connectivity/openssh/openssh_10.7p2.bb
similarity index 99%
rename from meta/recipes-connectivity/openssh/openssh_10.6p2.bb
rename to meta/recipes-connectivity/openssh/openssh_10.7p2.bb
index 5cfd788a46..1c4a59ae13 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.6p2.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.7p2.bb
@@ -24,7 +24,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://run-ptest \
            file://sshd_check_keys \
            "
-SRC_URI[sha256sum] = "9ae44872090cf2f06b3cf9ff147e7f16f309671340763ed2f99248398ae29d5b"
+SRC_URI[sha256sum] = "16f91007ae0b9730bafaa2d5f2ecf085e03e815d2c4283c325b4bfbb20d12460"
 
 CVE_STATUS[CVE-2007-2768] = "not-applicable-config: This CVE is specific to OpenSSH with the pam opie which we don't build/use here."
 
-- 
2.47.1


--===============7812859733073517734==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2018 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the qemux86_64 sysroot...done.
Removing 1 recipes from the x86-64-v3 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-d84f700f340b10da635f06bc29265bccdbb0dec0"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:d84f700f340b10da635f06bc29265bccdbb0dec0"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 306 Local 293 Mirrors 0 Missed 13 Current 352 (95% match, 98% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 577 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/perl-generators-native_1.16.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 581 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 346 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_recipe_qa)
NOTE: Running task 431 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_create_recipe_spdx)
NOTE: recipe perl-generators-native-1.16-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssh-10.7p2-r0: task do_recipe_qa: Started
NOTE: recipe openssh-10.7p2-r0: task do_create_recipe_spdx: Started
NOTE: recipe perl-generators-native-1.16-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 618 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rpm/perl-generators-native_1.16.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 620 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 621 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe perl-generators-native-1.16-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe perl-generators-native-1.16-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe openssh-10.7p2-r0: task do_recipe_qa: Succeeded
NOTE: Running task 443 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_fetch)
NOTE: recipe openssh-10.7p2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe openssh-10.7p2-r0: task do_fetch: Started
NOTE: recipe openssh-10.7p2-r0: task do_fetch: Succeeded
NOTE: Running task 444 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_unpack)
NOTE: recipe openssh-10.7p2-r0: task do_unpack: Started
WARNING: openssh-10.7p2-r0 do_unpack: openssh: the directory ${UNPACKDIR}/${BP} (/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/sources/openssh-10.7p2) pointed to by the S variable doesn't exist - please set S within the recipe to point to where the source has been unpacked to
NOTE: recipe openssh-10.7p2-r0: task do_unpack: Succeeded
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 623 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 624 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 625 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-cross_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libmpc-native-1.4.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-cross-x86_64-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libmpc-native-1.4.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 629 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 630 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_recipe_qa_setscene)
NOTE: recipe libmpc-native-1.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mpfr-native-4.2.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 632 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 634 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils-cross_2.47.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 636 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.18.bb:do_populate_sysroot_setscene)
NOTE: recipe libmpc-native-1.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Started
NOTE: recipe mpfr-native-4.2.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 639 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_recipe_qa_setscene)
NOTE: recipe pkgconf-native-3.0.11-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe flex-native-2.7.18-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe binutils-cross-x86_64-2.47-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe mpfr-native-4.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe flex-native-2.7.18-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 641 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/flex/flex_2.7.18.bb:do_recipe_qa_setscene)
NOTE: recipe pkgconf-native-3.0.11-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe mpfr-native-4.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 642 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/automake/automake_1.20.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 644 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/pkgconf/pkgconf_3.0.11.bb:do_recipe_qa_setscene)
NOTE: recipe flex-native-2.7.18-r0: task do_recipe_qa_setscene: Started
NOTE: recipe automake-native-1.20-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe pkgconf-native-3.0.11-r0: task do_recipe_qa_setscene: Started
NOTE: recipe flex-native-2.7.18-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe pkgconf-native-3.0.11-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe automake-native-1.20-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 646 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/autoconf/autoconf_2.73.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 647 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/automake/automake_1.20.bb:do_recipe_qa_setscene)
NOTE: recipe autoconf-native-2.73-r1: task do_populate_sysroot_setscene: Started
NOTE: recipe automake-native-1.20-r0: task do_recipe_qa_setscene: Started
NOTE: recipe automake-native-1.20-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe autoconf-native-2.73-r1: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 649 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4-native_1.4.21.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 650 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/autoconf/autoconf_2.73.bb:do_recipe_qa_setscene)
NOTE: recipe m4-native-1.4.21-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe autoconf-native-2.73-r1: task do_recipe_qa_setscene: Started
NOTE: recipe autoconf-native-2.73-r1: task do_recipe_qa_setscene: Succeeded
NOTE: recipe m4-native-1.4.21-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 651 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gnu-config/gnu-config_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 653 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/m4/m4-native_1.4.21.bb:do_recipe_qa_setscene)
NOTE: recipe m4-native-1.4.21-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gnu-config-native-20260629+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe m4-native-1.4.21-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gnu-config-native-20260629+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 655 of 658 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gnu-config/gnu-config_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 656 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/quilt/quilt-native_0.69.bb:do_populate_sysroot_setscene)
NOTE: recipe quilt-native-0.69-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gnu-config-native-20260629+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gnu-config-native-20260629+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe quilt-native-0.69-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 658 of 658 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/quilt/quilt-native_0.69.bb:do_recipe_qa_setscene)
NOTE: recipe quilt-native-0.69-r0: task do_recipe_qa_setscene: Started
NOTE: recipe quilt-native-0.69-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1297 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_patch)
NOTE: Running task 1356 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_prepare_recipe_sysroot)
NOTE: recipe openssh-10.7p2-r0: task do_patch: Started
NOTE: recipe openssh-10.7p2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe openssh-10.7p2-r0: task do_patch: Succeeded
NOTE: Running task 1637 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_deploy_source_date_epoch)
NOTE: Running task 1638 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_populate_lic)
NOTE: recipe openssh-10.7p2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe openssh-10.7p2-r0: task do_populate_lic: Started
WARNING: openssh-10.7p2-r0 do_populate_lic: Could not copy license file /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/sources/openssh-10.7p2/LICENCE to /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/license-destdir/openssh/LICENCE: [Errno 2] No such file or directory: '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/sources/openssh-10.7p2/LICENCE'
NOTE: recipe openssh-10.7p2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe openssh-10.7p2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1639 of 1654 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_configure)
NOTE: recipe openssh-10.7p2-r0: task do_configure: Started
NOTE: recipe openssh-10.7p2-r0: task do_populate_lic: Failed
NOTE: recipe openssh-10.7p2-r0: task do_configure: Failed
NOTE: Tasks Summary: Attempted 1639 tasks of which 1630 didn't need to be rerun and 2 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261229092845.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261229092845.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 2 tasks failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_populate_lic
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/log.do_populate_lic.40233
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_configure
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/log.do_configure.40365
Summary: There were 2 WARNING messages.
Summary: There were 4 ERROR messages, returning a non-zero exit code.
ERROR: openssh-10.7p2-r0 do_populate_lic: QA Issue: openssh: LIC_FILES_CHKSUM points to an invalid file: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/sources/openssh-10.7p2/LICENCE [license-checksum]
ERROR: openssh-10.7p2-r0 do_populate_lic: Fatal QA errors were found, failing task.
ERROR: openssh-10.7p2-r0 do_configure: no configure script found at ./configure
ERROR: openssh-10.7p2-r0 do_configure: Execution of '/srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/run.do_configure.40365' failed with exit code 1
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/log.do_populate_lic.40233
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_populate_lic) failed with exit code '1'
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/openssh/10.7p2/temp/log.do_configure.40365
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssh/openssh_10.7p2.bb:do_configure) failed with exit code '1'

--===============7812859733073517734==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="openssh-changelog.txt"

upstream: openssh-10.7
depend
update RPM spec versions
upstream: regress test for mux proxy channels closing while output it
upstream: channel_free() detached proxy channels and remote
Skip scp test on old AIX, its cp doesn't have -L.
whitespace at eol
upstream: update fingerprint in test (rsa_openssh has been regenerated)
upstream: hybrid PQ SSHFP support here too; from markus@
upstream: With RSA keys getting embiggened, some of the fuzz tests
upstream: regenerate the static sshkey unit test RSA and ECDSA
upstream: regenerate the static RSA test key. It was previously
upstream: We haven't tarred up test logs for a while, so this message
upstream: missing include for !openssl case; from Ievgen Bondarenko via
upstream: when diffing trees, use a copy; some diff implementations
upstream: regress test for rawsign/rawverify
upstream: expand a comment to redirect the hungry robots
upstream: SSHFP RR types for ssh-mldsa44-ed25519 and
upstream: Sync identity files preference with what the code does
upstream: Add mldsa keys
upstream: ssh-keygen: add raw signing and verification options
upstream: ssh-keyscan: add -O json output
unbreak sshkey unit test for !openssh builds
upstream: replace the vwrite macro with a wrapper function
upstream: explicitly clear some PINs/passphrases
seccomp sandbox: deny prctl(2) non-fatally
misc: Avoid const qualifier warning in lib_contains_symbol()
add script to simplify updating libasr and run it
Test bundled libasr on ubuntu-latest in CI.
Add optional built-in libasr
portable specific part of previous
downgrade the LDNS support to experimental
upstream: retire the SSH_BUG_DYNAMIC_RPORT compat flag, used only for
upstream: add -U (use agent) flag to "-Y sign" synopsis
upstream: ssh: only close own proxy channels in mux proxy mode
upstream: regress tests for authorized_principals parsing strictness
upstream: parse AuthorizedPrincipals and AuthorizedPrinipalsCommand
upstream: regress test for PermitListen matching tricksy DNS names
upstream: regress test for another UpdateHostkeys rsa certificate
upstream: more rigorous regress tests for cancelling mux fwds
upstream: regress test for shell characters in multi-component
upstream: regress for Anthropic ANT-2026-XT0PVDH8
upstream: Ensure PermitListen doesn't match address wildcards
upstream: fix a couple more corner cases relating to certificates
upstream: fix cancelling active forwarding via the mux socket (ssh
don't leak truncated tunnel forwarding packet.
upstream glob.c fix from OpenBSD libc
upstream: when writing a KRL from a spec, don't accept an empty
upstream: memleak on failure path; Anthropic ANT-2026-H1FGWKW3
upstream: ssh-agent: don't bother generating key fingerprints for
upstream: monitor: fatal() if the client attempts too many pubkey
upstream: disallow shell characters in ProxyJump specifications
upstream: fix monitor MaxAuthTries accounting to match sshd-auth.
upstream: when changing key passphrases, don't treat a
upstream: when downloading resident keys from a FIDO token,
upstream: use smprintf for constructing PKCS#11 PIN prompt
upstream: prevent cleared forwardings - (e.g ssh -O cancel) from
Retire openwrt mips and mipsel targets.
Import oss-scanner config files from their repo.
upstream: check signature alg for P-256 webauthn certs; ok djm@
upstream: Don't fatal() in PKCS#11 code if the token holds a RSA
upstream: when signing UpdateHostkey proofs, ensure that the
upstream: monitor hardening: disallow host key signing with
upstream: stop enumerating the types of keys in the synopsis
upstream: stop enumerating the types of keys in the text
upstream: set signature alg for P-256 webauthn certs (matches
upstream: ssh: free an existing pubkey on deserialize; ok djm@
upstream: clear the correct amount of data on sshbuf_read() error,
upstream: ssh: check the control message length in mm_receive_fd();
upstream: ssh: in mldsa44-ed25519 use the pubkey size for the
upstream: ssh: check for new keys before discarding the old ones;
upstream: ssh: check preconditions for key derivation; ok djm@
upstream: ssh: do not leak extension name/value on EXT_INFO parse
upstream: unit test for utf8 bidi character escaping
upstream: escape UTF-8 bidi control characters in string sanitiser
upstream: verify krb5 account against name returned from KDC
upstream: Don't try to forward an empty agent socket
upstream: process logged information with strnvis() VIS_NL to
upstream: allow at most MaxAuthTries*2 successful PK_OK attempts to
upstream: similar logspam reduction for sftp-server
upstream: add packet- and channel- specific ratelimited log helpers for
upstream: regress for scp/rcp * permitting .*
upstream: regress test for old protocol scp error message splitting
upstream: disallow scp in -O (old protocol) mode from downloading
upstream: don't allow olde scp error messages for files whose names
upstream: avoid more paths in the PKCS#11 code where a C_SignInit
upstream: tighten modes of created directories when copying between
upstream: regress for negative KRL serials
upstream: Regression test for sftp commands longer than 2048
upstream: report SIGPIPE properly in ssh-add rather than silently
upstream: reject RevokedKeys, RevokedHostKeys files with embedded
upstream: erialise_server_options() allocates it own buffer, so
upstream: avoid stderr from subprocesses from leaking to parent
upstream: slightly more conservative stale agent socket
upstream: don't even allow banner file reading when no Banner has
upstream: don't try to open() a NULL banner file.
upstream: a little more paranoia from signature lengths returned
upstream: disallow signed KRL serial numbers, these could
upstream: introduce a maximum directory depth (same as sftp) for
upstream: give process_get() the filename, not the constructed
upstream: when modifying known_hosts using ssh-keygen -R or -H,
upstream: switch sftp's command processing loop to use getline()
add a note about trusting LDNS
handle large UIDs on 32-bit systems in lastlog
upstream: regress test for imposting the heaviest penalty at
upstream: regress test for stricter match_host_and_ip()
upstream: check legacy alternate hostfiles for @revoked keys in
upstream: When LoginGraceTime expires, ensure that if any events
upstream: More mention of mldsa87_p384 files
upstream: put a limit on the amount of memory that sftp_glob() can
upstream: In sshd "Match address", when UseDNS is enabled, don't
upstream: document that ObscureKeystrokeTiming is intended to
upstream: don't allow adding a FIDO key to the agent with an empty
upstream: improve backpressue against clients that send a lot of
upstream: cleanup krb5/gssapi droppings via monitor, if the user
upstream: regress tests for a number of unlikely scenarios
upstream: unit test for sshbuf_putb(v,v); ok djm@
upstream: adding a second PKCS#11 provider that holds an identical
upstream: simplify tracking of PKCS#11 keys and their mapping to
upstream: sshbuf: refuse to append a buffer to itself; ok djm@
upstream: more syncing with myproposal.h
upstream: don't log (only at loglevel=debug3) the bsdauth kbdint
upstream: disallow stdio (-W) forwarding via a multiplexing client
cygwin: ban backslash in SCP protocol filenames
upstream: Check rsa exponent and modulus size earlier and more
upstream: If ssh-pkcs11-helper returns a malformed reply, don't
upstream: slap an upper bound on the total size of SFTP_DIRENT that
upstream: set a limit on the maximum size of PKCS#11 keyid attributes
upstream: ensure that PKCS#11 C_SignInit operations are always
upstream: make auth_failure_delay() consistent on GSSAPI error
upstream: construct the GSSAPI MIC (mutual integrity check) in the
upstream: consistently clean up GSSAPI dispatch handlers
default deny procfs access by sftp-server on Linux
upstream: typos
upstream: Sync with myproposal.h
verify krb5 account against name returned from KDC
upstream: Regress test for junk in MaxStartups and
upstream: Document mldsa87_p384 files
upstream: satisfy weak warning checks in older compilers; ok djm
upstream: Pref reordering with '^' should still allow algorithm
upstream: same deal; sscanf() isn't great so use a manual parser +
upstream: don't rely on sscanf(3) to parse colon-separated lists of
upstream: regress test for long LocalForward
upstream: regress test for "name,name key" known_hosts lines vs
upstream: regress test for GatewayPorts vs PermitListen
upstream: don't silently truncate overly long LocalForward and
avoid overflow in getline() replacement
upstream: reject overly long usernames and certificate principal names
upstream: be more strict in cipher_init(), require that the key length
handle being started with argv[0]="" and empty env
avoid some out of bounds reads on NaN/Inf
upstream: rename variable because of -Wshadow
upstream: don't try to update known_hosts lines via UpdateHostkeys
upstream: in a battle of GatewayPorts=yes vs PermitListen, make
fix sshsig ECDSA384-SK inside ENABLE_SK too
move ECDSA384-SK tests to inside ENABLE_SK block
upstream: sshsig.c r1.46 added support for checking FIDO user presence,
upstream: regress test for legacy scp protocol filtering
upstream: sshsig verify-require regress test
upstream: regress test for no-touch-required in sshsig
upstream: limit the length of authorized_keys/authorized_principals
upstream: require user-specific agent socket paths that fall
upstream: tighten the filter used for matching paths supplied from
upstream: limit length of signal name in logging
upstream: while we're here, add support for "verify-required" for
upstream: add support for no-touch-required in sshsig
upstream: waitpid() on PKCS#11 helper processes
upstream: tighten permissions on existing directories during
upstream: Make -b easier to maintain
upstream: ECDSA is now the default
upstream: sshd: verify the exchange hash in the monitor before
upstream: regress test for dynamically-allocated forwarding
upstream: regress tests for kex_names_valid()
upstream: regress test for kex_names_cat()
upstream: Avoid bug where a failed remote forward with a
upstream: reject empty tokens (e.g. ',,') in kex_names_valid()
upstream: fix memleak of pubkeys not selected by IdentitiesOnly
upstream: fix a bug in kex_names_cat() that could truncate a
upstream: Handle failure in gss_indicate_mechs(), avoiding possible
upstream: fix fd leak on ssh-keygen fork error() bz4075 from Liheng
upstream: fix memory leak of challenge prompts in
upstream: make LogFacility first-match-wins
upstream: don't return success to the dispatch loop if a
upstream: don't use .Sx to refer to sections that only exist in other
upstream: make sure there is enough data sent through the connection
upstream: take a pwcopy() of a non-NULL getpwnam() result at the start
depend
upstream: off-by-one in check caused extra newline to be always
upstream: ssh-pkcs11: bound ECDSA C_Sign result length by the
upstream: ssh-agent: properly skip path in agent_cleanup_stale when
upstream: g/c unused variable after strtonum() conversion
upstream: Fix max_pk_ok default not being set when
same for ssh_host_mldsa87_p384_key
Respect sysconfdir for ssh_host_mldsa44_ed25519_key path
port-net: return failure after TUNSIFHEAD ioctl error
upstream: Use strtonum to set copy_buffer_len, and add appropriate
upstream: use strtonum() to parse num_requests and institute some
upstream: fix possible heap over-read on X11 cookie, potentially
upstream: Fix ename leak in ssh_gssapi_getclient
seccomp sandbox: allow MAP_NORESERVE in mmap(2)
coalesce some PAM call sites in the monitor
monitor: start PAM for invalid users too
upstream: regression test for previous; ok markus
upstream: fix some cases where the function argument type (int)
upstream: Refactor verify_host_key() and check_host_key() in
upstream: add barrier to avoid data-dependent timing side-channel.
upstream: add detection for another kind of timeout that can occur
upstream: regress test for ProxyJump loop detection
upstream: regress test for UpdateHostKeys vs symlinks
upstream: regress test for not expanding braces in remote files
upstream: regression test for @revoked keys vs destination
upstream: test that "scp -r foo:.* ./" doesn't match ".."
upstream: test for certificate principals with bad characters
upstream: mixed case hashed known_hosts test
upstream: better environment variable name from markus@
upstream: Add a $SSH_SCP_DISABLE environment variable that disables
upstream: manpage fixes from Colin Watson via bz4084
upstream: move an string construction to earlier in a loop, makes
upstream: transport packets can have type 0xff; previously we would
upstream: memleaks; from bz4045
Don't include an unused EVP_CIPHER_CTX_get_iv() stub
Properly remove krb5 ccache
Revert forcing pam_acct_mgmt() to use store_conv
build 3p crypto code without -ftrapv
upstream: fix possible buffer overflop in tab-completion when paths
upstream: don't let ProxyJump become a fork-bomb under
upstream: monitor hardening: repeat GSSAPI mech OID supported check
upstream: don't fall back to opening a fresh mux connection of a -O
upstream: monitor hardening: don't allow a compromised sshd-auth to
upstream: avoid a silly, mild DoS where an attacker sends only \r
upstream: when doing UpdateHostKeys, don't behave badly if
upstream: disable GSSAPI credential delegation if the remote
upstream: in sftp, don't glob(3) expand braces that have been
g/c auth_sock reference
upstream: when running sshd with hostkeys hosted ssh-agent, only
upstream: some extra strictness for the (off-by-default) UseDNS
upstream: Disregard @revoked hostkeys when loading destination
similar check for PAM
upstream: monitor hardening: check that authentication methods
upstream: poison destination constraints when a session bind
upstream: when sftp ls lists user/group names, look up the names
upstream: when copying dotfiles using scp, e.g. "scp -r foo:.*
upstream: ensure hashed hostnames (boy do I regret adding
upstream: when writing KRLs using ssh-keygen, atomically replace
upstream: don't flush kbd-int responses; let the caller do it
upstream: use debug_f() to simplify, fix some bad wrapping.
upstream: be stricted with sshsig certificate principals:
upstream: use an intermediate buffer of appropriate size when
upstream: stray character in debug message
upstream: mention that "Match canonical" blocks are also
upstream: Don't send authopt details to peer after authentication
upstream: retire the SSH_OLD_FORWARD_ADDR compat bit. It isn't
upstream: don't select PKCS#11 keys for authentication that were
upstream: recommend that the client's hostname(s) are configured
upstream: run ssh-keysign with an empty environment to avoid
upstream: new libcrux does weird stuff and some compilers need
upstream: r1.474 (ANT-2026-KM8MV6JI) added better window
upstream: pass correct sequence number of cipher_crypt() on
upstream: comment for process_lock_agent() too
upstream: add a comment to remove_all_identities() to hopefully
lock account is /etc/passwd contains lock prefix
drop tunnel fwd packets that can't be forwarded
Define dummy values for ecdsa NIDs w/out OpenSSL.
Fix fuzzing build
upstream: Update to libcrux-v0.0.8, which includes some barrier
upstream: reshuffle #ifdef to put WITH_OPENSSL in the right place
upstream: add ssh-mldsa87-p384 to allowed CA signature algorithms,
upstream: ssh-agent: advance pollfd index, ok djm@
upstream: Ensure clients automatically learn new Hostkeys in more
upstream: Fix debugging log message on hostkeyupdate accounting
upstream: When multiple keys are available, prefer modern
upstream: Enable ssh-mldsa87-p384 in default proposal, preferenced
upstream: When doing UpdateHostKeys, move the "found XX key under
upstream: rename KEY_ECDSA_SK => KEY_ECDSA_P256_SK and same for
upstream: disable p384 webauthn test until I can manually assemble
upstream: rename KEY_ECDSA_SK => KEY_ECDSA_P256_SK and same for _CERT
upstream: quality of life improvements:
upstream: regress for ES384 webauthn
upstream: webauthn bits for ES384 keys
upstream: once again I forget to cvs add stuff
upstream: remove ENABLE_SK preprocessor
upstream: Fix rfc4716 import of large keys (e.g. ML-DSA 87/p384)
depend
upstream: regress for ES384 FIDO keys
upstream: Support for ES384 FIDO keys. Tested against Yubikey and
upstream: move OPENSSL guard to Makefile
upstream: Update man pages with a few missing An macros
upstream: Fix mandoc -Tlint warnings
upstream: regress and unit tests for mldsa87-p384
upstream: check for glob characters in filename; Antrhopic
upstream: test missing KnownHostsCommand
upstream: regress test for checking multiple files are copied to a
upstream: unit test for addr_match_list() doing IPv6 wildcard
upstream: regress test for ssh-keygen -Y find principals with
upstream: regress test for accepting certificates in place of CA
upstream: unit test for addr_match_cidr_list()
upstream: regress test for ChannelTimeout applying to mux proxy
upstream: missing comma
upstream: missing file for ML-DSA 87 / ECDSA p384; spotted by
upstream: more missing mldsa87_p384 bits
upstream: Raise log level to 'verbose' for partially completed
upstream: mention mldsa87-p384 as keytype
upstream: Add support for composite ML-DSA 87 / ECDSA p384
upstream: actually change the default signature algorithm
upstream: add some omitted details and tweak markup
upstream: Sync man page, default key type was changed from
upstream: change the default signature algorithm preference order
upstream: switch default key type generated to ECDSA NISTP384; ok
upstream: don't bail out on checking SSHFP records if an key type
upstream: disallow FIDO host keys for ssh-keysign, as otherwise
upstream: reserve a few fds so a client that opens lots of
upstream: disallow FIDO application strings that contain control
upstream: don't leave a downloaded file world-readable if the
upstream: recommend wildcard hostnames for revocations
upstream: reuse existing sshkey_match_keyname_to_sigalgs()
upstream: when copying files specified by ssh:// URIs, don't
upstream: clear GSSAPI state from process memory once it is no
upstream: check SSH_MSG_USERAUTH_REQUEST service name in monitor,
upstream: disallow glob(3) characters in hostnames specified on
upstream: no need to leave stderr attached to unpriv sshd-auth
upstream: Explicitly check for whitespace-separated "hostname namelist"
upstream: propagate fclose() errors when adding hosts to
upstream: make failure to execute a configured KnownHostsCommand
upstream: PerSourcePenalties=no wasn't being treated as
upstream: when listing contents of a directory via SFTP, pull
upstream: when performing a remote-to-remote copy, if multiple
upstream: make IPv6 wildcards in Match Address block correctly
upstream: make ssh-keygen -Y find-principals handle CA principal
upstream: avoid hung X11 channel when the client EOFs before
upstream: make monitor check PermitTTY before granting the unpriv
upstream: Don't run "Match Exec" in included files that
upstream: correct channel type name for -D forwardings, makes
upstream: propagate errors from scp -p / sftp -p chmod/utimes
upstream: If a channel in state OPENING has been open longer than
upstream: don't load unusable ECDSA keys (e.g. brainpool) from
upstream: sftp copy-data extension could incorrectly report
upstream: log client user and client hostname for hostbased auth
upstream: clamp maximum length of user/group names in "ls -l"
upstream: let sshd only log the first unsupported certificate
upstream: reject a nonsensical option combination
upstream: fix case where ssh-agent could incorrectly poll fd0
upstream: get the user to confirm clobber of a pubkey when
upstream: close a unlikely race where if a connection finishes
upstream: make the multiplexing control process handle unknown
upstream: tohex() was somehow quadratic, which is pretty
upstream: fatal when the user attempts to create a KRL CA section
clean up after failed btmp write
upstream: fix off-by-one stack overread
upstream: When uploading, open files in non-blocking mode so we
upstream: ignore keys loaded from a PKCS#11 provider that don't
upstream: Make IPQoS work in sshd_config(5) match blocks
upstream: break when we encounter bad characters in a CIDR pattern;
upstream: revert change to try to keep reading public keys after a
upstream: Add an explicit minimum packet length check. Prevents
upstream: in ssh(1), activate ChannelTimeout correctly for mux
upstream: propagate fsync(2) and close(2) errors when downloading
upstream: when hashing known_hosts entries, don't let whitespace
upstream: use qsort(3) to avoid quadratic behaviour when building
upstream: when completing a resumed partial upload, propagate error
upstream: Fix memleak on error path
upstream: regress test for keyscan hashing address list white space
upstream: regress test for previous
avoid logspam on closed tty with buffered data
upstream: when dropping a datagram on the write path, we still need
upstream: correctly account for datagram string encoding overhead
configure: test for HEADER.ac fails spuriously
upstream: in parse_absolute_time() reject any time with a year
upstream: datagram channels were not updating their alive time
upstream: Refuse multiplex proxy when hostkey is untrusted
upstream: slightly more paranoia in monitor child reaping
upstream: m_child_reaped should be sig_atomic_t
upstream: better language for allow-remote-pkcs11 and
upstream: handle pubkey lines appearing in the middle of what is
upstream: the fix for ANT-2026-KVP4Z2O3 added some paranoia for
upstream: the fix for ANT-2026-P86OLVI7 reserved 32 fds that
upstream: fix another tab-completion corner-case, relating to
upstream: when poisoning the packet context because of a protocol
upstream: there are some cases where we can't track the lifecycle
upstream: Fix incorrect logic that could make ssh incorrectly
upstream: fix a bug where if an exit-status message arrives and then
upstream: cleanup streamlocal listeners at close; ok millert
upstream: set a maximum size for the sftp-server input and output
upstream: check POLLERR on output fd to avoid possible spin on exit
upstream: Some performance improvements for sshbuf
depend
upstream: add async DNS resolution for dynamic (SOCKS 4a/5)
upstream: Tidy up after Anthropic ANT-2026-I34Q5SJK broke the
upstream: typos
upstream: cap the number of keys that can be loaded into an agent
upstream: don't let the monitor kill a stale unpriv child PID
upstream: When ForwardX11Timeout=0, explicitly ask for a xauth
upstream: better handle key lines with embedded \r in ssh-keygen -l
upstream: disallow users of forwarded agents from adding FIDO keys
upstream: regression test for krl control file comment parsing
upstream: check ForwardAgent first-match-winsicity
upstream: check parse_absolute_time() with times before epoch
upstream: when building a KRL from a control file, do not treat a
upstream: Make StreamLocalBindUnlink check that the thing that
upstream: Don't let a cert mask lookup of a plain key recorded as
upstream: run mux channels during KEX so closures are promptly
upstream: Make ForwardAgent=yes properly first-match-wins when a
upstream: make parse_absolute_time() reject times before epoch
upstream: Don't let AddKeysToAgent clobber keys already in the
upstream: escape some more less-trusted strings before printing
upstream: check for expired/signal-deleted keys before processing
upstream: increase maximum message length for PKCS#11 helper to
enable KDC authenticate against host keytab
upstream: better check for mux becoming ready. Would have
upstream: regress test for sftp lls vs shell metacharacters
upstream: Let's try this again:
upstream: revert:
upstream: fix -Wuninitialized from previous
upstream: run local sftp "lls" command using
upstream: limit the number and total size of packets that we will
upstream: reserve 32 fds that forwardings are not allowed to use
upstream: in olde-RCP protocol mode, don't allow embedded
upstream: clamp amount of auth_debug data that we'll buffer for
upstream: ratelimit logs arising from authorized_keys, etc
upstream: use the remote address returned from accept(2) for
upstream: have sshbuf_read_fd() pre-allocate its sshbuf using the
upstream: when doing a `sftp -r host:`, verify the host returns a
upstream: Record authentication attempts earlier in server
upstream: destroy the kerberos ticket cache with user rather than
upstream: when performing a remote-to-local recursive copy from a
upstream: use fmprintf() to escape banner printed as comment in
don't kill already-reaped kbdint PAM subprocess
sync glob.c with OpenBSD
upstream: regression test for sshsig signatured with certificate
upstream: check valid before merging
upstream: check certificate critical options when verifying
upstream: don't run ~/.ssh/rc and co for forced command and
upstream: when choosing a channel for the server to sent
upstream: Schedule client/server alive checked based on the time
upstream: close a path where a client that triggered
upstream: clear state if do_exec fails on a subsystem request, as
upstream: fix leak of authentication socket to intermediate
upstream: if starting a mux client with -N (a moderately
upstream: fix LoginGraceTime bypass if sshd is started in inetd
upstream: avoid weird tab-completion spoofing by a hostile server
upstream: avoid possible hang at exit if the client sends a bunch
upstream: set a hard maximum (32) on the number of unuspported
upstream: avoid racy chmod() on temporary file when hashing
upstream: allow ssh-keyscan to make progress when confronted with
upstream: Tweak text of PerSourceMaxStartups to hopefully
upstream: correctly handle zero values when merging valid before
revise how PAM is invoked in the monitor process
support shadow(5) sp_inact on Linux
Include stdlib.h before defining the mkstemp() macro.
Remove 10.1 branch from CI display.
Add _permit_setugid for OpenBSD.
Don't run unit tests on aix.
Build aws-lc on ubuntu-24.04 for cmake 3.5 compat
Pin clang version tests to specific ubuntu version.
Clear libcrypto build dir before unpacking.
upstream: Query addressfamily for inet6 before running IPv6 tests.
Try shells in order of featurefulness: bash ksh sh.
Factor out sudo installation and use for dragonfly.
upstream: limit the number of keyboard-interactive devices accepted
upstream: reorder comparison functions to be simpler and faster,
upstream: fix interactive_loop() indentation; ok deraadt@
openssh: Update configure for DISABLE_LASTLOG
harden password checking
Improve DragonFly BSD support
include stdlib.h for free/freezero
version
RPM specs
depend
avoid password authn bypass
Save generated Makefile in logs on failure.
Update LibreSSL/OpenSSL versions tested against.
upstream: Use ssh -Q addressfamily to determine if IPv6 is supported.
Add hostkey_untrusted to fix build error.
Omit "inet6" from ssh -Qaddressfamily when unsupported
upstream: Add ssh -Q addressfamily. ok djm@
upstream: Move state sanity check to before potential use. CID
Disable IPv6 on aix51 test target.
Add hostkey_trusted to fix build error.
Remove macos-14 as the runners are being retired.
Supply RSA limit params for BoringSSL/AWS-LC.
upstream: regress test for AuthorizedPrincipalsCommand with no
upstream: regress test for properly-delimited %C token
upstream: regress test for "PubkeyAcceptedAlgorithms -*" and
upstream: unit test for accepting @revoked with tab separation
upstream: regress test for ForkAfterAuthentication implying
upstream: regess test for link-local address without scope acting
upstream: test for %C containing ProxyJump user/port/extra
upstream: regression test for sshkey_check_rsa_length() checking CA
upstream: make a AuthorizedPrincipalsCommand with no specified
upstream: check RSA keys decoded from PEM against our hard size
upstream: when updating known_hosts files for UpdateHostKeys,
upstream: when uploading/crossloading, prefer to use LSETSTAT as
upstream: nul-delemit the concatenation of user/hosts/port/etc
upstream: when StrictHostkeyChecking=no and an changed/revoked
upstream: more completely close mux fds when the owning process
upstream: check for errors when writing known_hosts files and
upstream: @revoked markers in known_hosts should apply to
upstream: `ssh -Z` is intended to be a purely local operation and
upstream: be more careful when killing a ProxyCommand (including
upstream: Correctly error on a algorithm allowlist that removes
upstream: set a glob(3) error callback when globbing Include
upstream: be more liberal in accepting tab-separated @revoked
upstream: make `ssh-keygen -H` (hash a known_hosts file) also
upstream: fix `CheckHostIP yes` bypass in cases where a server
upstream: fix a case where a mux proxy supporting a local (-D or
upstream: sanitise some peer-provided strings that get written in
upstream: disallow remote removal of PKCS#11 providers from
upstream: when CheckHostIP=yes, ensure a known_hosts @revoked
upstream: %C token documentation had local host/port and remote
upstream: force hostnames modified by CanonicalizePermittedCNAMEs
upstream: make ForkAfterAuthentication=yes imply StdinNull=yes.
upstream: fix inconsistency between unpriv hostbased code and
upstream: Make @revoked keys in known_hosts apply to the host
upstream: treat unscoped IPv6 link-local addresses as having
upstream: add warning not to use `Match exec` in
upstream: ssh-keysign identifies the name that it will sign a
upstream: used cached hostname for `Match host` when UseDNS=yes;
upstream: Add RBTREE index over keyblob for KRL CA sections
upstream: don't let SSH_MSG_PONG replies pile up if the peer
upstream: ratelimit refused forwarding logs to avoid endless
upstream: check return value of sftp_glob() to avoid potential
upstream: make StrictModes apply to ~/.k5login and the home
upstream: avoid fatal() if a PKCS#11 key was added multiple times
upstream: terminate monitor when auth options merge fails; avoids
upstream: only replace prior auth_opts if merging later ones
upstream: make strict KEX errors return an error rather than
upstream: fix ChannelTimeout for PermitTunnel forwardings. These
upstream: apply the existing limit for destination constraint
upstream: include the entire ProxyJump specification in the %j
upstream: enforce a global limit on the number of keys ssh-agent
upstream: make `ssh-keygen -Q` check all pubkeys in a file,
upstream: harden privsep monitor: enforce CASignatureAlgorithms
upstream: grow destination buffer more aggressively to avoid bad
upstream: make `RevokedKeys none` inside a `Match` block do what
upstream: don't try to print private key in `ssh-keygen -e -m
upstream: harden private key serialisation API to avoid NULL
upstream: make ConnectTimeout apply to the initial KEX as ssh.1
upstream: don't count time spent in getaddrinfo() or obtaining
upstream: better accounting when the peer exceeds it channel
upstream: clean up Kerberos ccache if KerberosAuthentication
upstream: missing header
upstream: don't print stack garbage as a file's size in sftp `ls
upstream: disallow use of certificates signed with RSA/SHA1 in
upstream: avoid debug message printing past the end of an
upstream: avoid pty fd leak if a session is opened, a pty is
upstream: have unpriv process reject oversize DH-GEX groups
upstream: avoid fatal() exit of ssh-pkcs11-helper if asked to
upstream: make UnusedConnectionTimeout and FingerprintHash
upstream: enforce some basic size and consistency checks on RSA
upstream: don't leave ssh-agent is a useless state if `ssh-add
upstream: make RequiredRSASize apply to CA keys too
upstream: make gssapi-with-mic with malformed OIDs count against
upstream: clean up properly when stopping the progress meter,
upstream: set an upper limit on the size of env names/values that
upstream: correct timeout accounting for ConnectTimeout and
upstream: avoid spurious disconnect if connecting as root with
upstream: make `ssh-keygen -lf /key` more strict on detecting the
upstream: error on overlong paths rather than truncating.
upstream: avoid input overrun when quoted argument ends in a
fix arguable off-by-one in password expiry check
check IP options from IPv4-mapped IPv6 addrs too
fix BROKEN_SNPRINTF replacement for max-width ints
fix fake password salt generation for bcrypt hashes
harden seccomp sandbox wrt clock syscalls
disallow non-MAP_ANON mmap(2) in seccomp sandbox
don't allow the mmap(2) syscall on Linux/i386
upstream: clear PIN when deallocating; from Tess Gauthier via bz4047
upstream: avoid possible over-read when a SFTP READPATH operations
upstream: test malformed SOCKS5 messages; patch from Karl Mehltretter
upstream: do not fatal() on certain malformed SOCKS5 requests
update glob.c from upstream OpemBSD libc
allow restart_syscall(2) in seccomp sandbox
Download OpenSSH from the CDN not the main site.
Change x11-ssh-askpass upstream to Github.
Explicitly set workflow permissions to read-only.
upstream: fix warnings in (compile-time disabled) debug code
upstream: avoid creating unreadable KRLs with invalid bitmap
Add a dependency on regress-prep for sk-dummy.
another readpassphrase() fix from OpenBSD libc
FreeBSD 13 packages are gone, build sudo locally.
Fix fix to !HAVE_OPENAT fallback path.
typo
readpassphrase.c fix from OpenBSD
upstream: fix channels code spinning on fds for a fraction of a second
upstream: undisable import script cleanup() function; debugging
fix bad test in !HAVE_OPENAT fallback path
fix incorrect string comparison length
fix incorrect warning message under SKIP_PRIVDROP
upstream: Use the public key in the example of determining a server's
downgrade pointer-qualifier error
unbreak SKIP_PRIVDROP case
upstream: Check for unsigned integer overflow when calculating how
upstream: Remove the SSH_OLD_SESSIONID bug compatibility bit. It
Remove %w from snprintf compat code.
upstream: Correct language. From viktorashi via github PR#713.
upstream: Add missing sentinel to multistate_keepalives. bz#4028
Put log.h before readconf.h and add ssh.h for defs.
Include misc.h for struct ForwardOptions.
Add extra arg to read_config_file().
Add stub for server_process_channel_timeouts().
Update client_channel_request_agent_forwarding to new name.
Rerun OSSFuzz on Makefile changes.
Fuzzers are .cc files so also watch them.
oss-fuzz: Add new fuzzer for krl operation
fuzz: always free key in privkey_fuzz to prevent resource leak
fuzz: add sshconfig_fuzz harness for SSH client config parser
OSS-Fuzz: Add fuzzer for mux processing
OSS-Fuzz: Add fuzzer targets hostfile handling
OSS-Fuzz: Fix kex_fuzz to include rotation and new protocol
OSS-Fuzz: Create fuzzer for sshd auth session
OSS-Fuzz: Add fuzzer for channel request handling
OSS-Fuzz: Add fuzzer for ssh channels handling
OSS-Fuzz: Add fuzzer for parsing
OSS-Fuzz: Add fuzzer for sftp client
OSS-Fuzz: Add fuzzer targets authfd reply message handling
OSS-Fuzz: Add new fuzzer for sftp server message handling
OSS-Fuzz: Add fuzzer targets client session
upstream: Missing comma. bz#4015, from calestyo@scientia.org.
upstream: Fix typo in ssh-mldsa44-ed25519. bz#4027, from
Add 10.6 branch to status page.
Move Debian ARM32 test to a VM.
upstream: enable ssh-mldsa44-ed25519 as an allowed CA signature
upstream: ssh_gssapi_cleanup_global_client() needs a prototype
avoid ksh-ism in regress test

--===============7812859733073517734==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-openssh-upgrade-10.6p2-10.7p2.patch"

RnJvbSA4MjczNWYxNGIxMjllMmJiNGQ5YjVkZjYxY2NiODI3MTFiYTA3OTFhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMjkgRGVjIDIwMjYgMDk6Mjg6NTggKzAwMDAKU3ViamVjdDogW1BBVENIXSBv
cGVuc3NoOiB1cGdyYWRlIDEwLjZwMiAtPiAxMC43cDIKCi0tLQogLi4uL29wZW5zc2gve29wZW5z
c2hfMTAuNnAyLmJiID0+IG9wZW5zc2hfMTAuN3AyLmJifSAgICAgICAgICAgIHwgMiArLQogMSBm
aWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9y
ZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3NoL3tvcGVuc3NoXzEwLjZwMi5iYiA9PiBvcGVuc3No
XzEwLjdwMi5iYn0gKDk5JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5
L29wZW5zc2gvb3BlbnNzaF8xMC42cDIuYmIgYi9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L29w
ZW5zc2gvb3BlbnNzaF8xMC43cDIuYmIKc2ltaWxhcml0eSBpbmRleCA5OSUKcmVuYW1lIGZyb20g
bWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3NoL29wZW5zc2hfMTAuNnAyLmJiCnJlbmFt
ZSB0byBtZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L29wZW5zc2gvb3BlbnNzaF8xMC43cDIuYmIK
aW5kZXggNWNmZDc4OGE0Ni4uMWM0YTU5YWUxMyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNv
bm5lY3Rpdml0eS9vcGVuc3NoL29wZW5zc2hfMTAuNnAyLmJiCisrKyBiL21ldGEvcmVjaXBlcy1j
b25uZWN0aXZpdHkvb3BlbnNzaC9vcGVuc3NoXzEwLjdwMi5iYgpAQCAtMjQsNyArMjQsNyBAQCBT
UkNfVVJJID0gImh0dHBzOi8vZnRwLm9wZW5ic2Qub3JnL3B1Yi9PcGVuQlNEL09wZW5TU0gvcG9y
dGFibGUvb3BlbnNzaC0ke1BWfS50YQogICAgICAgICAgICBmaWxlOi8vcnVuLXB0ZXN0IFwKICAg
ICAgICAgICAgZmlsZTovL3NzaGRfY2hlY2tfa2V5cyBcCiAgICAgICAgICAgICIKLVNSQ19VUklb
c2hhMjU2c3VtXSA9ICI5YWU0NDg3MjA5MGNmMmYwNmIzY2Y5ZmYxNDdlN2YxNmYzMDk2NzEzNDA3
NjNlZDJmOTkyNDgzOThhZTI5ZDViIgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjE2ZjkxMDA3YWUw
Yjk3MzBiYWZhYTJkNWYyZWNmMDg1ZTAzZTgxNWQyYzQyODNjMzI1YjRiZmJiMjBkMTI0NjAiCiAK
IENWRV9TVEFUVVNbQ1ZFLTIwMDctMjc2OF0gPSAibm90LWFwcGxpY2FibGUtY29uZmlnOiBUaGlz
IENWRSBpcyBzcGVjaWZpYyB0byBPcGVuU1NIIHdpdGggdGhlIHBhbSBvcGllIHdoaWNoIHdlIGRv
bid0IGJ1aWxkL3VzZSBoZXJlLiIKIAotLSAKMi40Ny4xCgo=

--===============7812859733073517734==--
