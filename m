Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9434.1796617173217142766
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 20:19:33 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: lge.com, ip: 156.147.23.52, mailfrom: mark.yang@lge.com)
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.52 with ESMTP; 7 Dec 2026 13:19:30 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: mark.yang@lge.com
Received: from unknown (HELO markyang..) (10.177.122.207)
	by 156.147.1.127 with ESMTP; 7 Dec 2026 13:19:30 +0900
X-Original-SENDERIP: 10.177.122.207
X-Original-MAILFROM: mark.yang@lge.com
From: mark.yang@lge.com
To: openembedded-core@lists.openembedded.org
Cc: "mark.yang" <mark.yang@lge.com>
Subject: [PATCH] kernel-module-split: strip and re-sign compressed kernel modules
Date: Mon,  7 Dec 2026 13:19:24 +0900
Message-ID: <20261207041924.310347-1-mark.yang@lge.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 04:19:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252160
Content-Type: text/plain; charset="utf-8"

From: "mark.yang" <mark.yang@lge.com>

Strip compressed kernel modules like uncompressed ones,
and sign them again if CONFIG_MODULE_SIG_ALL is set.

A module compressed during modules_install is not an ELF file, so
do_package skips it when it strips modules and splits out their debug
info and sources.

Module compression is the default on Raspberry Pi. meta-raspberrypi
builds with bcm2711_defconfig and bcm2712_defconfig, and both enable
CONFIG_MODULE_COMPRESS_XZ.

Comment 3 of [YOCTO #12927] asks to take compressed modules into
account in stripping and signing. The fixes for that bug do not
handle them.

To reproduce, build linux-yocto for qemuarm64 with
features/debug/debug-kernel.scc in KERNEL_EXTRA_FEATURES,
SPDX_INCLUDE_COMPILED_SOURCES = "1" and a fragment which enables
CONFIG_MODULE_COMPRESS_XZ and CONFIG_MODULE_SIG_ALL.

SPDX_INCLUDE_COMPILED_SOURCES filters the kernel SPDX on the
debugsources list, so code which is only built as compressed modules
is missing from the SPDX. scripts/contrib/improve_kernel_cve_report.py
then ignores its CVEs as not-applicable-config.

The kernel module steps of do_package change as follows:

  before  strip -> re-sign -> split
  after   decompress -> strip -> re-sign -> compress -> split

- The check added in 3483d029346c ("kernel-module-split: don't re-sign
  compressed kernel modules") is dropped, since stripping removes the
  signature.
- modules_sign gets empty compression options, so that it only signs.
  Its compression rule fails for an external module installed by hand.

This is a behaviour change for every kernel which compresses its
modules. Their debug files now go to the -dbg packages, and with debug
info, their sources go to the -src packages. Other kernels are
packaged as before.

Signed-off-by: mark.yang <mark.yang@lge.com>
---
Tested with gzip, xz and zstd on qemuarm64 and qemux86-64. With
CONFIG_MODULE_SIG_FORCE, no module is rejected on either machine.
---
 .../kernel-module-split.bbclass               | 43 +++++++++++++------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/meta/classes-recipe/kernel-module-split.bbclass b/meta/classes-recipe/kernel-module-split.bbclass
index b10e9315ba..8387297def 100644
--- a/meta/classes-recipe/kernel-module-split.bbclass
+++ b/meta/classes-recipe/kernel-module-split.bbclass
@@ -36,9 +36,13 @@ modprobedir ??= "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', '${nonarch_b
 KERNEL_SPLIT_MODULES ?= "1"
 PACKAGESPLITFUNCS =+ "split_kernel_module_packages"
 # Order matters:
-# 1. Strip the modules
-# 2. Re-sign the modules (if enabled)
-# 3. Split the packages
+# 1. Decompress the modules (if the kernel compressed them)
+# 2. Strip the modules
+# 3. Re-sign the modules (if enabled)
+# 4. Compress the modules again (if they were compressed)
+# 5. Split the packages
+PACKAGE_PREPROCESS_FUNCS += "pre_strip_kernel_modules_decompress"
+PACKAGESPLITFUNCS =+ "post_strip_kernel_modules_compress"
 PACKAGESPLITFUNCS =+ "post_strip_kernel_modules_signing"
 
 KERNEL_MODULES_META_PACKAGE ?= "${@ d.getVar("KERNEL_PACKAGE_NAME") or "kernel" }-modules"
@@ -49,33 +53,48 @@ KERNEL_MODULE_PROVIDE_VIRTUAL ?= "1"
 
 MODULES_MODULE_SYMVERS_LOCATION ?= ""
 
+# A compressed module is not an ELF file and package stripping skips it.
+pre_strip_kernel_modules_decompress(){
+    find ${PKGD} -type f -name '*.ko.gz' -exec gzip -d -f {} +
+    find ${PKGD} -type f -name '*.ko.xz' -exec xz -d -f {} +
+    find ${PKGD} -type f -name '*.ko.zst' -exec zstd -d --rm -f -q {} +
+}
+
 # This function supports both in-tree and out-of-tree modules.
 post_strip_kernel_modules_signing(){
     # Read .config values to determine if module auto-signing is enabled
     is_modules="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULES)"
     is_module_sig="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG)"
     is_module_sig_all="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG_ALL)"
-    is_module_compress_all="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_COMPRESS_ALL)"
-
-    # Compressed modules are not ELF files, so package stripping leaves them
-    # untouched and the signature made during modules_install is still valid.
-    # Re-signing them is not only unnecessary but fails: with
-    # CONFIG_MODULE_COMPRESS_ALL the install targets carry the compression
-    # suffix, and the uncompressed module their rule depends on does not
-    # exist below ${PKGD}.
-    if [ "$is_modules" = "y" ] && [ "$is_module_sig" = "y" ] && [ "$is_module_sig_all" = "y" ] && [ "$is_module_compress_all" != "y" ]; then
+
+    if [ "$is_modules" = "y" ] && [ "$is_module_sig" = "y" ] && [ "$is_module_sig_all" = "y" ]; then
         # Sign modules under ${PKGD}, with M= if out-of-tree module.
         # Out-of-tree module Makefiles invoke the kernel Makefile by appending M= (the module directory) to MAKEFLAGS.
         # However, they usually do not provide a modules_sign target. Therefore, the kernel modules_sign target has to
         # be invoked manually after retrieving M= variable from package source code Makefile.
+        # modules_sign compresses each module it signs when the kernel
+        # compresses its modules. Clear the options so that it only signs.
         oe_runmake \
             -C ${KBUILD_OUTPUT}  \
             MODLIB=${PKGD}${KERNEL_MODULE_INSTALL_PREFIX} \
+            CONFIG_MODULE_COMPRESS_GZIP= CONFIG_MODULE_COMPRESS_XZ= CONFIG_MODULE_COMPRESS_ZSTD= \
             ${@'M=${B}/${MODULES_MODULE_SYMVERS_LOCATION}' if not "virtual/kernel" in d.getVar('PROVIDES') else ''} \
             modules_sign
     fi
 }
 
+# Use the format of the modules in ${D} and the options of
+# scripts/Makefile.modinst.
+post_strip_kernel_modules_compress(){
+    case "$(find ${D} -type f -regex '.*\.ko\.\(gz\|xz\|zst\)' -print -quit)" in
+        *.gz)  compress="gzip -n -f" ;;
+        *.xz)  compress="xz --check=crc32 --lzma2=dict=1MiB -f" ;;
+        *.zst) compress="zstd --rm -f -q" ;;
+        *)     return 0 ;;
+    esac
+    find ${PKGD} -type f -name '*.ko' -not -path '*/.debug/*' -exec $compress {} +
+}
+
 python split_kernel_module_packages () {
     import re
 
