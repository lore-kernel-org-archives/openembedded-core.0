Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2312.1796405060138135776
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 09:24:20 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=m47AdYh6;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 81F1314BF
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 09:24:16 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id F41A23F86F
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 09:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796405059; bh=eAyDq36DHloZnXcO/eGrgljCmRYZtpVQ8PNFZanFBo4=;
	h=From:To:Subject:Date:From;
	b=m47AdYh6rJHTcazmBiZUQ1qvuRXRT84keV8TBV50HwxkiiVhDPdfilTHFkVP6c2+V
	 BdspRAPinvUerPFqEQR/c477rPFX0D1w5n7Yx5mww5bDCi7T7Jv4qpIwd8KsafJcXH
	 V4gq04ASVJVhmXCc/ywhDS3NUcO+0h7pm9uqwhtU=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] oeqa/selftest/sdk: add install tests for all SDK_ARCHIVE_TYPE variants
Date: Fri,  4 Dec 2026 17:24:17 +0000
Message-ID: <20261204172417.2882691-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 17:24:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252007
Content-Type: text/plain; charset="utf-8"

Add tests to verify that the SDK installs correctly with each of the
archive types. The test is minimal: success is defined as the SDK
installing and an environment script being present.

Also check that the required host tools are present, so hosts with a
minimal set of tools don't fail.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/lib/oeqa/selftest/cases/sdk.py | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/sdk.py b/meta/lib/oeqa/selftest=
/cases/sdk.py
index ee1e4ca4200..ec1690e1277 100644
--- a/meta/lib/oeqa/selftest/cases/sdk.py
+++ b/meta/lib/oeqa/selftest/cases/sdk.py
@@ -123,3 +123,37 @@ IMAGE_INSTALL:append =3D " selftest-hello"
             self.logger.debug(f"runqemu works in SDK: {runqemu_works}\n{=
output}")
=20
             self.assertTrue(runqemu_works, f"runqemu does not work in SD=
K\n{output}")
+
+class SDKInstallTests(OESelftestTestCase):
+
+    def do_install_with_compression(self, compression):
+        image =3D "core-image-minimal"
+
+        self.write_config(f"""
+SDK_ARCHIVE_TYPE =3D "{compression}"
+""")
+        bitbake(f"{image} -c populate_sdk")
+
+        with TemporaryDirectory() as tmpdir:
+            vars =3D get_bb_vars(["SDK_DEPLOY", "TOOLCHAIN_OUTPUTNAME"],=
 image)
+            sdk_installer =3D os.path.join(vars["SDK_DEPLOY"], vars["TOO=
LCHAIN_OUTPUTNAME"] + ".sh")
+            # Install the SDK
+            subprocess.check_call([sdk_installer, "-y", "-d", tmpdir])
+            # Verify that at least environment scripts were created
+            environment_scripts =3D glob.glob(os.path.join(tmpdir, "envi=
ronment-setup-*"))
+            self.assertTrue(environment_scripts)
+
+    def test_sdk_install_tar_xz(self):
+        if not shutil.which("xz"):
+            self.skipTest("Test needs xz on the host")
+        self.do_install_with_compression("tar.xz")
+
+    def test_sdk_install_tar_zst(self):
+        if not shutil.which("zstd"):
+            self.skipTest("Test needs zstd on the host")
+        self.do_install_with_compression("tar.zst")
+
+    def test_sdk_install_zip(self):
+        if not shutil.which("unzip"):
+            self.skipTest("Test needs unzip on the host")
+        self.do_install_with_compression("zip")
--=20
2.43.0

