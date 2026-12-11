Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14823.1797003968629557294
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=MKjxprrm;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.228, mailfrom: fm-1329275-202612111546066826c0fba60002070e-p54wyo@rts-flowmailer.siemens.com)
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 202612111546066826c0fba60002070e
        for <openembedded-core@lists.openembedded.org>;
        Fri, 11 Dec 2026 16:46:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=GRZZ0+2T+Sqm8pg/wtXHL4WX2B7IgJMpoCkhF1MDXqY=;
 b=MKjxprrmypU+dHTtFwkbjcjiU73LcJYsf3tyCHQ4LXd0YAtZgksOZOd94ErvsfEApMra3l
 TgHDhU7jOmCOzJAXhTL9dfh0skIBsssjAZafV7IUXhISmITcC+gmfvlW7Qb7gqwDkYPYjURF
 IorEJP/5sHFk8eWMfYEurqeY90QgW4DvHW+ON9t1gQs/j3+t0DUt15jo9wIKcR+HGoUpTS0o
 JLnb6jd0G0QrA+xIAIBkDz0D8zHVHXV2iEfBg/2fM26bAWXvZmwt4kt87s/4Yhmqx0Sz60/f
 z+dE+G+2rHLxFAGJOBRD9J6ap+ppyi1oQOPfPG3vuta2MDh5YOYl/3qg==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Vahid Gharaee <vgharaee@gmail.com>,
	Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH v5 8/8] oe-selftest: fitimage: test FIT_KERNELS, FIT_CONFIGS and FIT_CONF_DEFAULT
Date: Fri, 11 Dec 2026 16:44:39 +0100
Message-ID: <20261211154540.1894803-9-adrian.freihofer@siemens.com>
In-Reply-To: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
References: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:46:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252648
Content-Type: text/plain; charset="utf-8"

From: Vahid Gharaee <vgharaee@gmail.com>

The new test_fit_image_multiple_kernels adds two kernels to the FIT image,
one deployed by a recipe and one handled like a prebuilt kernel, both
reusing the linux.bin of virtual/kernel to avoid building another kernel.
Two configurations refer to them and FIT_CONF_DEFAULT selects one of them
as default configuration.

test_fit_image_ext_dtb_vendored additionally checks a FIT_CONFIGS
configuration referring to a KERNEL_DEVICETREE entry, also an overridden
one, or, without kernel DTBs, to an external DTB.

Co-authored-by: Adrian Freihofer <adrian.freihofer@siemens.com>
Signed-off-by: Vahid Gharaee <vgharaee@gmail.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/lib/oeqa/selftest/cases/fitimage.py | 44 +++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index e4bea3db7d..54c326c502 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -723,12 +723,15 @@ class KernelFitImageBase(FitImageTestCase):
         """
         internal_used = {
             'DEPLOY_DIR_IMAGE',
+            'FIT_CONF_DEFAULT',
             'FIT_CONF_DEFAULT_DTB',
             'FIT_CONF_MAPPINGS',
             'FIT_CONF_PREFIX',
+            'FIT_CONFIGS',
             'FIT_DESC',
             'FIT_HASH_ALG',
             'FIT_KERNEL_COMP_ALG',
+            'FIT_KERNELS',
             'FIT_LOADABLES',
             'FIT_OS',
             'FIT_SIGN_ALG',
@@ -1292,6 +1295,39 @@ FIT_LOADABLE_TYPE[loadable2] = "firmware"
         self._gen_atf_tee_dummy_images(bb_vars)
         self._test_fitimage(bb_vars)
 
+    def test_fit_image_multiple_kernels(self):
+        """
+        Summary:     Check FIT_KERNELS, FIT_CONFIGS and FIT_CONF_DEFAULT
+        Expected:    The additional kernel image nodes and the configurations
+                     referring to them are present and the default
+                     configuration is the one selected by FIT_CONF_DEFAULT.
+        """
+        machine = self._get_machine_or_skip()
+        config = """
+KERNEL_IMAGETYPE = "Image"
+UBOOT_LOADADDRESS = "0x80080000"
+UBOOT_ENTRYPOINT = "0x80080000"
+# Use the linux.bin of virtual/kernel for the additional kernels to avoid building another kernel
+FIT_KERNELS = "kernel-2 kernel-3"
+FIT_KERNEL_RECIPE[kernel-2] = "virtual/kernel"
+FIT_KERNEL_DESCRIPTION[kernel-2] = "Second Linux kernel"
+# kernel-3 is handled like a prebuilt kernel
+FIT_KERNEL_FILENAME[kernel-3] = "linux.bin"
+FIT_KERNEL_LOADADDRESS[kernel-3] = "0x90080000"
+FIT_KERNEL_ENTRYPOINT[kernel-3] = "0x90080000"
+FIT_CONFIGS = "second third"
+FIT_CONFIG_KERNEL[second] = "kernel-2"
+FIT_CONFIG_KERNEL[third] = "kernel-3"
+FIT_CONF_DEFAULT = "second"
+"""
+        config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE"])
+        config = self._config_add_kernel_classes(config)
+        self.write_config(config)
+        configs = ['second', 'third']
+        bb_vars = self._fit_get_bb_vars(flags={'FIT_CONFIG_KERNEL': configs, 'FIT_CONFIG_DTB': configs})
+        self._gen_atf_tee_dummy_images(bb_vars)
+        self._test_fitimage(bb_vars)
+
     def test_get_compatible_from_dtb(self):
         """Test the oe.fitimage.get_compatible_from_dtb function
 
@@ -1341,6 +1377,8 @@ FIT_LOADABLE_TYPE[loadable2] = "firmware"
 
         On machines with more than one kernel DTB, test-dtbs-as-ext also provides a DTB
         with the name of the last kernel DTB, which overrides the kernel DTB.
+        An additional FIT_CONFIGS configuration refers to a KERNEL_DEVICETREE entry
+        or, without kernel DTBs, to an external DTB.
         """
         machine = self._get_machine_or_skip()
         kernel_devicetree = self._get_machine_settings(machine).get("KERNEL_DEVICETREE", "").split()
@@ -1361,10 +1399,14 @@ PREFERRED_PROVIDER_virtual/dtb = "test-dtbs-as-ext"
             config = self._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE"])
         else:
             config = self._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE", "FIT_CONF_DEFAULT_DTB"])
+        # FIT_CONFIG_DTB accepts KERNEL_DEVICETREE entries, also overridden ones
+        config += 'FIT_CONFIGS = "extra-conf"\n'
+        config += 'FIT_CONFIG_DTB[extra-conf] = "%s"\n' % (override_dtb or (kernel_devicetree or ["test-ext.dtb"])[0])
         config = self._config_add_kernel_classes(config)
         config = self._config_add_uboot_env(config)
         self.write_config(config)
-        bb_vars = self._fit_get_bb_vars()
+        bb_vars = self._fit_get_bb_vars(flags={'FIT_CONFIG_KERNEL': ['extra-conf'],
+                                               'FIT_CONFIG_DTB': ['extra-conf']})
         self._gen_atf_tee_dummy_images(bb_vars)
         its_path, _ = self._test_fitimage(bb_vars)
 
-- 
2.56.1

