Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7911.1796390127843709934
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:15:27 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=OUGkI0E0;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8FE7914BF
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 05:15:24 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 130FC3F632
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 05:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796390127; bh=PbUVFEimGH6fBALOZP6otDshxqda3QWRuPxKTFRZuEk=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=OUGkI0E0cMof17GxkG+NEMEN4fvAbcqJ6VN3K6Fi1Yac0Z7kzOH9E2zEzsfefdHlv
	 4niqbH9k7COwcfgCKF47Dvb5eqdCp2AGrqa+Bex0OtiXuzI6ucLUq0k79EYm2l8Emy
	 Ny4ooYIwROKswG+bhFx0c0AbaGdKjkrmzKJT9HSc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 8/8] oeqa/selftest/sdk: add install tests for all SDK_ARCHIVE_TYPE variants
Date: Fri,  4 Dec 2026 13:15:19 +0000
Message-ID: <20261204131519.3476966-8-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131519.3476966-1-ross.burton@arm.com>
References: <20261204131519.3476966-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:15:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251976
Content-Type: text/plain; charset="utf-8"

Add tests to verify that the SDK installs correctly with each of the
archive types. The test is minimal: success is defined as the SDK
installing and an environment script being present.

The 7zip type has to be conditional on meta-oe being present, as 7zip is
in that layer.

Also check that the required host tools are present, so hosts with a
minimal set of tools don't fail.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/lib/oeqa/selftest/cases/sdk.py | 43 ++++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/selftest/cases/sdk.py b/meta/lib/oeqa/selftest=
/cases/sdk.py
index ee1e4ca4200..dec8882cdee 100644
--- a/meta/lib/oeqa/selftest/cases/sdk.py
+++ b/meta/lib/oeqa/selftest/cases/sdk.py
@@ -13,7 +13,7 @@ import select
 from tempfile import TemporaryDirectory
=20
 from oeqa.selftest.case import OESelftestTestCase
-from oeqa.utils.commands import bitbake, get_bb_vars
+from oeqa.utils.commands import bitbake, get_bb_var, get_bb_vars
=20
 class SDKTests(OESelftestTestCase):
=20
@@ -123,3 +123,44 @@ IMAGE_INSTALL:append =3D " selftest-hello"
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
+    def test_sdk_install_7z(self):
+        if not get_bb_var('LAYERDIR_meta-oe'):
+            self.skipTest("Test needs meta-oe for 7zip")
+        if not shutil.which("7z"):
+            self.skipTest("Test needs 7z on the host")
+        self.do_install_with_compression("7z")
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

