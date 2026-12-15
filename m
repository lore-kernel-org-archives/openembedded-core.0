Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5171.1797367414024087004
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 12:43:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=LoIITmOX;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B5FB2143D
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:43:30 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 0DC1A3F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797367413; bh=cJYq6IeZnAgW/eaKgZ4etgtVjJw6UvFXCzB8AAEyYc4=;
	h=From:To:Subject:Date:From;
	b=LoIITmOXmdvcOgE8nLJ5YR6h162vmk3N58lwaOzSWtXKBBHsls7K5noD9+I+R+wY3
	 kVCPeaOiMjmKz5M7atF74jfLNXb0GxUP9sxW3LlkCeevxsrwb/p6ZI3F0lZN/L3Til
	 ANpjI3ZrxW8NARXTc58/Fnf5NeVOiiljbcEnZStY=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] classes/meson-routines: clean up meson_array()
Date: Tue, 15 Dec 2026 20:43:28 +0000
Message-ID: <20261215204328.2467880-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 20:43:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252950
Content-Type: text/plain; charset="utf-8"

Meson listifies all data from cross files now, and muon (an alternative
meson implementation) requires lists instead of bare strings, so simply
take the the string and split it into a list as the shell would, using
shlex.split().

This means some entries in the cross files turn from:

  objcopy =3D 'objcopy'

into:

  objcopy =3D ['objcopy']

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/meson-routines.bbclass | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/classes-recipe/meson-routines.bbclass b/meta/classes-re=
cipe/meson-routines.bbclass
index a944a8fff1c..cb096ab8010 100644
--- a/meta/classes-recipe/meson-routines.bbclass
+++ b/meta/classes-recipe/meson-routines.bbclass
@@ -7,8 +7,8 @@
 inherit siteinfo
=20
 def meson_array(var, d):
-    items =3D d.getVar(var).split()
-    return repr(items[0] if len(items) =3D=3D 1 else items)
+    import shlex
+    return repr(shlex.split(d.getVar(var)))
=20
 # Map our ARCH values to what Meson expects:
 # http://mesonbuild.com/Reference-tables.html#cpu-families
--=20
2.43.0

