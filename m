Received: from lgeamrelo13.lge.com (lgeamrelo13.lge.com [156.147.23.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6479.1796709208116927575
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 21:53:28 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: lge.com, ip: 156.147.23.53, mailfrom: mark.yang@lge.com)
Received: from unknown (HELO lgeamrelo02.lge.com) (156.147.1.126)
	by 156.147.23.53 with ESMTP; 8 Dec 2026 14:53:25 +0900
X-Original-SENDERIP: 156.147.1.126
X-Original-MAILFROM: mark.yang@lge.com
Received: from unknown (HELO markyang..) (10.177.122.207)
	by 156.147.1.126 with ESMTP; 8 Dec 2026 14:53:25 +0900
X-Original-SENDERIP: 10.177.122.207
X-Original-MAILFROM: mark.yang@lge.com
From: mark.yang@lge.com
To: openembedded-core@lists.openembedded.org
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>,
	Markus Volk <f_l_k@t-online.de>,
	"mark.yang" <mark.yang@lge.com>
Subject: [PATCH v2 1/2] kernel-module-split: fix re-signing of compressed modules before 6.12
Date: Tue,  8 Dec 2026 14:53:20 +0900
Message-ID: <20261208055321.811754-1-mark.yang@lge.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 05:53:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252224
Content-Type: text/plain; charset="utf-8"

From: "mark.yang" <mark.yang@lge.com>

Skip re-signing when there are compressed modules below ${PKGD},
instead of when CONFIG_MODULE_COMPRESS_ALL is set.

do_package still fails on kernels before 6.12. 3483d029346c
("kernel-module-split: don't re-sign compressed kernel modules") tests
CONFIG_MODULE_COMPRESS_ALL, which they do not have. They compress
their modules as soon as a compression format is selected.

To reproduce, build a 6.6 kernel (linux-yocto_6.6.bb from scarthgap)
for qemuarm64 with a fragment which enables CONFIG_MODULE_SIG,
CONFIG_MODULE_SIG_ALL and CONFIG_MODULE_COMPRESS_XZ. do_package fails.

Suggested-by: Bruce Ashfield <bruce.ashfield@gmail.com>
Signed-off-by: mark.yang <mark.yang@lge.com>
---
v2: new patch, split out of v1 as Bruce suggested

 meta/classes-recipe/kernel-module-split.bbclass | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/meta/classes-recipe/kernel-module-split.bbclass b/meta/classes-recipe/kernel-module-split.bbclass
index b10e9315ba..d4e06c8ccb 100644
--- a/meta/classes-recipe/kernel-module-split.bbclass
+++ b/meta/classes-recipe/kernel-module-split.bbclass
@@ -55,15 +55,18 @@ post_strip_kernel_modules_signing(){
     is_modules="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULES)"
     is_module_sig="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG)"
     is_module_sig_all="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG_ALL)"
-    is_module_compress_all="$(${STAGING_KERNEL_DIR}/scripts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_COMPRESS_ALL)"
 
     # Compressed modules are not ELF files, so package stripping leaves them
     # untouched and the signature made during modules_install is still valid.
-    # Re-signing them is not only unnecessary but fails: with
-    # CONFIG_MODULE_COMPRESS_ALL the install targets carry the compression
-    # suffix, and the uncompressed module their rule depends on does not
-    # exist below ${PKGD}.
-    if [ "$is_modules" = "y" ] && [ "$is_module_sig" = "y" ] && [ "$is_module_sig_all" = "y" ] && [ "$is_module_compress_all" != "y" ]; then
+    # Re-signing them is not only unnecessary but fails: the install targets
+    # carry the compression suffix, and the uncompressed module their rule
+    # depends on does not exist below ${PKGD}.
+    modlib="${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}"
+    compressed=""
+    if [ -d "$modlib" ]; then
+        compressed="$(find "$modlib" -type f \( -name '*.ko.gz' -o -name '*.ko.xz' -o -name '*.ko.zst' \) -print -quit)"
+    fi
+    if [ "$is_modules" = "y" ] && [ "$is_module_sig" = "y" ] && [ "$is_module_sig_all" = "y" ] && [ -z "$compressed" ]; then
         # Sign modules under ${PKGD}, with M= if out-of-tree module.
         # Out-of-tree module Makefiles invoke the kernel Makefile by appending M= (the module directory) to MAKEFLAGS.
         # However, they usually do not provide a modules_sign target. Therefore, the kernel modules_sign target has to
