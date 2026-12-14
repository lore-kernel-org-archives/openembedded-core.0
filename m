Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.73296.1797248546385146633
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 03:42:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cEGQSuwB;
 spf=pass (domain: gmail.com, ip: 209.85.208.172, mailfrom: michalwsieron@gmail.com)
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff917a861so28164261fa.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 03:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248544; x=1797853344; darn=lists.openembedded.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5DEcOg6pHpVZsINIQJeMyT5K4YY3kuBfWxeE8cWPcA=;
        b=cEGQSuwBdPZjFnyt6FnX1owJTqpg5dGZep89V2yjk0nTPty9Hnu5BgV5LxdKbZMFXZ
         cbmsyNUB6abRi4SRB77SFItFCKGlWQA6yDAAiX5FjNfkkNWcJIsIV6v4fnKq8uitIeQd
         YrWva809worHCDFKduP68ToLvCggoDyCt+8huk9jfUhZ1hkubV6UwJwVuJqOnZtT4hv6
         1vxkLlKN5aySkmm+A5L1plu+ETdraUcF9d3sTQIC2RSKQ3bewzWHU8jCB/3OeYLXTasU
         Szi6S79tGwaJZCf6//G1R4fEuaUmHLAlIPZSZy7fxePDicy7XlUfXTCRj2jgDbeIyykn
         ZHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248544; x=1797853344;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W5DEcOg6pHpVZsINIQJeMyT5K4YY3kuBfWxeE8cWPcA=;
        b=sY9HdcOZ+XVB9dwUX+dN1MoG/11Ne+nr+WyTVj3ZdukYDDmM95Jov+DgtSC2PpjXuD
         MTjKx0Z1vVHM66/IrTdQQUWKGV0HAAXhlD//+tQ+K4ghvb2Vh4vvwWGhJUBrmnwLiiL9
         w1RJNHB6IIaElWI7RAmyGD5nHADtCqHK+pFIv2CidZPqrm6BGa5bJE4iM9ntZdQnV2De
         0/yUnuJ2AyKbGRb16Z96GpUCvgyM9Uclk5fTdy9zOFzpqJyHxfug28F6+qlklMhsItt/
         WrreO/MYVwfq2CBy6hzQFAB4uij9wLdA5b+xEEQWAvtU/5Lsc8n0ZUUsmddEFvkYd9s5
         h3Lw==
X-Gm-Message-State: AB4q+uGB8LeRjeMuQUMMIy+ffUyq6XZ8liqdApWzEhidj7RreI27E9Gt
	uWOv7RCBaFdiCnQortcCNIgQFa8tpxzxHguJZfxboTdyds1rntW4bZ8M6gfFpS0V
X-Gm-Gg: AZFdTZec2nD7yL0Iu4zd925hngn5zHpKqfcsvk6/Ftw6AvNi0KYKphpZLO7PJpC+HVa
	p5Wk5Vk5XOJlkUSgKRutUApXBFXavuVdrvE46qaOlIfC6dMxPXamADzYKNUTwUSpnJTsGFvD0g9
	x3DJWs7IWgqpzpC+iHNB4khoaMnXI6EFxz0X8FqpVA0aPl55suaU/4EeIZeyNHf0GfY1JzVSLLC
	4E4Ts68hM8rVaazM1XXgVkICd+iqoVcP0zT7bcoER4zXEItix2wtZlZnpbkMOFc9D67emEbDPeZ
	WETTyC1pfXCoCaAajZyPggwLxyH4yC0LMyV7K4bWzjBKkSbPQ8XFir84VcEW23cPJS1ctBu7I/7
	cgzA/OCE6KvDqw0lPd+scfj2sb6FQQXitN1oJCtVYWoturF1/T0OtUajjPSMsEhG9L1IjXlu8Zd
	fOww9mSmXNNrYskfxyJ3fn2sw3YNHWNlf9WJyZFBpeJYVZEoLdiSlYmVlAcJrFmB5g2UN8XFTs3
	Z6SSMNwfEr886r9IFiu+/ogw4U5x08RG59Vj7BXo1N2ka0k+UjoNtlh/kvfNlyyRLWAms2bI3h+
	YowCQ9siHDEn4N8w3zKQ/KBMUSgZcnai
X-Received: by 2002:a05:651c:1472:b0:3b0:2810:8c63 with SMTP id 38308e7fff4ca-3b4592c804bmr14232491fa.13.1797248544168;
        Mon, 14 Dec 2026 03:42:24 -0800 (PST)
Return-Path: <michalwsieron@gmail.com>
Received: from [127.0.1.1] ([193.28.84.166])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf973bsm11491821fa.11.2026.12.14.03.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:42:23 -0800 (PST)
From: Michal Sieron <michalwsieron@gmail.com>
X-Google-Original-From: Michal Sieron <michal.sieron@nokia.com>
Date: Mon, 14 Dec 2026 12:42:05 +0100
Subject: [PATCH 1/2] oeqa: New test for bug 16556
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-allarch-case-v1-1-c06accef7177@nokia.com>
References: <20261214-allarch-case-v1-0-c06accef7177@nokia.com>
In-Reply-To: <20261214-allarch-case-v1-0-c06accef7177@nokia.com>
To: openembedded-core@lists.openembedded.org
Cc: Michal Sieron <michal.sieron@nokia.com>
X-Mailer: b4 0.15.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:42:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252761

When one builds an allarch recipe for two machines in the same build
directory and the two machines have different TARGET_VENDOR, a situation
can occur where sysroot-components (and recipe-sysroot in turn) can have
incorrect content.

Steps to reproduce:
0. Have 2 machines with different TARGET_VENDOR (e.g. A and B) and a
   recipe, which inherits allarch.
1. Have the recipe populate_sysroot with some content and build it for
   machine with vendor A.
2. Modify the recipe to produce different content and build it for the
   second machine (vendor B).
3. Revert changes from step 3. and build for first machine (vendor A)
   once again.

Expected behavior:
The sysroot contains content that is described by the recipe from before
step 2.

Actual behavior:
Sysroot still contains content from step 2.

Basically, what happens is the stamp directory names contain
TARGET_VENDOR, which means during step 2, bitbake tries to clear stamp
for vendor B, and it leaves stamp A in place. During step 3, because
stamp A is still there, bitbake does nothing and sysroot is left with
content from step 2.

AI-Generated: Uses Cursor with Claude Haiku 5.5
Signed-off-by: Michal Sieron <michal.sieron@nokia.com>
---
 meta-selftest/conf/machine/qemux86vendor.conf      |  5 ++
 .../sysroot-components-test-allarch_1.0.bb         | 21 ++++++++
 meta/lib/oeqa/selftest/cases/sysroot.py            | 57 +++++++++++++++++++++-
 3 files changed, 82 insertions(+), 1 deletion(-)

diff --git a/meta-selftest/conf/machine/qemux86vendor.conf b/meta-selftest/conf/machine/qemux86vendor.conf
new file mode 100644
index 00000000000..699978151a8
--- /dev/null
+++ b/meta-selftest/conf/machine/qemux86vendor.conf
@@ -0,0 +1,5 @@
+require conf/machine/qemux86.conf
+
+# Same tune as qemux86 (so PACKAGE_ARCH is unchanged) but a different TARGET_VENDOR
+# Used by sysroot.SysrootTests.test_sysroot_components_allarch_vendor_switch
+TARGET_VENDOR = "-vendortest"
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-components-test-allarch_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-components-test-allarch_1.0.bb
new file mode 100644
index 00000000000..ef094968367
--- /dev/null
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-components-test-allarch_1.0.bb
@@ -0,0 +1,21 @@
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+do_fetch[noexec] = "1"
+do_unpack[noexec] = "1"
+do_patch[noexec] = "1"
+do_configure[noexec] = "1"
+do_compile[noexec] = "1"
+
+inherit allarch
+# Don't pull in the cross toolchain, which would need rebuilding for each TARGET_VENDOR
+POPULATESYSROOTDEPS = ""
+
+TESTSTRING ?= "1"
+
+do_install() {
+	install -d ${D}${includedir}
+	echo "// test ${TESTSTRING}" > ${D}${includedir}/sysroot-components-test.h
+}
+
+EXCLUDE_FROM_WORLD = "1"
diff --git a/meta/lib/oeqa/selftest/cases/sysroot.py b/meta/lib/oeqa/selftest/cases/sysroot.py
index bdf7ad35a53..c05b606efb9 100644
--- a/meta/lib/oeqa/selftest/cases/sysroot.py
+++ b/meta/lib/oeqa/selftest/cases/sysroot.py
@@ -4,10 +4,11 @@
 # SPDX-License-Identifier: MIT
 #
 
+import os
 import uuid
 
 from oeqa.selftest.case import OESelftestTestCase
-from oeqa.utils.commands import bitbake
+from oeqa.utils.commands import bitbake, get_bb_vars_flags
 
 class SysrootTests(OESelftestTestCase):
     def test_sysroot_cleanup(self):
@@ -38,6 +39,60 @@ TESTSTRING:pn-sysroot-test-arch2 = "%s"
 """ % (uuid1, uuid2))
         bitbake("sysroot-test")
 
+    def test_sysroot_components_allarch_vendor_switch(self):
+        """
+        Summary:   Check that sysroots-components content follows the most recent
+                   populate_sysroot for an allarch recipe when TARGET_VENDOR changes.
+        Expected:  Build 2 (different TARGET_VENDOR) stages different content into the
+                   shared sysroots-components directory. Build 3 goes back to the build
+                   1 configuration and must see build 1's content again.
+        """
+        recipe = "sysroot-components-test-allarch"
+        header = "sysroot-components-test.h"
+
+        def read_components_header():
+            bb_vars, bb_varflags = get_bb_vars_flags(
+                ['PACKAGE_ARCH', 'PN', 'includedir'],
+                {'do_populate_sysroot': ['sstate-outputdirs']},
+                recipe,
+            )
+            header_path = os.path.join(bb_varflags['do_populate_sysroot']['sstate-outputdirs'], bb_vars['includedir'].lstrip('/'), header)
+            try:
+                with open(header_path) as f:
+                    return f.read(), bb_vars
+            except FileNotFoundError:
+                return "", bb_vars
+
+        uuid1 = uuid.uuid4()
+        uuid2 = uuid.uuid4()
+
+        self.write_config("""
+MACHINE = "qemux86"
+TESTSTRING = "%s"
+""" % uuid1)
+        bitbake("%s -c populate_sysroot" % recipe)
+        content1, vars1 = read_components_header()
+        self.assertEqual(vars1['PACKAGE_ARCH'], "all", msg="PACKAGE_ARCH must be `all` in both builds")
+        self.assertIn(str(uuid1), content1, msg="Build 1 did not stage expected content")
+
+        self.write_config("""
+MACHINE = "qemux86vendor"
+TESTSTRING = "%s"
+""" % uuid2)
+        bitbake("%s -c populate_sysroot" % recipe)
+        content2, vars2 = read_components_header()
+        self.assertEqual(vars2['PACKAGE_ARCH'], "all", msg="PACKAGE_ARCH must be `all` in both builds")
+        self.assertIn(str(uuid2), content2, msg="Build 2 did not stage expected content")
+
+        self.write_config("""
+MACHINE = "qemux86"
+TESTSTRING = "%s"
+""" % uuid1)
+        bitbake("%s -c populate_sysroot" % recipe)
+        content3, _ = read_components_header()
+        self.assertIn(str(uuid1), content3,
+                      msg="Build 3 sysroots-components contains stale content from build 2: %s" % content3)
+
     def test_sysroot_max_shebang(self):
         """
         Summary:   Check max shebang triggers. To confirm [YOCTO #11053] is closed.

-- 
2.43.0

