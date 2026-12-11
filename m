Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14966.1797003968403924388
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=CaAppRvL;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1329275-20261211154606d84298dd180002071e-cje0vj@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261211154606d84298dd180002071e
        for <openembedded-core@lists.openembedded.org>;
        Fri, 11 Dec 2026 16:46:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=UyD6wVfGC3BI92qSCcbL4ge1rjuR6Es8z865DPv3yR8=;
 b=CaAppRvL+7TD9CYytxvmLUnZtas/oEMeUHSg/5zw6ybttCsIVo1JlQ9riR1kIRlQ3xtAQX
 Nt1g13WLNHdwsZg5dH9z4fhUtzm0nR/wjwJpGE0o5GZMcyvD2/FMAOLImg6pNASoEQvin/b+
 4r5jb8jfR6zsrDOFJQWw/kMXreLZfkqSeOtP6ou/9vbBTsSRCIHzyjJFfu7LMl+FGBP1S+Cw
 Ym4kATyPaUSavOpFQc5semTuVIBFYbOiUlUT68GmYH04u3UX+BUw3ygo0ectBR1gBgCI6mn2
 ji7CM4zF4IoDqJj6qwurNGdCBzjFV4BxC3PR5txbkfzT+zH8Z1eb48dg==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Vahid Gharaee <vgharaee@gmail.com>,
	Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH v5 6/8] oe-selftest: fitimage: test multiple kernels and custom configurations
Date: Fri, 11 Dec 2026 16:44:37 +0100
Message-ID: <20261211154540.1894803-7-adrian.freihofer@siemens.com>
In-Reply-To: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
References: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:46:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252644
Content-Type: text/plain; charset="utf-8"

From: Vahid Gharaee <vgharaee@gmail.com>

Extend the expected its nodes, its properties and dumpimage sections of
KernelFitImageBase by the kernels listed in FIT_KERNELS and the
configurations listed in FIT_CONFIGS. FIT_CONF_DEFAULT takes precedence
over FIT_CONF_DEFAULT_DTB for the expected default configuration.

FitImagePyTests drives oe.fitimage with these variables like
kernel-fit-image.bbclass does. The new test cases cover additional kernels
and configurations, also referring to DTB aliases, and the rejected cases:
a kernel selected for a devicetree overlay configuration, unknown kernels,
DTBs and default configurations, configuration and image name collisions
and the reserved kernel-1 id.

AI-Generated: Uses GitHub copilot (Claude Opus 5.5)

Signed-off-by: Vahid Gharaee <vgharaee@gmail.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/lib/oeqa/selftest/cases/fitimage.py | 168 ++++++++++++++++++++++-
 1 file changed, 162 insertions(+), 6 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index ccf1462591..e4bea3db7d 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -489,6 +489,29 @@ class FitImageTestCase(OESelftestTestCase):
             loadables += var_loadables.split()
         return loadables
 
+    @staticmethod
+    def _get_extra_configs(bb_vars):
+        """Return a list of (conf, kernel, dtb image id) tuples for FIT_CONFIGS
+
+        kernel is None for configurations referring to a devicetree overlay.
+        """
+        configs = (bb_vars.get('FIT_CONFIGS') or "").split()
+        conf_kernels = bb_vars.get('FIT_CONFIG_KERNEL') or {}
+        conf_dtbs = bb_vars.get('FIT_CONFIG_DTB') or {}
+        _, dtb_aliases = FitImageTestCase._get_dtb_files(bb_vars)
+        extra_configs = []
+        for conf in configs:
+            kernel = conf_kernels.get(conf) or "kernel-1"
+            dtb = conf_dtbs.get(conf)
+            if dtb:
+                dtb = FitImageTestCase._apply_dtbvendored(bb_vars, dtb)
+                # Configurations referring to a DTB alias refer to its target DTB image
+                dtb = dtb_aliases.get(dtb, dtb)
+                if dtb.endswith('.dtbo'):
+                    kernel = None
+            extra_configs.append((conf, kernel, dtb))
+        return extra_configs
+
     def _is_req_dict_in_dict(self, found_dict, req_dict):
         """
         Check if all key-value pairs in the required dictionary are present in the found dictionary.
@@ -920,6 +943,10 @@ class KernelFitImageBase(FitImageTestCase):
         else:
             configurations = [bb_vars['FIT_CONF_PREFIX'] + '1']
 
+        # Additional kernels and configurations
+        images += (bb_vars.get('FIT_KERNELS') or "").split()
+        configurations += [bb_vars['FIT_CONF_PREFIX'] + conf for conf, _, _ in FitImageTestCase._get_extra_configs(bb_vars)]
+
         # Create a list of paths for all image and configuration nodes
         req_its_paths = []
         for image in images:
@@ -962,9 +989,12 @@ class KernelFitImageBase(FitImageTestCase):
             if uboot_rd_entrypoint:
                 its_field_check.append("entry = <%s>;" % uboot_rd_entrypoint)
 
+        fit_conf_default = bb_vars.get('FIT_CONF_DEFAULT')
         fit_conf_default_dtb = bb_vars.get('FIT_CONF_DEFAULT_DTB')
-        if fit_conf_default_dtb:
-            fit_conf_prefix = bb_vars.get('FIT_CONF_PREFIX', "conf-")
+        fit_conf_prefix = bb_vars.get('FIT_CONF_PREFIX', "conf-")
+        if fit_conf_default:
+            its_field_check.append('default = "' + fit_conf_prefix + fit_conf_default + '";')
+        elif fit_conf_default_dtb:
             its_field_check.append('default = "' + fit_conf_prefix + self._apply_dtbvendored(bb_vars, fit_conf_default_dtb) + '";')
 
         # configuration nodes (one per DTB and also one per symlink)
@@ -986,6 +1016,13 @@ class KernelFitImageBase(FitImageTestCase):
             if initramfs_image and initramfs_image_bundle != "1":
                 its_field_check.append('ramdisk = "ramdisk-1";')
 
+        # Additional configurations are emitted after the generated ones
+        for _, kernel, dtb in FitImageTestCase._get_extra_configs(bb_vars):
+            if kernel:
+                its_field_check.append('kernel = "%s";' % kernel)
+            if dtb:
+                its_field_check.append('fdt = "fdt-%s";' % dtb)
+
         return its_field_check
 
     def _get_req_sigvalues_config(self, bb_vars):
@@ -1096,6 +1133,17 @@ class KernelFitImageBase(FitImageTestCase):
             if loadables:
                 req_sections[conf_name]['Loadables'] = ",".join(loadables)
 
+        # Additional kernels and configurations
+        for kernel in (bb_vars.get('FIT_KERNELS') or "").split():
+            req_sections[kernel] = { "Type": "Kernel Image" }
+        for conf, kernel, dtb in FitImageTestCase._get_extra_configs(bb_vars):
+            conf_name = bb_vars['FIT_CONF_PREFIX'] + conf
+            req_sections[conf_name] = {}
+            if kernel:
+                req_sections[conf_name]['Kernel'] = kernel
+            if dtb:
+                req_sections[conf_name]['FDT'] = 'fdt-' + dtb
+
         # Add signing related properties if needed
         if uboot_sign_enable == "1":
             for section in req_sections:
@@ -1548,12 +1596,15 @@ class FitImagePyTests(KernelFitImageBase):
         bb_vars = {
             # image-fitimage.conf
             'FIT_ADDRESS_CELLS': "1",
+            'FIT_CONF_DEFAULT': "",
             'FIT_CONF_DEFAULT_DTB': "",
             'FIT_CONF_MAPPINGS': "",
             'FIT_CONF_PREFIX': "conf-",
+            'FIT_CONFIGS': "",
             'FIT_DESC': "Kernel fitImage for a dummy distro",
             'FIT_GENERATE_KEYS': "0",
             'FIT_HASH_ALG': "sha256",
+            'FIT_KERNELS': "",
             'FIT_KEY_GENRSA_ARGS': "-F4",
             'FIT_KEY_REQ_ARGS': "-batch -new",
             'FIT_KEY_SIGN_PKCS': "-x509",
@@ -1618,6 +1669,11 @@ class FitImagePyTests(KernelFitImageBase):
             bb_vars.get('UBOOT_MKIMAGE_KERNEL_TYPE'), bb_vars.get("UBOOT_ENTRYSYMBOL")
         )
 
+        for kernel in bb_vars['FIT_KERNELS'].split():
+            root_node.fitimage_emit_section_kernel(kernel, "linux-%s.bin" % kernel, "none",
+                bb_vars.get('UBOOT_LOADADDRESS'), bb_vars.get('UBOOT_ENTRYPOINT'),
+                bb_vars.get('UBOOT_MKIMAGE_KERNEL_TYPE'))
+
         dtb_files, dtb_symlinks = FitImageTestCase._get_dtb_files(bb_vars)
         for dtb in dtb_files:
             root_node.fitimage_emit_section_dtb(dtb, os.path.join("a-dir", dtb),
@@ -1645,12 +1701,34 @@ class FitImagePyTests(KernelFitImageBase):
                 "loadable-type")
 
         root_node.fitimage_emit_section_config(bb_vars['FIT_CONF_DEFAULT_DTB'], bb_vars.get('FIT_CONF_MAPPINGS'))
+        conf_kernels = bb_vars.get('FIT_CONFIG_KERNEL') or {}
+        conf_dtbs = bb_vars.get('FIT_CONFIG_DTB') or {}
+        for conf in bb_vars['FIT_CONFIGS'].split():
+            conf_dtb = conf_dtbs.get(conf)
+            if conf_dtb:
+                conf_dtb = FitImageTestCase._apply_dtbvendored(bb_vars, conf_dtb)
+            root_node.fitimage_emit_section_config_custom(conf, conf_kernels.get(conf), conf_dtb)
+        if bb_vars['FIT_CONF_DEFAULT']:
+            root_node.fitimage_set_default_config(bb_vars['FIT_CONF_DEFAULT'])
         root_node.write_its_file(fitimage_its_path)
 
         self.assertExists(fitimage_its_path, "%s image tree source doesn't exist" % (fitimage_its_path))
+        with open(fitimage_its_path) as its_file:
+            default_lines = [line for line in its_file if line.strip().startswith("default = ")]
+        self.assertEqual(len(default_lines), 1, "Expected exactly one default configuration: %s" % default_lines)
         self.logger.debug("Checking its: %s" % fitimage_its_path)
         self._check_its_file(bb_vars, fitimage_its_path)
 
+    def _test_fitimage_py_fatal(self, bb_vars_overrides, expected_msg):
+        """Expect bb.fatal() with a message containing expected_msg
+
+        Capturing the log also keeps the expected error out of the test log.
+        """
+        with self.assertLogs('BitBake.Main', level='CRITICAL') as logs, \
+                self.assertRaises(BBHandledException):
+            self._test_fitimage_py(bb_vars_overrides)
+        self.assertIn(expected_msg, "\n".join(logs.output))
+
     def test_fitimage_py_default(self):
         self._test_fitimage_py()
 
@@ -1686,8 +1764,7 @@ class FitImagePyTests(KernelFitImageBase):
         }
 
         # This should raise an exception because the mapping references a non-existent DTB
-        with self.assertRaises(BBHandledException):
-            self._test_fitimage_py(bb_vars_overrides)
+        self._test_fitimage_py_fatal(bb_vars_overrides, "not matched with any DTB")
 
     def test_fitimage_py_conf_extra_mappings_unused_error(self):
         """Test that unused dtb-extra-conf mappings cause a fatal error"""
@@ -1697,8 +1774,7 @@ class FitImagePyTests(KernelFitImageBase):
         }
 
         # This should raise an exception because the extra-conf mapping references a non-existent DTB
-        with self.assertRaises(BBHandledException):
-            self._test_fitimage_py(bb_vars_overrides)
+        self._test_fitimage_py_fatal(bb_vars_overrides, "not matched with any DTB")
 
     def test_fitimage_py_conf_loadables(self):
         """Test FIT_LOADABLES basic functionality"""
@@ -1714,6 +1790,86 @@ class FitImagePyTests(KernelFitImageBase):
         }
         self._test_fitimage_py(bb_vars_overrides)
 
+    def test_fitimage_py_multiple_kernels(self):
+        """Test FIT_KERNELS, FIT_CONFIGS and FIT_CONF_DEFAULT"""
+        bb_vars_overrides = {
+            'KERNEL_DEVICETREE': "one.dtb two.dtb",
+            'FIT_CONF_DEFAULT_DTB': "one.dtb",
+            'FIT_KERNELS': "kernel-rt",
+            'FIT_CONFIGS': "rt rt-two default-two",
+            'FIT_CONFIG_KERNEL': {'rt': "kernel-rt", 'rt-two': "kernel-rt"},
+            'FIT_CONFIG_DTB': {'rt-two': "two.dtb", 'default-two': "two.dtb"},
+            'FIT_CONF_DEFAULT': "rt-two",
+        }
+        self._test_fitimage_py(bb_vars_overrides)
+
+    def test_fitimage_py_multiple_kernels_dtb_alias(self):
+        """Test FIT_CONFIG_DTB referring to an external DTB symlink and an overlay"""
+        bb_vars_overrides = {
+            'PREFERRED_PROVIDER_virtual/dtb': "test-dtbs-as-ext",
+            'FIT_KERNELS': "kernel-rt",
+            'FIT_CONFIGS': "rt overlay",
+            'FIT_CONFIG_KERNEL': {'rt': "kernel-rt"},
+            'FIT_CONFIG_DTB': {'rt': "test-ext-alias.dtb", 'overlay': "test-overlay.dtbo"},
+        }
+        self._test_fitimage_py(bb_vars_overrides)
+
+    def test_fitimage_py_multiple_kernels_overlay_error(self):
+        """Test that FIT_CONFIG_KERNEL combined with a devicetree overlay causes a fatal error"""
+        bb_vars_overrides = {
+            'PREFERRED_PROVIDER_virtual/dtb': "test-dtbs-as-ext",
+            'FIT_KERNELS': "kernel-rt",
+            'FIT_CONFIGS': "rt",
+            'FIT_CONFIG_KERNEL': {'rt': "kernel-rt"},
+            'FIT_CONFIG_DTB': {'rt': "test-overlay.dtbo"},
+        }
+        self._test_fitimage_py_fatal(bb_vars_overrides, "device tree overlay")
+
+    def test_fitimage_py_multiple_kernels_unknown_kernel_error(self):
+        """Test that FIT_CONFIG_KERNEL referring to an unknown kernel causes a fatal error"""
+        bb_vars_overrides = {
+            'FIT_CONFIGS': "rt",
+            'FIT_CONFIG_KERNEL': {'rt': "kernel-rt"},
+        }
+        self._test_fitimage_py_fatal(bb_vars_overrides, "unknown kernel")
+
+    def test_fitimage_py_multiple_kernels_unknown_dtb_error(self):
+        """Test that FIT_CONFIG_DTB referring to an unknown DTB causes a fatal error"""
+        bb_vars_overrides = {
+            'FIT_CONFIGS': "rt",
+            'FIT_CONFIG_DTB': {'rt': "unknown.dtb"},
+        }
+        self._test_fitimage_py_fatal(bb_vars_overrides, "unknown DTB")
+
+    def test_fitimage_py_multiple_kernels_config_collision_error(self):
+        """Test that a FIT_CONFIGS entry colliding with a generated configuration causes a fatal error"""
+        bb_vars_overrides = {
+            'FIT_CONFIGS': "1",
+        }
+        self._test_fitimage_py_fatal(bb_vars_overrides, "already exists")
+
+    def test_fitimage_py_multiple_kernels_kernel_1_error(self):
+        """Test that a FIT_KERNELS entry colliding with kernel-1 causes a fatal error"""
+        bb_vars_overrides = {
+            'FIT_KERNELS': "kernel-1",
+        }
+        self._test_fitimage_py_fatal(bb_vars_overrides, "already exists")
+
+    def test_fitimage_py_multiple_kernels_image_collision_error(self):
+        """Test that a FIT_KERNELS entry colliding with another image node causes a fatal error"""
+        bb_vars_overrides = {
+            'FIT_KERNELS': "my-loadable",
+            'FIT_LOADABLES': "my-loadable",
+        }
+        self._test_fitimage_py_fatal(bb_vars_overrides, "already exists")
+
+    def test_fitimage_py_conf_default_unknown_error(self):
+        """Test that FIT_CONF_DEFAULT referring to an unknown configuration causes a fatal error"""
+        bb_vars_overrides = {
+            'FIT_CONF_DEFAULT': "nonexistent",
+        }
+        self._test_fitimage_py_fatal(bb_vars_overrides, "does not exist")
+
 class UBootFitImageTests(FitImageTestCase):
     """Test cases for the uboot-sign bbclass"""
 
-- 
2.56.1

