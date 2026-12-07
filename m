Received: from mta0.migadu.com (mta0.migadu.com [91.218.175.81])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13094.1796636886976273011
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:48:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sc.or.at header.s=key1 header.b=jsFKfAMW;
 spf=pass (domain: sc.or.at, ip: 91.218.175.81, mailfrom: cs@sc.or.at)
X-Envelope-To: openembedded-core@lists.openembedded.org
DKIM-Signature: a=rsa-sha256; bh=AmlC3RRKJDANxm1ogPCdKlRW75aHjiELB3CFIKzzDIQ=;
 c=simple/simple; d=sc.or.at;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636884; v=1; x=1797241684;
 b=jsFKfAMWMvuWfZAC5QtCGUZRV2yeJsK+LBIWk5+mz1ZvfN772JJjZtUnjJsX0Xx1YrcS6CZM
 fo1A6MCTGyfWs//YLO8sMgHXYcwVzuy62EVRUHqPQXSQ0IpYQR2JTrDkhuCQS/eCeLNVK4Vf2zy
 7n6cHZF6uqNgC0ZTMAUHN9FXi6OzY4V7CFpMW+Rxwdj3PV1K157UQ3jPzRSjruMyLzwknpjt3Os
 H9enE4xEWKpvwVnBOfA5ZaRKL0t7bvl+hCf/rI78yquLm0QTlQl8IglcdgkbGLb1j0qyZ1OtZQ4
 aLgAUtvrqdbcqjACqsZC4j7ul0/K7tMGdEymVUaDwdvQA==
X-Envelope-To: openembedded-core@lists.openembedded.org
Received: by smtp.migadu.com with ESMTPS id 9e4bf2269b621537;
	Mon, 07 Dec 2026 09:48:04 +0000
X-Mizu-Trace-ID: 9e4bf2269b621537
X-Migadu-Flow: FLOW_OUT
From: Christian Schaefer <cs@sc.or.at>
To: openembedded-core@lists.openembedded.org
Cc: Christian Schaefer <cs@sc.or.at>
Subject: [PATCH] uki.bbclass: support automatic device tree selection
Date: Mon,  7 Dec 2026 10:47:58 +0100
Message-ID: <20261207094758.4135748-1-cs@sc.or.at>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 09:48:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252180
Content-Type: text/plain; charset="utf-8"

Boards that share a kernel may still need different device trees.
Add UKI_DEVICETREE_AUTO so a single UKI can carry trees for multiple
boards and systemd-stub can select the matching one at boot.

Check that ukify supports --devicetree-auto only when the new setting
is used. Add a qemuarm64 selftest that checks the contents and order
of the two .dtbauto sections and verifies that no fixed .dtb is present.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Christian Schaefer <cs@sc.or.at>
---
 meta/classes-recipe/uki.bbclass     | 31 ++++++++++++++++---
 meta/lib/oeqa/selftest/cases/uki.py | 47 +++++++++++++++++++++++++++--
 2 files changed, 72 insertions(+), 6 deletions(-)

diff --git a/meta/classes-recipe/uki.bbclass b/meta/classes-recipe/uki.bbclass
index 9dd2dcb242..176d4a787b 100644
--- a/meta/classes-recipe/uki.bbclass
+++ b/meta/classes-recipe/uki.bbclass
@@ -59,6 +59,19 @@
 #   - see efi-uki-bootdisk.wks.in how to create ESP partition which hosts systemd-boot,
 #     config file(s) for systemd-boot and the UKI binaries.
 #
+#   - optional automatic device tree selection (requires ukify and systemd-stub
+#     >= 257):
+#
+#     UKI_DEVICETREE = ""
+#     UKI_DEVICETREE_AUTO = "board.dtb"
+#
+#     Each DTB is embedded as a .dtbauto section; the stub picks the one matching
+#     the firmware-provided tree. UKI_DEVICETREE is left empty because it embeds
+#     an unconditional .dtb that would always win; with only .dtbauto sections,
+#     the stub keeps the firmware-provided tree when none of them matches.
+#     If UKI_DEVICETREE_AUTO is not set, the stub will fall back to the default
+#     UKI_DEVICETREE section (if present).
+#
 
 DEPENDS += "\
     os-release \
@@ -85,6 +98,7 @@ UKI_DEVICETREE ?= "${KERNEL_DEVICETREE}"
 # .hwids directory, empty for none. systemd's tables (only aa64 for now):
 # ${STAGING_LIBDIR_NATIVE}/systemd/boot/hwids/${EFI_ARCH}
 UKI_HWIDS ?= ""
+UKI_DEVICETREE_AUTO ?= ""
 # secure boot keys and cert, needs sbsign-tools-native (meta-secure-core)
 #UKI_SB_KEY ?= ""
 #UKI_SB_CERT ?= ""
@@ -110,6 +124,7 @@ python () {
 
 # main task
 python do_uki() {
+    import shlex
     import bb.process
 
     # base ukify command, can be extended if needed
@@ -155,15 +170,23 @@ python do_uki() {
         ukify_cmd += " --cmdline='%s'" % (cmdline)
 
     # dtb
-    uki_devicetree = d.getVar('UKI_DEVICETREE')
-    if uki_devicetree:
-        for dtb in uki_devicetree.split():
+    if d.getVar('UKI_DEVICETREE_AUTO').split():
+        # Native ukify can report an unsubstituted version string.
+        help_text, _ = bb.process.run([shlex.split(d.getVar('UKIFY_CMD'))[0], '--help'])
+        if '--devicetree-auto' not in help_text:
+            bb.fatal("UKI_DEVICETREE_AUTO requires --devicetree-auto support "
+                     "(ukify and systemd-stub 257 or newer)")
+    for devicetrees, option in (
+        (d.getVar('UKI_DEVICETREE'), '--devicetree'),
+        (d.getVar('UKI_DEVICETREE_AUTO'), '--devicetree-auto'),
+    ):
+        for dtb in devicetrees.split():
             # DTBs are without sub-directories in deploy_dir
             dtb_name = os.path.basename(dtb)
             dtb_path = "%s/%s" % (deploy_dir_image, dtb_name)
             if not os.path.exists(dtb_path):
                 bb.fatal(f"ERROR: cannot find {dtb_path}.")
-            ukify_cmd += " --devicetree %s" % (dtb_path)
+            ukify_cmd += " %s %s" % (option, shlex.quote(dtb_path))
 
     # hwids, always set as ukify otherwise takes the build host's. This
     # overrides HWIDs= in UKI_CONFIG_FILE and --hwids in UKIFY_CMD.
diff --git a/meta/lib/oeqa/selftest/cases/uki.py b/meta/lib/oeqa/selftest/cases/uki.py
index 47ca26a948..a8d3e8edc3 100644
--- a/meta/lib/oeqa/selftest/cases/uki.py
+++ b/meta/lib/oeqa/selftest/cases/uki.py
@@ -6,14 +6,57 @@
 #
 
 from oeqa.selftest.case import OESelftestTestCase
-from oeqa.utils.commands import bitbake, runqemu, get_bb_var
-from oeqa.core.decorator.data import skipIfNotArch
+from oeqa.utils.commands import bitbake, runqemu, get_bb_var, get_bb_vars, runCmd
+from oeqa.core.decorator.data import skipIfNotArch, skipIfNotMachine
 from oeqa.core.decorator import OETestTag
 import oe.qemu
 
 class UkiTest(OESelftestTestCase):
     """Boot Unified Kernel Image (UKI) generated with uki.bbclass on UEFI firmware (omvf/edk2)"""
 
+    @skipIfNotMachine("qemuarm64", "uses DTBs from the arm64 kernel")
+    def test_uki_devicetree_auto(self):
+        """Embed two automatic device trees in order, without a fixed device tree."""
+
+        import hashlib
+        import json
+        from pathlib import Path
+
+        image = "core-image-minimal"
+        self.write_config("""
+# Build a UKI for the EFI systemd-boot configuration.
+EFI_PROVIDER = "systemd-boot"
+MACHINE_FEATURES:append = " efi"
+IMAGE_CLASSES:append:pn-core-image-minimal = " uki"
+
+# No initramfs is needed: the test inspects the UKI without booting it.
+INITRAMFS_IMAGE = ""
+
+# Deploy two distinct Juno trees so their order in the UKI can be checked.
+KERNEL_DEVICETREE = "arm/juno.dtb arm/juno-r1.dtb"
+# Embed them as selectable .dtbauto sections, not as a fixed .dtb.
+UKI_DEVICETREE = ""
+UKI_DEVICETREE_AUTO = "${KERNEL_DEVICETREE}"
+""")
+        bitbake("-c uki " + image)
+
+        config = get_bb_vars(["DEPLOY_DIR_IMAGE", "UKI_FILENAME", "STAGING_BINDIR_NATIVE"], image)
+        deploy = Path(config["DEPLOY_DIR_IMAGE"])
+        bindir = Path(config["STAGING_BINDIR_NATIVE"])
+        result = runCmd([
+            bindir / "python3-native/python3", bindir / "ukify",
+            "--section=.dtb:binary", "--section=.dtbauto:binary", "--json=short",
+            "inspect", deploy / config["UKI_FILENAME"],
+        ])
+        sections = json.loads(result.output)
+
+        self.assertNotIn(".dtb", sections)
+        self.assertIn(".dtbauto", sections)
+        embedded_hashes = [section["sha256"] for section in sections[".dtbauto"]]
+        expected_hashes = [hashlib.sha256((deploy / name).read_bytes()).hexdigest()
+                           for name in ("juno.dtb", "juno-r1.dtb")]
+        self.assertEqual(embedded_hashes, expected_hashes)
+
     @skipIfNotArch(['i586', 'i686', 'x86_64'])
     @OETestTag("runqemu")
     def test_uki_boot_systemd(self):
