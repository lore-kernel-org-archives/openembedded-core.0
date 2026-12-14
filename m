Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77570.1797261745165310814
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=VANLBcbw;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2529448f8f.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261744; x=1797866544; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hVbrudTkljjv4jqksF8UIiy5018nNqxtgpkY25YtqfQ=;
        b=VANLBcbwvz9fBbMx6CBnSTKIMVHxS3dBXCmfDLWU0tgs3Wgd49BdPDsZVFU602N2SQ
         HRj+MDC+O+4Ziyi+3GLKAZie3BrlnnSGjBeynGe1GlmOzOX3nwllsCkfkc96fIeh1BI1
         YpB97/VWeQsZ0U7SOdcJomAOKrZ/OlSi7l63E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261744; x=1797866544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hVbrudTkljjv4jqksF8UIiy5018nNqxtgpkY25YtqfQ=;
        b=CDkHVTwH4thF5Wru9ofhRih29FvXq7JONVuX0x7SsGPdauP9oFE+NKLUJlFC/rSaDg
         bt5CPzEgCVn9gcI8QwUksa358fi0R1IfzgCp0gB4n3ECne7IWScvBSybABT8u4QzMFCe
         NlxchU/Ip4VxRxESU/0aTzj9b9JLPhCHqAXM0QyquRxhtzhMJHRQm2hcGWfR0loul1Oq
         7aV9jplqjv70HxHnNlUEVTIHoxaxahudITiZ6Q/zZ8kZRMawGR3oz7ChbWDY4DxusNL9
         FkoghIEOde8XEBubkT/uFV2vB2uzgKfiovC1uVXVgcxiF6b+ircy0C2IxCX6CjpJqI9+
         DR3Q==
X-Gm-Message-State: APuU4Z9qf+JJyjagU3CSQRfiHGsawOrmo84Fr+T/XNPxxNWBcglXVc8x
	oUn3VbvCGentonCb1IC0EvbsIw1CrIKenA7mLlvdn6nGDfLi3jUNk5+u/71hcrG2w++aOKCmClU
	ShZpI76U=
X-Gm-Gg: AZFdTZeO2uDQeRpb30iXwNjnTaSF+hwM9JeZMLkXe0awtXbp1AcKgmIw5Jyw2CgLSZS
	pt5ersQ3qRX8mWXpVPV9pF4UgfccRA8KM7XuNPmbuakROv9Sivwlc8XCAjkXs/ucuSI+bjLK951
	eCR1yiPx2REo4Ud3A6JCPZ229gDo+sSfu4V38ey+uXoRsdcuoJoOXYcJIsIoD8XvCHob3IEwAsU
	9XFYodNw45nBunIoFNcvquRUt0ckQ0bnVHw2cBhNcKJ89wN+mfNBxs+sxXXjicC8CUBkbZmv2La
	8Sg5ngCLu1CeAkmnymFwLjgG2b6yEfcVYJi8vnPFFM3j77ZDHBSHDQvWxgZgiNvcYU0vBE4r4Wv
	MBroveRCrCx7ucIKczX1+bRUKgdfF/AYVJlNQW7k/kscqQYJmsvXWNaMmRvcElf9NNzHRL8qarv
	L8KFmHIRyF3Oou+1J0fSpn5sfY8D9YONglUqs+uoxpxNpQr8kycI3AP1USUk/Mv9Ch7FY7mOEp0
	EOnbv008l6qRjPvG4wHHgsVLHOAdODBOYCyMVj4gbK9WkTyHZcu9i9X56yrV5DW2bY0xfP9VcYf
	03C6WWSi9ce5hQSr4MHfsWhbXSuTKD22GKjIspDf5KK2tOlW0C7kCEFWvA==
X-Received: by 2002:a05:600c:468a:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bc368748b5mr124160705e9.11.1797261743247;
        Mon, 14 Dec 2026 07:22:23 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.22
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:22 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 19/26] kernel: Use getBool() for INITRAMFS_IMAGE_BUNDLE
Date: Mon, 14 Dec 2026 15:21:50 +0000
Message-ID: <20261214152157.592491-19-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252832
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

The fitimage selftests set True and interpret the bitbake -e output with
bb.utils.to_boolean().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/image_types_wic.bbclass   |  6 ++--
 meta/classes-recipe/kernel-fit-image.bbclass  |  8 ++---
 meta/classes-recipe/kernel-uboot.bbclass      |  2 +-
 meta/classes-recipe/kernel.bbclass            |  8 ++---
 meta/classes-recipe/qemuboot.bbclass          |  6 ++--
 .../default/local.conf.sample.extended        |  2 +-
 meta/lib/oeqa/selftest/cases/fitimage.py      | 36 +++++++++----------
 7 files changed, 34 insertions(+), 34 deletions(-)

diff --git a/meta/classes-recipe/image_types_wic.bbclass b/meta/classes-recipe/image_types_wic.bbclass
index cc7cf69edb7..bc460fb10d1 100644
--- a/meta/classes-recipe/image_types_wic.bbclass
+++ b/meta/classes-recipe/image_types_wic.bbclass
@@ -42,7 +42,7 @@ WICVARS ?= "\
 	TARGET_SYS \
 "
 
-inherit_defer ${@bb.utils.contains('INITRAMFS_IMAGE_BUNDLE', '1', 'kernel-artifact-names', '', d)}
+inherit_defer ${@'kernel-artifact-names' if d.getBool('INITRAMFS_IMAGE_BUNDLE') else ''}
 
 WKS_FILE ??= "${IMAGE_BASENAME}.${MACHINE}.wks"
 WKS_FILES ?= "${WKS_FILE} ${IMAGE_BASENAME}.wks"
@@ -192,11 +192,11 @@ python () {
                 bb.build.addtask('do_write_wks_template', 'do_image_wic', 'do_image', d)
         bb.build.addtask('do_image_wic', 'do_image_complete', None, d)
 
-        # If the INITRAMFS_IMAGE is set and the INITRAMFS_IMAGE_BUNDLE is set to 1, the initramfs
+        # If the INITRAMFS_IMAGE is set and the INITRAMFS_IMAGE_BUNDLE is set to True, the initramfs
         # image is expected to be built as part of the kernel. Otherwise, the standalone image
         # must be requestd to be in the deployed artifacts for the wic image to be built.
         initramfs_image = d.getVar('INITRAMFS_IMAGE')
-        if initramfs_image and not bb.utils.to_boolean(d.getVar('INITRAMFS_IMAGE_BUNDLE')):
+        if initramfs_image and not d.getBool('INITRAMFS_IMAGE_BUNDLE'):
             initramfs_multiconfig = d.getVar('INITRAMFS_MULTICONFIG')
             if initramfs_multiconfig:
                 d.appendVarFlag('do_image_wic', 'mcdepends', ' mc:%s:%s:%s:do_image_complete' %
diff --git a/meta/classes-recipe/kernel-fit-image.bbclass b/meta/classes-recipe/kernel-fit-image.bbclass
index c88621d0f7a..10fde6c66f3 100644
--- a/meta/classes-recipe/kernel-fit-image.bbclass
+++ b/meta/classes-recipe/kernel-fit-image.bbclass
@@ -17,7 +17,7 @@ DEPENDS += "\
 
 python () {
     image = d.getVar('INITRAMFS_IMAGE')
-    if image and d.getVar('INITRAMFS_IMAGE_BUNDLE') != '1':
+    if image and not d.getBool('INITRAMFS_IMAGE_BUNDLE'):
         if d.getVar('INITRAMFS_MULTICONFIG'):
             mc = d.getVar('BB_CURRENT_MC')
             d.appendVarFlag('do_compile', 'mcdepends', ' mc:' + mc + ':${INITRAMFS_MULTICONFIG}:${INITRAMFS_IMAGE}:do_image_complete')
@@ -144,7 +144,7 @@ python do_compile() {
 
     # Prepare a ramdisk section.
     initramfs_image = d.getVar('INITRAMFS_IMAGE')
-    if initramfs_image and d.getVar("INITRAMFS_IMAGE_BUNDLE") != '1':
+    if initramfs_image and not d.getBool("INITRAMFS_IMAGE_BUNDLE"):
         # Find and use the first initramfs image archive type we find
         found = False
         for img in d.getVar("FIT_SUPPORTED_INITRAMFS_FSTYPES").split():
@@ -233,7 +233,7 @@ do_deploy() {
     install -m 0644 "${B}/fitImage" "$deploy_dir/fitImage"
     install -m 0644 "${B}/fit-image.its" "$deploy_dir/fit-image.its"
 
-    if [ "${INITRAMFS_IMAGE_BUNDLE}" != "1" ]; then
+    if [ "${@d.getBool('INITRAMFS_IMAGE_BUNDLE')}" != "True" ]; then
         ln -snf fit-image.its "$deploy_dir/fitImage-its-${KERNEL_FIT_NAME}.its"
         if [ -n "${KERNEL_FIT_LINK_NAME}" ] ; then
             ln -snf fit-image.its "$deploy_dir/fitImage-its-${KERNEL_FIT_LINK_NAME}"
@@ -246,7 +246,7 @@ do_deploy() {
             ln -snf fit-image.its "$deploy_dir/fitImage-its-${INITRAMFS_IMAGE_NAME}-${KERNEL_FIT_LINK_NAME}"
         fi
 
-        if [ "${INITRAMFS_IMAGE_BUNDLE}" != "1" ]; then
+        if [ "${@d.getBool('INITRAMFS_IMAGE_BUNDLE')}" != "True" ]; then
             ln -snf fitImage "$deploy_dir/fitImage-${INITRAMFS_IMAGE_NAME}-${KERNEL_FIT_NAME}${KERNEL_FIT_BIN_EXT}"
             if [ -n "${KERNEL_FIT_LINK_NAME}" ] ; then
                 ln -snf fitImage "$deploy_dir/fitImage-${INITRAMFS_IMAGE_NAME}-${KERNEL_FIT_LINK_NAME}"
diff --git a/meta/classes-recipe/kernel-uboot.bbclass b/meta/classes-recipe/kernel-uboot.bbclass
index fa28be17154..a9c4f79b785 100644
--- a/meta/classes-recipe/kernel-uboot.bbclass
+++ b/meta/classes-recipe/kernel-uboot.bbclass
@@ -32,7 +32,7 @@ uboot_prep_kimage() {
 		# Use vmlinux.initramfs for $linux_bin when INITRAMFS_IMAGE_BUNDLE set
 		# As per the implementation in kernel.bbclass.
 		# See do_bundle_initramfs function
-		if [ "${INITRAMFS_IMAGE_BUNDLE}" = "1" ] && [ -e vmlinux.initramfs ]; then
+		if [ "${@d.getBool('INITRAMFS_IMAGE_BUNDLE')}" = "True" ] && [ -e vmlinux.initramfs ]; then
 			vmlinux_path="vmlinux.initramfs"
 		fi
 		linux_comp="${FIT_KERNEL_COMP_ALG}"
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 44223a4712f..052a97018e1 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -45,7 +45,7 @@ INHIBIT_DEFAULT_DEPS = "1"
 KERNEL_IMAGETYPE ?= "zImage"
 INITRAMFS_IMAGE ?= ""
 INITRAMFS_TASK ?= ""
-INITRAMFS_IMAGE_BUNDLE ?= ""
+INITRAMFS_IMAGE_BUNDLE ?= False
 INITRAMFS_DEPLOY_DIR_IMAGE ?= "${DEPLOY_DIR_IMAGE}"
 INITRAMFS_MULTICONFIG ?= ""
 
@@ -152,7 +152,7 @@ set -e
 """ % (type, type, type))
 
 
-    if d.getVar('INITRAMFS_IMAGE') and bb.utils.to_boolean(d.getVar('INITRAMFS_IMAGE_BUNDLE')):
+    if d.getVar('INITRAMFS_IMAGE') and d.getBool('INITRAMFS_IMAGE_BUNDLE'):
         if d.getVar('INITRAMFS_MULTICONFIG'):
             d.appendVarFlag('do_bundle_initramfs', 'mcdepends', ' mc:${BB_CURRENT_MC}:${INITRAMFS_MULTICONFIG}:${INITRAMFS_IMAGE}:do_image_complete')
         else:
@@ -471,7 +471,7 @@ kernel_do_install() {
 	# bundle_initramfs runs after do_install before do_deploy. do_deploy does what's needed therefore.
 	#
 	for imageType in ${KERNEL_IMAGETYPES} ; do
-		if [ "${INITRAMFS_IMAGE_BUNDLE}" != "1" ] ; then
+		if [ "${@d.getBool('INITRAMFS_IMAGE_BUNDLE')}" != "True" ] ; then
 			install -m 0644 ${KERNEL_OUTPUT_DIR}/$imageType ${D}/${KERNEL_IMAGEDEST}/$imageType-${KERNEL_VERSION}
 		fi
 	done
@@ -824,7 +824,7 @@ kernel_do_deploy() {
 		fi
 	fi
 
-	if [ ! -z "${INITRAMFS_IMAGE}" -a x"${INITRAMFS_IMAGE_BUNDLE}" = x1 ]; then
+	if [ ! -z "${INITRAMFS_IMAGE}" -a "${@d.getBool('INITRAMFS_IMAGE_BUNDLE')}" = "True" ]; then
 		for imageType in ${KERNEL_IMAGETYPES} ; do
 			initramfsBaseName=$imageType-${INITRAMFS_NAME}
 			install -m 0644 ${KERNEL_OUTPUT_DIR}/$imageType.initramfs $deployDir/$initramfsBaseName${KERNEL_IMAGE_BIN_EXT}
diff --git a/meta/classes-recipe/qemuboot.bbclass b/meta/classes-recipe/qemuboot.bbclass
index 72cad65adbc..53cd1bb1027 100644
--- a/meta/classes-recipe/qemuboot.bbclass
+++ b/meta/classes-recipe/qemuboot.bbclass
@@ -13,7 +13,7 @@
 # QB_OPT_APPEND: options to append to qemu, e.g., "-device usb-mouse"
 #
 # QB_DEFAULT_KERNEL: default kernel to boot, e.g., "bzImage"
-#                                            e.g., "bzImage-initramfs-qemux86-64.bin" if INITRAMFS_IMAGE_BUNDLE is set to 1.
+#                                            e.g., "bzImage-initramfs-qemux86-64.bin" if INITRAMFS_IMAGE_BUNDLE is set to True.
 #
 # QB_DEFAULT_FSTYPE: default FSTYPE to boot, e.g., "ext4"
 #
@@ -96,7 +96,7 @@
 QB_MEM ?= "-m 256"
 QB_SMP ?= ""
 QB_SERIAL_OPT ?= "-serial mon:stdio -serial null"
-QB_DEFAULT_KERNEL ?= "${@bb.utils.contains("INITRAMFS_IMAGE_BUNDLE", "1", "${KERNEL_IMAGETYPE}-${INITRAMFS_LINK_NAME}.bin", "${KERNEL_IMAGETYPE}", d)}"
+QB_DEFAULT_KERNEL ?= "${@'${KERNEL_IMAGETYPE}-${INITRAMFS_LINK_NAME}.bin' if d.getBool('INITRAMFS_IMAGE_BUNDLE') else '${KERNEL_IMAGETYPE}'}"
 QB_DEFAULT_FSTYPE ?= "ext4.zst"
 QB_RNG ?= "-object rng-random,filename=/dev/urandom,id=rng0 -device virtio-rng-pci,rng=rng0"
 QB_OPT_APPEND ?= ""
@@ -128,7 +128,7 @@ inherit image-artifact-names
 
 # Create qemuboot.conf
 addtask do_write_qemuboot_conf after do_image before do_image_complete
-do_write_qemuboot_conf[depends] += "${@ '' if bb.utils.to_boolean(d.getVar('INITRAMFS_IMAGE_BUNDLE')) else (d.getVar('KERNEL_DEPLOY_DEPEND') or '')}"
+do_write_qemuboot_conf[depends] += "${@ '' if d.getBool('INITRAMFS_IMAGE_BUNDLE') else (d.getVar('KERNEL_DEPLOY_DEPEND') or '')}"
 
 def qemuboot_vars(d):
     build_vars = ['MACHINE', 'TUNE_ARCH', 'DEPLOY_DIR_IMAGE',
diff --git a/meta/conf/templates/default/local.conf.sample.extended b/meta/conf/templates/default/local.conf.sample.extended
index 4ae5a4b0d25..ab3d114b170 100644
--- a/meta/conf/templates/default/local.conf.sample.extended
+++ b/meta/conf/templates/default/local.conf.sample.extended
@@ -324,7 +324,7 @@
 #       INITRAMFS_IMAGE_BUNDLE can only be set in a conf file.
 #
 #INITRAMFS_IMAGE = "core-image-minimal-initramfs"
-#INITRAMFS_IMAGE_BUNDLE = "1"
+#INITRAMFS_IMAGE_BUNDLE = True
 
 #
 # IPK Hierarchical feed
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index 86f2702e972..8cf930a4609 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -761,20 +761,20 @@ class KernelFitImageBase(FitImageTestCase):
         # Find the right its file and the final fitImage and check if both files are available
         deploy_dir_image = bb_vars['DEPLOY_DIR_IMAGE']
         initramfs_image = bb_vars['INITRAMFS_IMAGE']
-        initramfs_image_bundle = bb_vars['INITRAMFS_IMAGE_BUNDLE']
+        initramfs_image_bundle = bb.utils.to_boolean(bb_vars['INITRAMFS_IMAGE_BUNDLE'])
         initramfs_image_name = bb_vars['INITRAMFS_IMAGE_NAME']
         kernel_fit_link_name = bb_vars['KERNEL_FIT_LINK_NAME']
-        if not initramfs_image and initramfs_image_bundle != "1":
+        if not initramfs_image and not initramfs_image_bundle:
             fitimage_its_name = "fitImage-its-%s" % kernel_fit_link_name
             fitimage_name = "fitImage"
-        elif initramfs_image and initramfs_image_bundle != "1":
+        elif initramfs_image and not initramfs_image_bundle:
             fitimage_its_name = "fitImage-its-%s-%s" % (initramfs_image_name, kernel_fit_link_name)
             fitimage_name = "fitImage-%s-%s" % (initramfs_image_name, kernel_fit_link_name)
-        elif initramfs_image and initramfs_image_bundle == "1":
+        elif initramfs_image and initramfs_image_bundle:
             fitimage_its_name = "fitImage-its-%s-%s" % (initramfs_image_name, kernel_fit_link_name)
             fitimage_name = "fitImage"  # or fitImage-${KERNEL_IMAGE_LINK_NAME}${KERNEL_IMAGE_BIN_EXT}
         else:
-            self.fail('Invalid configuration: INITRAMFS_IMAGE_BUNDLE = "1" and not INITRAMFS_IMAGE')
+            self.fail('Invalid configuration: INITRAMFS_IMAGE_BUNDLE = True and not INITRAMFS_IMAGE')
         kernel_deploysubdir = bb_vars['KERNEL_DEPLOYSUBDIR']
         if kernel_deploysubdir:
             fitimage_its_path = os.path.realpath(os.path.join(deploy_dir_image, kernel_deploysubdir, fitimage_its_name))
@@ -808,7 +808,7 @@ class KernelFitImageBase(FitImageTestCase):
         fit_sign_individual = bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL'])
         fit_uboot_env = bb_vars['FIT_UBOOT_ENV']
         initramfs_image = bb_vars['INITRAMFS_IMAGE']
-        initramfs_image_bundle = bb_vars['INITRAMFS_IMAGE_BUNDLE']
+        initramfs_image_bundle = bb.utils.to_boolean(bb_vars['INITRAMFS_IMAGE_BUNDLE'])
         loadables = FitImageTestCase._get_loadables(bb_vars)
         uboot_sign_enable = bb.utils.to_boolean(bb_vars.get('FIT_KERNEL_SIGN_ENABLE'))
 
@@ -833,7 +833,7 @@ class KernelFitImageBase(FitImageTestCase):
         else:
             not_images.append('setup-1')
 
-        if initramfs_image and initramfs_image_bundle != "1":
+        if initramfs_image and not initramfs_image_bundle:
             images.append('ramdisk-1')
         else:
             not_images.append('ramdisk-1')
@@ -910,7 +910,7 @@ class KernelFitImageBase(FitImageTestCase):
 
     def _get_req_its_fields(self, bb_vars):
         initramfs_image = bb_vars['INITRAMFS_IMAGE']
-        initramfs_image_bundle = bb_vars['INITRAMFS_IMAGE_BUNDLE']
+        initramfs_image_bundle = bb.utils.to_boolean(bb_vars['INITRAMFS_IMAGE_BUNDLE'])
         uboot_rd_loadaddress = bb_vars.get('UBOOT_RD_LOADADDRESS')
         uboot_rd_entrypoint = bb_vars.get('UBOOT_RD_ENTRYPOINT')
 
@@ -925,7 +925,7 @@ class KernelFitImageBase(FitImageTestCase):
             'load = <' + str(bb_vars['UBOOT_LOADADDRESS']) + '>;',
             'entry = <' + str(bb_vars['UBOOT_ENTRYPOINT']) + '>;',
         ]
-        if initramfs_image and initramfs_image_bundle != "1":
+        if initramfs_image and not initramfs_image_bundle:
             its_field_check.append('type = "ramdisk";')
             if uboot_rd_loadaddress:
                 its_field_check.append("load = <%s>;" % uboot_rd_loadaddress)
@@ -950,11 +950,11 @@ class KernelFitImageBase(FitImageTestCase):
                 # Works only for tests were the symlink is with -alias suffix
                 its_field_check.append('fdt = "fdt-%s";' % dtb.replace('-alias', ''))
 
-            if initramfs_image and initramfs_image_bundle != "1":
+            if initramfs_image and not initramfs_image_bundle:
                 its_field_check.append('ramdisk = "ramdisk-1";')
         else:
             its_field_check.append('kernel = "kernel-1";')
-            if initramfs_image and initramfs_image_bundle != "1":
+            if initramfs_image and not initramfs_image_bundle:
                 its_field_check.append('ramdisk = "ramdisk-1";')
 
         return its_field_check
@@ -967,7 +967,7 @@ class KernelFitImageBase(FitImageTestCase):
         dtb_files, _ = FitImageTestCase._get_dtb_files(bb_vars)
         if dtb_files:
             sign_images += ', "fdt"'
-        if bb_vars['INITRAMFS_IMAGE'] and bb_vars['INITRAMFS_IMAGE_BUNDLE'] != "1":
+        if bb_vars['INITRAMFS_IMAGE'] and not bb.utils.to_boolean(bb_vars['INITRAMFS_IMAGE_BUNDLE']):
             sign_images += ', "ramdisk"'
         if bb_vars['FIT_UBOOT_ENV']:
             sign_images += ', "script"'
@@ -998,7 +998,7 @@ class KernelFitImageBase(FitImageTestCase):
         fit_sign_individual = bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL'])
         fit_uboot_env = bb_vars['FIT_UBOOT_ENV']
         initramfs_image = bb_vars['INITRAMFS_IMAGE']
-        initramfs_image_bundle = bb_vars['INITRAMFS_IMAGE_BUNDLE']
+        initramfs_image_bundle = bb.utils.to_boolean(bb_vars['INITRAMFS_IMAGE_BUNDLE'])
         loadables = FitImageTestCase._get_loadables(bb_vars)
         uboot_sign_enable = bb.utils.to_boolean(bb_vars['FIT_KERNEL_SIGN_ENABLE'])
         uboot_sign_img_keyname = bb_vars['FIT_KERNEL_SIGN_IMG_KEYNAME']
@@ -1024,7 +1024,7 @@ class KernelFitImageBase(FitImageTestCase):
         if bb_vars.get('KERNEL_SETUP_BIN'):
             req_sections['setup-1'] = { "Type": "x86 setup.bin" }
         # Add the initramfs
-        if initramfs_image and initramfs_image_bundle != "1":
+        if initramfs_image and not initramfs_image_bundle:
             req_sections['ramdisk-1'] = {
                 "Type": "RAMDisk Image",
                 "Load Address": bb_vars['UBOOT_RD_LOADADDRESS'],
@@ -1054,7 +1054,7 @@ class KernelFitImageBase(FitImageTestCase):
                         "Kernel": "kernel-1",
                         "FDT": 'fdt-' + real_dtb,
                     }
-                if initramfs_image and initramfs_image_bundle != "1":
+                if initramfs_image and not initramfs_image_bundle:
                     req_sections[conf_name]['Init Ramdisk'] = "ramdisk-1"
                 if loadables:
                     req_sections[conf_name]['Loadables'] = ",".join(loadables)
@@ -1063,7 +1063,7 @@ class KernelFitImageBase(FitImageTestCase):
             req_sections[conf_name] = {
                 "Kernel": "kernel-1"
             }
-            if initramfs_image and initramfs_image_bundle != "1":
+            if initramfs_image and not initramfs_image_bundle:
                 req_sections[conf_name]['Init Ramdisk'] = "ramdisk-1"
             if loadables:
                 req_sections[conf_name]['Loadables'] = ",".join(loadables)
@@ -1436,7 +1436,7 @@ FIT_HASH_ALG = "sha256"
 
         machine = self._get_machine_or_skip()
         config = """
-INITRAMFS_IMAGE_BUNDLE = "1"
+INITRAMFS_IMAGE_BUNDLE = True
 INITRAMFS_IMAGE = "core-image-minimal-initramfs"
 INITRAMFS_SCRIPTS = ""
 UBOOT_SIGN_ENABLE = True
@@ -1592,7 +1592,7 @@ class FitImagePyTests(KernelFitImageBase):
         if bb_vars.get('KERNEL_SETUP_BIN'):
             root_node.fitimage_emit_section_setup("setup-1", bb_vars['KERNEL_SETUP_BIN'])
 
-        if bb_vars.get('INITRAMFS_IMAGE') and bb_vars.get("INITRAMFS_IMAGE_BUNDLE") != "1":
+        if bb_vars.get('INITRAMFS_IMAGE') and not bb.utils.to_boolean(bb_vars.get("INITRAMFS_IMAGE_BUNDLE")):
             root_node.fitimage_emit_section_ramdisk("ramdisk-1", "a-dir/a-initramfs-1",
                 "core-image-minimal-initramfs",
                 bb_vars.get("UBOOT_RD_LOADADDRESS"), bb_vars.get("UBOOT_RD_ENTRYPOINT"))
