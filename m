Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77545.1797261728242945709
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=UF/vjy0n;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.47, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso28239085e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261727; x=1797866527; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rBF4JdQBm9O1fRd/84WIHYXP0AmD09YdtkafB6/e/Lw=;
        b=UF/vjy0nPdKYZ8pFlrHfrbepNsgpUazv6NwafJg9M+6WdaxfFtTHOyWFo3EK3kj6iX
         Me7Y9bR3bU5XjyLCnyeMj5xwlNNFQTW+1kbDzWzDJYqYRkidOfcJR0GFv4lq0+V2o+Zo
         ohIC1JA6SNxcN1BzrIO95J+O8PIS4f5phUuOs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261727; x=1797866527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rBF4JdQBm9O1fRd/84WIHYXP0AmD09YdtkafB6/e/Lw=;
        b=i/+u9RMuoWTgQ1wgVSiOmLQZXyoykWXXnoS2GzJm0Z4UVTEgNIRf4s/x3k6VvtdOj1
         MeouHH6u7NXp5PJ81q2rx+B2Es8SgVkp6DQ2MBsbWjqrIo5bEiEaNemL2Exj+V7J61Px
         tdZDhVaxhbkSuHfn1XZZvalqJO0TAOlF2QiChxFW22vjoJd9Sxz57PEhRKl6ht9WGSM3
         uEmEL2+3mmohmMyGtPrukET1bOuPTqHYxGLZ2R3/Hp0/mEedI8ECQfiyIEAvqiK/1Ir2
         y/d+S/KpVy/6tJ/z7Csrfu1iGyvDYHU2E+QxkDe+IgiryIlRH6VVaiA4uAoEIr9OJFGN
         D/1w==
X-Gm-Message-State: APuU4Z9hloPPGNGXr959JSUNbeXEfxFWt3VgnhIu8Qoipi5I7+BHowWY
	miZ+mwFxZq/PWZfK1APVJteRyIjVxcOGoxV3jrJuhYcwz3jXKNedeeiFMrWCwKnHSuHeu5EmBZV
	6BY7cD+k=
X-Gm-Gg: AZFdTZexA7KrOKlqVm+KVauL4bALWCTECZ5ebkubAqe18wr76UvAMuAv4QI6PyPQomk
	zNVvrrkHo1pgFnCKQl6YFxASuYYmACefy8dE4ZasKDJVT47i/dn+NY5OGVJG/TI+mlf845rE98z
	E44OZB9U3FtE5TJvZcCWFSU3nAj29iGwWF4dHYuAOt7TXFf7LytZzDjT8UDFkw9yGO5fyN0rUX8
	mgUnbMn7svGFpPLvFi8BfF1ZxbC9A//4CIWaBGNEmCAXD4dt8Q66HxYx3wGm7v97gMMapxH/4R6
	e9f2jTUhfyW2PRcylg+iPY7r9TQ/6vglsyd8cYnRcvM5nlghRKAPJQ9pQWNYt2jnxWEAV3QzB7s
	Rf7oj90P0iKazguN06br/o+cbMIVI0IWg0kZqkQcFr6bZJf6889HKRzfpDyB3NCylde8SXspr5i
	aLwmI8wSw4RGEeu7T7mxhLa2FiQXZ9dWlayjY0u56rKsE/Z0T1A+jko3KGWBN3XXHKbwIF0sq5Z
	3pm76qVSsVnqTpEJqlSizsj3Y4t0wszd3VzqIFLTCV5LEekkuylZXuHIdCWjmF1NnJgUp789l28
	GVLoaR9Ij40/RgSSGe0uIU4NBEXdX4uMk+gFglyQ+eReOcAS96ZhyNep
X-Received: by 2002:a05:600c:c172:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd8156d39fmr65128095e9.7.1797261726665;
        Mon, 14 Dec 2026 07:22:06 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.04
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:05 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 06/26] testimage/testsdk: Use getBool() for TESTIMAGE_AUTO and QEMU_USE_KVM
Date: Mon, 14 Dec 2026 15:21:37 +0000
Message-ID: <20261214152157.592491-6-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252818
Content-Type: text/plain; charset="utf-8"

Convert to use boolean values and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/testimage.bbclass                | 12 ++++++------
 meta/classes-recipe/testsdk.bbclass                  |  2 +-
 .../fragments/yocto-autobuilder/autobuilder.conf     |  2 +-
 meta/conf/templates/default/local.conf.sample        |  2 +-
 meta/lib/oeqa/selftest/cases/barebox.py              |  2 +-
 meta/lib/oeqa/selftest/cases/sdk.py                  |  2 +-
 meta/lib/oeqa/selftest/cases/uboot.py                |  4 ++--
 meta/lib/oeqa/selftest/cases/uki.py                  |  4 ++--
 meta/lib/oeqa/selftest/cases/wic.py                  |  2 +-
 meta/lib/oeqa/targetcontrol.py                       |  2 +-
 10 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/meta/classes-recipe/testimage.bbclass b/meta/classes-recipe/testimage.bbclass
index 35eadef1f6d..95f7bab9fba 100644
--- a/meta/classes-recipe/testimage.bbclass
+++ b/meta/classes-recipe/testimage.bbclass
@@ -14,9 +14,9 @@ inherit image-artifact-names
 # - then bitbake core-image-sato -c testimage. That will run a standard suite of tests.
 #
 # The tests can be run automatically each time an image is built if you set
-# TESTIMAGE_AUTO = "1"
+# TESTIMAGE_AUTO = True
 
-TESTIMAGE_AUTO ??= "0"
+TESTIMAGE_AUTO ??= False
 
 # Skip the default initramfs image in auto
 TESTIMAGE_AUTO_SKIP_IMAGES ??= "${INITRAMFS_IMAGE}"
@@ -55,7 +55,7 @@ TESTIMAGE_FAILED_QA_ARTIFACTS += "${@bb.utils.contains('DISTRO_FEATURES', 'ptest
 # TEST_OVERALL_TIMEOUT can be used to set the maximum time in seconds the tests will be allowed to run (defaults to no limit).
 # TEST_QEMUPARAMS can be used to pass extra parameters to qemu, e.g. "-m 1024" for setting the amount of ram to 1 GB.
 # TEST_RUNQEMUPARAMS can be used to pass extra parameters to runqemu, e.g. "gl" to enable OpenGL acceleration.
-# QEMU_USE_KVM can be set to "" to disable the use of kvm (by default it is enabled if target_arch == build_arch or both of them are x86 archs)
+# QEMU_USE_KVM can be set to False to disable the use of kvm (by default it is enabled if target_arch == build_arch or both of them are x86 archs)
 
 # TESTIMAGE_BOOT_PATTERNS can be used to override certain patterns used to communicate with the target when booting,
 # if a pattern is not specifically present on this variable a default will be used when booting the target.
@@ -97,7 +97,7 @@ TEST_SUITES ?= "${DEFAULT_TEST_SUITES}"
 
 RECIPE_HOSTTOOLS += "ip ping ps scp ssh stty"
 
-QEMU_USE_KVM ?= "1"
+QEMU_USE_KVM ?= True
 TEST_QEMUBOOT_TIMEOUT ?= "1000"
 TEST_OVERALL_TIMEOUT ?= ""
 TEST_TARGET ?= "qemu"
@@ -290,7 +290,7 @@ def testimage_main(d):
     boottime = int(d.getVar("TEST_QEMUBOOT_TIMEOUT"))
 
     # Get use_kvm
-    kvm = oe.qemu.qemu_use_kvm(d.getVar('QEMU_USE_KVM'), d.getVar('TARGET_ARCH'))
+    kvm = oe.qemu.qemu_use_kvm(d.getBool('QEMU_USE_KVM'), d.getVar('TARGET_ARCH'))
 
     # Get OVMF
     ovmf = d.getVar("QEMU_USE_OVMF")
@@ -525,7 +525,7 @@ def package_extraction(d, test_suites):
 testimage_main[vardepsexclude] += "BB_ORIGENV DATETIME"
 
 python () {
-    if oe.types.boolean(d.getVar("TESTIMAGE_AUTO") or "False") and \
+    if d.getBool("TESTIMAGE_AUTO") and \
       d.getVar("PN") not in d.getVar("TESTIMAGE_AUTO_SKIP_IMAGES").split():
         bb.build.addtask("testimage", "do_build", "do_image_complete", d)
 }
diff --git a/meta/classes-recipe/testsdk.bbclass b/meta/classes-recipe/testsdk.bbclass
index 3cecdf63dab..0f3bf3b4cb8 100644
--- a/meta/classes-recipe/testsdk.bbclass
+++ b/meta/classes-recipe/testsdk.bbclass
@@ -52,7 +52,7 @@ do_testsdkext[nostamp] = "1"
 do_testsdkext[network] = "1"
 
 python () {
-    if oe.types.boolean(d.getVar("TESTIMAGE_AUTO") or "False"):
+    if d.getBool("TESTIMAGE_AUTO"):
         bb.build.addtask("testsdk", None, "do_populate_sdk", d)
         bb.build.addtask("testsdkext", None, "do_populate_sdk_ext", d)
 }
diff --git a/meta/conf/fragments/yocto-autobuilder/autobuilder.conf b/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
index 1f16c87d98a..73ae20ab45e 100644
--- a/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
+++ b/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
@@ -1,7 +1,7 @@
 BB_CONF_FRAGMENT_SUMMARY = "Set default variables for Yocto Project Autobuilder builds"
 BB_CONF_FRAGMENT_DESCRIPTION = "Default variables for Yocto Project Autobuilder builds"
 
-QEMU_USE_KVM ?= 'True'
+QEMU_USE_KVM ?= True
 INHERIT += 'report-error'
 PREMIRRORS = ''
 BB_GENERATE_MIRROR_TARBALLS = '1'
diff --git a/meta/conf/templates/default/local.conf.sample b/meta/conf/templates/default/local.conf.sample
index a4178edff11..0e903e42ec8 100644
--- a/meta/conf/templates/default/local.conf.sample
+++ b/meta/conf/templates/default/local.conf.sample
@@ -145,7 +145,7 @@ USER_CLASSES ?= "buildstats"
 # run tests against any SDK that are built. To enable this uncomment these lines.
 # See meta/classes-recipe/test{image,sdk}.bbclass for further details.
 #IMAGE_CLASSES += "testimage testsdk"
-#TESTIMAGE_AUTO:qemuall = "1"
+#TESTIMAGE_AUTO:qemuall = True
 
 #
 # Interactive shell configuration
diff --git a/meta/lib/oeqa/selftest/cases/barebox.py b/meta/lib/oeqa/selftest/cases/barebox.py
index 3f8f232432d..a209d28e4ad 100644
--- a/meta/lib/oeqa/selftest/cases/barebox.py
+++ b/meta/lib/oeqa/selftest/cases/barebox.py
@@ -29,7 +29,7 @@ class BareboxTest(OESelftestTestCase):
         self.write_config("""
 QB_DEFAULT_KERNEL = "barebox-dt-2nd.img"
 PREFERRED_PROVIDER_virtual/bootloader = "barebox"
-QEMU_USE_KVM = "False"
+QEMU_USE_KVM = False
 """)
 
         bitbake("virtual/bootloader core-image-minimal")
diff --git a/meta/lib/oeqa/selftest/cases/sdk.py b/meta/lib/oeqa/selftest/cases/sdk.py
index ec1690e1277..61c9acb38c9 100644
--- a/meta/lib/oeqa/selftest/cases/sdk.py
+++ b/meta/lib/oeqa/selftest/cases/sdk.py
@@ -94,7 +94,7 @@ IMAGE_INSTALL:append = " selftest-hello"
 
         image = "core-image-minimal"
 
-        self.write_config('QEMU_USE_KVM = "1"')
+        self.write_config('QEMU_USE_KVM = True')
 
         # generate image and SDK
         bitbake(f"{image}")
diff --git a/meta/lib/oeqa/selftest/cases/uboot.py b/meta/lib/oeqa/selftest/cases/uboot.py
index 556b1277330..cea76eab90b 100644
--- a/meta/lib/oeqa/selftest/cases/uboot.py
+++ b/meta/lib/oeqa/selftest/cases/uboot.py
@@ -34,7 +34,7 @@ class UBootTest(OESelftestTestCase):
         self.write_config("""
 QB_DEFAULT_BIOS = "u-boot.bin"
 PREFERRED_PROVIDER_virtual/bootloader = "u-boot"
-QEMU_USE_KVM = "False"
+QEMU_USE_KVM = False
 """)
         bitbake("virtual/bootloader core-image-minimal")
 
@@ -64,7 +64,7 @@ QEMU_USE_KVM = "False"
         self.assertEqual(host_arch, build_arch, 'HOST_ARCH %s and BUILD_ARCH %s must match for KVM' % (host_arch, build_arch))
 
         self.write_config("""
-QEMU_USE_KVM = "1"
+QEMU_USE_KVM = True
 
 # Using u-boot in EFI mode, need ESP partition for grub/systemd-boot/kernel etc
 IMAGE_FSTYPES:pn-core-image-minimal:append = " wic"
diff --git a/meta/lib/oeqa/selftest/cases/uki.py b/meta/lib/oeqa/selftest/cases/uki.py
index 47ca26a9489..ae48e18ea22 100644
--- a/meta/lib/oeqa/selftest/cases/uki.py
+++ b/meta/lib/oeqa/selftest/cases/uki.py
@@ -48,7 +48,7 @@ QB_DEFAULT_KERNEL = "none"
 UKI_CMDLINE = "rootwait root=LABEL=root console=${KERNEL_CONSOLE}"
 
 # disable kvm, breaks boot
-QEMU_USE_KVM = ""
+QEMU_USE_KVM = False
 
 IMAGE_CLASSES:remove = 'testimage'
 """ % (image))
@@ -110,7 +110,7 @@ UKI_CMDLINE = "rootwait root=LABEL=root console=${KERNEL_CONSOLE}"
 UKI_DEVICETREE = ""
 
 # disable kvm, breaks boot
-QEMU_USE_KVM = ""
+QEMU_USE_KVM = False
 
 IMAGE_CLASSES:remove = 'testimage'
 """
diff --git a/meta/lib/oeqa/selftest/cases/wic.py b/meta/lib/oeqa/selftest/cases/wic.py
index 1ce3255407e..b29b8a2d27c 100644
--- a/meta/lib/oeqa/selftest/cases/wic.py
+++ b/meta/lib/oeqa/selftest/cases/wic.py
@@ -1681,7 +1681,7 @@ QB_DEFAULT_BIOS = "u-boot.bin"
 QB_DRIVE_TYPE = "/dev/vd"
 
 # disable kvm, breaks boot
-QEMU_USE_KVM = ""
+QEMU_USE_KVM = False
 
 IMAGE_CLASSES:remove = 'testimage'
 """
diff --git a/meta/lib/oeqa/targetcontrol.py b/meta/lib/oeqa/targetcontrol.py
index 6510f9fcd08..6e3fa6003ce 100644
--- a/meta/lib/oeqa/targetcontrol.py
+++ b/meta/lib/oeqa/targetcontrol.py
@@ -108,7 +108,7 @@ class QemuTarget(BaseTarget):
         dump_dir = d.getVar("TESTIMAGE_DUMP_DIR")
         if not dump_dir:
             dump_dir = os.path.join(d.getVar('LOG_DIR'), 'runtime-hostdump')
-        use_kvm = oe.qemu.qemu_use_kvm(d.getVar('QEMU_USE_KVM'), d.getVar('TARGET_ARCH'))
+        use_kvm = oe.qemu.qemu_use_kvm(d.getBool('QEMU_USE_KVM'), d.getVar('TARGET_ARCH'))
 
         # Log QemuRunner log output to a file
         import oe.path
