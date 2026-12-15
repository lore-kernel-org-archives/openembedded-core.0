Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.181.1797353807029151204
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:56:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=U3JvfI6C;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D6C89497
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:43 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 2CA433F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353806; bh=FRSmjptzN4khDQ0TeSsi7eoqBLVnfo7n6r3S0vn4xUw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=U3JvfI6Cp74NQduTaXA2wrjPi5NveAxP1mBotERzL5tTUEo7FiO6Mo7kFQhH2NEUf
	 YJnqbyl7TuZ1F0rRQWww2I8JdjTBQ53/eEVfpjs2YphtMHAZFJot89aO3p0o0yxDsH
	 rFSManPAxiEF31qjXM0suk0FKUcCbPdSvZ+gPFgM=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/8] classes/dlopen-rdepends: merge dependencies to avoid duplicates
Date: Tue, 15 Dec 2026 16:56:35 +0000
Message-ID: <20261215165638.3352156-5-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215165638.3352156-1-ross.burton@arm.com>
References: <20261215165638.3352156-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:56:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252929
Content-Type: text/plain; charset="utf-8"

Collect the set of dependencies to add to each package before adding
them, to avoid duplicated dependencies being added to the packages when
a package contains multiple binaries that have the same dependencies.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/dlopen-rdepends.bbclass | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/meta/classes-recipe/dlopen-rdepends.bbclass b/meta/classes-r=
ecipe/dlopen-rdepends.bbclass
index 5b382853e87..5feb0c4834f 100644
--- a/meta/classes-recipe/dlopen-rdepends.bbclass
+++ b/meta/classes-recipe/dlopen-rdepends.bbclass
@@ -66,6 +66,7 @@ python package_generate_dlopen_deps() {
         if pkg.endswith("-dbg"):
             continue
=20
+        found =3D set()
         for f in files:
             # Skip symlinks, inspect executables and shared libraries.
             if cpath.islink(f):
@@ -85,14 +86,17 @@ python package_generate_dlopen_deps() {
                         # soname list contains alternatives; find the fi=
rst available provider
                         for soname in dep["soname"]:
                             if soname in shlibs:
-                                package, version =3D list(shlibs[soname]=
.values())[0]
                                 dependency =3D dep_map[dep.get("priority=
", "required")]
-                                bb.note(f"{pkg}: adding {dependency} on =
{package} via .note.dlopen")
-                                d.appendVar(f"{dependency}:{pkg}", f" {p=
ackage} (>=3D {version})")
+                                found.add((dependency, soname))
                                 break
                         else:
                             bb.warn(f"cannot find any provider for dlope=
n dependency: {dep}")
                 except oe.qa.NotELFFileError as e:
                     bb.note(f"Cannot extract ELF notes: {e}")
                     pass
+
+        for dependency, soname in found:
+            package, version =3D list(shlibs[soname].values())[0]
+            bb.note(f"{pkg}: adding {dependency} on {package} via .note.=
dlopen")
+            d.appendVar(f"{dependency}:{pkg}", f" {package} (>=3D {versi=
on})")
 }
--=20
2.43.0

