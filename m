Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14819.1797003968403071533
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=F7xdcLQH;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-1329275-202612111546057a81f32ef40002078b-vks523@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 202612111546057a81f32ef40002078b
        for <openembedded-core@lists.openembedded.org>;
        Fri, 11 Dec 2026 16:46:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=ZPh+3duNpDAeZ8ThdQJNBi1FkMk2y/88hMWxa98lJxE=;
 b=F7xdcLQH1gS9/3SraH0ZSUKt3hWSULVov4HqY8taxv+cmoDNPI7RiU+0aqetibvPUyse1T
 VG4s6KS2xeie7qSew3TRAyr1a4GdsStBIuMwOD15RD6meYQE2ECIvNSr1y/tBVmD/8ykZrN2
 T0D9TP5P9l3S0ywWRL6+aJ9pbk8jLDLjk7Xu/dNQzmB52/8hLdpb55Jc6jhEXkLPhg/eGQUZ
 kP4YVtuZp0E6/IjGxgR/ZpDB6RSoUueDIWaIpkUrpuCcpBhHHSsdjeNT3RiPNVoHABklkWAe
 bTJVYGBRyoo5QKfkytgr4Av8Hy2/MvvhhBOP0gmTgMOB5lKxUjGKYoMQ==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH v5 1/8] oe-selftest: fitimage: derive expected DTBs from test-dtbs-as-ext variables
Date: Fri, 11 Dec 2026 16:44:32 +0100
Message-ID: <20261211154540.1894803-2-adrian.freihofer@siemens.com>
In-Reply-To: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
References: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:46:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252651
Content-Type: text/plain; charset="utf-8"

The expected DTBs and DTB symlinks of the test-dtbs-as-ext recipe were
hardcoded in the tests. The configuration nodes of the symlinks were
derived from the "-alias" naming convention.

Declare the DTBs and the symlinks with their targets in DT_FILES and the
new TEST_DTB_SYMLINKS variable of the recipe, and use them to build and
deploy the files. The tests get the expected DTBs and symlinks from
these variables, rather than from whatever files happen to be deployed.
Kernel DTBs that are overridden by an external DTB with the same name
are skipped, as kernel-fit-image.bbclass does. This allows testing
other DTB and symlink layouts.

No functional change for the existing test cases.

Based on a patch by Vahid Gharaee <vgharaee@gmail.com>.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 .../recipes-test/ext-dtb/test-dtbs-as-ext.bb  | 16 ++++-
 meta/lib/oeqa/selftest/cases/fitimage.py      | 68 ++++++++++++-------
 2 files changed, 58 insertions(+), 26 deletions(-)

diff --git a/meta-selftest/recipes-test/ext-dtb/test-dtbs-as-ext.bb b/meta-selftest/recipes-test/ext-dtb/test-dtbs-as-ext.bb
index 217ca36235..7add82d48f 100644
--- a/meta-selftest/recipes-test/ext-dtb/test-dtbs-as-ext.bb
+++ b/meta-selftest/recipes-test/ext-dtb/test-dtbs-as-ext.bb
@@ -15,11 +15,21 @@ SRC_URI = "\
     file://test-overlay.dts \
 "
 
-# Sym-links are handled as extra configuration nodes in FIT images.
+# The DTBs and DTB symlinks (<symlink>:<target>) provided by this recipe.
+# The fitimage oe-selftests expect them in the FIT image.
+DT_FILES = "test-ext.dtb test-overlay.dtbo"
+TEST_DTB_SYMLINKS = "test-ext-alias.dtb:test-ext.dtb"
+
+test_dtbs_add_extra() {
+    for symlink in ${TEST_DTB_SYMLINKS}; do
+        ln -sf "${symlink#*:}" "$1/${symlink%%:*}"
+    done
+}
+
 do_install:append() {
-    ln -sf test-ext.dtb "${D}/boot/devicetree/test-ext-alias.dtb"
+    test_dtbs_add_extra "${D}/boot/devicetree"
 }
 
 do_deploy:append() {
-    ln -sf test-ext.dtb "${DEPLOYDIR}/devicetree/test-ext-alias.dtb"
+    test_dtbs_add_extra "${DEPLOYDIR}/devicetree"
 }
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index e30aa95d44..bf6ad7ca27 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -432,25 +432,47 @@ class FitImageTestCase(OESelftestTestCase):
             mapped_name = dtb.replace('/', '_')
         return mapped_name
 
+    # Variables of the test-dtbs-as-ext recipe describing the DTBs it provides
+    EXT_DTB_RECIPE = "test-dtbs-as-ext"
+    EXT_DTB_VARS = ('DT_FILES', 'TEST_DTB_SYMLINKS')
+
+    @staticmethod
+    def _get_external_dtb_files(bb_vars):
+        """Return the DTBs and DTB symlinks {symlink: target} provided by test-dtbs-as-ext
+
+        The names are taken from the variables of the recipe. They are sorted like
+        kernel-fit-image.bbclass sorts the files of EXTERNAL_KERNEL_DEVICETREE.
+        """
+        dtbs = (bb_vars.get('DT_FILES') or "").split()
+        aliases = dict(s.split(':', 1) for s in (bb_vars.get('TEST_DTB_SYMLINKS') or "").split())
+        return sorted(dtbs), dict(sorted(aliases.items()))
+
     @staticmethod
     def _get_dtb_files(bb_vars):
-        """Return a list of devicetree names
+        """Return a list of devicetree names and a dict of DTB aliases {alias: target DTB}
 
         The list should be used to check the dtb and conf nodes in the FIT image or its file.
-        In addition to the entries from KERNEL_DEVICETREE, the external devicetree and the
-        external devicetree overlay added by the test recipe test-dtbs-as-ext are handled as well.
+        In addition to the entries from KERNEL_DEVICETREE, the external devicetrees, overlays
+        and symlinks of the test recipe test-dtbs-as-ext are handled as well. The order
+        matches the order of the nodes generated by kernel-fit-image.bbclass.
         """
         kernel_devicetree = bb_vars.get('KERNEL_DEVICETREE')
+        ext_dtbs = []
+        ext_aliases = {}
+        if bb_vars.get('PREFERRED_PROVIDER_virtual/dtb') == FitImageTestCase.EXT_DTB_RECIPE:
+            ext_dtbs, ext_aliases = FitImageTestCase._get_external_dtb_files(bb_vars)
+
         all_dtbs = []
-        dtb_symlinks = []
+        dtb_aliases = dict(ext_aliases)
         if kernel_devicetree:
-            all_dtbs += [FitImageTestCase._apply_dtbvendored(bb_vars, dtb) for dtb in kernel_devicetree.split()]
-        # Support only the test recipe which provides 1 devicetree and 1 devicetree overlay
-        pref_prov_dtb = bb_vars.get('PREFERRED_PROVIDER_virtual/dtb')
-        if pref_prov_dtb == "test-dtbs-as-ext":
-            all_dtbs += ["test-ext.dtb", "test-overlay.dtbo"]
-            dtb_symlinks.append("test-ext-alias.dtb")
-        return (all_dtbs, dtb_symlinks)
+            for dtb in kernel_devicetree.split():
+                dtb_name = os.path.basename(dtb)
+                mapped_name = FitImageTestCase._apply_dtbvendored(bb_vars, dtb)
+                # External DTBs override kernel DTBs with the same file name
+                if dtb_name not in ext_dtbs and dtb_name not in ext_aliases:
+                    all_dtbs.append(mapped_name)
+        all_dtbs += ext_dtbs
+        return (all_dtbs, dtb_aliases)
 
     @staticmethod
     def _get_loadables(bb_vars):
@@ -718,6 +740,8 @@ class KernelFitImageBase(FitImageTestCase):
         bb_vars, bb_flags = get_bb_vars_flags([*internal_used, *additional_vars], flags, self.kernel_recipe)
         bb_vars = {var: val or None for var, val in bb_vars.items()}
         bb_vars.update(bb_flags)
+        if bb_vars['PREFERRED_PROVIDER_virtual/dtb'] == FitImageTestCase.EXT_DTB_RECIPE:
+            bb_vars.update(get_bb_vars(FitImageTestCase.EXT_DTB_VARS, FitImageTestCase.EXT_DTB_RECIPE))
         self.logger.debug("bb_vars: %s" % pprint.pformat(bb_vars, indent=4))
         return bb_vars
 
@@ -944,10 +968,9 @@ class KernelFitImageBase(FitImageTestCase):
                 if not dtb.endswith('.dtbo'):
                     its_field_check.append('kernel = "kernel-1";')
                 its_field_check.append('fdt = "fdt-%s";' % dtb)
-            for dtb in dtb_symlinks:
+            for dtb, target in dtb_symlinks.items():
                 its_field_check.append('kernel = "kernel-1";')
-                # Works only for tests were the symlink is with -alias suffix
-                its_field_check.append('fdt = "fdt-%s";' % dtb.replace('-alias', ''))
+                its_field_check.append('fdt = "fdt-%s";' % target)
 
             if initramfs_image and initramfs_image_bundle != "1":
                 its_field_check.append('ramdisk = "ramdisk-1";')
@@ -1038,11 +1061,10 @@ class KernelFitImageBase(FitImageTestCase):
                 req_sections[loadable]['Entry Point'] = entrypoint
         # Create a configuration section for each DTB
         if dtb_files:
-            for dtb in dtb_files + dtb_symlinks:
+            for dtb in dtb_files + list(dtb_symlinks):
                 conf_name = bb_vars['FIT_CONF_PREFIX'] + dtb
-                # Assume that DTBs with an "-alias" in its name are symlink DTBs created e.g. by the
-                # test-dtbs-as-ext test recipe. Make the configuration node pointing to the real DTB.
-                real_dtb = dtb.replace("-alias", "")
+                # Configuration nodes of DTB symlinks refer to the DTB the symlink points to
+                real_dtb = dtb_symlinks.get(dtb, dtb)
                 # dtb overlays do not refer to a kernel (yet?)
                 if dtb.endswith('.dtbo'):
                     req_sections[conf_name] = {
@@ -1099,7 +1121,7 @@ class KernelFitImageBase(FitImageTestCase):
         fit_hash_alg_len = FitImageTestCase.MKIMAGE_HASH_LENGTHS[fit_hash_alg]
         fit_sign_alg_len = FitImageTestCase.MKIMAGE_SIGNATURE_LENGTHS[fit_sign_alg]
         dtb_files, dtb_symlinks = FitImageTestCase._get_dtb_files(bb_vars)
-        all_dtb_names = set(dtb_files + dtb_symlinks)
+        all_dtb_names = set(dtb_files) | set(dtb_symlinks)
         # The public key is always injected into UBOOT_DTB_IMAGE (-K flag in
         # uboot-sign.bbclass concat_dtb).  For DTB-based configurations, the
         # same key is also injected into each per-configuration DTB, so either
@@ -1549,6 +1571,9 @@ class FitImagePyTests(KernelFitImageBase):
             # x86 kernels produce a setup.bin section; set to the file name to
             # enable it, or to "" / omit the key to suppress it.
             'KERNEL_SETUP_BIN': 'setup1.bin',
+            # test-dtbs-as-ext
+            'DT_FILES': "test-ext.dtb test-overlay.dtbo",
+            'TEST_DTB_SYMLINKS': "test-ext-alias.dtb:test-ext.dtb",
         }
         if bb_vars_overrides:
             bb_vars.update(bb_vars_overrides)
@@ -1578,10 +1603,7 @@ class FitImagePyTests(KernelFitImageBase):
             root_node.fitimage_emit_section_dtb(dtb, os.path.join("a-dir", dtb),
                 bb_vars.get("UBOOT_DTB_LOADADDRESS"), bb_vars.get("UBOOT_DTBO_LOADADDRESS"))
 
-        for dtb_symlink in dtb_symlinks:
-            # For test purposes, assume each symlink points to a DTB with the same basename minus "-alias"
-            # In this case, "test-ext-alias.dtb" -> "test-ext.dtb"
-            dtb_target = dtb_symlink.replace("-alias", "")
+        for dtb_symlink, dtb_target in dtb_symlinks.items():
             root_node.fitimage_emit_section_dtb_alias(dtb_symlink, os.path.join("a-dir", dtb_target))
 
         if bb_vars.get('FIT_UBOOT_ENV'):
-- 
2.56.1

