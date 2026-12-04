Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3178.1796407240473390774
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=DSKkl7oN;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=aBUpDeiK;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2423723b1-6d053608-ef4c-4786-b6df-d067aa162b81-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407239;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=UT7J8jTL/DA2diSsmgxwlSzzXD1eT4WRQKOThrjlrKQ=;
	b=DSKkl7oNT0dZSGXMRgGXuSyMbhiGIOi0oHdkls97r/RZQog+Rq2iUvvrNNwkXEGX
	3GLvUe7Ac4u1iDPUw7D2IgAslNy5hUhhD6cGzSVbXGiDwafTI8IQxvLgGyrP13nkAJ+
	89znCQgrq2DDs6AjTH7pkVjmYMxpsP8HxNIqfm2k=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407239;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=UT7J8jTL/DA2diSsmgxwlSzzXD1eT4WRQKOThrjlrKQ=;
	b=aBUpDeiK7uFOqVeIk92xkwbqTAaAzschiXtf2Z1Lfa1nXBulHKmvIqM3AlW92w0u
	ui1EHRqyrWTLw+N0/7Qkeb11vGfJPpLfwQ7Q43fzQn/Y5fo2cwH2CSOXUODAdvha5ym
	Z5YyoLCqjsgWcbTMiyywYqHFOnjhm9/m1Eyn5ow8=
Content-Type: multipart/mixed; boundary="===============8363878815804667289=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: =?utf-8?q?Enrico_J=C3=B6rns_=3Cyocto=40pengutronix=2Ede=3E?=@yoctoproject.org
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] barebox-tools: upgrading to 2026.11.0 SUCCEEDED
Message-ID: <010101a2423723b1-6d053608-ef4c-4786-b6df-d067aa162b81-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:39 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252026

--===============8363878815804667289==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *barebox-tools* to *2026.11.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-barebox-tools-upgrade-2026.09.0-2026.11.0.patch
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
From 9b5787443d17be66bc33b725641328a42660dad3 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 11:46:33 +0000
Subject: [PATCH] barebox-tools: upgrade 2026.09.0 -> 2026.11.0

Release v2025.01.0
==================

Layerscape
----------

Support for the NXP-specific PPA Secure Monitor has been removed in
favor of ARM Trusted Firmware-A as the former has been long unmaintained.

I2C Adapter numbering
---------------------

``i2c0`` to ``i2c31`` are now reserved for I2C adapters with device tree
aliases. Do not rely on a fixed numbering for other non-aliased adapters.

OP-TEE for Rockchip
-------------------

The BL32 firmware images are now called ``firmware/rk3XXX-bl32.bin``
instead of ``firmware/rk3XXX-op-tee.bin``. Raw OP-TEE binaries without
a header now use the load address the vendor blobs are hardcoded to
run at instead of the previous ``0x200000``. To override, use an OP-TEE
image with a header specifying the correct load address.

TFTP
----

The default TFTP window size has been reverted to 1 as many network
drivers couldn't cope with the increased throughput.
This can be reverted by setting ``CONFIG_FS_TFTP_MAX_WINDOW_SIZE``
or at runtime via the
:ref:`global.tftp.windowsize <magicvar_global_tftp_windowsize>` variable.

Release v2025.02.0
==================

Environment Auto-Probe
----------------------

A new magic variable ``global.env.autoprobe``
now controls whether barebox
will automatically probe known block devices for a GPT barebox environment
partition if no environment was specified by other means.

The variable defaults to ``0`` (false) if ``CONFIG_INSECURE`` is disabled.

The most secure option remains disabling ``CONFIG_ENV_HANDLING`` completely
or, starting with v2025.10.0, using the security policy support for runtime
access control.

Zynq 7000
---------

The MMC controller numbering is now fixed: ``mmc0`` & ``mmc1`` for
``&sdhci0`` and ``&sdhci1`` respectively.

Release v2025.03.0
==================

OMAP console fixup
------------------

The option ``CONFIG_DRIVER_SERIAL_NS16550_OMAP_TTYS`` now controls whether
barebox fixes up ``ttyS`` or ``ttyO`` into the kernel command line
``console=`` option.

fixed-partitions on SD/MMC
--------------------------

Linux v6.13-rc1 added ``CONFIG_OF_PARTITION``, which interprets
``fixed-partitions`` nodes in SD/MMC nodes differently to the barebox
behavior: It ignores the GPT/MBR if fixed-partitions are specified,
instead of allowing them to co-exist like in barebox.

To accommodate both the existing barebox and the new kernel functionality,
users should replace ``fixed-partitions``-compatible device tree subnodes
of SD/eMMC with ``barebox,fixed-partitions``.

Similarly, the default for
:ref:`global.of_partition_binding <magicvar_global_of_partition_binding>`
has been changed to the new ``adaptive`` option, which fixes up
``barebox,fixed-partitions`` except for MTD.

Release v2025.05.0
==================

Configuration options
---------------------

  This can be customized via setting the
  :ref:`global.linux.rootwait <magicvar_global_linux_rootwait>`
  variable or by disabling the option.

Bootloader Specification
------------------------

  Previously only the first partition with the XBOOTLDR partition type
  was considered.

  If an XBOOTLDR partition exists, barebox will no longer walk
  all partitions to find further
  bootloader spec entries.

Board support
-------------

  Users should migrate to FIP images with barebox as nontrusted firmware
  (BL33) and the barebox device tree as hardware config.

  Use of multiple device trees is not supported directly by the FIP format
  and can be substituted by a barebox image embedding multiple device trees
  and using the hardware config FIP slot only as dummy.
  See the lxa-tac board for an example.

Shell and magic variables
-------------------------

  This does not affect users setting ``nv boot.default``, but for
  others, barebox will look for bootloader spec on the bootsource
  medium first.

Build system
------------

Bisectability
-------------

Following regressions had a wider impact and could falsify git bisect results:

Release v2025.08.0
==================

W^X on ARM
----------

``CONFIG_ARM_MMU_PERMISSIONS=y`` is now the default and instructs barebox to map
its memory regions with more restricted permissions: Data is no longer
executable
and code as well as read-only data is no longer writable.

This can lead to breakage in code that had invalid assumptions beforehand,
e.g. code expecting on-chip SRAMs to be executable or bogus code casting away
const. Please report to upstream any issues that are resolved by disabling
``CONFIG_ARM_MMU_PERMISSIONS``, so they can be properly fixed.

Bootchooser
-----------

Bootchooser now interprets a top-level ``attempts_locked`` variable.
For more information, see :ref:`attempts lock feature
<bootchooser,attempts_lock>`.

Board support
-------------

The hardcoded Vexpress partition layout for barebox, its environment and state
has been changed. The first 5M of the NOR flash should now be reserved for
barebox use. barebox will, by default, fix up the new partition layout into
the kernel device tree.

Release v2025.09

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 meta/recipes-bsp/barebox/barebox-common.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-bsp/barebox/barebox-common.inc b/meta/recipes-bsp/barebox/barebox-common.inc
index d94798193b..f0924e3e8e 100644
--- a/meta/recipes-bsp/barebox/barebox-common.inc
+++ b/meta/recipes-bsp/barebox/barebox-common.inc
@@ -3,6 +3,6 @@ SECTION = "bootloaders"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=f5125d13e000b9ca1f0d3364286c4192"
 
-PV = "2026.09.0"
+PV = "2026.11.0"
 SRC_URI = "https://barebox.org/download/barebox-${PV}.tar.bz2"
-SRC_URI[sha256sum] = "491b504c8a79b5a4e30c419b824916b7329bad8abfe34987ba066bafa1fbcfc5"
+SRC_URI[sha256sum] = "81e10862fd4178aa10d8704e98f023c47ed7d1597f15e31d04e369599e1bd160"
-- 
2.47.1


--===============8363878815804667289==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-460e544fc43b5595f43338f0d8fd10fece95ae01"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:460e544fc43b5595f43338f0d8fd10fece95ae01"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 266 Local 249 Mirrors 0 Missed 17 Current 284 (93% match, 96% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 372 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_populate_lic_setscene)
NOTE: Running setscene task 379 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 385 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_populate_lic_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_populate_lic_setscene: Succeeded
NOTE: Running task 948 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_recipe_qa)
NOTE: recipe libusb1-1.0.30-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 387 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_recipe_qa_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 388 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 389 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 390 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_create_spdx_setscene)
NOTE: Running setscene task 391 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 392 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 393 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 394 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_recipe_qa: Started
NOTE: recipe update-rc.d-0.8+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_recipe_qa_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe update-rc.d-0.8+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running task 950 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_fetch)
NOTE: recipe initscripts-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 395 of 550 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_create_spdx_setscene)
NOTE: recipe kmod-34.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe eudev-3.3.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 396 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 397 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 398 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 399 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 400 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 402 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 403 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 404 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 405 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 406 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 407 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 408 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libusb1-1.0.30-r0: task do_fetch: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 409 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe update-rc.d-native-0.8+git-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 410 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: recipe update-rc.d-0.8+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_fetch: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 411 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_create_spdx_setscene)
NOTE: recipe kmod-34.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe update-rc.d-0.8+git-r0: task do_packagedata_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe update-rc.d-native-0.8+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe update-rc.d-0.8+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 412 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 413 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 415 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 416 of 550 (virtual:native:/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 418 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 419 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/udev/eudev_3.3.0.bb:do_recipe_qa_setscene)
NOTE: recipe update-rc.d-0.8+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 420 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_populate_sysroot_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe initscripts-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 422 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 423 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe update-rc.d-0.8+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running task 954 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_unpack)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 425 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 426 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_recipe_spdx_setscene)
NOTE: recipe kmod-34.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 427 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 428 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 429 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_spdx_setscene)
NOTE: recipe update-rc.d-native-0.8+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_unpack: Started
NOTE: recipe update-rc.d-0.8+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 431 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_packagedata_setscene)
NOTE: recipe eudev-3.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 432 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe update-rc.d-native-0.8+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 433 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene)
NOTE: recipe initscripts-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 436 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/initscripts/initscripts_1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 437 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_recipe_qa_setscene)
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 438 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 439 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 966 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_fetch)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe kmod-34.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 440 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 442 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 443 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/kmod/kmod_34.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 444 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_unpack: Succeeded
NOTE: recipe update-rc.d-0.8+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Started
NOTE: Running task 972 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_patch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_fetch: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_fetch: Succeeded
NOTE: recipe update-rc.d-0.8+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 973 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_unpack)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe initscripts-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 445 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe kmod-34.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libusb1-1.0.30-r0: task do_patch: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 446 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 448 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe kmod-34.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe barebox-tools-2026.11.0-r0: task do_unpack: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 451 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 452 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 453 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 454 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 455 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 456 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 457 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 458 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 459 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libusb1-1.0.30-r0: task do_patch: Succeeded
NOTE: Running setscene task 460 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 461 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 462 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 464 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 465 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 467 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 470 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 473 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 475 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 477 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/libcap-ng/0.9.6/temp/log.do_packagedata_setscene.998169
NOTE: Running setscene task 478 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 481 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 482 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_package_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 483 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 484 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 485 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 487 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 488 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 493 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 495 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 496 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 497 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 498 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 500 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 502 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 503 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 504 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 505 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 506 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_package_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 1085 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_create_recipe_spdx)
NOTE: recipe libusb1-1.0.30-r0: task do_create_recipe_spdx: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 508 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 509 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 510 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: recipe libusb1-1.0.30-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1086 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_create_recipe_spdx)
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 512 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 514 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 515 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_recipe_qa_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 516 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 518 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 520 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 522 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 524 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 525 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 526 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 527 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 529 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 533 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 534 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 536 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 537 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 539 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 541 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 546 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 548 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_unpack: Succeeded
NOTE: Running task 1122 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_patch)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 550 of 550 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_patch: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_patch: Succeeded
NOTE: Running task 1141 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_deploy_source_date_epoch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1285 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1305 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libusb1-1.0.30-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata: Succeeded
NOTE: recipe libusb1-1.0.30-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1331 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_configure)
NOTE: recipe libusb1-1.0.30-r0: task do_configure: Started
NOTE: recipe libusb1-1.0.30-r0: task do_configure: Succeeded
NOTE: Running task 1332 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_configure_ptest_base)
NOTE: recipe libusb1-1.0.30-r0: task do_configure_ptest_base: Started
NOTE: recipe libusb1-1.0.30-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1333 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_compile)
NOTE: recipe libusb1-1.0.30-r0: task do_compile: Started
NOTE: recipe libusb1-1.0.30-r0: task do_compile: Succeeded
NOTE: Running task 1334 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_compile_ptest_base)
NOTE: recipe libusb1-1.0.30-r0: task do_compile_ptest_base: Started
NOTE: recipe libusb1-1.0.30-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1335 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_install)
NOTE: recipe libusb1-1.0.30-r0: task do_install: Started
NOTE: recipe libusb1-1.0.30-r0: task do_install: Succeeded
NOTE: Running task 1336 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_install_ptest_base)
NOTE: recipe libusb1-1.0.30-r0: task do_install_ptest_base: Started
NOTE: recipe libusb1-1.0.30-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1337 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_package)
NOTE: Running task 1338 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_populate_sysroot)
NOTE: recipe libusb1-1.0.30-r0: task do_package: Started
NOTE: recipe libusb1-1.0.30-r0: task do_populate_sysroot: Started
NOTE: recipe libusb1-1.0.30-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1339 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_prepare_recipe_sysroot)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1340 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_configure)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_configure: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_configure: Succeeded
NOTE: Running task 1341 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_compile)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_compile: Started
NOTE: recipe libusb1-1.0.30-r0: task do_package: Succeeded
NOTE: Running task 1342 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_packagedata)
NOTE: recipe libusb1-1.0.30-r0: task do_packagedata: Started
NOTE: recipe libusb1-1.0.30-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_packagedata unihash changed to 3a0cd4d674277bd346bf649ff16472865cd00955b44e016d11d75d3e425cb425
NOTE: Setscene tasks completed
NOTE: Running task 1343 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libusb/libusb1_1.0.30.bb:do_create_spdx)
NOTE: recipe libusb1-1.0.30-r0: task do_create_spdx: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_compile: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1344 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_install)
NOTE: recipe libusb1-1.0.30-r0: task do_create_spdx: Succeeded
NOTE: recipe barebox-tools-2026.11.0-r0: task do_install: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_install: Succeeded
NOTE: Running task 1345 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_package)
NOTE: Running task 1346 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_populate_sysroot)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_populate_sysroot: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package: Succeeded
NOTE: Running task 1347 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_packagedata)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_packagedata: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_packagedata: Succeeded
NOTE: Running task 1348 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_create_spdx)
NOTE: Running task 1349 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_package_write_ipk)
NOTE: Running task 1350 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_package_write_deb)
NOTE: Running task 1351 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_package_write_rpm)
NOTE: Running task 1352 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_package_qa)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_create_spdx: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package_write_ipk: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package_write_deb: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package_write_rpm: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package_qa: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 1353 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_create_package_spdx)
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package_write_ipk: Succeeded
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package_write_deb: Succeeded
NOTE: recipe barebox-tools-2026.11.0-r0: task do_create_package_spdx: Started
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package_write_rpm: Succeeded
NOTE: recipe barebox-tools-2026.11.0-r0: task do_package_qa: Succeeded
NOTE: recipe barebox-tools-2026.11.0-r0: task do_create_package_spdx: Succeeded
NOTE: Running noexec task 1354 of 1354 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-bsp/barebox/barebox-tools.bb:do_build)
NOTE: Tasks Summary: Attempted 1354 tasks of which 1318 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 10 ERROR messages, returning a non-zero exit code.
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-src went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-dbg went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-staticdev went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-dev went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-doc went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-locale went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-bin went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-bash-completion went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============8363878815804667289==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-barebox-tools-upgrade-2026.09.0-2026.11.0.patch"

RnJvbSA5YjU3ODc0NDNkMTdiZTY2YmMzM2I3MjU2NDEzMjhhNDI2NjBkYWQzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMTo0NjozMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGJh
cmVib3gtdG9vbHM6IHVwZ3JhZGUgMjAyNi4wOS4wIC0+IDIwMjYuMTEuMAoKUmVsZWFzZSB2MjAy
NS4wMS4wCj09PT09PT09PT09PT09PT09PQoKTGF5ZXJzY2FwZQotLS0tLS0tLS0tCgpTdXBwb3J0
IGZvciB0aGUgTlhQLXNwZWNpZmljIFBQQSBTZWN1cmUgTW9uaXRvciBoYXMgYmVlbiByZW1vdmVk
IGluCmZhdm9yIG9mIEFSTSBUcnVzdGVkIEZpcm13YXJlLUEgYXMgdGhlIGZvcm1lciBoYXMgYmVl
biBsb25nIHVubWFpbnRhaW5lZC4KCkkyQyBBZGFwdGVyIG51bWJlcmluZwotLS0tLS0tLS0tLS0t
LS0tLS0tLS0KCmBgaTJjMGBgIHRvIGBgaTJjMzFgYCBhcmUgbm93IHJlc2VydmVkIGZvciBJMkMg
YWRhcHRlcnMgd2l0aCBkZXZpY2UgdHJlZQphbGlhc2VzLiBEbyBub3QgcmVseSBvbiBhIGZpeGVk
IG51bWJlcmluZyBmb3Igb3RoZXIgbm9uLWFsaWFzZWQgYWRhcHRlcnMuCgpPUC1URUUgZm9yIFJv
Y2tjaGlwCi0tLS0tLS0tLS0tLS0tLS0tLS0KClRoZSBCTDMyIGZpcm13YXJlIGltYWdlcyBhcmUg
bm93IGNhbGxlZCBgYGZpcm13YXJlL3JrM1hYWC1ibDMyLmJpbmBgCmluc3RlYWQgb2YgYGBmaXJt
d2FyZS9yazNYWFgtb3AtdGVlLmJpbmBgLiBSYXcgT1AtVEVFIGJpbmFyaWVzIHdpdGhvdXQKYSBo
ZWFkZXIgbm93IHVzZSB0aGUgbG9hZCBhZGRyZXNzIHRoZSB2ZW5kb3IgYmxvYnMgYXJlIGhhcmRj
b2RlZCB0bwpydW4gYXQgaW5zdGVhZCBvZiB0aGUgcHJldmlvdXMgYGAweDIwMDAwMGBgLiBUbyBv
dmVycmlkZSwgdXNlIGFuIE9QLVRFRQppbWFnZSB3aXRoIGEgaGVhZGVyIHNwZWNpZnlpbmcgdGhl
IGNvcnJlY3QgbG9hZCBhZGRyZXNzLgoKVEZUUAotLS0tCgpUaGUgZGVmYXVsdCBURlRQIHdpbmRv
dyBzaXplIGhhcyBiZWVuIHJldmVydGVkIHRvIDEgYXMgbWFueSBuZXR3b3JrCmRyaXZlcnMgY291
bGRuJ3QgY29wZSB3aXRoIHRoZSBpbmNyZWFzZWQgdGhyb3VnaHB1dC4KVGhpcyBjYW4gYmUgcmV2
ZXJ0ZWQgYnkgc2V0dGluZyBgYENPTkZJR19GU19URlRQX01BWF9XSU5ET1dfU0laRWBgCm9yIGF0
IHJ1bnRpbWUgdmlhIHRoZQo6cmVmOmBnbG9iYWwudGZ0cC53aW5kb3dzaXplIDxtYWdpY3Zhcl9n
bG9iYWxfdGZ0cF93aW5kb3dzaXplPmAgdmFyaWFibGUuCgpSZWxlYXNlIHYyMDI1LjAyLjAKPT09
PT09PT09PT09PT09PT09CgpFbnZpcm9ubWVudCBBdXRvLVByb2JlCi0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0KCkEgbmV3IG1hZ2ljIHZhcmlhYmxlIGBgZ2xvYmFsLmVudi5hdXRvcHJvYmVgYApub3cg
Y29udHJvbHMgd2hldGhlciBiYXJlYm94CndpbGwgYXV0b21hdGljYWxseSBwcm9iZSBrbm93biBi
bG9jayBkZXZpY2VzIGZvciBhIEdQVCBiYXJlYm94IGVudmlyb25tZW50CnBhcnRpdGlvbiBpZiBu
byBlbnZpcm9ubWVudCB3YXMgc3BlY2lmaWVkIGJ5IG90aGVyIG1lYW5zLgoKVGhlIHZhcmlhYmxl
IGRlZmF1bHRzIHRvIGBgMGBgIChmYWxzZSkgaWYgYGBDT05GSUdfSU5TRUNVUkVgYCBpcyBkaXNh
YmxlZC4KClRoZSBtb3N0IHNlY3VyZSBvcHRpb24gcmVtYWlucyBkaXNhYmxpbmcgYGBDT05GSUdf
RU5WX0hBTkRMSU5HYGAgY29tcGxldGVseQpvciwgc3RhcnRpbmcgd2l0aCB2MjAyNS4xMC4wLCB1
c2luZyB0aGUgc2VjdXJpdHkgcG9saWN5IHN1cHBvcnQgZm9yIHJ1bnRpbWUKYWNjZXNzIGNvbnRy
b2wuCgpaeW5xIDcwMDAKLS0tLS0tLS0tCgpUaGUgTU1DIGNvbnRyb2xsZXIgbnVtYmVyaW5nIGlz
IG5vdyBmaXhlZDogYGBtbWMwYGAgJiBgYG1tYzFgYCBmb3IKYGAmc2RoY2kwYGAgYW5kIGBgJnNk
aGNpMWBgIHJlc3BlY3RpdmVseS4KClJlbGVhc2UgdjIwMjUuMDMuMAo9PT09PT09PT09PT09PT09
PT0KCk9NQVAgY29uc29sZSBmaXh1cAotLS0tLS0tLS0tLS0tLS0tLS0KClRoZSBvcHRpb24gYGBD
T05GSUdfRFJJVkVSX1NFUklBTF9OUzE2NTUwX09NQVBfVFRZU2BgIG5vdyBjb250cm9scyB3aGV0
aGVyCmJhcmVib3ggZml4ZXMgdXAgYGB0dHlTYGAgb3IgYGB0dHlPYGAgaW50byB0aGUga2VybmVs
IGNvbW1hbmQgbGluZQpgYGNvbnNvbGU9YGAgb3B0aW9uLgoKZml4ZWQtcGFydGl0aW9ucyBvbiBT
RC9NTUMKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KCkxpbnV4IHY2LjEzLXJjMSBhZGRlZCBg
YENPTkZJR19PRl9QQVJUSVRJT05gYCwgd2hpY2ggaW50ZXJwcmV0cwpgYGZpeGVkLXBhcnRpdGlv
bnNgYCBub2RlcyBpbiBTRC9NTUMgbm9kZXMgZGlmZmVyZW50bHkgdG8gdGhlIGJhcmVib3gKYmVo
YXZpb3I6IEl0IGlnbm9yZXMgdGhlIEdQVC9NQlIgaWYgZml4ZWQtcGFydGl0aW9ucyBhcmUgc3Bl
Y2lmaWVkLAppbnN0ZWFkIG9mIGFsbG93aW5nIHRoZW0gdG8gY28tZXhpc3QgbGlrZSBpbiBiYXJl
Ym94LgoKVG8gYWNjb21tb2RhdGUgYm90aCB0aGUgZXhpc3RpbmcgYmFyZWJveCBhbmQgdGhlIG5l
dyBrZXJuZWwgZnVuY3Rpb25hbGl0eSwKdXNlcnMgc2hvdWxkIHJlcGxhY2UgYGBmaXhlZC1wYXJ0
aXRpb25zYGAtY29tcGF0aWJsZSBkZXZpY2UgdHJlZSBzdWJub2RlcwpvZiBTRC9lTU1DIHdpdGgg
YGBiYXJlYm94LGZpeGVkLXBhcnRpdGlvbnNgYC4KClNpbWlsYXJseSwgdGhlIGRlZmF1bHQgZm9y
CjpyZWY6YGdsb2JhbC5vZl9wYXJ0aXRpb25fYmluZGluZyA8bWFnaWN2YXJfZ2xvYmFsX29mX3Bh
cnRpdGlvbl9iaW5kaW5nPmAKaGFzIGJlZW4gY2hhbmdlZCB0byB0aGUgbmV3IGBgYWRhcHRpdmVg
YCBvcHRpb24sIHdoaWNoIGZpeGVzIHVwCmBgYmFyZWJveCxmaXhlZC1wYXJ0aXRpb25zYGAgZXhj
ZXB0IGZvciBNVEQuCgpSZWxlYXNlIHYyMDI1LjA1LjAKPT09PT09PT09PT09PT09PT09CgpDb25m
aWd1cmF0aW9uIG9wdGlvbnMKLS0tLS0tLS0tLS0tLS0tLS0tLS0tCgogIFRoaXMgY2FuIGJlIGN1
c3RvbWl6ZWQgdmlhIHNldHRpbmcgdGhlCiAgOnJlZjpgZ2xvYmFsLmxpbnV4LnJvb3R3YWl0IDxt
YWdpY3Zhcl9nbG9iYWxfbGludXhfcm9vdHdhaXQ+YAogIHZhcmlhYmxlIG9yIGJ5IGRpc2FibGlu
ZyB0aGUgb3B0aW9uLgoKQm9vdGxvYWRlciBTcGVjaWZpY2F0aW9uCi0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLQoKICBQcmV2aW91c2x5IG9ubHkgdGhlIGZpcnN0IHBhcnRpdGlvbiB3aXRoIHRoZSBY
Qk9PVExEUiBwYXJ0aXRpb24gdHlwZQogIHdhcyBjb25zaWRlcmVkLgoKICBJZiBhbiBYQk9PVExE
UiBwYXJ0aXRpb24gZXhpc3RzLCBiYXJlYm94IHdpbGwgbm8gbG9uZ2VyIHdhbGsKICBhbGwgcGFy
dGl0aW9ucyB0byBmaW5kIGZ1cnRoZXIKICBib290bG9hZGVyIHNwZWMgZW50cmllcy4KCkJvYXJk
IHN1cHBvcnQKLS0tLS0tLS0tLS0tLQoKICBVc2VycyBzaG91bGQgbWlncmF0ZSB0byBGSVAgaW1h
Z2VzIHdpdGggYmFyZWJveCBhcyBub250cnVzdGVkIGZpcm13YXJlCiAgKEJMMzMpIGFuZCB0aGUg
YmFyZWJveCBkZXZpY2UgdHJlZSBhcyBoYXJkd2FyZSBjb25maWcuCgogIFVzZSBvZiBtdWx0aXBs
ZSBkZXZpY2UgdHJlZXMgaXMgbm90IHN1cHBvcnRlZCBkaXJlY3RseSBieSB0aGUgRklQIGZvcm1h
dAogIGFuZCBjYW4gYmUgc3Vic3RpdHV0ZWQgYnkgYSBiYXJlYm94IGltYWdlIGVtYmVkZGluZyBt
dWx0aXBsZSBkZXZpY2UgdHJlZXMKICBhbmQgdXNpbmcgdGhlIGhhcmR3YXJlIGNvbmZpZyBGSVAg
c2xvdCBvbmx5IGFzIGR1bW15LgogIFNlZSB0aGUgbHhhLXRhYyBib2FyZCBmb3IgYW4gZXhhbXBs
ZS4KClNoZWxsIGFuZCBtYWdpYyB2YXJpYWJsZXMKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQoK
ICBUaGlzIGRvZXMgbm90IGFmZmVjdCB1c2VycyBzZXR0aW5nIGBgbnYgYm9vdC5kZWZhdWx0YGAs
IGJ1dCBmb3IKICBvdGhlcnMsIGJhcmVib3ggd2lsbCBsb29rIGZvciBib290bG9hZGVyIHNwZWMg
b24gdGhlIGJvb3Rzb3VyY2UKICBtZWRpdW0gZmlyc3QuCgpCdWlsZCBzeXN0ZW0KLS0tLS0tLS0t
LS0tCgpCaXNlY3RhYmlsaXR5Ci0tLS0tLS0tLS0tLS0KCkZvbGxvd2luZyByZWdyZXNzaW9ucyBo
YWQgYSB3aWRlciBpbXBhY3QgYW5kIGNvdWxkIGZhbHNpZnkgZ2l0IGJpc2VjdCByZXN1bHRzOgoK
UmVsZWFzZSB2MjAyNS4wOC4wCj09PT09PT09PT09PT09PT09PQoKV15YIG9uIEFSTQotLS0tLS0t
LS0tCgpgYENPTkZJR19BUk1fTU1VX1BFUk1JU1NJT05TPXlgYCBpcyBub3cgdGhlIGRlZmF1bHQg
YW5kIGluc3RydWN0cyBiYXJlYm94IHRvIG1hcAppdHMgbWVtb3J5IHJlZ2lvbnMgd2l0aCBtb3Jl
IHJlc3RyaWN0ZWQgcGVybWlzc2lvbnM6IERhdGEgaXMgbm8gbG9uZ2VyCmV4ZWN1dGFibGUKYW5k
IGNvZGUgYXMgd2VsbCBhcyByZWFkLW9ubHkgZGF0YSBpcyBubyBsb25nZXIgd3JpdGFibGUuCgpU
aGlzIGNhbiBsZWFkIHRvIGJyZWFrYWdlIGluIGNvZGUgdGhhdCBoYWQgaW52YWxpZCBhc3N1bXB0
aW9ucyBiZWZvcmVoYW5kLAplLmcuIGNvZGUgZXhwZWN0aW5nIG9uLWNoaXAgU1JBTXMgdG8gYmUg
ZXhlY3V0YWJsZSBvciBib2d1cyBjb2RlIGNhc3RpbmcgYXdheQpjb25zdC4gUGxlYXNlIHJlcG9y
dCB0byB1cHN0cmVhbSBhbnkgaXNzdWVzIHRoYXQgYXJlIHJlc29sdmVkIGJ5IGRpc2FibGluZwpg
YENPTkZJR19BUk1fTU1VX1BFUk1JU1NJT05TYGAsIHNvIHRoZXkgY2FuIGJlIHByb3Blcmx5IGZp
eGVkLgoKQm9vdGNob29zZXIKLS0tLS0tLS0tLS0KCkJvb3RjaG9vc2VyIG5vdyBpbnRlcnByZXRz
IGEgdG9wLWxldmVsIGBgYXR0ZW1wdHNfbG9ja2VkYGAgdmFyaWFibGUuCkZvciBtb3JlIGluZm9y
bWF0aW9uLCBzZWUgOnJlZjpgYXR0ZW1wdHMgbG9jayBmZWF0dXJlCjxib290Y2hvb3NlcixhdHRl
bXB0c19sb2NrPmAuCgpCb2FyZCBzdXBwb3J0Ci0tLS0tLS0tLS0tLS0KClRoZSBoYXJkY29kZWQg
VmV4cHJlc3MgcGFydGl0aW9uIGxheW91dCBmb3IgYmFyZWJveCwgaXRzIGVudmlyb25tZW50IGFu
ZCBzdGF0ZQpoYXMgYmVlbiBjaGFuZ2VkLiBUaGUgZmlyc3QgNU0gb2YgdGhlIE5PUiBmbGFzaCBz
aG91bGQgbm93IGJlIHJlc2VydmVkIGZvcgpiYXJlYm94IHVzZS4gYmFyZWJveCB3aWxsLCBieSBk
ZWZhdWx0LCBmaXggdXAgdGhlIG5ldyBwYXJ0aXRpb24gbGF5b3V0IGludG8KdGhlIGtlcm5lbCBk
ZXZpY2UgdHJlZS4KClJlbGVhc2UgdjIwMjUuMDkKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVkIGFzIGl0
IGV4Y2VlZHMgNTAwMCBjaGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJlIGZvdW5k
IGluIGFuIGF0dGFjaG1lbnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiBtZXRhL3JlY2lwZXMtYnNw
L2JhcmVib3gvYmFyZWJveC1jb21tb24uaW5jIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1i
c3AvYmFyZWJveC9iYXJlYm94LWNvbW1vbi5pbmMgYi9tZXRhL3JlY2lwZXMtYnNwL2JhcmVib3gv
YmFyZWJveC1jb21tb24uaW5jCmluZGV4IGQ5NDc5ODE5M2IuLmYwOTI0ZTNlOGUgMTAwNjQ0Ci0t
LSBhL21ldGEvcmVjaXBlcy1ic3AvYmFyZWJveC9iYXJlYm94LWNvbW1vbi5pbmMKKysrIGIvbWV0
YS9yZWNpcGVzLWJzcC9iYXJlYm94L2JhcmVib3gtY29tbW9uLmluYwpAQCAtMyw2ICszLDYgQEAg
U0VDVElPTiA9ICJib290bG9hZGVycyIKIAogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vQ09Q
WUlORzttZDU9ZjUxMjVkMTNlMDAwYjljYTFmMGQzMzY0Mjg2YzQxOTIiCiAKLVBWID0gIjIwMjYu
MDkuMCIKK1BWID0gIjIwMjYuMTEuMCIKIFNSQ19VUkkgPSAiaHR0cHM6Ly9iYXJlYm94Lm9yZy9k
b3dubG9hZC9iYXJlYm94LSR7UFZ9LnRhci5iejIiCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNDkx
YjUwNGM4YTc5YjVhNGUzMGM0MTliODI0OTE2YjczMjliYWQ4YWJmZTM0OTg3YmEwNjZiYWZhMWZi
Y2ZjNSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI4MWUxMDg2MmZkNDE3OGFhMTBkODcwNGU5OGYw
MjNjNDdlZDdkMTU5N2YxNWUzMWQwNGUzNjk1OTllMWJkMTYwIgotLSAKMi40Ny4xCgo=

--===============8363878815804667289==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dbg: PKGV changed from 2026.09.0 [default] to 2026.11.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dbg: PV changed from "2026.09.0" to "2026.11.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dbg: PKGSIZE changed from 136656 to 136984 (+0%)
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dev: PKGV changed from 2026.09.0 [default] to 2026.11.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dev: PV changed from "2026.09.0" to "2026.11.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-doc: PKGV changed from 2026.09.0 [default] to 2026.11.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-doc: PV changed from "2026.09.0" to "2026.11.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-locale: PKGV changed from 2026.09.0 [default] to 2026.11.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-locale: PV changed from "2026.09.0" to "2026.11.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-src: PKGV changed from 2026.09.0 [default] to 2026.11.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-src: PV changed from "2026.09.0" to "2026.11.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-staticdev: PKGV changed from 2026.09.0 [default] to 2026.11.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-staticdev: PV changed from "2026.09.0" to "2026.11.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools: PKGV changed from 2026.09.0 [default] to 2026.11.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools: PV changed from "2026.09.0" to "2026.11.0"
packages/x86-64-v3-poky-linux/barebox-tools: PKGV changed from 2026.09.0 [default] to 2026.11.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools: PV changed from "2026.09.0" to "2026.11.0"
packages/x86-64-v3-poky-linux/barebox-tools: SRC_URI changed from "https://barebox.org/download/barebox-2026.09.0.tar.bz2" to "https://barebox.org/download/barebox-2026.11.0.tar.bz2"

--===============8363878815804667289==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="barebox-tools-changelog.txt"

Release v2025.01.0
==================

Layerscape
----------

Support for the NXP-specific PPA Secure Monitor has been removed in
favor of ARM Trusted Firmware-A as the former has been long unmaintained.

I2C Adapter numbering
---------------------

``i2c0`` to ``i2c31`` are now reserved for I2C adapters with device tree
aliases. Do not rely on a fixed numbering for other non-aliased adapters.

OP-TEE for Rockchip
-------------------

The BL32 firmware images are now called ``firmware/rk3XXX-bl32.bin``
instead of ``firmware/rk3XXX-op-tee.bin``. Raw OP-TEE binaries without
a header now use the load address the vendor blobs are hardcoded to
run at instead of the previous ``0x200000``. To override, use an OP-TEE
image with a header specifying the correct load address.

TFTP
----

The default TFTP window size has been reverted to 1 as many network
drivers couldn't cope with the increased throughput.
This can be reverted by setting ``CONFIG_FS_TFTP_MAX_WINDOW_SIZE``
or at runtime via the
:ref:`global.tftp.windowsize <magicvar_global_tftp_windowsize>` variable.

Release v2025.02.0
==================

Environment Auto-Probe
----------------------

A new magic variable ``global.env.autoprobe``
now controls whether barebox
will automatically probe known block devices for a GPT barebox environment
partition if no environment was specified by other means.

The variable defaults to ``0`` (false) if ``CONFIG_INSECURE`` is disabled.

The most secure option remains disabling ``CONFIG_ENV_HANDLING`` completely
or, starting with v2025.10.0, using the security policy support for runtime
access control.

Zynq 7000
---------

The MMC controller numbering is now fixed: ``mmc0`` & ``mmc1`` for
``&sdhci0`` and ``&sdhci1`` respectively.

Release v2025.03.0
==================

OMAP console fixup
------------------

The option ``CONFIG_DRIVER_SERIAL_NS16550_OMAP_TTYS`` now controls whether
barebox fixes up ``ttyS`` or ``ttyO`` into the kernel command line
``console=`` option.

fixed-partitions on SD/MMC
--------------------------

Linux v6.13-rc1 added ``CONFIG_OF_PARTITION``, which interprets
``fixed-partitions`` nodes in SD/MMC nodes differently to the barebox
behavior: It ignores the GPT/MBR if fixed-partitions are specified,
instead of allowing them to co-exist like in barebox.

To accommodate both the existing barebox and the new kernel functionality,
users should replace ``fixed-partitions``-compatible device tree subnodes
of SD/eMMC with ``barebox,fixed-partitions``.

Similarly, the default for
:ref:`global.of_partition_binding <magicvar_global_of_partition_binding>`
has been changed to the new ``adaptive`` option, which fixes up
``barebox,fixed-partitions`` except for MTD.

Release v2025.05.0
==================

Configuration options
---------------------

  This can be customized via setting the
  :ref:`global.linux.rootwait <magicvar_global_linux_rootwait>`
  variable or by disabling the option.

Bootloader Specification
------------------------

  Previously only the first partition with the XBOOTLDR partition type
  was considered.

  If an XBOOTLDR partition exists, barebox will no longer walk
  all partitions to find further
  bootloader spec entries.

Board support
-------------

  Users should migrate to FIP images with barebox as nontrusted firmware
  (BL33) and the barebox device tree as hardware config.

  Use of multiple device trees is not supported directly by the FIP format
  and can be substituted by a barebox image embedding multiple device trees
  and using the hardware config FIP slot only as dummy.
  See the lxa-tac board for an example.

Shell and magic variables
-------------------------

  This does not affect users setting ``nv boot.default``, but for
  others, barebox will look for bootloader spec on the bootsource
  medium first.

Build system
------------

Bisectability
-------------

Following regressions had a wider impact and could falsify git bisect results:

Release v2025.08.0
==================

W^X on ARM
----------

``CONFIG_ARM_MMU_PERMISSIONS=y`` is now the default and instructs barebox to map
its memory regions with more restricted permissions: Data is no longer
executable
and code as well as read-only data is no longer writable.

This can lead to breakage in code that had invalid assumptions beforehand,
e.g. code expecting on-chip SRAMs to be executable or bogus code casting away
const. Please report to upstream any issues that are resolved by disabling
``CONFIG_ARM_MMU_PERMISSIONS``, so they can be properly fixed.

Bootchooser
-----------

Bootchooser now interprets a top-level ``attempts_locked`` variable.
For more information, see :ref:`attempts lock feature
<bootchooser,attempts_lock>`.

Board support
-------------

The hardcoded Vexpress partition layout for barebox, its environment and state
has been changed. The first 5M of the NOR flash should now be reserved for
barebox use. barebox will, by default, fix up the new partition layout into
the kernel device tree.

Release v2025.09.0
==================

Removal of CONFIG_BOOTM_FITIMAGE_PUBKEY
---------------------------------------

The legacy way of adding FIT keys to the barebox build was having mkimage
generate a device tree snippet and including it in the barebox board device
tree::

  #ifdef CONFIG_BOOTM_FITIMAGE_PUBKEY
  #include CONFIG_BOOTM_FITIMAGE_PUBKEY
  #endif

This has now been removed in favor of ``CONFIG_CRYPTO_PUBLIC_KEYS``.
This option doesn't consume device tree snippets, but file paths to
the PEM or PKCS#11 URIs and thus will require a build-time OpenSSL dependency.

Build dependencies
------------------

Rename in /dev
--------------

EEPROMs that are pointed at by a device tree alias no longer have
an extra 0 at the end, e.g., ``/dev/eeprom00`` has become ``/dev/eeprom0``.

Release v2025.09.3
==================

FIT Images
----------

The fix for `CVE-2026-33243 <https://nvd.nist.gov/vuln/detail/CVE-2026-33243>`_
has the side effect that barebox after v2025.09.3 will not boot a signed
configuration that excludes some images from the signature.

Previously, it was possible to generate readily exploitable FIT images
by omitting them from ``sign-images`` in the ITS.

If a FIT fails to boot with **v2025.09.3**, when it successfully booted
v2025.09.2 or earlier, it's likely that it was vulnerable even without
knowledge of CVE-2026-33243.

Recommendation is to not write FIT ITS manually, but to use higher level
tooling that generates the ITS and feeds it to ``mkimage(1)``.

For more details, refer to the `security advisory
<https://github.com/barebox/barebox/security/advisories/GHSA-3fvj-q26p-j6h4>`_.

Release v2025.10.0
==================

Rename in /dev
--------------

The i.MX SNVS device file is now simply called ``snvs`` instead of the
previous unwieldy name derived from device tree,
e.g., ``/dev/30370000.snvs@30370000:snvs-lpgpr.of0``.

EEPROMs that are pointed at by a device tree alias no longer have
an extra 0 at the end, e.g., ``/dev/eeprom00`` has become ``/dev/eeprom0``.

AM62L DT Bindings
-----------------

The SCMI clock IDs for the AM62L have changed in ARM Trusted Firmware,
because the old assignment was not conforming to spec.

barebox now requires TF-A to contain commit
("PENDING: feat(ti): add missing scmi pds").

Release v2025.12.0
==================

Shell
-----

Configuration options
---------------------

Release v2026.01.0
==================

<config.h> removal for PowerPC
------------------------------

PowerPC was the last remaining user of per-board ``<config.h>`` files.
The alternative for out-of-tree boards is now to patch
``arch/powerpc/include/asm/config.h`` to include the board's config.h,
like the in-tree boards are already doing.

Filesystems
-----------

The ``linux.bootargs`` file system device parameter (e.g.
``ext40.linux.bootargs``)
has been replaced by the two variables ``${fsdev}.linux.bootargs.root`` and
``${fsdev}.linux.bootargs.rootopts``, splitting the previous bootargs
into three parts. For example, the previous::

    ext40.linux.bootargs="root=/dev/nfs nfsroot=192.168.1.1:/rootfs"
becomes::

    ext40.linux.bootargs.root="/dev/nfs"
    ext40.linux.bootargs.rootopts="nfsroot=192.168.1.1:/rootfs"

Scripts that access these parameters will need to be adapted to replace
``{linux.bootargs}`` with ``root={linux.bootargs.root}
{linux.bootargs.rootopts}``.

:ref:`global.linux.bootargs.* <magicvar_global_linux_bootargs_*>` is unaffected
by this change.

Boards
------

ARM i.MX6 RIoTboard
^^^^^^^^^^^^^^^^^^^

The barebox update handler has been changed to write barebox to the
eMMC boot partitions rather than the user data area.

Release v2026.03.0
==================

ARM NXP i.MX8MP
---------------

On NXP i.MX8MP the SoC UID was read out wrong. It really is 128bit from which
barebox only read 64bit. barebox now does it correctly, but rolled out devices
might depend on the SoC UID being constant. In that case
CONFIG_ARCH_IMX8MP_KEEP_COMPATIBLE_SOC_UID should be enabled.

FIT Images
----------

The fix for `CVE-2026-33243 <https://nvd.nist.gov/vuln/detail/CVE-2026-33243>`_
has the side effect that barebox after v2026.03.0 will not boot a signed
configuration that excludes some images from the signature.

Previously, it was possible to generate readily exploitable FIT images
by omitting them from ``sign-images`` in the ITS.

If a FIT fails to boot with **v2026.03.1**, when it successfully booted
v2026.02.0 or earlier, it's likely that it was vulnerable even without
knowledge of CVE-2026-33243.

Recommendation is to not write FIT ITS manually, but to use higher level
tooling that generates the ITS and feeds it to ``mkimage(1)``.

For more details, refer to the `security advisory
<https://github.com/barebox/barebox/security/advisories/GHSA-3fvj-q26p-j6h4>`_.

Release v2026.05.0
==================

Removal of global.env.autoprobe
-------------------------------

The global.env.autoprobe variable introduced with v2025.02.0 is removed and
now replaced with CONFIG_ENV_HANDLING_AUTOPROBE. It has never worked. If you
want to load a barebox environment based on its partition UUID enable
CONFIG_ENV_HANDLING_AUTOPROBE.

CONFIG_CRYPTO_PUBLIC_KEYS
-------------------------

The syntax of keytoc keyspecs when fully provided via an environment variable
was slightly changed to allow any number of keyspecs to be provided via an
environment variable. Such environment variables are now split at spaces to be
interpreted as multiple keyspecs. Any literal spaces and backslashes contained
in such keyspecs need to be escaped with a backslash.

This only applies to the form::
  CONFIG_CRYPTO_PUBLIC_KEYS="__ENV__A"

While the interpretation of environment variables specifying hint or URI remains
unchanged::

  CONFIG_CRYPTO_PUBLIC_KEYS="keyring=kr:__ENV__B"

Fit hints can no longer be specified by environment variables using the __ENV__
syntax. This functionality was broken since the last change to the keyspec
syntax in 2025.12.

register_simplefb parameter
---------------------------

The ``register_simplefb`` parameter on framebuffer devices has changed from
boolean to an enum with values ``disabled``, ``enabled``, and ``stdout-path``.

Scripts that **read** the parameter will now receive ``"disabled"`` or
``"enabled"`` instead of ``"0"`` or ``"1"``.

Scripts that **write** ``"0"`` or ``"1"`` continue to work.

global.linux.bootargs.* appending order
---------------------------------------

If barebox was configured to automatically generate any of the ``root``,
``rootwait``, ``earlycon``, ``systemd.machine_id``, ``systemd.hostname``
or ``barebox.security.policy`` kernel command line options, they will be
appended onto the final kernel command line
:ref:`**after** all other options <bootargs_concat_order>`.

Release v2026.06.0
==================

global.linux.bootargs.* appending order
---------------------------------------

If barebox was configured to automatically generate any of the ``root``,
``rootwait``, ``earlycon``, ``systemd.machine_id``, ``systemd.hostname``
or ``barebox.security.policy`` kernel command line options, they will be
appended onto the final kernel command line
:ref:`after all other options <bootargs_concat_order>`.

Removal of global.env.autoprobe
-------------------------------

The global.env.autoprobe variable introduced with v2025.02.0 is removed and
now replaced with CONFIG_ENV_HANDLING_AUTOPROBE. It has never worked. If you
want to load a barebox environment based on its partition UUID enable
CONFIG_ENV_HANDLING_AUTOPROBE.

Release v2026.08.0
==================

global.partitions.first_usable_lba removed
------------------------------------------

The ``global.partitions.first_usable_lba`` variable has been removed.
Use :ref:`global.partitions.first_partition_offset
<magicvar_global_partitions_first_partition_offset>`
instead.

The new variable is a byte offset used by free-space searches for new
partitions, for example ``parted mkpart_size``. The default is
``8388608`` bytes (8 MiB). To keep an old configuration, multiply the
old ``first_usable_lba`` value by 512.

ARCH=arm64
----------

Use of ``ARCH=arm`` for 64-bit ARM builds is deprecated and now emits
a warning. Users should change build scripts to use ``ARCH=arm64``
instead when targetting ARMv8.

Release v2026.09.0
==================

Removal of deprecated CONFIG_BOOTM_OPTEE
----------------------------------------

The support for late loading of OP-TEE had been deprecated and ultimately
removed as it greatly increased the attack surface and was only supported
on 32-bit ARM systems.

OP-TEE loading is now only supported
:ref:`in the prebootloader <optee_early_loading>`.

For i.MX6 boards, this can be enabled by enabling
``CONFIG_FIRMWARE_IMX6_OPTEE``.

sha1 no longer accepted for secure boot
---------------------------------------

FIT images using sha1 are no longer accepted as secure boot images. sha1 has
been proven insecure in 2017.

Release v2026.10.0
==================

Removal of bootm -c/-s options
------------------------------

The :ref:`command_bootm` options ``-c`` and ``-s`` used to selectively
enable checksum/hash and signature verification, respectively.

They have been removed in favor of the global toggle
:ref:`global.bootm.verify <magicvar_global_bootm_verify>`.
This can be restricted at build-time via setting
``CONFIG_BOOTM_FORCE_SIGNED_IMAGES``
or loosened :ref:`at runtime <use_security-policies>`
via setting ``SCONFIG_BOOT_UNSIGNED_IMAGES``.

The removal is motivated by making it easier to reason about what the active
verification level is, especially as there are now other uses for verified
images like when :ref:`global.of.overlay.path <magicvar_global_of_overlay_path>`
points at a FIT.

Existing users, if any, will fail-secure: The command will now exit with a
failure::

  bootm: invalid option -- s

Default environment overlay order
---------------------------------

Releases since v2026.01.0 applied board specific default environment overlays
added with ``defaultenv_append_directory()`` after the environment given
with ``CONFIG_DEFAULT_ENVIRONMENT_PATH`` and thus overwrote its files.

The documented order has been restored: ``CONFIG_DEFAULT_ENVIRONMENT_PATH``
is applied after the board specific overlays again and can overwrite their
files. Overlays only available at runtime, like an environment passed via
QEMU fw_cfg, are still applied last.

BSPs that started to rely on the board specific overlay taking precedence
need to remove the conflicting files from their external environment.

EFI payload reported inverted Secure Boot state
-----------------------------------------------

As EFI payload, barebox reported the inverse of the firmware's Secure Boot
state in :ref:`efi.secure_boot <magicvar_efi_secure_boot>` and a wrong
:ref:`efi.secure_mode <magicvar_efi_secure_mode>` derived from it. Both are
now ``1`` if Secure Boot is enabled, ``efi.secure_mode`` only if the firmware
is additionally not in Setup Mode.

In general, this should have no security implications: barebox doesn't
evaluate the parameters itself, the firmware enforces Secure Boot according
to its enrolled keys and the parameters were undocumented so far. It may
however invalidate assumptions made by scripts.

Release v2026.11.0
==================

Generated MAC addresses now depend on the network device name
-------------------------------------------------------------

With ``CONFIG_NET_ETHADDR_FROM_MACHINE_ID`` enabled, barebox derives the MAC
address of a network device without one from the machine ID and the
hostname. Network devices used to be told apart by adding their number to
the derived address, which only works as long as all of them are named
``ethX``. Now that network devices may be named otherwise, like ``usb0`` of
the new CDC EEM gadget, the device name is hashed in instead.

This changes the generated MAC address of every network device, so hosts
that knew a board by its previous address, e.g. a DHCP server handing out
a fixed lease, will see a new one. Addresses set by board code, NVMEM or
the environment are not affected.

Deep probe is now the default on STM32MP13 and STM32MP15
--------------------------------------------------------

barebox now enables deep probe for every ``st,stm32mp1xx`` compatible, even
over ``barebox,disable-deep-probe``. Report to the mailing list if that
breaks your board.

devboot artifacts follow the boot net naming
--------------------------------------------

devboot now looks up ``user-linux-<hostname>`` and
``user-initramfs-<hostname>`` instead of ``user-image-<hostname>`` and
``user-initrd-<hostname>``, so the same files work for ``boot net``.

FIT default configuration wins
------------------------------

When several FIT configurations match the barebox device tree equally
well, the one named by ``default`` is now chosen instead of the first

Device tree node names are compared case-sensitively
----------------------------------------------------

Lookups by node name, including unit address, and alias stems are now
case-sensitive, as in Linux.

--===============8363878815804667289==--
