Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77569.1797261743617090690
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=SaxpFGMr;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc36889656so16238895e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261742; x=1797866542; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XlcyMLNeOtZP4XL1JOrursfA1+GnymFFv1RvjKR+w+U=;
        b=SaxpFGMrbIydmgm0l0JSu+9lmH/QyfCYpBO+hqBT+ilyGJkbY6Kx+7F0gLeDCAOoDH
         QopAV3nRUE2bZjNAyiQ+jc8Q04prcftxKgfp+utSmK7FN6oGyIzMm1uRVb1AHypy6b1Z
         6T0HtoN0z6ZSAFwQAaqmb6J/O9TaNvwrxIGRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261742; x=1797866542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XlcyMLNeOtZP4XL1JOrursfA1+GnymFFv1RvjKR+w+U=;
        b=YpH2TiYsgrTOC3Yp1XSvcH0B9mqgVwYt/53qUKGOtJaFItwF3M1EMBE1pNwg/OKWCe
         o+1kNTg5tKecByWbXKZUVjLUPqcjLa1qx8gx+AqB6qhVVy21ct3EgIfE+8h9x9KTdqNj
         zln/T3RUQjvNY5JXyqE+gZjor5NagPgX7exS7ryXMPcwR++8bofaOkMFNHghuIX8rpaK
         YfXjT7CGei1Z5yjswSAHRI85Y5ul/yGa4ae1ajSRaPR7XvJHzoVEGlBipNXBW61aRuhb
         /he1ugqvWGzZWgJ5M18v3zvSjmwsZumSI6374oiVHWYbjXFBd94WF/djNpgqtfDo+q6r
         2hOA==
X-Gm-Message-State: APuU4Z/ek3dzAN9bTci+dprzaKhOsiwEkofZsTKbW+UJ+4cX0nLkeJgL
	n2IFws+m5kSXxC1zwfXEFANRcXo7BVCThEoxelMT7ykJpRvXc639LkGrGM4DyrO44FsGnGeaYUD
	cLV7BV6k=
X-Gm-Gg: AZFdTZdou0lZG75cKz5rrluXX4rlI3LeIM/h1GNChC2TL5KFVAI050Iss5faFUirrTs
	ui3vwHhQ/dQMMgen+CJAFzubiz2dldr9p6DfA2RkJBthbQIdm+8lmK+GkZ30Dys+hZMQwoGWi9A
	P6UXW+wmJO11bnUkfIWrDbUk4lEZkgMhDQFp7yQ1G0x3OboPAnPTGYYxxG0SZ5Y77hHBaljrmF4
	8feTcxjg3qlTsW51739s84ORNbwYavxu0bqyA+gPVOhlN+GXWtMab7FGxtpKXHihztuN1g5z7Tg
	+tGUM98cZhmYfqJ7ElzbOUXvEfMDQWZ4FLtN27qTDR9yuZOysoMqk6pe/7iEMouce8U9IrxQn/H
	aaLhQgmLymWSK7IVARdOxYG1NqlemDxabU7lPaIoi1oQBED1byMjL/VQ8C7LQhQR0UToU+HAyp4
	7P5QFfi6fCZIu6qDxLCDsqIQ35Mi/wUEqlbXXZKV+Ul7/4/uG7gZbteibSnMifQj80CdeXZrpXj
	jU0PWqwnTfqheC/hRfot90dll77/eiY6xYlkR5bjxTpFlgYBTkdAA2NqBhjo+r8sfCTy+RYcKJ/
	kZTgEzDcilgxueAeZ4rWhJS6Op8AMoejcfREwBCJs3Hb2WysTOSOlxlPJxGfoicYqZUFUp18yU9
	luA==
X-Received: by 2002:a05:600c:8a18:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bd848b56ddmr40457975e9.8.1797261741923;
        Mon, 14 Dec 2026 07:22:21 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.20
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:21 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 18/26] uboot-sign/kernel-fit-image: Use getBool() for FIT signing switches
Date: Mon, 14 Dec 2026 15:21:49 +0000
Message-ID: <20261214152157.592491-18-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252831
Content-Type: text/plain; charset="utf-8"

Convert to use boolean values and getBool as the access mechanism.

Switch the fitimage selftests interpret the bitbake -e output with
bb.utils.to_boolean().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/kernel-fit-image.bbclass  |  4 +-
 meta/classes-recipe/uboot-sign.bbclass        | 18 +++---
 meta/conf/image-fitimage.conf                 |  2 +-
 meta/conf/uboot.conf                          |  4 +-
 meta/lib/oeqa/selftest/cases/fitimage.py      | 57 ++++++++++---------
 .../kernel-signing-keys-native.bb             |  6 +-
 6 files changed, 46 insertions(+), 45 deletions(-)

diff --git a/meta/classes-recipe/kernel-fit-image.bbclass b/meta/classes-recipe/kernel-fit-image.bbclass
index 6cfb049b9bd..c88621d0f7a 100644
--- a/meta/classes-recipe/kernel-fit-image.bbclass
+++ b/meta/classes-recipe/kernel-fit-image.bbclass
@@ -74,13 +74,13 @@ python do_compile() {
         d.getVar("FIT_DESC"), d.getVar("FIT_ADDRESS_CELLS"),
         d.getVar('HOST_PREFIX'), oe.kernel.map_uboot_arch(d), d.getVar('FIT_OS'),
         d.getVar("FIT_CONF_PREFIX"),
-        oe.types.boolean(d.getVar('FIT_KERNEL_SIGN_ENABLE')), d.getVar("FIT_KERNEL_SIGN_KEYDIR"),
+        d.getBool('FIT_KERNEL_SIGN_ENABLE'), d.getVar("FIT_KERNEL_SIGN_KEYDIR"),
         d.getVar("UBOOT_MKIMAGE"), d.getVar("UBOOT_MKIMAGE_DTCOPTS"),
         d.getVar('FIT_MKIMAGE_EXTRA_OPTS'),
         d.getVar("UBOOT_MKIMAGE_SIGN"), d.getVar("UBOOT_MKIMAGE_SIGN_ARGS"),
         d.getVar('FIT_HASH_ALG'), d.getVar('FIT_SIGN_ALG'), d.getVar('FIT_PAD_ALG'),
         d.getVar('FIT_KERNEL_SIGN_KEYNAME'),
-        oe.types.boolean(d.getVar('FIT_SIGN_INDIVIDUAL')), d.getVar('FIT_KERNEL_SIGN_IMG_KEYNAME')
+        d.getBool('FIT_SIGN_INDIVIDUAL'), d.getVar('FIT_KERNEL_SIGN_IMG_KEYNAME')
     )
 
     # Prepare a kernel image section.
diff --git a/meta/classes-recipe/uboot-sign.bbclass b/meta/classes-recipe/uboot-sign.bbclass
index 32b076bfbed..0d88394b6e7 100644
--- a/meta/classes-recipe/uboot-sign.bbclass
+++ b/meta/classes-recipe/uboot-sign.bbclass
@@ -12,7 +12,7 @@
 #
 #   UBOOT_SIGN_KEYDIR = "/keys/directory"
 #   UBOOT_SIGN_KEYNAME = "dev" # key name in keydir (eg. "dev.crt")
-#   UBOOT_SIGN_ENABLE = "1"
+#   UBOOT_SIGN_ENABLE = True
 #
 # As verified boot depends on fitImage generation, following is also required:
 #
@@ -178,7 +178,7 @@ DEPENDS:append = " ${@'kernel-signing-keys-native' if d.getVar('FIT_GENERATE_KEY
 
 python() {
     # We need u-boot-tools-native if we're creating a U-Boot fitImage
-    sign = d.getVar('UBOOT_SIGN_ENABLE') == '1'
+    sign = d.getBool('UBOOT_SIGN_ENABLE')
     if d.getVar('UBOOT_FITIMAGE_ENABLE') == '1' or sign:
         d.appendVar('DEPENDS', " u-boot-tools-native dtc-native")
 }
@@ -195,13 +195,13 @@ concat_dtb() {
 		# where the resulting signed fitImage contains both signed
 		# images and signed configurations. This is redundant. In
 		# order to prevent mix-and-match attack, it is sufficient
-		# to sign configurations. The FIT_SIGN_INDIVIDUAL = "1"
+		# to sign configurations. The FIT_SIGN_INDIVIDUAL = True
 		# support is kept to avoid breakage of existing layers, but
-		# it is highly recommended to avoid FIT_SIGN_INDIVIDUAL = "1",
-		# i.e. set FIT_SIGN_INDIVIDUAL = "0" .
+		# it is highly recommended to avoid FIT_SIGN_INDIVIDUAL = True,
+		# i.e. set FIT_SIGN_INDIVIDUAL = False .
 		# Add the public keys of the kernel FIT signing keys to the
 		# U-Boot DTB. Only the certificates (<keyname>.crt) are needed.
-		if [ "${FIT_SIGN_INDIVIDUAL}" = "1" ] ; then
+		if [ "${@d.getBool('FIT_SIGN_INDIVIDUAL')}" = "True" ] ; then
 			${UBOOT_FDT_ADD_PUBKEY} \
 				-a "${FIT_HASH_ALG},${FIT_SIGN_ALG}" \
 				-k "${UBOOT_SIGN_KEYDIR}" \
@@ -728,7 +728,7 @@ uboot_assemble_fitimage_helper() {
 	type="$1"
 	binary="$2"
 
-	if [ "${UBOOT_SIGN_ENABLE}" = "1" ] && [ -n "${UBOOT_DTB_BINARY}" ] ; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "True" ] && [ -n "${UBOOT_DTB_BINARY}" ] ; then
 		concat_dtb "$type" "$binary"
 	fi
 
@@ -772,7 +772,7 @@ addtask uboot_assemble_fitimage before do_install do_deploy after do_compile
 deploy_helper() {
 	type="$1"
 
-	if [ "${UBOOT_SIGN_ENABLE}" = "1" ] && [ -n "${UBOOT_DTB_SIGNED}" ] ; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "True" ] && [ -n "${UBOOT_DTB_SIGNED}" ] ; then
 		deploy_dtb $type
 	fi
 
@@ -820,7 +820,7 @@ do_deploy:prepend() {
 		deploy_helper ""
 	fi
 
-	if [ "${UBOOT_SIGN_ENABLE}" = "1" ] && [ -n "${UBOOT_DTB_BINARY}" ] ; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "True" ] && [ -n "${UBOOT_DTB_BINARY}" ] ; then
 		ln -sf ${UBOOT_DTB_IMAGE} ${DEPLOYDIR}/${UBOOT_DTB_BINARY}
 		ln -sf ${UBOOT_DTB_IMAGE} ${DEPLOYDIR}/${UBOOT_DTB_SYMLINK}
 		ln -sf ${UBOOT_NODTB_IMAGE} ${DEPLOYDIR}/${UBOOT_NODTB_SYMLINK}
diff --git a/meta/conf/image-fitimage.conf b/meta/conf/image-fitimage.conf
index 5414bdcfd5f..5aa99b4238b 100644
--- a/meta/conf/image-fitimage.conf
+++ b/meta/conf/image-fitimage.conf
@@ -30,7 +30,7 @@ FIT_KEY_REQ_ARGS ?= "-batch -new"
 FIT_KEY_SIGN_PKCS ?= "-x509"
 
 # Sign individual images as well
-FIT_SIGN_INDIVIDUAL ?= "0"
+FIT_SIGN_INDIVIDUAL ?= False
 
 # Kernel FIT image signing: these mirror the U-Boot signing variables so that
 # kernel recipes can independently enable/override signing without affecting
diff --git a/meta/conf/uboot.conf b/meta/conf/uboot.conf
index e08a3c46bb5..e255772cabe 100644
--- a/meta/conf/uboot.conf
+++ b/meta/conf/uboot.conf
@@ -16,14 +16,14 @@ UBOOT_MKIMAGE ?= "uboot-mkimage"
 UBOOT_MKIMAGE_SIGN ?= "${UBOOT_MKIMAGE}"
 
 # Signature activation
-UBOOT_SIGN_ENABLE ?= "0"
+UBOOT_SIGN_ENABLE ?= False
 
 # Base name of the key pair used to sign FIT configuration nodes
 # (files: <UBOOT_SIGN_KEYDIR>/<name>.key and .crt).
 UBOOT_SIGN_KEYNAME ?= "fit-conf-key"
 
 # Base name of the key pair used to sign individual image nodes
-# (FIT_SIGN_INDIVIDUAL = "1" only).
+# (FIT_SIGN_INDIVIDUAL = True only).
 UBOOT_SIGN_IMG_KEYNAME ?= "fit-img-key"
 
 # Arguments passed to mkimage for signing
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index e30aa95d445..86f2702e972 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -10,6 +10,7 @@ import shlex
 import logging
 import pprint
 
+import bb.utils
 import oe.fitimage
 
 from bb import BBHandledException
@@ -268,7 +269,7 @@ class FitImageTestCase(OESelftestTestCase):
 
         uboot_sign_keydir = bb_vars['UBOOT_SIGN_KEYDIR']
         sign_keys = [bb_vars['UBOOT_SIGN_KEYNAME']]
-        if bb_vars['FIT_SIGN_INDIVIDUAL'] == "1":
+        if bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL']):
             sign_keys.append(bb_vars['UBOOT_SIGN_IMG_KEYNAME'])
         for sign_key in sign_keys:
             sing_key_path = os.path.join(uboot_sign_keydir, sign_key)
@@ -804,12 +805,12 @@ class KernelFitImageBase(FitImageTestCase):
             ]
         """
         dtb_files, dtb_symlinks = FitImageTestCase._get_dtb_files(bb_vars)
-        fit_sign_individual = bb_vars['FIT_SIGN_INDIVIDUAL']
+        fit_sign_individual = bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL'])
         fit_uboot_env = bb_vars['FIT_UBOOT_ENV']
         initramfs_image = bb_vars['INITRAMFS_IMAGE']
         initramfs_image_bundle = bb_vars['INITRAMFS_IMAGE_BUNDLE']
         loadables = FitImageTestCase._get_loadables(bb_vars)
-        uboot_sign_enable = bb_vars.get('FIT_KERNEL_SIGN_ENABLE')
+        uboot_sign_enable = bb.utils.to_boolean(bb_vars.get('FIT_KERNEL_SIGN_ENABLE'))
 
         # image nodes
         images = ['kernel-1']
@@ -893,10 +894,10 @@ class KernelFitImageBase(FitImageTestCase):
         req_its_paths = []
         for image in images:
             req_its_paths.append(['/', 'images', image, 'hash-1'])
-            if uboot_sign_enable == "1" and fit_sign_individual == "1":
+            if uboot_sign_enable and fit_sign_individual:
                 req_its_paths.append(['/', 'images', image, 'signature-1'])
         for configuration in configurations:
-            if uboot_sign_enable == "1":
+            if uboot_sign_enable:
                 req_its_paths.append(['/', 'configurations', configuration, 'signature-1'])
             else:
                 req_its_paths.append(['/', 'configurations', configuration, 'hash-1'])
@@ -960,7 +961,7 @@ class KernelFitImageBase(FitImageTestCase):
 
     def _get_req_sigvalues_config(self, bb_vars):
         """Generate a dictionary of expected configuration signature nodes"""
-        if bb_vars.get('FIT_KERNEL_SIGN_ENABLE') != "1":
+        if not bb.utils.to_boolean(bb_vars.get('FIT_KERNEL_SIGN_ENABLE')):
             return {}
         sign_images = '"kernel"'
         dtb_files, _ = FitImageTestCase._get_dtb_files(bb_vars)
@@ -981,7 +982,7 @@ class KernelFitImageBase(FitImageTestCase):
 
     def _get_req_sigvalues_image(self, bb_vars):
         """Generate a dictionary of expected image signature nodes"""
-        if bb_vars['FIT_SIGN_INDIVIDUAL'] != "1":
+        if not bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL']):
             return {}
         req_sigvalues_image = {
             'algo': '"%s,%s"' % (bb_vars['FIT_HASH_ALG'], bb_vars['FIT_SIGN_ALG']),
@@ -994,12 +995,12 @@ class KernelFitImageBase(FitImageTestCase):
         dtb_files, dtb_symlinks = FitImageTestCase._get_dtb_files(bb_vars)
         fit_hash_alg = bb_vars['FIT_HASH_ALG']
         fit_sign_alg = bb_vars['FIT_SIGN_ALG']
-        fit_sign_individual = bb_vars['FIT_SIGN_INDIVIDUAL']
+        fit_sign_individual = bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL'])
         fit_uboot_env = bb_vars['FIT_UBOOT_ENV']
         initramfs_image = bb_vars['INITRAMFS_IMAGE']
         initramfs_image_bundle = bb_vars['INITRAMFS_IMAGE_BUNDLE']
         loadables = FitImageTestCase._get_loadables(bb_vars)
-        uboot_sign_enable = bb_vars['FIT_KERNEL_SIGN_ENABLE']
+        uboot_sign_enable = bb.utils.to_boolean(bb_vars['FIT_KERNEL_SIGN_ENABLE'])
         uboot_sign_img_keyname = bb_vars['FIT_KERNEL_SIGN_IMG_KEYNAME']
         uboot_sign_keyname = bb_vars['FIT_KERNEL_SIGN_KEYNAME']
         num_signatures = 0
@@ -1068,12 +1069,12 @@ class KernelFitImageBase(FitImageTestCase):
                 req_sections[conf_name]['Loadables'] = ",".join(loadables)
 
         # Add signing related properties if needed
-        if uboot_sign_enable == "1":
+        if uboot_sign_enable:
             for section in req_sections:
                 if section.startswith(bb_vars['FIT_CONF_PREFIX']):
                     req_sections[section]['Sign algo'] = "%s,%s:%s" % (fit_hash_alg, fit_sign_alg, uboot_sign_keyname)
                     num_signatures += 1
-                elif fit_sign_individual == "1":
+                elif fit_sign_individual:
                     req_sections[section]['Hash algo'] = fit_hash_alg
                     req_sections[section]['Sign algo'] = "%s,%s:%s" % (fit_hash_alg, fit_sign_alg, uboot_sign_img_keyname)
                     num_signatures += 1
@@ -1083,7 +1084,7 @@ class KernelFitImageBase(FitImageTestCase):
 
     def _check_signing(self, bb_vars, sections, req_sections, num_signatures, uboot_tools_bindir, fitimage_path):
         """Verify the signature nodes in the FIT image"""
-        if bb_vars['FIT_KERNEL_SIGN_ENABLE'] == "1":
+        if bb.utils.to_boolean(bb_vars['FIT_KERNEL_SIGN_ENABLE']):
             self.logger.debug("Verifying signatures in the FIT image")
         else:
             self.logger.debug("FIT image is not signed. Signature verification is not needed.")
@@ -1095,7 +1096,7 @@ class KernelFitImageBase(FitImageTestCase):
         uboot_sign_img_keyname = bb_vars['FIT_KERNEL_SIGN_IMG_KEYNAME']
         deploy_dir_image = bb_vars['DEPLOY_DIR_IMAGE']
         kernel_deploysubdir = bb_vars['KERNEL_DEPLOYSUBDIR']
-        fit_sign_individual = bb_vars['FIT_SIGN_INDIVIDUAL']
+        fit_sign_individual = bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL'])
         fit_hash_alg_len = FitImageTestCase.MKIMAGE_HASH_LENGTHS[fit_hash_alg]
         fit_sign_alg_len = FitImageTestCase.MKIMAGE_SIGNATURE_LENGTHS[fit_sign_alg]
         dtb_files, dtb_symlinks = FitImageTestCase._get_dtb_files(bb_vars)
@@ -1108,7 +1109,7 @@ class KernelFitImageBase(FitImageTestCase):
         uboot_dtb_image = bb_vars.get('UBOOT_DTB_IMAGE')
         uboot_dtb_path_default = os.path.join(deploy_dir_image, uboot_dtb_image) if uboot_dtb_image else None
         for section, values in sections.items():
-            # Configuration nodes are always signed with UBOOT_SIGN_KEYNAME (if UBOOT_SIGN_ENABLE = "1")
+            # Configuration nodes are always signed with UBOOT_SIGN_KEYNAME (if UBOOT_SIGN_ENABLE = True)
             if section.startswith(bb_vars['FIT_CONF_PREFIX']):
                 sign_algo = values.get('Sign algo', None)
                 req_sign_algo = "%s,%s:%s" % (fit_hash_alg, fit_sign_alg, uboot_sign_keyname)
@@ -1147,8 +1148,8 @@ class KernelFitImageBase(FitImageTestCase):
                 self.assertEqual(hash_algo, fit_hash_alg)
                 hash_value = values.get('Hash value', None)
                 self.assertEqual(len(hash_value), fit_hash_alg_len, 'Hash value for section %s not expected length' % section)
-                # Optionally, if FIT_SIGN_INDIVIDUAL = 1 also the image nodes have a signature (which is redundant but possible)
-                if fit_sign_individual == "1":
+                # Optionally, if FIT_SIGN_INDIVIDUAL = True also the image nodes have a signature (which is redundant but possible)
+                if fit_sign_individual:
                     sign_algo = values.get('Sign algo', None)
                     req_sign_algo = "%s,%s:%s" % (fit_hash_alg, fit_sign_alg, uboot_sign_img_keyname)
                     self.assertEqual(sign_algo, req_sign_algo, 'Signature algorithm for %s not expected value' % section)
@@ -1297,7 +1298,7 @@ PREFERRED_PROVIDER_virtual/dtb = "test-dtbs-as-ext"
         # Generate a configuration section which gets included into the local.conf file
         config = """
 # Enable creation of fitImage
-UBOOT_SIGN_ENABLE = "1"
+UBOOT_SIGN_ENABLE = True
 UBOOT_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_SIGN_KEYNAME = "dev"
 UBOOT_MKIMAGE_SIGN_ARGS = "-c 'a smart comment'"
@@ -1346,12 +1347,12 @@ UBOOT_MKIMAGE_SIGN_ARGS = "-c 'a smart comment'"
         # Generate a configuration section which gets included into the local.conf file
         config = """
 # Enable creation of fitImage
-UBOOT_SIGN_ENABLE = "1"
+UBOOT_SIGN_ENABLE = True
 FIT_GENERATE_KEYS = "1"
 UBOOT_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_SIGN_IMG_KEYNAME = "img-oe-selftest"
 UBOOT_SIGN_KEYNAME = "cfg-oe-selftest"
-FIT_SIGN_INDIVIDUAL = "1"
+FIT_SIGN_INDIVIDUAL = True
 UBOOT_MKIMAGE_SIGN_ARGS = "-c 'a smart comment'"
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE"])
@@ -1385,7 +1386,7 @@ UBOOT_MKIMAGE_SIGN_ARGS = "-c 'a smart comment'"
         config = """
 INITRAMFS_IMAGE = "core-image-minimal-initramfs"
 INITRAMFS_SCRIPTS = ""
-UBOOT_SIGN_ENABLE = "1"
+UBOOT_SIGN_ENABLE = True
 UBOOT_SIGN_KEYNAME = "qemuarmkey"
 UBOOT_SIGN_KEYDIR ?= "${DEPLOY_DIR_IMAGE}"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -1438,7 +1439,7 @@ FIT_HASH_ALG = "sha256"
 INITRAMFS_IMAGE_BUNDLE = "1"
 INITRAMFS_IMAGE = "core-image-minimal-initramfs"
 INITRAMFS_SCRIPTS = ""
-UBOOT_SIGN_ENABLE = "1"
+UBOOT_SIGN_ENABLE = True
 UBOOT_SIGN_KEYNAME = "qemuarmkey"
 UBOOT_SIGN_KEYDIR ?= "${DEPLOY_DIR_IMAGE}"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -2070,7 +2071,7 @@ class UBootFitImageTests(FitImageTestCase):
         spl_sign_keyname = bb_vars['SPL_SIGN_KEYNAME']
         fit_sign_alg_len = FitImageTestCase.MKIMAGE_SIGNATURE_LENGTHS[uboot_fit_sign_alg]
         for section, values in sections.items():
-            # Configuration nodes are always signed with UBOOT_SIGN_KEYNAME (if UBOOT_SIGN_ENABLE = "1")
+            # Configuration nodes are always signed with UBOOT_SIGN_KEYNAME (if UBOOT_SIGN_ENABLE = True)
             if 'Sign algo' not in req_sections[section]:
                continue
             sign_algo = values.get('Sign algo', None)
@@ -2135,7 +2136,7 @@ class UBootFitImageTests(FitImageTestCase):
         # Check if 1 or 2 signature sections are in the DTB.
         uboot_dtb_path = os.path.join(bb_vars['DEPLOY_DIR_IMAGE'], bb_vars['UBOOT_DTB_IMAGE'])
         algo = "%s,%s" % (bb_vars['FIT_HASH_ALG'], bb_vars['FIT_SIGN_ALG'])
-        if bb_vars['FIT_SIGN_INDIVIDUAL'] == "1":
+        if bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL']):
             uboot_sign_img_keyname = bb_vars['UBOOT_SIGN_IMG_KEYNAME']
             key_dtb_path = "/signature/key-" + uboot_sign_img_keyname
             self._verify_dtb_property(dtc_bindir, uboot_dtb_path, key_dtb_path, "required", "image")
@@ -2517,7 +2518,7 @@ SPL_MKIMAGE_SIGN_ARGS = "-c 'a smart cascaded U-Boot comment'"
 UBOOT_EXTLINUX = "0"
 UBOOT_FIT_GENERATE_KEYS = "1"
 UBOOT_FIT_HASH_ALG = "sha256"
-UBOOT_SIGN_ENABLE = "1"
+UBOOT_SIGN_ENABLE = True
 UBOOT_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_SIGN_KEYNAME = "cfg-oe-selftest"
 """
@@ -2619,7 +2620,7 @@ UBOOT_FIT_HASH_ALG = "sha256"
         Summary:     Check if the device-tree from U-Boot has two public keys
                      for verifying the kernel FIT image created by the
                      kernel-fit-image.bbclass included.
-                     This test sets: FIT_SIGN_INDIVIDUAL = "1"
+                     This test sets: FIT_SIGN_INDIVIDUAL = True
         Expected:    There must be two signature nodes. One is required for
                      the individual image nodes, the other is required for the
                      verification of the configuration section.
@@ -2627,12 +2628,12 @@ UBOOT_FIT_HASH_ALG = "sha256"
         machine = self._get_machine_or_skip()
         config = """
 # Enable creation of fitImage
-UBOOT_SIGN_ENABLE = "1"
+UBOOT_SIGN_ENABLE = True
 UBOOT_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_SIGN_KEYNAME = "the-kernel-config-key"
 UBOOT_SIGN_IMG_KEYNAME = "the-kernel-image-key"
 UBOOT_MKIMAGE_DTCOPTS = "-I dts -O dtb -p 2000"
-FIT_SIGN_INDIVIDUAL = "1"
+FIT_SIGN_INDIVIDUAL = True
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["UBOOT_MACHINE", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
         self.write_config(config)
@@ -2657,7 +2658,7 @@ FIT_SIGN_INDIVIDUAL = "1"
         """
         machine = self._get_machine_or_skip()
         config = """
-UBOOT_SIGN_ENABLE = "1"
+UBOOT_SIGN_ENABLE = True
 UBOOT_SIGN_KEYDIR = "${TOPDIR}/signing-keys-crt-only"
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["UBOOT_MACHINE", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
diff --git a/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb b/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
index 4f066a1789a..bce415f875e 100644
--- a/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
+++ b/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
@@ -29,11 +29,11 @@ do_configure[noexec] = "1"
 do_install[noexec] = "1"
 
 do_compile() {
-	if [ "${UBOOT_SIGN_ENABLE}" = "0" ] && [ "${FIT_GENERATE_KEYS}" = "1" ]; then
-		bbwarn "FIT_GENERATE_KEYS is set to 1 even though UBOOT_SIGN_ENABLE is set to 0. The keys will not be generated as they won't be used."
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "False" ] && [ "${FIT_GENERATE_KEYS}" = "1" ]; then
+		bbwarn "FIT_GENERATE_KEYS is set to 1 even though UBOOT_SIGN_ENABLE is set to False. The keys will not be generated as they won't be used."
 	fi
 
-	if [ "${UBOOT_SIGN_ENABLE}" = "1" ] && [ "${FIT_GENERATE_KEYS}" = "1" ]; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "True" ] && [ "${FIT_GENERATE_KEYS}" = "1" ]; then
 
 		# Generate keys to sign configuration nodes, only if they don't already exist
 		if [ ! -f "${UBOOT_SIGN_KEYDIR}/${UBOOT_SIGN_KEYNAME}".key ] || \
