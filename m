Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14822.1797003968403376720
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=PbFJm8Zr;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-1329275-20261211154605aa817f2787000207b1-uniw_j@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261211154605aa817f2787000207b1
        for <openembedded-core@lists.openembedded.org>;
        Fri, 11 Dec 2026 16:46:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=ztnNTEXbrGVUvMl6KiI98RadF5hiLwq0mClL/HkUuuo=;
 b=PbFJm8ZrF+o4/h8RJbEGAXH9S3P9IiyoJmd6nRvM60nHSszKWcdw4j1aP2IKPK59JCJcxH
 NR3umePnLRqlddqhZ30JEY5ECx4u9YwIRPYM81uaDGkEpE3K2CpZmAu0501/vzEepnNGYIoi
 G3CP/TTLA4Trl0bYWPeJSF7alaqNaqutY+ju8qTVepfPAoZCcZ0jAxg/elziYed+/Y/uT7GO
 xuHBDmq9yABGc/ETPB1w0kokYbSqv/gVHzPi1GNdNLup1074eiXnpF5pMMDelfcpQqH4l7CA
 1c3kl5197Ts8/vJZENNXZIlL/Z/dZVLagIJOng0BYMLhW4N9zgeooUWA==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Vahid Gharaee <vgharaee@gmail.com>,
	Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH v5 3/8] oe-selftest: fitimage: test vendored configurations of external DTB overrides
Date: Fri, 11 Dec 2026 16:44:34 +0100
Message-ID: <20261211154540.1894803-4-adrian.freihofer@siemens.com>
In-Reply-To: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
References: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:46:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252650
Content-Type: text/plain; charset="utf-8"

From: Vahid Gharaee <vgharaee@gmail.com>

The new test_fit_image_ext_dtb_vendored combines vendored kernel DTBs with
external DTBs on all machines providing a KERNEL_DEVICETREE. On machines with
more than one kernel DTB (qemuarm), test-dtbs-as-ext also provides a copy of
the last kernel DTB via the new TEST_EXTRA_DTB to cover the override case.

Co-authored-by: Adrian Freihofer <adrian.freihofer@siemens.com>
Signed-off-by: Vahid Gharaee <vgharaee@gmail.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 .../recipes-test/ext-dtb/test-dtbs-as-ext.bb  |  5 ++
 meta/lib/oeqa/selftest/cases/fitimage.py      | 58 ++++++++++++++++++-
 2 files changed, 60 insertions(+), 3 deletions(-)

diff --git a/meta-selftest/recipes-test/ext-dtb/test-dtbs-as-ext.bb b/meta-selftest/recipes-test/ext-dtb/test-dtbs-as-ext.bb
index 7add82d48f..440423e242 100644
--- a/meta-selftest/recipes-test/ext-dtb/test-dtbs-as-ext.bb
+++ b/meta-selftest/recipes-test/ext-dtb/test-dtbs-as-ext.bb
@@ -19,11 +19,16 @@ SRC_URI = "\
 # The fitimage oe-selftests expect them in the FIT image.
 DT_FILES = "test-ext.dtb test-overlay.dtbo"
 TEST_DTB_SYMLINKS = "test-ext-alias.dtb:test-ext.dtb"
+# Additional copy of test-ext.dtb, e.g. to override a kernel DTB with the same name
+TEST_EXTRA_DTB ?= ""
 
 test_dtbs_add_extra() {
     for symlink in ${TEST_DTB_SYMLINKS}; do
         ln -sf "${symlink#*:}" "$1/${symlink%%:*}"
     done
+    if [ -n "${TEST_EXTRA_DTB}" ]; then
+        cp "$1/test-ext.dtb" "$1/${TEST_EXTRA_DTB}"
+    fi
 }
 
 do_install:append() {
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index bf6ad7ca27..2cf2f2759d 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -434,7 +434,7 @@ class FitImageTestCase(OESelftestTestCase):
 
     # Variables of the test-dtbs-as-ext recipe describing the DTBs it provides
     EXT_DTB_RECIPE = "test-dtbs-as-ext"
-    EXT_DTB_VARS = ('DT_FILES', 'TEST_DTB_SYMLINKS')
+    EXT_DTB_VARS = ('DT_FILES', 'TEST_DTB_SYMLINKS', 'TEST_EXTRA_DTB')
 
     @staticmethod
     def _get_external_dtb_files(bb_vars):
@@ -444,6 +444,8 @@ class FitImageTestCase(OESelftestTestCase):
         kernel-fit-image.bbclass sorts the files of EXTERNAL_KERNEL_DEVICETREE.
         """
         dtbs = (bb_vars.get('DT_FILES') or "").split()
+        if bb_vars.get('TEST_EXTRA_DTB'):
+            dtbs.append(bb_vars['TEST_EXTRA_DTB'])
         aliases = dict(s.split(':', 1) for s in (bb_vars.get('TEST_DTB_SYMLINKS') or "").split())
         return sorted(dtbs), dict(sorted(aliases.items()))
 
@@ -468,8 +470,12 @@ class FitImageTestCase(OESelftestTestCase):
             for dtb in kernel_devicetree.split():
                 dtb_name = os.path.basename(dtb)
                 mapped_name = FitImageTestCase._apply_dtbvendored(bb_vars, dtb)
-                # External DTBs override kernel DTBs with the same file name
-                if dtb_name not in ext_dtbs and dtb_name not in ext_aliases:
+                # External DTBs override kernel DTBs with the same file name.
+                # The vendored configuration name is kept as an alias.
+                if dtb_name in ext_dtbs or dtb_name in ext_aliases:
+                    if mapped_name != dtb_name:
+                        dtb_aliases[mapped_name] = ext_aliases.get(dtb_name, dtb_name)
+                else:
                     all_dtbs.append(mapped_name)
         all_dtbs += ext_dtbs
         return (all_dtbs, dtb_aliases)
@@ -680,6 +686,7 @@ class FitImageTestCase(OESelftestTestCase):
 
         # Verify the FIT image
         self._check_fitimage(bb_vars, fitimage_path, uboot_tools_bindir)
+        return fitimage_its_path, fitimage_path
 
 class KernelFitImageBase(FitImageTestCase):
     """Test cases for the linux-yocto-fitimage recipe"""
@@ -1301,6 +1308,50 @@ PREFERRED_PROVIDER_virtual/dtb = "test-dtbs-as-ext"
         self._gen_atf_tee_dummy_images(bb_vars)
         self._test_fitimage(bb_vars)
 
+    def test_fit_image_ext_dtb_vendored(self):
+        """
+        Summary:     Check kernel DTBs combined with external DTBs with KERNEL_DTBVENDORED = "1"
+        Expected:    1) The vendored kernel DTBs and the external DTBs are in the FIT image
+                     2) On machines with more than one kernel DTB, an external DTB overrides
+                        the last kernel DTB. Its vendored configuration is kept and refers
+                        to the external DTB.
+        """
+        machine = self._get_machine_or_skip()
+        kernel_devicetree = self._get_machine_settings(machine).get("KERNEL_DEVICETREE", "").split()
+        if not kernel_devicetree:
+            self.skipTest("Machine %s does not provide a KERNEL_DEVICETREE" % machine)
+
+        config = """
+KERNEL_DTBVENDORED = "1"
+PREFERRED_PROVIDER_virtual/dtb = "test-dtbs-as-ext"
+"""
+        # Keep at least one kernel DTB, let test-dtbs-as-ext override the last one
+        override_dtb = None
+        if len(kernel_devicetree) > 1:
+            override_dtb = kernel_devicetree[-1]
+            config += 'TEST_EXTRA_DTB = "%s"\n' % os.path.basename(override_dtb)
+            config += 'FIT_CONF_DEFAULT_DTB = "%s"\n' % override_dtb
+            config = self._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE"])
+        else:
+            config = self._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE", "FIT_CONF_DEFAULT_DTB"])
+        config = self._config_add_kernel_classes(config)
+        config = self._config_add_uboot_env(config)
+        self.write_config(config)
+        bb_vars = self._fit_get_bb_vars()
+        self._gen_atf_tee_dummy_images(bb_vars)
+        its_path, _ = self._test_fitimage(bb_vars)
+
+        if override_dtb:
+            # The generic checks rely on _get_dtb_files, check the alias explicitly
+            dtb_name = os.path.basename(override_dtb)
+            conf_name = self._apply_dtbvendored(bb_vars, override_dtb)
+            with open(its_path) as f:
+                its = f.read()
+            self.assertNotIn("fdt-%s {" % conf_name, its)
+            conf = re.search(r'%s \{([^{}]*)' % re.escape(bb_vars['FIT_CONF_PREFIX'] + conf_name), its)
+            self.assertIsNotNone(conf, "Missing configuration for %s" % conf_name)
+            self.assertIn('fdt = "fdt-%s";' % dtb_name, conf.group(1))
+            self.assertIn('compatible = ', conf.group(1))
 
     def test_sign_fit_image_configurations(self):
         """
@@ -1574,6 +1625,7 @@ class FitImagePyTests(KernelFitImageBase):
             # test-dtbs-as-ext
             'DT_FILES': "test-ext.dtb test-overlay.dtbo",
             'TEST_DTB_SYMLINKS': "test-ext-alias.dtb:test-ext.dtb",
+            'TEST_EXTRA_DTB': "",
         }
         if bb_vars_overrides:
             bb_vars.update(bb_vars_overrides)
-- 
2.56.1

