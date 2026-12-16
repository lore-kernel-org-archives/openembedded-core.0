Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6506.1797410601022779771
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 00:43:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lg8QdSQC;
 spf=pass (domain: gmail.com, ip: 209.85.218.48, mailfrom: michalwsieron@gmail.com)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so279618966b.1
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 00:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410599; x=1798015399; darn=lists.openembedded.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5DEcOg6pHpVZsINIQJeMyT5K4YY3kuBfWxeE8cWPcA=;
        b=lg8QdSQCChkQgarkmNWcJlDZxHqXH+roR/GSu+YeM6EPqpMvZA6H2UV7raLRlHyTcB
         P2Vs6g1UeC9UWzHr7z9m5eRq2Jj+qkMQQ8hnzkV1VwV1FcMYp1AbF2l+FOrLYpkFFEzL
         gWZ+fzUeLuOZSxSAJy1CC4cmdbF9PETVvNdikDo6NOpffKHZ51Mj9/clcOyaPpRhS4Z9
         x/3eCyGR7oE9GjCOGUjDHGNnNvT5PZhs/r7MmlG98jVruFj7xgpEDJR7WqCANzd1/eMI
         YcXyFOQoIseL58idYc4r41aoHdPL591e+Bd1ftY1brGynOJk/b8U+uUUkmi9uT/7WX70
         qQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410599; x=1798015399;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W5DEcOg6pHpVZsINIQJeMyT5K4YY3kuBfWxeE8cWPcA=;
        b=kSDP58BqGm8ZfYmMKlsmh8Lj++tt1pR3JEyTrUljw1it8/aQ9IcNMK/HFTtsgSpyih
         Kvbt996/AwhvHCY1+r2V7gU2KM+HGsltg79oNjhBpttA/GYXZBws/wsi2A0KCwjZ+OkL
         u7Q80NvkaOXziMU6JyAV9Zn1u9iPotFkD4AVP9a7v6MHLMGVNFtFiTznoZPg23N6zsCI
         sQ8+GiqKZET0e1Jps6QEZZ9QVSgzUz5jF3JO8ZZa23daf1N9vj7LlFgqBAa/y3YiRGvp
         9JFttiVAg4T/53N5v3kcrpV2tQvuNDzuzMbinl/VhqbsmnfwjxeS//aRy1d6Go+brMv1
         w4rw==
X-Gm-Message-State: AB4q+uEj37c8k9xjYcLLBBrm9XUG/c0hmy9aI5cpCkBZWwdw3VxOvWSR
	lfA2p2p/qLzlVu5QfQBf2RAmpKnRZGnTixjQ3XkOEWQXuTZj1L9QTSJ1
X-Gm-Gg: AZFdTZcaSSIQ72UQqx/dPDvTEqI/PG/xF0b8bzcngosuKejKIxGtp4/h0kOrZSZSdDg
	f89zBp72aMa7EfhT7T1pYQI5Ed35pU7FMt7rOZlzVOTXmvL8OLbcxoy/sdBQq8NGGBSLwjOhi83
	Id7jAA2Pgd2u1P0N3MFk2/G4Xifph0Nt4lXd3HStpntleB7flWGtXUszkBbNIedzqukTV68RqFC
	lbGvasOghbWA31uPyGnr5ogsI/PneeEbSLUhw6t2DVd9pCqqtUTlc88lYUGfIXVIpOeUg85v4md
	3vKnYwFSJbqkKc68JnVBkqQDelaXRPo9584RGOV08gDbzMhkVMTUwCnaiH6DFobJWwTe36bLQj2
	zFNMTGdHYudgoDn8gO7Vl/mUGaGrFejuNL6qj+Tb9Wa6yEtC2xs1T95c3W7zOvhFsjwCzBP+oCC
	jkWpCPajrsWBBQXqcfgJO3vPsriX+BmukXqPdUpiccYBwWVBJtynzTsSYACc9HSBnEWgTMKSkP+
	X5rHqBXpwEfpEuutrg/CIN7++hyNeYMNMDMZhxZl9TVBzG/3SjhI5Ciz3Ulr41e9NfAjvYmR9dS
	PKsqnCZuFdAtcP7bneS0icURXNOW8z5FYbbfwdMRDCklvWdnPXIIjT5lfS4cW89c+iGQ+gJs6R0
	=
X-Received: by 2002:a17:907:948d:b0:c56:76f2:efe5 with SMTP id a640c23a62f3a-c5676f2f413mr89745266b.8.1797410599365;
        Wed, 16 Dec 2026 00:43:19 -0800 (PST)
Return-Path: <michalwsieron@gmail.com>
Received: from [127.0.1.1] ([193.28.84.166])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb121bsm58877866b.35.2026.12.16.00.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:18 -0800 (PST)
From: Michal Sieron <michalwsieron@gmail.com>
X-Google-Original-From: Michal Sieron <michal.sieron@nokia.com>
Date: Wed, 16 Dec 2026 09:42:15 +0100
Subject: [PATCH v2 1/3] oeqa: New test for bug 16556
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-allarch-case-v2-1-3f66fbbf79d9@nokia.com>
References: <20261216-allarch-case-v2-0-3f66fbbf79d9@nokia.com>
In-Reply-To: <20261216-allarch-case-v2-0-3f66fbbf79d9@nokia.com>
To: openembedded-core@lists.openembedded.org
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michal Sieron <michal.sieron@nokia.com>
X-Mailer: b4 0.15.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:43:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253068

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

