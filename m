Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16483.1796747463535583882
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 08:31:04 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=kUknlAXQ;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0771F1476
	for <openembedded-core@lists.openembedded.org>; Tue,  8 Dec 2026 08:31:00 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 575B33F86F
	for <openembedded-core@lists.openembedded.org>; Tue,  8 Dec 2026 08:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747462; bh=2sK4KmfFvmo+tWhKDpSlIzan9vMqMh1dbyvogzVfwZI=;
	h=From:To:Subject:Date:From;
	b=kUknlAXQM+7NV66csN5puLcW+Ep4fHmiCAcw4dBjXjEOTZQ8Gx1MIPZQ1YC41A/qG
	 Q5Zj9ooCLeUxmPu8m6fJHUNslCmzPtolFY2ULLdvq+6JKDr/rQv8o2k7qFBctDAB2b
	 5n1Ipc5+GwyUAmJc3rBw667iJ8eKvAklDsUPJVOk=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] libxrender: use meson instead of autotools
Date: Tue,  8 Dec 2026 16:30:57 +0000
Message-ID: <20261208163057.3237150-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 16:31:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252299
Content-Type: text/plain; charset="utf-8"

This recipe has meson build files since 0.9.13, so use them.

[1] libxrender 01c4bb ("meson: Add option to build with meson")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb b/meta/r=
ecipes-graphics/xorg-lib/libxrender_0.9.13.bb
index 667f469e690..7bf0b6b286c 100644
--- a/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb
+++ b/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb
@@ -13,10 +13,11 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dd8bc71986d=
3b9b3639f6dfd6fac8f196"
=20
 DEPENDS +=3D "virtual/libx11 xorgproto"
=20
+XORGBUILDCLASS =3D "meson"
+
 PE =3D "1"
=20
 XORG_PN =3D "libXrender"
=20
 BBCLASSEXTEND =3D "native nativesdk"
 SRC_URI[sha256sum] =3D "3fe88c609df6782e1e7af2e4de36b2563d70cd70ff7dcb1c=
da561ad64912bb64"
-
--=20
2.43.0

