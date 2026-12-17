Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3257.1797543411290857178
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 13:36:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=nXQPtvQ5;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1D973143D
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:36:48 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 650C33F632
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797543410; bh=iyk2euZQfXmH3nYhQhRnfSiiJNED9aaMQS2+pjSwe44=;
	h=From:To:Subject:Date:From;
	b=nXQPtvQ5jdjAOklGlQYPr3RsEJFWZg9f8yXBKpxpxDOEf/ey/BPTrn8lqGgmW5iVP
	 p8km1h39sNzn0aFlclniXe/DSXX+xwA+7bX/Nbch91Ft42rEcSdML2ffIHUdiK1J9Z
	 RQ5UTiornsjEXrfY00epCqteQvydZ5+ntiw3kgV4=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] dpkg: consolidate DEPENDS
Date: Thu, 17 Dec 2026 21:36:47 +0000
Message-ID: <20261217213647.4124698-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:36:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253242
Content-Type: text/plain; charset="utf-8"

First:
- ncurses isn't a dependency as we disable dselect.
- gettext is provided by the gettext class.

At that point the lists are effectively identical, so have a single
DEPENDS and let class extension do its magic.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/dpkg/dpkg.inc | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/meta/recipes-devtools/dpkg/dpkg.inc b/meta/recipes-devtools/=
dpkg/dpkg.inc
index 70a3c12daee..086ca1bc250 100644
--- a/meta/recipes-devtools/dpkg/dpkg.inc
+++ b/meta/recipes-devtools/dpkg/dpkg.inc
@@ -4,8 +4,7 @@ HOMEPAGE =3D "https://salsa.debian.org/dpkg-team/dpkg"
 DESCRIPTION =3D "The primary interface for the dpkg suite is the dselect=
 program. A more low-level and less user-friendly interface is available =
in the form of the dpkg command."
 SECTION =3D "base"
=20
-DEPENDS =3D "zlib bzip2 perl ncurses libmd"
-DEPENDS:class-native =3D "bzip2-native zlib-native virtual/update-altern=
atives-native gettext-native perl-native libmd-native"
+DEPENDS =3D "virtual/update-alternatives bzip2 perl libmd zlib"
 RDEPENDS:${PN} =3D "${VIRTUAL-RUNTIME_update-alternatives} perl"
 RDEPENDS:${PN}:class-native =3D ""
=20
--=20
2.43.0

