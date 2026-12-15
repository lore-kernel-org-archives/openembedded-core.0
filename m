Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.178.1797353804419815895
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:56:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=hq946JhB;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 096B5497
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:41 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4D3513F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353803; bh=PMGMg97cz4mr7sh1Empj5LoLnDWfjRPceP8Y0Mqf5U0=;
	h=From:To:Subject:Date:From;
	b=hq946JhBnXW48NOizeGnt6FGL4S8wRckTC+6JrlwJLPrrGXeZnmlwNJPnrGWV+bad
	 UAzEyapmSm098mI5NiRVRMwTgT5OM8m2mZ7MlTlVM9wAMSSpPofBkmpPowSc6zFw7v
	 ecYsThDNxGKGXTVcqNat+4HYEUmK8QVA/vc8P0H8=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/8] classes/dlopen-rdepends: add class
Date: Tue, 15 Dec 2026 16:56:31 +0000
Message-ID: <20261215165638.3352156-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:56:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252925
Content-Type: text/plain; charset="utf-8"

There is more than just systemd using the ELF .note.dlopen metadata to
expose what libraries will be opened using dlopen() at runtime, notably
kbd and libSDL3.

Move systemd/dlopen-deps.inc into a new class called dlopen-rdepends,
and update systemd.bb to use it.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../dlopen-rdepends.bbclass}                           | 10 ++++++++--
 meta/recipes-core/systemd/systemd_262.2.bb             |  4 +---
 2 files changed, 9 insertions(+), 5 deletions(-)
 rename meta/{recipes-core/systemd/dlopen-deps.inc =3D> classes-recipe/dl=
open-rdepends.bbclass} (92%)

diff --git a/meta/recipes-core/systemd/dlopen-deps.inc b/meta/classes-rec=
ipe/dlopen-rdepends.bbclass
similarity index 92%
rename from meta/recipes-core/systemd/dlopen-deps.inc
rename to meta/classes-recipe/dlopen-rdepends.bbclass
index 18c5595d14e..16dcd24b011 100644
--- a/meta/recipes-core/systemd/dlopen-deps.inc
+++ b/meta/classes-recipe/dlopen-rdepends.bbclass
@@ -1,8 +1,14 @@
+# Generate RDEPENDS based on .note.dlopen entries in ELF files,
+# as described in this specification:
+#
+# https://uapi-group.org/specifications/specs/elf_dlopen_metadata/
+#
+# As the sonames are looked up in the pkgdata shlibs files, the
+# providers of the libraries must be in DEPENDS.
+
 PACKAGEFUNCS =3D+ "package_generate_dlopen_deps"
=20
 python package_generate_dlopen_deps() {
-    # https://systemd.io/ELF_DLOPEN_METADATA/
-
     import os, struct, json
=20
     def extract_segment(filename, segment):
diff --git a/meta/recipes-core/systemd/systemd_262.2.bb b/meta/recipes-co=
re/systemd/systemd_262.2.bb
index 1331ea24948..17f493797b0 100644
--- a/meta/recipes-core/systemd/systemd_262.2.bb
+++ b/meta/recipes-core/systemd/systemd_262.2.bb
@@ -9,7 +9,7 @@ DEPENDS:append:libc-musl =3D " libucontext"
=20
 SECTION =3D "base/shell"
=20
-inherit useradd pkgconfig meson perlnative python3native update-rc.d upd=
ate-alternatives systemd gettext bash-completion manpages features_check =
mime
+inherit useradd pkgconfig meson perlnative python3native update-rc.d upd=
ate-alternatives systemd gettext bash-completion manpages features_check =
mime dlopen-rdepends
=20
 # unmerged-usr support is deprecated upstream, taints the system and wil=
l be
 # removed in the near future. Fail the build if it is not enabled.
@@ -951,8 +951,6 @@ pkg_prerm:udev-hwdb () {
 	rm -f $D${sysconfdir}/udev/hwdb.bin
 }
=20
-require dlopen-deps.inc
-
 python do_warn_musl() {
     if d.getVar('TCLIBC') =3D=3D "musl":
         bb.warn("Using systemd with musl is experimental, see https://gi=
thub.com/systemd/systemd/blob/9ca4334/NEWS#L524 for details")
--=20
2.43.0

