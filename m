Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.79213.1797265818577204028
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 08:30:19 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=B4pvwDOi;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 18FE41476
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:30:15 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 6547E3F628
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797265817; bh=Pd/3bNbKjNsGFvtNsrSSgebnDY5rW9VOSdRIzYmYM5k=;
	h=From:To:Subject:Date:From;
	b=B4pvwDOisHQIrufp9zRlnXV8wb1509KoX1+r4LV+dfZXC1Ch0DdSWBERJBqxQxmoA
	 xn7abFNmzIjPheA77FZH5Dvtd1nLVel79S4Jj/VvMLptJi2k1BgFCvNZhkyFVUL3Jg
	 7rrg1maPJJENQr/FtnH02bfUzB5rr0f7mOnRLpe8=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2] gzip: clean up DEFS assignment
Date: Mon, 14 Dec 2026 16:30:12 +0000
Message-ID: <20261214163013.2027625-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 16:30:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252850
Content-Type: text/plain; charset="utf-8"

This recipe sets DEFS=3D"NO_ASM" to because if assembler is supported and
the target is 32-bit x86 with musl, TEXTRELs are generated that broke
musl[1]. This case is now detected upstream in 1.15[2], so we shouldn't
need to disable assembler code anymore.

However, since this was added we now warn on any TEXTRELs, so enabling
the assembler results in build warnings on x86.  I suspect the hand-coded
assembler is not significantly faster than the C when compiled with a
modern compiler as the assembler for x86 was added in at least 1993.

Switch from a slightly mysterious export of DEFS to a configure cached
variable assignment, add a comment explaining the situation, and move
the other cached value to match.

[1] oe-core cc41d3b14c7 ("gzip: Fix build with musl")
[2] gzip 3d8a75c ("build: Fix broken executable on 32-bit x86 systems
    with musl libc")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-extended/gzip/gzip.inc | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-extended/gzip/gzip.inc b/meta/recipes-extended/=
gzip/gzip.inc
index 12232dd4dac..fecb3ab68c7 100644
--- a/meta/recipes-extended/gzip/gzip.inc
+++ b/meta/recipes-extended/gzip/gzip.inc
@@ -5,11 +5,14 @@ HOMEPAGE =3D "http://www.gnu.org/software/gzip/"
 SECTION =3D "console/utils"
=20
 inherit autotools texinfo
-export DEFS =3D "NO_ASM"
+
+# The hand-coded assembler is only for x86/680x0/ia64, doesn't work on m=
usl,
+# and causes TEXTREL warnings with glibc. Disable it.
+CACHED_CONFIGUREVARS =3D "gzip_cv_assembler=3Dno"
+CACHED_CONFIGUREVARS:append:libc-musl =3D " gl_cv_func_fflush_stdin=3Dye=
s"
=20
 EXTRA_OEMAKE:class-target =3D "GREP=3D${base_bindir}/grep"
 EXTRA_OEMAKE:append:class-nativesdk =3D " GREP=3Dgrep"
-EXTRA_OECONF:append:libc-musl =3D " gl_cv_func_fflush_stdin=3Dyes "
=20
 do_install:append () {
 	if [ "${base_bindir}" !=3D "${bindir}" ]; then
--=20
2.43.0

