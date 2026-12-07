Received: from mta0.migadu.com (mta0.migadu.com [91.218.175.199])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13089.1796637835288351053
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 02:03:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sc.or.at header.s=key1 header.b=Ow+6i6r1;
 spf=pass (domain: sc.or.at, ip: 91.218.175.199, mailfrom: cs@sc.or.at)
X-Envelope-To: openembedded-core@lists.openembedded.org
DKIM-Signature: a=rsa-sha256; bh=0AFHGQsdXbKmH17T/QyercgQXWVck+qeLYMXOOnGs1c=;
 c=simple/simple; d=sc.or.at;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796637833; v=1; x=1797242633;
 b=Ow+6i6r1llWOzJb44xTE3nNkvRkGvHpue6ijSvmnSOrMC7BaRBUq7qa3FVtGAtvw8p6IYW1v
 4wHdt/CgZMIZdupS6G5DyZ0F4yc9TpthXQ8K82c8XyNr9fZgVMKleBo4pCA0eRknIOT5HP6J1n+
 c4IAlcIkAxeO/nIxhbb9D74m239F1GKau3QlAACRkVvazBS4FTViC/hhuSY6DphSz7MckzfmX7v
 dX7pOu8dD2mkLlF9UNIrNQNfUVfKirN+NnOhCvH/HXUrjVqltHctAlj70c5o4QNl/kpLIqybIyo
 uXYYRQ9dOKpHozQLjLQt+t/WgWkyJciRXiMlSJjaSLpSA==
X-Envelope-To: openembedded-core@lists.openembedded.org
Received: by smtp.migadu.com with ESMTPS id 61eaf1e031ad7a76;
	Mon, 07 Dec 2026 10:03:53 +0000
X-Mizu-Trace-ID: 61eaf1e031ad7a76
X-Migadu-Flow: FLOW_OUT
From: Christian Schaefer <cs@sc.or.at>
To: openembedded-core@lists.openembedded.org
Cc: Christian Schaefer <cs@sc.or.at>
Subject: [PATCH] systemd-boot-cfg: support Type #1 entries for unified kernel images
Date: Mon,  7 Dec 2026 11:03:46 +0100
Message-ID: <20261207100346.4147199-1-cs@sc.or.at>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:03:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252182
Content-Type: text/plain; charset="utf-8"

A distro may want an explicit boot entry for a UKI rather than relying
on automatic discovery. Allow SYSTEMD_BOOT_UKI to name the image on the
EFI System Partition. The entry can then carry its own title, version
and sort key. Leave kernel entries unchanged when no UKI is configured.

Add a selftest that checks the generated entry on qemuarm64 and
qemux86-64, including the EFI architecture on each.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Christian Schaefer <cs@sc.or.at>
---
 meta/classes-recipe/systemd-boot-cfg.bbclass  | 23 +++++++++++++++++
 .../oeqa/selftest/cases/efibootpartition.py   | 25 +++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/meta/classes-recipe/systemd-boot-cfg.bbclass b/meta/classes-recipe/systemd-boot-cfg.bbclass
index 66403ff552..ea3fe970cd 100644
--- a/meta/classes-recipe/systemd-boot-cfg.bbclass
+++ b/meta/classes-recipe/systemd-boot-cfg.bbclass
@@ -4,11 +4,20 @@
 # SPDX-License-Identifier: MIT
 #
 
+require conf/image-uefi.conf
+
 SYSTEMD_BOOT_CFG ?= "${S}/loader.conf"
 SYSTEMD_BOOT_ENTRIES_DIR ?= "${S}/entries"
 SYSTEMD_BOOT_ENTRIES ?= ""
 SYSTEMD_BOOT_TIMEOUT ?= "10"
 
+# Optional: write Type #1 entries that reference a UKI instead of a kernel.
+# SYSTEMD_BOOT_UKI is the UKI's path on the ESP, e.g. "/EFI/Linux/${UKI_FILENAME}".
+SYSTEMD_BOOT_UKI ?= ""
+SYSTEMD_BOOT_UKI_TITLE ?= "${DISTRO_NAME}"
+SYSTEMD_BOOT_UKI_VERSION ?= ""
+SYSTEMD_BOOT_UKI_SORT_KEY ?= ""
+
 # Uses MACHINE specific KERNEL_IMAGETYPE
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
@@ -47,6 +56,7 @@ python build_efi_cfg() {
     if not os.path.exists(entries_dir):
         os.makedirs(entries_dir)
 
+    uki = d.getVar('SYSTEMD_BOOT_UKI')
     for label in labels.split():
         localdata = d.createCopy()
 
@@ -57,6 +67,19 @@ python build_efi_cfg() {
         except OSError:
             bb.fatal('Unable to open %s' % entryfile)
 
+        if uki:
+            entrycfg.write('title %s\n' % d.getVar('SYSTEMD_BOOT_UKI_TITLE'))
+            sort_key = d.getVar('SYSTEMD_BOOT_UKI_SORT_KEY')
+            if sort_key:
+                entrycfg.write('sort-key %s\n' % sort_key)
+            version = d.getVar('SYSTEMD_BOOT_UKI_VERSION')
+            if version:
+                entrycfg.write('version %s\n' % version)
+            entrycfg.write('architecture %s\n' % d.getVar('EFI_ARCH'))
+            entrycfg.write('uki %s\n' % uki)
+            entrycfg.close()
+            continue
+
         entrycfg.write('title %s\n' % label)
 
         kernel = localdata.getVar("KERNEL_IMAGETYPE")
diff --git a/meta/lib/oeqa/selftest/cases/efibootpartition.py b/meta/lib/oeqa/selftest/cases/efibootpartition.py
index b896558e62..19175282f0 100644
--- a/meta/lib/oeqa/selftest/cases/efibootpartition.py
+++ b/meta/lib/oeqa/selftest/cases/efibootpartition.py
@@ -5,6 +5,8 @@
 # SPDX-License-Identifier: MIT
 #
 
+from pathlib import Path
+
 from oeqa.selftest.case import OESelftestTestCase
 from oeqa.utils.commands import bitbake, runqemu, get_bb_var
 from oeqa.core.decorator.data import skipIfNotMachine
@@ -12,6 +14,29 @@ import oe.qemu
 
 class GenericEFITest(OESelftestTestCase):
     """EFI booting test class"""
+
+    def test_systemd_boot_uki_entry(self):
+        """Generate a UKI entry with the EFI architecture of the target machine."""
+        recipe = "systemd-bootconf"
+        for machine, efi_arch in (("qemuarm64", "aa64"), ("qemux86-64", "x64")):
+            with self.subTest(machine=machine):
+                self.write_config(f"""
+MACHINE = "{machine}"
+SYSTEMD_BOOT_UKI = "/EFI/test.efi"
+SYSTEMD_BOOT_UKI_TITLE = "Test OS"
+SYSTEMD_BOOT_UKI_VERSION = "1.0"
+SYSTEMD_BOOT_UKI_SORT_KEY = "test-os"
+""")
+                bitbake("-c configure " + recipe)
+                entry = Path(get_bb_var("SYSTEMD_BOOT_ENTRIES_DIR", recipe)) / "boot.conf"
+                self.assertCountEqual(entry.read_text().splitlines(), [
+                    "title Test OS",
+                    "sort-key test-os",
+                    "version 1.0",
+                    f"architecture {efi_arch}",
+                    "uki /EFI/test.efi",
+                ])
+
     @skipIfNotMachine("qemux86-64", "test is qemux86-64 specific currently")
     def test_boot_efi(self):
         image = "core-image-minimal"
