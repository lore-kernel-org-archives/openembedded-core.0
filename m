Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.180.1797353806386613624
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:56:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=eXfmrwEm;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2A20D497
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:43 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 742353F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353805; bh=74QKR9EtN1+x6zfmwOwGTj8ke8oNu4yQYCuGujrvA0E=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=eXfmrwEm7sUdNpGAaKpUaQiW45VxAtZFVrbAWsR16uL4dJr0AQOdC7XbOuzB6D6I2
	 lQsqPcY0r1p7U7bLioHaat+qtO2OPEDMUZLRI4E+m9UjqEjCRgTBViGWkPJG90VXBL
	 Doyaw1F0OlTm3nAhLUbXHIyuuPz61AlHNa0ihky0=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/8] classes/dlopen-rdepends: add option to ignore some dependencies
Date: Tue, 15 Dec 2026 16:56:34 +0000
Message-ID: <20261215165638.3352156-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215165638.3352156-1-ross.burton@arm.com>
References: <20261215165638.3352156-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:56:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252928
Content-Type: text/plain; charset="utf-8"

Recipes may try to dlopen() libraries that we don't have any packages
for (for example, libSDL3 loads libsteam_api.so for Steam storage), which
will cause warnings.

Add DLOPEN_DEPENDS_IGNORE_FEATURES, a list of feature keywords to ignore.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/dlopen-rdepends.bbclass | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/meta/classes-recipe/dlopen-rdepends.bbclass b/meta/classes-r=
ecipe/dlopen-rdepends.bbclass
index e2b8ed065db..5b382853e87 100644
--- a/meta/classes-recipe/dlopen-rdepends.bbclass
+++ b/meta/classes-recipe/dlopen-rdepends.bbclass
@@ -8,6 +8,9 @@
=20
 PACKAGEFUNCS =3D+ "package_generate_dlopen_deps"
=20
+# List of feature names to ignore when generating dependencies
+DLOPEN_DEPENDS_IGNORE_FEATURES ?=3D ""
+
 python package_generate_dlopen_deps() {
     import os, struct, json
=20
@@ -55,6 +58,7 @@ python package_generate_dlopen_deps() {
     }
=20
     shlibs =3D oe.package.read_shlib_providers(d)
+    feature_ignores =3D d.getVar("DLOPEN_DEPENDS_IGNORE_FEATURES").split=
()
=20
     for pkg, files in pkgfiles.items():
         # Skip -dbg packages as we won't need to generate dependencies f=
or those
@@ -73,6 +77,11 @@ python package_generate_dlopen_deps() {
                     elf =3D oe.qa.ELFFile(f)
                     elf.open()
                     for dep in parse(extract_segment(f, ".note.dlopen"),=
 elf.isLittleEndian()):
+                        # If a feature name is specified, check the igno=
re list
+                        if "feature" in dep and dep["feature"] in featur=
e_ignores:
+                            bb.note("f{pkg}: ignoring .note.dlopen featu=
re {dep['feature']}")
+                            continue
+
                         # soname list contains alternatives; find the fi=
rst available provider
                         for soname in dep["soname"]:
                             if soname in shlibs:
--=20
2.43.0

