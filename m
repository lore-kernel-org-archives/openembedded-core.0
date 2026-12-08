Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6202.1796709211104854433
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 21:53:31 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: lge.com, ip: 156.147.23.52, mailfrom: mark.yang@lge.com)
Received: from unknown (HELO lgeamrelo02.lge.com) (156.147.1.126)
	by 156.147.23.52 with ESMTP; 8 Dec 2026 14:53:29 +0900
X-Original-SENDERIP: 156.147.1.126
X-Original-MAILFROM: mark.yang@lge.com
Received: from unknown (HELO markyang..) (10.177.122.207)
	by 156.147.1.126 with ESMTP; 8 Dec 2026 14:53:29 +0900
X-Original-SENDERIP: 10.177.122.207
X-Original-MAILFROM: mark.yang@lge.com
From: mark.yang@lge.com
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>,
	Markus Volk <f_l_k@t-online.de>,
	"mark.yang" <mark.yang@lge.com>
Subject: [PATCH v2 2/2] kernel-module-split: strip and re-sign compressed kernel modules
Date: Tue,  8 Dec 2026 14:53:21 +0900
Message-ID: <20261208055321.811754-2-mark.yang@lge.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208055321.811754-1-mark.yang@lge.com>
References: <20261208055321.811754-1-mark.yang@lge.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 05:53:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252225
Content-Type: text/plain; charset="utf-8"

From: "mark.yang" <mark.yang@lge.com>

Strip compressed kernel modules like uncompressed ones,
and sign them again if CONFIG_MODULE_SIG_ALL is set.

do_package does not strip compressed modules or split out their debug
info and sources, since they are not ELF files.

Module compression is the default on Raspberry Pi. meta-raspberrypi
builds with bcm2711_defconfig and bcm2712_defconfig, and both enable
CONFIG_MODULE_COMPRESS_XZ.

Comment 3 of [YOCTO #12927] asks to take compressed modules into
account in stripping and signing. The fixes for that bug do not
handle them.

To reproduce, build linux-yocto for qemuarm64 with
features/debug/debug-kernel.scc in KERNEL_EXTRA_FEATURES,
SPDX_INCLUDE_COMPILED_SOURCES = "1" and a fragment which enables
CONFIG_MODULE_SIG, CONFIG_MODULE_SIG_ALL, CONFIG_MODULE_COMPRESS and
CONFIG_MODULE_COMPRESS_XZ.

Code which is only built as compressed modules is missing from the
kernel SPDX, since SPDX_INCLUDE_COMPILED_SOURCES filters it on the
debugsources list. scripts/contrib/improve_kernel_cve_report.py then
ignores its CVEs as not-applicable-config.

The kernel module steps of do_package change for compressed modules:

  without CONFIG_MODULE_SIG_ALL
    before  strip (skipped) -> split
    after   decompress -> strip -> compress -> split

  with CONFIG_MODULE_SIG_ALL
    before  strip (skipped) -> re-sign (skipped) -> split
    after   decompress -> strip -> re-sign -> compress -> split

- Only the modules below ${PKGD}${KERNEL_MODULE_INSTALL_PREFIX} are
  decompressed. Each one is compressed again in the format it has in
  ${D}, so a module installed uncompressed stays uncompressed.
- With CONFIG_MODULE_SIG_ALL, compressed modules are re-signed after
  stripping. The skip for them is dropped, as stripping now removes
  their signature.
- Kernels before 6.12 are handled the same way.
- modules_sign gets empty compression options, so that it only signs.
  Otherwise it compresses each module in the format of the kernel
  config, not in the format the module has in ${D}.

This is a behaviour change for every kernel which compresses its
modules. Their debug files now go to the -dbg packages, and with debug
info, their sources go to the -src packages. Recipes without compressed
modules are packaged as before.

Signed-off-by: mark.yang <mark.yang@lge.com>
---
v2:
- rebased on 1/2
- compress each module again in the format of its matching file in
  ${D}, as Bruce suggested
- limit both finds to ${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}
- note which kernel version the compression options come from
- list every kernel option the reproducer needs

 .../kernel-module-split.bbclass               | 55 ++++++++++++++-----
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/meta/classes-recipe/kernel-module-split.bbclass b/meta/classes-recipe/kernel-module-split.bbclass
index d4e06c8ccb..9c8d0da851 100644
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
@@ -49,6 +53,15 @@ KERNEL_MODULE_PROVIDE_VIRTUAL ?= "1"
 
 MODULES_MODULE_SYMVERS_LOCATION ?= ""
 
+# A compressed module is not an ELF file and package stripping skips it.
+pre_strip_kernel_modules_decompress(){
+    modlib="${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}"
+    [ -d "$modlib" ] || return 0
+    find "$modlib" -type f -name '*.ko.gz' -exec gzip -d -f {} +
+    find "$modlib" -type f -name '*.ko.xz' -exec xz -d -f {} +
+    find "$modlib" -type f -name '*.ko.zst' -exec zstd -d --rm -f -q {} +
+}
+
 # This function supports both in-tree and out-of-tree modules.
 post_strip_kernel_modules_signing(){
     # Read .config values to determine if module auto-signing is enabled
@@ -56,29 +69,43 @@ post_strip_kernel_modules_signing(){
     is_module_sig="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG)"
     is_module_sig_all="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG_ALL)"
 
-    # Compressed modules are not ELF files, so package stripping leaves them
-    # untouched and the signature made during modules_install is still valid.
-    # Re-signing them is not only unnecessary but fails: the install targets
-    # carry the compression suffix, and the uncompressed module their rule
-    # depends on does not exist below ${PKGD}.
-    modlib="${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}"
-    compressed=""
-    if [ -d "$modlib" ]; then
-        compressed="$(find "$modlib" -type f \( -name '*.ko.gz' -o -name '*.ko.xz' -o -name '*.ko.zst' \) -print -quit)"
-    fi
-    if [ "$is_modules" = "y" ] && [ "$is_module_sig" = "y" ] && [ "$is_module_sig_all" = "y" ] && [ -z "$compressed" ]; then
+    if [ "$is_modules" = "y" ] && [ "$is_module_sig" = "y" ] && [ "$is_module_sig_all" = "y" ]; then
         # Sign modules under ${PKGD}, with M= if out-of-tree module.
         # Out-of-tree module Makefiles invoke the kernel Makefile by appending M= (the module directory) to MAKEFLAGS.
         # However, they usually do not provide a modules_sign target. Therefore, the kernel modules_sign target has to
         # be invoked manually after retrieving M= variable from package source code Makefile.
+        #
+        # modules_sign compresses each module it signs when the kernel
+        # compresses its modules. Clear the compression options so that it
+        # only signs.
         oe_runmake \
             -C ${KBUILD_OUTPUT}  \
+            CONFIG_MODULE_COMPRESS_GZIP= CONFIG_MODULE_COMPRESS_XZ= CONFIG_MODULE_COMPRESS_ZSTD= \
             MODLIB=${PKGD}${KERNEL_MODULE_INSTALL_PREFIX} \
             ${@'M=${B}/${MODULES_MODULE_SYMVERS_LOCATION}' if not "virtual/kernel" in d.getVar('PROVIDES') else ''} \
             modules_sign
     fi
 }
 
+# Compress each module again in the format it has in ${D}. A module
+# which was installed uncompressed has no matching compressed file in
+# ${D}, so it stays uncompressed.
+#
+# The options are those of scripts/Makefile.modinst in Linux 7.2.
+post_strip_kernel_modules_compress(){
+    cd ${PKGD}
+    [ -d ".${KERNEL_MODULE_INSTALL_PREFIX}" ] || return 0
+    find ".${KERNEL_MODULE_INSTALL_PREFIX}" -type f -name '*.ko' | while read -r module; do
+        if [ -f "${D}/$module.gz" ]; then
+            gzip -n -f "$module"
+        elif [ -f "${D}/$module.xz" ]; then
+            xz --check=crc32 --lzma2=dict=1MiB -f "$module"
+        elif [ -f "${D}/$module.zst" ]; then
+            zstd --rm -f -q "$module"
+        fi
+    done
+}
+
 python split_kernel_module_packages () {
     import re
 
