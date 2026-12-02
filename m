Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31391.1796196164493792583
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 23:22:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=oQ92YpcH;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=XA+Z+HAH;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a235a26053-ddd0900b-10c5-46c1-a737-29b7c8430913-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796196163;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=7fRdm/n9DkrqObR++aOvpYp50TEEO+enI/ebFd++k0s=;
	b=oQ92YpcH3HKKTsvGiMk2Tb5Rx6M+TuFLDnqrrq7WlGFsdj6HtYdhevJ/MhSUg4QZ
	giJJwdGhtxbLcs7Ai3meVmYNEeoZLnRj5SMu19dLRQ3Y9ObiAr3sMHbHFm7wdi9JgPk
	wEH2k1VpwrvnHAOeAw3QYgbGXyq53ub7xfIC1aWo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796196163;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=7fRdm/n9DkrqObR++aOvpYp50TEEO+enI/ebFd++k0s=;
	b=XA+Z+HAH42+xNA0mNqfEHnFbpkZTpWw8qZiRn5aLTZ2ATHB21BuiqsAnkfz01hJg
	K7m6j34El/Z3u+4y76TvyjZjJGX8i03v/1DXEhXdPRcWHSxiIteKHpifJg6xtjDbPD6
	bp5zn6kXWLmaTxncl40WAhWCZ8viWvkuPwhmsFNo=
Content-Type: multipart/mixed; boundary="===============0554798914148199225=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] wpa-supplicant: upgrading to 2.12.1 SUCCEEDED
Message-ID: <010101a235a26053-ddd0900b-10c5-46c1-a737-29b7c8430913-000000@us-west-2.amazonses.com>
Date: Wed, 2 Dec 2026 07:22:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:22:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251793

--===============0554798914148199225==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *wpa-supplicant* to *2.12.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-wpa-supplicant-upgrade-2.12-2.12.1.patch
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
From 3759ebfad10b202cdec9e87f07002222e9082f85 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 2 Dec 2026 05:50:30 +0000
Subject: [PATCH] wpa-supplicant: upgrade 2.12 -> 2.12.1

2026-12-02 - v2.12.1
---
 .../{wpa-supplicant_2.12.bb => wpa-supplicant_2.12.1.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/wpa-supplicant/{wpa-supplicant_2.12.bb => wpa-supplicant_2.12.1.bb} (98%)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
similarity index 98%
rename from meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
rename to meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
index 516699df46..0692258a1c 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
@@ -15,7 +15,7 @@ SRC_URI = "http://w1.fi/releases/wpa_supplicant-${PV}.tar.gz \
            file://wpa_supplicant.conf-sane \
            file://99_wpa_supplicant \
            "
-SRC_URI[sha256sum] = "08e23937e16d0155e55cab2b51f51fbe10d80a1aa91c4e15442645059b737ef6"
+SRC_URI[sha256sum] = "0685fa6cdc89e22e0c90d94f6ae90b12c8f52dbfc41178d61336950e3c8d23da"
 
 S = "${UNPACKDIR}/wpa_supplicant-${PV}"
 
-- 
2.47.1


--===============0554798914148199225==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2014 targets, 66 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-40ff4872371f6f497e5459dadc86677cdd7b17ec"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:40ff4872371f6f497e5459dadc86677cdd7b17ec"
meta-yocto-bsp       
meta-poky            = "master:6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 454 Local 324 Mirrors 0 Missed 130 Current 310 (71% match, 82% complete)
done.
Removing 4 stale sstate objects for arch allarch...done.
NOTE: Executing Tasks
NOTE: Running setscene task 329 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.09.03.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 332 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.09.03.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 341 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.09.03.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 363 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.09.03.bb:do_create_spdx_setscene)
NOTE: Running setscene task 377 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_populate_lic_setscene)
NOTE: Running setscene task 395 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 397 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_create_spdx_setscene)
NOTE: Running setscene task 406 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 407 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 409 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 410 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 428 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 431 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 434 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 442 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_recipe_spdx_setscene)
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_package_write_deb_setscene: Started
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe update-rc.d-0.8+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_populate_lic_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 447 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/wireless-regdb/wireless-regdb_2026.09.03.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe update-rc.d-0.8+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 448 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 449 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: Running setscene task 450 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_populate_lic_setscene: Succeeded
NOTE: Running setscene task 451 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 452 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_create_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 454 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 455 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 457 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_recipe_qa_setscene)
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 458 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 459 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 460 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe update-rc.d-0.8+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 465 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 466 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 468 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 469 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe update-rc.d-native-0.8+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe wireless-regdb-2026.09.03-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 471 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe update-rc.d-0.8+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 472 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 473 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 475 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 477 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 478 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe update-rc.d-native-0.8+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 479 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 480 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe update-rc.d-0.8+git-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 482 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 483 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: recipe update-rc.d-0.8+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 484 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 485 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 486 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_spdx_setscene)
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 490 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 491 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe update-rc.d-0.8+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 492 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 494 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 495 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 496 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 497 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe update-rc.d-0.8+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 498 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 500 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 501 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 508 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_populate_sysroot_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 509 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 511 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 521 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 522 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 533 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 534 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 537 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 538 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 539 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xorgproto-native-2026.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 541 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe update-rc.d-native-0.8+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 542 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 543 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 544 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 546 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe update-rc.d-native-0.8+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 547 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 548 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_populate_sysroot_setscene)
NOTE: recipe update-rc.d-0.8+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 552 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 553 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xorgproto-native-2026.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 559 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 561 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 563 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 565 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_populate_sysroot_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 568 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe update-rc.d-0.8+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 573 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 577 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 581 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 582 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-native-1.86.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 585 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 587 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 593 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_recipe_qa_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 596 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 597 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 601 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 602 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: Running task 661 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_recipe_qa)
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 612 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: Running task 716 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_write_config)
NOTE: recipe gobject-introspection-native-1.86.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xorgproto-native-2026.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running task 742 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_recipe_qa)
NOTE: Running task 746 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_recipe_qa)
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_recipe_qa: Started
NOTE: Running task 748 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_recipe_qa)
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 749 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_recipe_qa)
NOTE: recipe xorgproto-native-2026.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 615 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 616 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 775 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_recipe_qa)
NOTE: Running task 782 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_write_config)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_write_config: Started
NOTE: Running task 789 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_write_config)
NOTE: recipe libcheck-0.15.2-r0: task do_recipe_qa: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa: Started
NOTE: Running setscene task 617 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_write_config: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa: Started
NOTE: Running setscene task 618 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 619 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_write_config: Started
NOTE: Running setscene task 621 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene)
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_write_config: Started
NOTE: Running setscene task 622 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 623 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 624 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpcre2-10.49-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 625 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_populate_sysroot_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_write_config: Succeeded
NOTE: Running setscene task 626 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_write_config: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 627 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 628 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcheck-0.15.2-r0: task do_recipe_qa: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 629 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 630 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 631 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 632 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 634 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 635 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 636 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_populate_sysroot_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 637 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 638 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 639 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 640 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 641 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.0.bb:do_populate_sysroot_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 642 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 643 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 645 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 646 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 647 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 649 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 650 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 653 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_recipe_qa_setscene)
NOTE: recipe gtk-doc-native-1.37.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Started
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/openssl/4.1.0/temp/log.do_packagedata_setscene.955095
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 655 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 657 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 660 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 663 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 666 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 667 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 668 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_package_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gtk-doc-native-1.37.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 671 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running setscene task 672 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 673 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 674 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 675 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 676 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 681 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 682 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 684 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 686 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 688 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 689 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 691 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 693 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 694 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 695 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 697 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 698 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running task 799 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_fetch)
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 826 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_fetch)
NOTE: Running task 854 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_fetch)
NOTE: Running task 855 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_fetch)
NOTE: Running task 856 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_fetch)
NOTE: Running task 857 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_fetch)
NOTE: Running task 858 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_fetch)
NOTE: Running task 859 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_write_config)
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 701 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 703 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 705 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpcre2-10.49-r0: task do_fetch: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_fetch: Started
NOTE: recipe libpcre2-10.49-r0: task do_fetch: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_fetch: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_fetch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_fetch: Started
NOTE: Running setscene task 708 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/qemu/qemu-native_11.1.3.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_fetch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_write_config: Started
NOTE: Running setscene task 709 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_fetch: Succeeded
NOTE: Running setscene task 710 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_fetch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_fetch: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 711 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_recipe_qa_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_fetch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_fetch: Succeeded
NOTE: Running task 865 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_unpack)
NOTE: recipe libcheck-0.15.2-r0: task do_fetch: Succeeded
NOTE: Running task 872 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_unpack)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_fetch: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 878 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_unpack)
NOTE: Running task 879 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_unpack)
NOTE: Running task 880 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_unpack)
NOTE: Running setscene task 712 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 713 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_write_config: Succeeded
NOTE: Running setscene task 714 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe qemu-native-11.1.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 715 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_unpack: Started
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 886 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_unpack)
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_unpack: Started
NOTE: recipe xorgproto-2026.1-r0: task do_unpack: Started
NOTE: recipe libcheck-0.15.2-r0: task do_unpack: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_unpack: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 718 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running task 893 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_unpack)
NOTE: recipe openssl-4.1.0-r0: task do_package_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_unpack: Succeeded
NOTE: Running task 904 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_recipe_qa)
NOTE: Running task 905 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_patch)
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 907 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_recipe_qa)
NOTE: Running setscene task 720 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_unpack: Succeeded
NOTE: Running task 910 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_recipe_qa)
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 911 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_patch)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_unpack: Started
NOTE: Running task 913 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_recipe_qa)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 918 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_recipe_qa)
NOTE: recipe xtrans-1_1.6.0-r0: task do_unpack: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa: Started
NOTE: recipe libcheck-0.15.2-r0: task do_patch: Started
NOTE: Running task 924 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_recipe_qa)
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_unpack: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_patch: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa: Started
NOTE: Running task 925 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_patch)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_unpack: Succeeded
NOTE: Running task 926 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_patch)
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 937 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_recipe_qa)
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_patch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_patch: Succeeded
NOTE: Running task 938 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_deploy_source_date_epoch)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_patch: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa: Succeeded
NOTE: recipe qemu-native-11.1.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_unpack: Succeeded
NOTE: Running task 939 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_fetch)
NOTE: Running setscene task 721 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 940 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_patch)
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa: Succeeded
NOTE: Running task 945 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_fetch)
NOTE: recipe xorgproto-2026.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_recipe_qa: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_patch: Succeeded
NOTE: Running task 946 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_fetch)
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa: Succeeded
NOTE: Running task 947 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_fetch)
NOTE: Running task 948 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_deploy_source_date_epoch)
NOTE: Running task 949 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_fetch)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_fetch: Started
NOTE: recipe libpcre2-10.49-r0: task do_patch: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_fetch: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_patch: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_patch: Succeeded
NOTE: Running task 952 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_recipe_qa)
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa: Succeeded
NOTE: Running task 953 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_deploy_source_date_epoch)
NOTE: Running task 954 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_generate_toolchain_file)
NOTE: Running task 955 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_deploy_source_date_epoch)
NOTE: recipe libxau-1_1.0.12-r0: task do_fetch: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_unpack: Succeeded
NOTE: Running task 956 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_patch)
NOTE: recipe libxau-1_1.0.12-r0: task do_fetch: Succeeded
NOTE: recipe glib-2.0-native-1_2.90.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_fetch: Started
NOTE: Running task 959 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_fetch)
NOTE: recipe libice-1_1.1.2-r0: task do_fetch: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_fetch: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 960 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe libpthread-stubs-0.5-r0: task do_fetch: Started
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_fetch: Succeeded
NOTE: Running task 962 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_fetch)
NOTE: Running task 970 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_recipe_qa)
NOTE: recipe libpthread-stubs-0.5-r0: task do_fetch: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa: Started
NOTE: Running task 971 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_recipe_qa)
NOTE: recipe libpcre2-10.49-r0: task do_patch: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libcheck-0.15.2-r0: task do_generate_toolchain_file: Started
NOTE: Running task 973 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_unpack)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_unpack: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_fetch: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_patch: Started
NOTE: Running task 974 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_generate_toolchain_file: Succeeded
NOTE: Running task 975 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_unpack)
NOTE: recipe libx11-1_1.8.14-r0: task do_fetch: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_fetch: Started
NOTE: Running task 976 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_unpack)
NOTE: Running task 977 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_unpack)
NOTE: Running task 978 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_unpack)
NOTE: recipe libnl-1_3.12.0-r0: task do_recipe_qa: Started
NOTE: recipe libxcb-1.17.0-r0: task do_fetch: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa: Started
NOTE: Running task 979 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_unpack)
NOTE: recipe libxau-1_1.0.12-r0: task do_unpack: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_patch: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_unpack: Succeeded
NOTE: recipe glib-2.0-native-1_2.90.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 980 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_patch)
NOTE: Running setscene task 722 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/meson/meson_1.12.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_unpack: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_unpack: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_unpack: Started
NOTE: recipe libice-1_1.1.2-r0: task do_unpack: Started
NOTE: recipe libxcb-1.17.0-r0: task do_unpack: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_unpack: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_recipe_qa: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 986 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_patch)
NOTE: recipe xcb-proto-1.17.0-r0: task do_unpack: Succeeded
NOTE: Running task 987 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_fetch)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_unpack: Succeeded
NOTE: Running task 991 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_patch)
NOTE: Running task 996 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_unpack)
NOTE: Running task 997 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_patch)
NOTE: recipe libice-1_1.1.2-r0: task do_unpack: Succeeded
NOTE: Running task 998 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_patch)
NOTE: recipe libcheck-0.15.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_unpack: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_recipe_qa: Succeeded
NOTE: recipe libnl-1_3.12.0-r0: task do_recipe_qa: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_patch: Started
NOTE: Running task 999 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 1000 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_patch)
NOTE: Running task 1001 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_fetch)
NOTE: Running task 1002 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_fetch)
NOTE: Running task 1013 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_write_config)
NOTE: recipe meson-native-1.12.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_patch: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_fetch: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_patch: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_unpack: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_patch: Started
NOTE: recipe libice-1_1.1.2-r0: task do_patch: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_fetch: Succeeded
NOTE: Running task 1014 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_unpack)
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe libxcb-1.17.0-r0: task do_patch: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_fetch: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_patch: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_write_config: Started
NOTE: Running task 1015 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_deploy_source_date_epoch)
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_fetch: Started
NOTE: Running task 1016 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe libnl-1_3.12.0-r0: task do_fetch: Succeeded
NOTE: Running task 1017 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_unpack)
NOTE: recipe libpthread-stubs-0.5-r0: task do_patch: Succeeded
NOTE: Running task 1018 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_deploy_source_date_epoch)
NOTE: recipe dbus-1.16.4-r0: task do_fetch: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_write_config: Succeeded
NOTE: Running task 1019 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_unpack)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_patch: Succeeded
NOTE: recipe libsm-1_1.2.6-r0: task do_unpack: Started
NOTE: recipe libice-1_1.1.2-r0: task do_patch: Succeeded
NOTE: Running task 1031 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_deploy_source_date_epoch)
NOTE: Running task 1033 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1034 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_deploy_source_date_epoch)
NOTE: recipe libxau-1_1.0.12-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_unpack: Succeeded
NOTE: recipe meson-native-1.12.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1035 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_patch)
NOTE: Running setscene task 723 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-setuptools_84.2.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libnl-1_3.12.0-r0: task do_unpack: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_unpack: Succeeded
NOTE: Running task 1040 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libxcb-1.17.0-r0: task do_patch: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 1041 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_deploy_source_date_epoch)
NOTE: recipe dbus-1.16.4-r0: task do_unpack: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_patch: Succeeded
NOTE: Running task 1042 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_deploy_source_date_epoch)
NOTE: recipe libnl-1_3.12.0-r0: task do_unpack: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1043 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_patch)
NOTE: recipe libsm-1_1.2.6-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: Running task 1062 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_write_config)
NOTE: Running task 1064 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_patch: Started
NOTE: recipe dbus-1.16.4-r0: task do_unpack: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 1065 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_patch)
NOTE: recipe libnl-1_3.12.0-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_patch: Succeeded
NOTE: Running task 1066 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_deploy_source_date_epoch)
NOTE: recipe dbus-1.16.4-r0: task do_write_config: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running task 1067 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe dbus-1.16.4-r0: task do_write_config: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_patch: Started
NOTE: Running task 1074 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_recipe_spdx)
NOTE: Running task 1081 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_recipe_qa)
NOTE: recipe libsm-1_1.2.6-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-setuptools-native-84.2.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1086 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_recipe_spdx)
NOTE: recipe libx11-1_1.8.14-r0: task do_patch: Succeeded
NOTE: Running setscene task 724 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-build_1.6.1.bb:do_populate_sysroot_setscene)
NOTE: Running task 1091 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_deploy_source_date_epoch)
NOTE: Running task 1099 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_recipe_spdx)
NOTE: recipe libxcb-1.17.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_patch: Succeeded
NOTE: Running task 1113 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_recipe_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: Running task 1114 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_deploy_source_date_epoch)
NOTE: Running task 1115 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_recipe_spdx)
NOTE: recipe xcb-proto-1.17.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_recipe_qa: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_patch: Succeeded
NOTE: Running task 1136 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_create_recipe_spdx)
NOTE: Running task 1137 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_deploy_source_date_epoch)
NOTE: Running task 1138 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-build-native-1.6.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_patch: Succeeded
NOTE: Running task 1139 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_deploy_source_date_epoch)
NOTE: recipe libnl-1_3.12.0-r0: task do_patch: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_create_recipe_spdx: Started
NOTE: Running task 1140 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_deploy_source_date_epoch)
NOTE: recipe dbus-1.16.4-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-build-native-1.6.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 725 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-packaging_26.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 726 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pyproject-hooks_1.3.3.bb:do_populate_sysroot_setscene)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1145 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_fetch)
NOTE: recipe libnl-1_3.12.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_fetch: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 1174 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_recipe_spdx)
NOTE: Running task 1175 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_recipe_spdx)
NOTE: recipe python3-packaging-native-26.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_fetch: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1176 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_unpack)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1177 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_recipe_spdx)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 1178 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_recipe_spdx)
NOTE: recipe libcheck-0.15.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1179 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_create_recipe_spdx)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_unpack: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-pyproject-hooks-native-1.3.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe python3-packaging-native-26.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 727 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-installer_1.1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Running task 1188 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_unpack: Succeeded
NOTE: recipe python3-installer-native-1.1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 1189 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_patch: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1190 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_recipe_spdx)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe python3-installer-native-1.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1191 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_recipe_spdx)
NOTE: Running task 1192 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_recipe_spdx)
NOTE: Running setscene task 728 of 764 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-flit-core_3.12.0.bb:do_populate_sysroot_setscene)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_patch: Succeeded
NOTE: Running task 1197 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_deploy_source_date_epoch)
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx: Started
NOTE: recipe python3-flit-core-native-3.12.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe python3-flit-core-native-3.12.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1321 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1338 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_recipe_spdx)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1339 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_recipe_spdx)
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1340 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_create_recipe_spdx)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 730 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 731 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 732 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 734 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 735 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 737 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 739 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Running task 1346 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 741 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 742 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 743 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: Running setscene task 745 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 746 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 750 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 751 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 752 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 758 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: Running task 1362 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 761 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 762 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 764 of 764 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1457 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1579 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1580 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1586 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1596 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1597 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1632 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_packagedata)
NOTE: recipe libpcre2-10.49-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libcheck-0.15.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xorgproto-2026.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe openssl-4.1.0-r0: task do_packagedata: Started
NOTE: recipe libpcre2-10.49-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1674 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_configure)
NOTE: recipe libpthread-stubs-0.5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1675 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_configure)
NOTE: Running task 1676 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_configure)
NOTE: recipe openssl-4.1.0-r0: task do_packagedata: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_configure: Started
NOTE: Running task 1681 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_configure)
NOTE: recipe libpthread-stubs-0.5-r0: task do_configure: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_configure: Started
NOTE: recipe xorgproto-2026.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1682 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_configure)
NOTE: recipe libcheck-0.15.2-r0: task do_configure: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1683 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_configure)
NOTE: recipe xorgproto-2026.1-r0: task do_configure: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_configure: Started
NOTE: recipe xorgproto-2026.1-r0: task do_configure: Succeeded
NOTE: Running task 1684 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_compile)
NOTE: recipe xorgproto-2026.1-r0: task do_compile: Started
NOTE: recipe xorgproto-2026.1-r0: task do_compile: Succeeded
NOTE: Running task 1685 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_install)
NOTE: recipe xorgproto-2026.1-r0: task do_install: Started
NOTE: recipe xorgproto-2026.1-r0: task do_install: Succeeded
NOTE: Running task 1686 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_populate_sysroot)
NOTE: Running task 1687 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_package)
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot: Started
NOTE: recipe xorgproto-2026.1-r0: task do_package: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_configure: Succeeded
NOTE: Running task 1688 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_compile)
NOTE: recipe xcb-proto-1.17.0-r0: task do_compile: Started
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1689 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1690 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_prepare_recipe_sysroot)
NOTE: recipe xcb-proto-1.17.0-r0: task do_compile: Succeeded
NOTE: Running task 1691 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_install)
NOTE: recipe libxau-1_1.0.12-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_install: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1692 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_configure)
NOTE: recipe libpthread-stubs-0.5-r0: task do_configure: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_configure: Started
NOTE: Running task 1693 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_compile)
NOTE: recipe libxau-1_1.0.12-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1694 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_configure)
NOTE: recipe libpthread-stubs-0.5-r0: task do_compile: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_compile: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_configure: Started
NOTE: Running task 1695 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_install)
NOTE: recipe libpthread-stubs-0.5-r0: task do_install: Started
NOTE: recipe xorgproto-2026.1-r0: task do_package: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_install: Succeeded
NOTE: Running task 1696 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_packagedata)
NOTE: Running task 1697 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_populate_sysroot)
NOTE: Running task 1698 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_package)
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_package: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_install: Succeeded
NOTE: Running task 1699 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_populate_sysroot)
NOTE: Running task 1700 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_package)
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot: Started
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_package: Started
NOTE: Running task 1701 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_spdx)
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_configure: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_configure: Succeeded
NOTE: Running task 1702 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_compile)
NOTE: Running task 1703 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_configure_ptest_base)
NOTE: recipe xtrans-1_1.6.0-r0: task do_compile: Started
NOTE: recipe libcheck-0.15.2-r0: task do_configure_ptest_base: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_compile: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1704 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_compile)
NOTE: Running task 1705 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_install)
NOTE: recipe libcheck-0.15.2-r0: task do_compile: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_install: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_configure: Succeeded
NOTE: Running task 1706 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_compile)
NOTE: recipe libxau-1_1.0.12-r0: task do_compile: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_install: Succeeded
NOTE: Running task 1707 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_populate_sysroot)
NOTE: Running task 1708 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_package)
NOTE: recipe xcb-proto-1.17.0-r0: task do_package: Succeeded
NOTE: Running task 1709 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_packagedata)
NOTE: recipe libxau-1_1.0.12-r0: task do_compile: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_package: Started
NOTE: Running task 1710 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_install)
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_install: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata: Succeeded
NOTE: Running task 1711 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_spdx)
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1712 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx: Started
NOTE: recipe libice-1_1.1.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_package: Succeeded
NOTE: Running task 1713 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_packagedata)
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata: Started
NOTE: recipe libice-1_1.1.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_install: Succeeded
NOTE: Running task 1714 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_configure)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 1715 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_populate_sysroot)
NOTE: Running task 1716 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_package)
NOTE: recipe libcheck-0.15.2-r0: task do_compile: Succeeded
NOTE: Running task 1717 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_compile_ptest_base)
NOTE: recipe libice-1_1.1.2-r0: task do_configure: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_package: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_compile_ptest_base: Started
NOTE: Running task 1718 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_spdx)
NOTE: recipe libcheck-0.15.2-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1719 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_install)
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx: Started
NOTE: recipe libcheck-0.15.2-r0: task do_install: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libcheck-0.15.2-r0: task do_install: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx: Succeeded
NOTE: Running task 1720 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_install_ptest_base)
NOTE: recipe libcheck-0.15.2-r0: task do_install_ptest_base: Started
NOTE: recipe libcheck-0.15.2-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1721 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_populate_sysroot)
NOTE: Running task 1722 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_package)
NOTE: recipe libcheck-0.15.2-r0: task do_populate_sysroot: Started
NOTE: recipe libcheck-0.15.2-r0: task do_package: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_package: Succeeded
NOTE: Running task 1723 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_packagedata)
NOTE: recipe libcheck-0.15.2-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1724 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_package: Succeeded
NOTE: Running task 1725 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_packagedata)
NOTE: recipe libnl-1_3.12.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata: Succeeded
NOTE: Running task 1726 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_spdx)
NOTE: recipe libnl-1_3.12.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1727 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_configure)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata: Succeeded
NOTE: Running task 1728 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_spdx)
NOTE: recipe libnl-1_3.12.0-r0: task do_configure: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx: Succeeded
NOTE: recipe libpcre2-10.49-r0: task do_configure: Succeeded
NOTE: Running task 1729 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_configure_ptest_base)
NOTE: recipe libpcre2-10.49-r0: task do_configure_ptest_base: Started
NOTE: recipe libpcre2-10.49-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1730 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_compile)
NOTE: recipe libcheck-0.15.2-r0: task do_package: Succeeded
NOTE: Running task 1731 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_packagedata)
NOTE: recipe libpcre2-10.49-r0: task do_compile: Started
NOTE: recipe libcheck-0.15.2-r0: task do_packagedata: Started
NOTE: recipe libcheck-0.15.2-r0: task do_packagedata: Succeeded
NOTE: Running task 1732 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcheck/libcheck_0.15.2.bb:do_create_spdx)
NOTE: recipe libcheck-0.15.2-r0: task do_create_spdx: Started
NOTE: recipe libcheck-0.15.2-r0: task do_create_spdx: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_configure: Succeeded
NOTE: Running task 1733 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_compile)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_compile: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_compile: Succeeded
NOTE: Running task 1734 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_install)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_install: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_install: Succeeded
NOTE: Running task 1735 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_populate_sysroot)
NOTE: Running task 1736 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_package)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_package: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1737 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_prepare_recipe_sysroot)
NOTE: recipe libxcb-1.17.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libxcb-1.17.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1738 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_configure)
NOTE: recipe libxcb-1.17.0-r0: task do_configure: Started
NOTE: recipe libice-1_1.1.2-r0: task do_configure: Succeeded
NOTE: Running task 1739 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_compile)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_package: Succeeded
NOTE: Running task 1740 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_packagedata)
NOTE: recipe libice-1_1.1.2-r0: task do_compile: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_configure: Succeeded
NOTE: Running task 1741 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_configure_ptest_base)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata: Succeeded
NOTE: Running task 1742 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_spdx)
NOTE: recipe libnl-1_3.12.0-r0: task do_configure_ptest_base: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_configure_ptest_base: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx: Started
NOTE: Running task 1743 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_compile)
NOTE: recipe libnl-1_3.12.0-r0: task do_compile: Started
NOTE: recipe libpcre2-10.49-r0: task do_compile: Succeeded
NOTE: Running task 1744 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_compile_ptest_base)
NOTE: recipe libpcre2-10.49-r0: task do_compile_ptest_base: Started
NOTE: recipe libpcre2-10.49-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1745 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_install)
NOTE: recipe libpcre2-10.49-r0: task do_install: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_compile: Succeeded
NOTE: Running task 1746 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_install)
NOTE: recipe libice-1_1.1.2-r0: task do_install: Started
NOTE: recipe libpcre2-10.49-r0: task do_install: Succeeded
NOTE: recipe libice-1_1.1.2-r0: task do_install: Succeeded
NOTE: Running task 1747 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_install_ptest_base)
NOTE: Running task 1748 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_populate_sysroot)
NOTE: Running task 1749 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_package)
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot: Started
NOTE: recipe libpcre2-10.49-r0: task do_install_ptest_base: Started
NOTE: recipe libice-1_1.1.2-r0: task do_package: Started
NOTE: recipe libice-1_1.1.2-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1750 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_prepare_recipe_sysroot)
NOTE: recipe libpcre2-10.49-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1751 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_populate_sysroot)
NOTE: Running task 1752 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_package)
NOTE: recipe libsm-1_1.2.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot: Started
NOTE: recipe libpcre2-10.49-r0: task do_package: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1753 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_configure)
NOTE: recipe libsm-1_1.2.6-r0: task do_configure: Started
NOTE: recipe libpcre2-10.49-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1754 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1755 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_configure)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_configure: Started
NOTE: recipe libice-1_1.1.2-r0: task do_package: Succeeded
NOTE: Running task 1756 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_packagedata)
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata: Started
NOTE: recipe libice-1_1.1.2-r0: task do_packagedata: Succeeded
NOTE: Running task 1757 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libice_1.1.2.bb:do_create_spdx)
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx: Started
NOTE: recipe libice-1_1.1.2-r0: task do_create_spdx: Succeeded
NOTE: recipe libnl-1_3.12.0-r0: task do_compile: Succeeded
NOTE: Running task 1758 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_compile_ptest_base)
NOTE: recipe libnl-1_3.12.0-r0: task do_compile_ptest_base: Started
NOTE: recipe libpcre2-10.49-r0: task do_package: Succeeded
NOTE: Running task 1759 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_packagedata)
NOTE: recipe libpcre2-10.49-r0: task do_packagedata: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1760 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_install)
NOTE: recipe libpcre2-10.49-r0: task do_packagedata: Succeeded
NOTE: Running task 1761 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpcre/libpcre2_10.49.bb:do_create_spdx)
NOTE: recipe libnl-1_3.12.0-r0: task do_install: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx: Started
NOTE: recipe libpcre2-10.49-r0: task do_create_spdx: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_configure: Succeeded
NOTE: Running task 1762 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_compile)
NOTE: recipe libxcb-1.17.0-r0: task do_compile: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_configure: Succeeded
NOTE: Running task 1763 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_compile)
NOTE: recipe libsm-1_1.2.6-r0: task do_compile: Started
NOTE: recipe libxcb-1.17.0-r0: task do_compile: Succeeded
NOTE: Running task 1764 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_install)
NOTE: recipe libxcb-1.17.0-r0: task do_install: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_compile: Succeeded
NOTE: Running task 1765 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_install)
NOTE: recipe libsm-1_1.2.6-r0: task do_install: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_install: Succeeded
NOTE: Running task 1766 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_populate_sysroot)
NOTE: Running task 1767 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_package)
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_package: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_install: Succeeded
NOTE: Running task 1768 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_install_ptest_base)
NOTE: recipe libnl-1_3.12.0-r0: task do_install_ptest_base: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libnl-1_3.12.0-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1769 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_package)
NOTE: Running task 1770 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_populate_sysroot)
NOTE: recipe libnl-1_3.12.0-r0: task do_populate_sysroot: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_package: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_install: Succeeded
NOTE: Running task 1771 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_populate_sysroot)
NOTE: Running task 1772 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_package)
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot: Started
NOTE: recipe libxcb-1.17.0-r0: task do_package: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_package: Succeeded
NOTE: Running task 1773 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_packagedata)
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata: Started
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1774 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe libx11-1_1.8.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_packagedata: Succeeded
NOTE: Running task 1775 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libsm_1.2.6.bb:do_create_spdx)
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx: Started
NOTE: recipe libsm-1_1.2.6-r0: task do_create_spdx: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1776 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_configure)
NOTE: recipe libx11-1_1.8.14-r0: task do_configure: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_configure: Succeeded
NOTE: Running task 1777 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_configure_ptest_base)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_configure_ptest_base: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1778 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_compile)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_compile: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_package: Succeeded
NOTE: Running task 1779 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_packagedata)
NOTE: recipe libnl-1_3.12.0-r0: task do_packagedata: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_packagedata: Succeeded
NOTE: Running task 1780 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libnl/libnl_3.12.0.bb:do_create_spdx)
NOTE: recipe libnl-1_3.12.0-r0: task do_create_spdx: Started
NOTE: recipe libnl-1_3.12.0-r0: task do_create_spdx: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_package: Succeeded
NOTE: Running task 1781 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_packagedata)
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata: Started
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata: Succeeded
NOTE: Running task 1782 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_spdx)
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_compile: Succeeded
NOTE: Running task 1783 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_compile_ptest_base)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_compile_ptest_base: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1784 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_install)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_install: Started
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx: Succeeded
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_install: Succeeded
NOTE: Running task 1785 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_install_ptest_base)
NOTE: recipe libx11-1_1.8.14-r0: task do_configure: Succeeded
NOTE: Running task 1786 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_compile)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_install_ptest_base: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_compile: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1787 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_populate_sysroot)
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_populate_sysroot: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1788 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1789 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0-initial_2.90.2.bb:do_create_spdx)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx: Started
NOTE: recipe glib-2.0-initial-1_2.90.2-r0: task do_create_spdx: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1790 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_configure)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_configure: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_configure: Succeeded
NOTE: Running task 1791 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_compile)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_compile: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_compile: Succeeded
NOTE: Running task 1792 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_install)
NOTE: recipe libx11-1_1.8.14-r0: task do_install: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_compile: Succeeded
NOTE: Running task 1793 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_install)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_install: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_install: Succeeded
NOTE: Running task 1794 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_populate_sysroot)
NOTE: Running task 1795 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_package)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_package: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1796 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_prepare_recipe_sysroot)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_install: Succeeded
NOTE: Running task 1797 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_populate_sysroot)
NOTE: Running task 1798 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_package)
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_package: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1799 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_configure)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_configure: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot: Succeeded
NOTE: recipe gobject-introspection-1.86.0-r0: task do_package: Succeeded
NOTE: Running task 1800 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_packagedata)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_packagedata: Succeeded
NOTE: Running task 1801 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb:do_create_spdx)
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx: Started
NOTE: recipe gobject-introspection-1.86.0-r0: task do_create_spdx: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_package: Succeeded
NOTE: Running task 1802 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_packagedata)
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata: Succeeded
NOTE: Running task 1803 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_spdx)
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx: Succeeded
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_configure: Succeeded
NOTE: Running task 1804 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_configure_ptest_base)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_configure_ptest_base: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1805 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_compile)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_compile: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_compile: Succeeded
NOTE: Running task 1806 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_compile_ptest_base)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_compile_ptest_base: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1807 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_install)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_install: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_install: Succeeded
NOTE: Running task 1808 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_install_ptest_base)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_install_ptest_base: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1809 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_populate_sysroot)
NOTE: Running task 1810 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_package)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_package: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1811 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_prepare_recipe_sysroot)
NOTE: recipe dbus-1.16.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe dbus-1.16.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1812 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_configure)
NOTE: recipe dbus-1.16.4-r0: task do_configure: Started
NOTE: recipe dbus-1.16.4-r0: task do_configure: Succeeded
NOTE: Running task 1813 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_configure_ptest_base)
NOTE: recipe dbus-1.16.4-r0: task do_configure_ptest_base: Started
NOTE: recipe dbus-1.16.4-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1814 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_compile)
NOTE: recipe dbus-1.16.4-r0: task do_compile: Started
NOTE: recipe dbus-1.16.4-r0: task do_compile: Succeeded
NOTE: Running task 1815 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_compile_ptest_base)
NOTE: recipe dbus-1.16.4-r0: task do_compile_ptest_base: Started
NOTE: recipe dbus-1.16.4-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1816 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_install)
NOTE: recipe dbus-1.16.4-r0: task do_install: Started
NOTE: recipe dbus-1.16.4-r0: task do_install: Succeeded
NOTE: Running task 1817 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_install_ptest_base)
NOTE: recipe dbus-1.16.4-r0: task do_install_ptest_base: Started
NOTE: recipe dbus-1.16.4-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1818 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_populate_sysroot)
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot: Started
NOTE: recipe dbus-1.16.4-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1819 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1820 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_configure)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_configure: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_configure: Succeeded
NOTE: Running task 1821 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_compile)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_compile: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_package: Succeeded
NOTE: Running task 1822 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_packagedata)
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_packagedata: Succeeded
NOTE: Running task 1823 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_package)
NOTE: Running task 1824 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/glib-2.0/glib-2.0_2.90.2.bb:do_create_spdx)
NOTE: recipe dbus-1.16.4-r0: task do_package: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx: Started
NOTE: recipe glib-2.0-1_2.90.2-r0: task do_create_spdx: Succeeded
NOTE: recipe dbus-1.16.4-r0: task do_package: Succeeded
NOTE: Running task 1825 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_packagedata)
NOTE: recipe dbus-1.16.4-r0: task do_packagedata: Started
NOTE: recipe dbus-1.16.4-r0: task do_packagedata: Succeeded
NOTE: Running task 1826 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/dbus/dbus_1.16.4.bb:do_create_spdx)
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_compile: Succeeded
NOTE: Running task 1827 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_install)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_install: Started
NOTE: recipe dbus-1.16.4-r0: task do_create_spdx: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_install: Succeeded
NOTE: Running task 1828 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_package)
NOTE: Running task 1829 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_populate_sysroot)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_populate_sysroot: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package: Succeeded
NOTE: Running task 1830 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_packagedata)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_packagedata: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_packagedata: Succeeded
NOTE: Running task 1831 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_create_spdx)
NOTE: Running task 1832 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_package_write_ipk)
NOTE: Running task 1833 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_package_write_deb)
NOTE: Running task 1834 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_package_write_rpm)
NOTE: Running task 1835 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_package_qa)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_create_spdx: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package_write_ipk: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package_write_deb: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package_write_rpm: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package_qa: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_create_spdx: Succeeded
NOTE: Running task 1836 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_create_package_spdx)
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_create_package_spdx: Started
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package_write_ipk: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_create_package_spdx: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package_qa: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package_write_rpm: Succeeded
NOTE: recipe wpa-supplicant-2.12.1-r0: task do_package_write_deb: Succeeded
NOTE: Running noexec task 1837 of 1837 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb:do_build)
NOTE: Tasks Summary: Attempted 1837 tasks of which 1547 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 16 ERROR messages, returning a non-zero exit code.
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-src went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-dbg went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package libcrypto went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package libssl went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-conf went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-misc went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-ossl-module-legacy went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-ossl-module-fips went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-ptest went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-staticdev went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-dev went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-doc went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-locale went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl-bin went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: QA Issue: Package version for package openssl went backwards which would break package feeds (from 0:4.1.1-r0 to 0:4.1.0-r0) [version-going-backwards]
ERROR: openssl-4.1.0-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============0554798914148199225==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/wpa-supplicant: SRC_URI changed from "http://w1.fi/releases/wpa_supplicant-2.12.tar.gz file://wpa-supplicant.sh file://wpa_supplicant.conf-sane file://99_wpa_supplicant" to "http://w1.fi/releases/wpa_supplicant-2.12.1.tar.gz file://wpa-supplicant.sh file://wpa_supplicant.conf-sane file://99_wpa_supplicant"
packages/x86-64-v3-poky-linux/wpa-supplicant: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-cli: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-cli: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PKGSIZE changed from 15350480 to 15379208 (+0%)
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dev: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dev: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-doc: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-doc: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-lib: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-lib: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-locale: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-locale: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-passphrase: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-passphrase: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-plugins: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-plugins: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PKGSIZE changed from 12976797 to 13002650 (+0%)
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: FILELIST: directory renamed /usr/src/debug/wpa-supplicant/2.12/src/fst -> /usr/src/debug/wpa-supplicant/2.12.1/src/fst, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/p2p -> /usr/src/debug/wpa-supplicant/2.12.1/src/p2p, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/common -> /usr/src/debug/wpa-supplicant/2.12.1/src/common, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/radius -> /usr/src/debug/wpa-supplicant/2.12.1/src/radius, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/rsn_supp -> /usr/src/debug/wpa-supplicant/2.12.1/src/rsn_supp, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/tls -> /usr/src/debug/wpa-supplicant/2.12.1/src/tls, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/ap -> /usr/src/debug/wpa-supplicant/2.12.1/src/ap, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/utils -> /usr/src/debug/wpa-supplicant/2.12.1/src/utils, directory renamed /
 usr/src/debug/wpa-supplicant/2.12/src/l2_packet -> /usr/src/debug/wpa-supplicant/2.12.1/src/l2_packet, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/crypto -> /usr/src/debug/wpa-supplicant/2.12.1/src/crypto, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/wps -> /usr/src/debug/wpa-supplicant/2.12.1/src/wps, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/drivers -> /usr/src/debug/wpa-supplicant/2.12.1/src/drivers, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eapol_auth -> /usr/src/debug/wpa-supplicant/2.12.1/src/eapol_auth, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eap_common -> /usr/src/debug/wpa-supplicant/2.12.1/src/eap_common, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eapol_supp -> /usr/src/debug/wpa-supplicant/2.12.1/src/eapol_supp, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eap_server -> /usr/src/debug/wpa-supplicant/2.12.1/src/eap_server, directory renamed /usr/src/debug/wpa-supplicant/2.12/s
 rc/eap_peer -> /usr/src/debug/wpa-supplicant/2.12.1/src/eap_peer, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/pae -> /usr/src/debug/wpa-supplicant/2.12.1/src/pae, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/pasn -> /usr/src/debug/wpa-supplicant/2.12.1/src/pasn, directory renamed /usr/src/debug/wpa-supplicant/2.12/wpa_supplicant -> /usr/src/debug/wpa-supplicant/2.12.1/wpa_supplicant, directory renamed /usr/src/debug/wpa-supplicant/2.12/wpa_supplicant/dbus -> /usr/src/debug/wpa-supplicant/2.12.1/wpa_supplicant/dbus
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-staticdev: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-staticdev: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant: PV changed from "2.12" to "2.12.1"

--===============0554798914148199225==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-wpa-supplicant-upgrade-2.12-2.12.1.patch"

RnJvbSAzNzU5ZWJmYWQxMGIyMDJjZGVjOWU4N2YwNzAwMjIyMmU5MDgyZjg1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNTo1MDozMCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHdw
YS1zdXBwbGljYW50OiB1cGdyYWRlIDIuMTIgLT4gMi4xMi4xCgoyMDI2LTEyLTAyIC0gdjIuMTIu
MQotLS0KIC4uLi97d3BhLXN1cHBsaWNhbnRfMi4xMi5iYiA9PiB3cGEtc3VwcGxpY2FudF8yLjEy
LjEuYmJ9ICAgICAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3BhLXN1cHBsaWNh
bnQve3dwYS1zdXBwbGljYW50XzIuMTIuYmIgPT4gd3BhLXN1cHBsaWNhbnRfMi4xMi4xLmJifSAo
OTglKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3BhLXN1cHBsaWNh
bnQvd3BhLXN1cHBsaWNhbnRfMi4xMi5iYiBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3Bh
LXN1cHBsaWNhbnQvd3BhLXN1cHBsaWNhbnRfMi4xMi4xLmJiCnNpbWlsYXJpdHkgaW5kZXggOTgl
CnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3BhLXN1cHBsaWNhbnQvd3Bh
LXN1cHBsaWNhbnRfMi4xMi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS93
cGEtc3VwcGxpY2FudC93cGEtc3VwcGxpY2FudF8yLjEyLjEuYmIKaW5kZXggNTE2Njk5ZGY0Ni4u
MDY5MjI1OGExYyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS93cGEtc3Vw
cGxpY2FudC93cGEtc3VwcGxpY2FudF8yLjEyLmJiCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0
aXZpdHkvd3BhLXN1cHBsaWNhbnQvd3BhLXN1cHBsaWNhbnRfMi4xMi4xLmJiCkBAIC0xNSw3ICsx
NSw3IEBAIFNSQ19VUkkgPSAiaHR0cDovL3cxLmZpL3JlbGVhc2VzL3dwYV9zdXBwbGljYW50LSR7
UFZ9LnRhci5neiBcCiAgICAgICAgICAgIGZpbGU6Ly93cGFfc3VwcGxpY2FudC5jb25mLXNhbmUg
XAogICAgICAgICAgICBmaWxlOi8vOTlfd3BhX3N1cHBsaWNhbnQgXAogICAgICAgICAgICAiCi1T
UkNfVVJJW3NoYTI1NnN1bV0gPSAiMDhlMjM5MzdlMTZkMDE1NWU1NWNhYjJiNTFmNTFmYmUxMGQ4
MGExYWE5MWM0ZTE1NDQyNjQ1MDU5YjczN2VmNiIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICIwNjg1
ZmE2Y2RjODllMjJlMGM5MGQ5NGY2YWU5MGIxMmM4ZjUyZGJmYzQxMTc4ZDYxMzM2OTUwZTNjOGQy
M2RhIgogCiBTID0gIiR7VU5QQUNLRElSfS93cGFfc3VwcGxpY2FudC0ke1BWfSIKIAotLSAKMi40
Ny4xCgo=

--===============0554798914148199225==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="wpa-supplicant-changelog.txt"

2026-12-02 - v2.12.1

--===============0554798914148199225==--
