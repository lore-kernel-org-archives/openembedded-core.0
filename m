Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14965.1797003968403760104
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=cGrMIbfO;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-1329275-20261211154605e8b9981287000207a2-yav6ya@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261211154605e8b9981287000207a2
        for <openembedded-core@lists.openembedded.org>;
        Fri, 11 Dec 2026 16:46:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=LWBJPxTqSKPD6N3Rh9WzhdlmreMzQQ2/9BQ2Zzk8u4k=;
 b=cGrMIbfOPvZkYaeUGXUltkAaeVhpUkCylDCNLONPLiVdIaEZJTrSY3YBAQBEG9najIpply
 /ASBQgcugLlq0O+ZBA3ZcT1UR/L5ZMxi9RfF2U7Cuf0E5F0mb5v0m7EBzCavrh86VY2Cg4Al
 97IQ+helRNg9X0Dpr1NbLsVZj2m4Icsq6TQyWwVw9wBszISYYdXpv1bb9qM1m4c64b4IFfZa
 2cC6NNtGgmr7qd8U9VXqT4Xok1leuDsooiqtBnZG73BugsVvfPmgfQhmmIv3v3t2ktLLTs6W
 94B3qj3HEUYyNOrde5li7piQTUibfgdavPNgYz4L80h5HuB8iAv71EMA==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH v5 4/8] oe-selftest: fitimage: merge the external and vendored DTB tests
Date: Fri, 11 Dec 2026 16:44:35 +0100
Message-ID: <20261211154540.1894803-5-adrian.freihofer@siemens.com>
In-Reply-To: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
References: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:46:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252645
Content-Type: text/plain; charset="utf-8"

test_vendored_dtb_with_kernel_dtbvendored is covered by
test_fit_image_ext_dtb_vendored, which builds the same configuration with
additional external DTBs. Make test_fit_image_ext_dtb_dtbo the
KERNEL_DTBVENDORED = "0" counterpart: it adds the machine's kernel DTBs, which
covers test_vendored_dtb_without_kernel_dtbvendored, and on qemuarm also the
external DTB overriding a kernel DTB, which was not tested so far.

This saves two bitbake builds per machine. The UBOOT_* settings of the removed
tests are not used by the kernel FIT image.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/lib/oeqa/selftest/cases/fitimage.py | 102 ++++++++---------------
 1 file changed, 35 insertions(+), 67 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index 2cf2f2759d..ccf1462591 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -1288,43 +1288,22 @@ FIT_LOADABLE_TYPE[loadable2] = "firmware"
         # The alias is a symlink, therefore the compatible string is equal
         self.assertEqual(comp_alias, comp)
 
-    def test_fit_image_ext_dtb_dtbo(self):
-        """
-        Summary:     Check if FIT image and Image Tree Source (its) are created correctly.
-        Expected:    1) its and FIT image are built successfully
-                     2) The its file contains also the external devicetree overlay
-                     3) Dumping the FIT image indicates the devicetree overlay
-        """
-        machine = self._get_machine_or_skip()
-        config = """
-# Enable creation of fitImage
-# Add a devicetree overlay which does not need kernel sources
-PREFERRED_PROVIDER_virtual/dtb = "test-dtbs-as-ext"
-"""
-        config = self._config_add_kernel_classes(config)
-        config = self._config_add_uboot_env(config)
-        self.write_config(config)
-        bb_vars = self._fit_get_bb_vars()
-        self._gen_atf_tee_dummy_images(bb_vars)
-        self._test_fitimage(bb_vars)
+    def _test_fit_image_ext_dtb(self, dtbvendored):
+        """Build a FIT image with the machine's kernel DTBs and the DTBs of test-dtbs-as-ext
 
-    def test_fit_image_ext_dtb_vendored(self):
-        """
-        Summary:     Check kernel DTBs combined with external DTBs with KERNEL_DTBVENDORED = "1"
-        Expected:    1) The vendored kernel DTBs and the external DTBs are in the FIT image
-                     2) On machines with more than one kernel DTB, an external DTB overrides
-                        the last kernel DTB. Its vendored configuration is kept and refers
-                        to the external DTB.
+        On machines with more than one kernel DTB, test-dtbs-as-ext also provides a DTB
+        with the name of the last kernel DTB, which overrides the kernel DTB.
         """
         machine = self._get_machine_or_skip()
         kernel_devicetree = self._get_machine_settings(machine).get("KERNEL_DEVICETREE", "").split()
-        if not kernel_devicetree:
+        if dtbvendored and not kernel_devicetree:
             self.skipTest("Machine %s does not provide a KERNEL_DEVICETREE" % machine)
 
         config = """
-KERNEL_DTBVENDORED = "1"
+KERNEL_DTBVENDORED = "%s"
+# Add external devicetrees, an overlay and a symlink which do not need kernel sources
 PREFERRED_PROVIDER_virtual/dtb = "test-dtbs-as-ext"
-"""
+""" % ("1" if dtbvendored else "0")
         # Keep at least one kernel DTB, let test-dtbs-as-ext override the last one
         override_dtb = None
         if len(kernel_devicetree) > 1:
@@ -1342,17 +1321,42 @@ PREFERRED_PROVIDER_virtual/dtb = "test-dtbs-as-ext"
         its_path, _ = self._test_fitimage(bb_vars)
 
         if override_dtb:
-            # The generic checks rely on _get_dtb_files, check the alias explicitly
+            # The generic checks rely on _get_dtb_files, check the override explicitly
             dtb_name = os.path.basename(override_dtb)
             conf_name = self._apply_dtbvendored(bb_vars, override_dtb)
             with open(its_path) as f:
                 its = f.read()
-            self.assertNotIn("fdt-%s {" % conf_name, its)
+            self.assertEqual(its.count("fdt-%s {" % dtb_name), 1)
+            if conf_name != dtb_name:
+                self.assertNotIn("fdt-%s {" % conf_name, its)
             conf = re.search(r'%s \{([^{}]*)' % re.escape(bb_vars['FIT_CONF_PREFIX'] + conf_name), its)
             self.assertIsNotNone(conf, "Missing configuration for %s" % conf_name)
             self.assertIn('fdt = "fdt-%s";' % dtb_name, conf.group(1))
+            # Only configurations of external DTBs get a compatible property
             self.assertIn('compatible = ', conf.group(1))
 
+    def test_fit_image_ext_dtb_dtbo(self):
+        """
+        Summary:     Check kernel DTBs combined with external DTBs with KERNEL_DTBVENDORED = "0"
+        Expected:    1) its and FIT image are built successfully
+                     2) The kernel DTBs of the machine (if any) and the external devicetree,
+                        overlay and symlink are in the its file and the FIT image
+                     3) On machines with more than one kernel DTB, an external DTB overrides
+                        the last kernel DTB.
+        """
+        self._test_fit_image_ext_dtb(False)
+
+    def test_fit_image_ext_dtb_vendored(self):
+        """
+        Summary:     Check kernel DTBs combined with external DTBs with KERNEL_DTBVENDORED = "1"
+        Expected:    1) its and FIT image are built successfully
+                     2) The vendored kernel DTBs and the external DTBs are in the FIT image
+                     3) On machines with more than one kernel DTB, an external DTB overrides
+                        the last kernel DTB. Its vendored configuration is kept and refers
+                        to the external DTB.
+        """
+        self._test_fit_image_ext_dtb(True)
+
     def test_sign_fit_image_configurations(self):
         """
         Summary:     Check if FIT image and Image Tree Source (its) are created
@@ -1533,42 +1537,6 @@ FIT_HASH_ALG = "sha256"
         self._gen_atf_tee_dummy_images(bb_vars)
         self._test_fitimage(bb_vars)
 
-    def test_vendored_dtb_without_kernel_dtbvendored(self):
-        """
-        Summary:     Check if FIT image and Image Tree Source (its) are created correctly with KERNEL_DTBVENDORED turned off.
-        Expected:    1) its and FIT image are built successfully
-                     2) Dumping the FIT image indicates the devicetree overlay
-        """
-        machine = self._get_machine_or_skip()
-        config = """
-KERNEL_DTBVENDORED = "0"
-"""
-        config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE", "UBOOT_MACHINE", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
-        config = self._config_add_kernel_classes(config)
-        config = self._config_add_uboot_env(config)
-        self.write_config(config)
-        bb_vars = self._fit_get_bb_vars()
-        self._gen_atf_tee_dummy_images(bb_vars)
-        self._test_fitimage(bb_vars)
-
-    def test_vendored_dtb_with_kernel_dtbvendored(self):
-        """
-        Summary:     Check if FIT image and Image Tree Source (its) are created correctly with KERNEL_DTBVENDORED turned on.
-        Expected:    1) its and FIT image are built successfully
-                     2) Dumping the FIT image indicates the devicetree overlay
-        """
-        machine = self._get_machine_or_skip()
-        config = """
-KERNEL_DTBVENDORED = "1"
-"""
-        config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE", "UBOOT_MACHINE", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
-        config = self._config_add_kernel_classes(config)
-        config = self._config_add_uboot_env(config)
-        self.write_config(config)
-        bb_vars = self._fit_get_bb_vars()
-        self._gen_atf_tee_dummy_images(bb_vars)
-        self._test_fitimage(bb_vars)
-
 class FitImagePyTests(KernelFitImageBase):
     """Test cases for the fitimage.py module without calling bitbake"""
 
-- 
2.56.1

