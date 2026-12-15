Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.177.1797353804837715945
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:56:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=ujF7w01r;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AD220143D
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:41 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 05B643F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353804; bh=1QE3L1P9WapckpZ06p5ucwM5tzbEglEwKq7LcTZz9ls=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=ujF7w01rFg7tJ4nCfMQsXq9Msy/EJ2TVMahF6gGbOXkv5nkAoLJcOyRurxh1vIboG
	 qtud7cwF0XU16LvJhzsy4LrNT56fTManZhIVqtTeP90RMZulQi6qbV3yms0yJKoe0t
	 fFKHb0DXWOII+w2RfscsLLkZR53ybrJrU45xX1Ek=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/8] classes/dlopen-rdepends: clean up loop and warnings
Date: Tue, 15 Dec 2026 16:56:32 +0000
Message-ID: <20261215165638.3352156-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215165638.3352156-1-ross.burton@arm.com>
References: <20261215165638.3352156-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:56:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252926
Content-Type: text/plain; charset="utf-8"

Use for/else to avoid having a 'found' boolean, and show all of the
dependency information (such as the description) when searching fails.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/dlopen-rdepends.bbclass | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/meta/classes-recipe/dlopen-rdepends.bbclass b/meta/classes-r=
ecipe/dlopen-rdepends.bbclass
index 16dcd24b011..17adac0a902 100644
--- a/meta/classes-recipe/dlopen-rdepends.bbclass
+++ b/meta/classes-recipe/dlopen-rdepends.bbclass
@@ -74,17 +74,15 @@ python package_generate_dlopen_deps() {
                     elf.open()
                     for dep in parse(extract_segment(f, ".note.dlopen"),=
 elf.isLittleEndian()):
                         # soname list contains alternatives; find the fi=
rst available provider
-                        found =3D False
                         for soname in dep["soname"]:
                             if soname in shlibs:
                                 package, version =3D list(shlibs[soname]=
.values())[0]
                                 dependency =3D dep_map[dep["priority"]]
                                 bb.note(f"{pkg}: adding {dependency} on =
{package} via .note.dlopen")
                                 d.appendVar(f"{dependency}:{pkg}", f" {p=
ackage} (>=3D {version})")
-                                found =3D True
                                 break
-                        if not found:
-                            bb.warn(f"cannot find any provider for dlope=
n dependency: {dep['soname']}")
+                        else:
+                            bb.warn(f"cannot find any provider for dlope=
n dependency: {dep}")
                 except oe.qa.NotELFFileError as e:
                     bb.note(f"Cannot extract ELF notes: {e}")
                     pass
--=20
2.43.0

