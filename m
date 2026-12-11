Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9267.1796986242428391375
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:50:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=gNsAYgUo;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1A6CE1476
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:50:39 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5BE6D3F632
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796986241; bh=V6CrnrH5pOsXWviBcwMVEetx4S3wHMDjVFxBJKL9fsQ=;
	h=From:To:Subject:Date:From;
	b=gNsAYgUoO+4GdODpjUJuVoL07fPTeGul18PmlFbQLhL5KtGuxPQAPRXlkrbxNkMJF
	 3OTRn2x2Ynz4BYjBaOkqEcK5gEPDWPZBRMuULWhXI5XfuzGdEIEWKBjgs+n8Narg6f
	 k4jOcJEp/y4DZehxGqayN4hRR8HgQz85T7FlWCdA=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/4] python3-cython: remove overrides for RDEPENDS
Date: Fri, 11 Dec 2026 10:50:24 +0000
Message-ID: <20261211105037.3608665-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:50:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252615
Content-Type: text/plain; charset="utf-8"

There's no need to have explicit RDEPENDS for target and nativesdk,
when they're effectively identical.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/python/python3-cython_3.2.9.bb | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/meta/recipes-devtools/python/python3-cython_3.2.9.bb b/meta/=
recipes-devtools/python/python3-cython_3.2.9.bb
index 3457a914901..70e31ea79a4 100644
--- a/meta/recipes-devtools/python/python3-cython_3.2.9.bb
+++ b/meta/recipes-devtools/python/python3-cython_3.2.9.bb
@@ -23,7 +23,7 @@ do_install:append() {
     mv ${D}${bindir}/cygdb ${D}${bindir}/cygdb3
 }
=20
-RDEPENDS:${PN}:class-target +=3D "\
+RDEPENDS:${PN} +=3D "\
     python3-misc \
     python3-netserver \
     python3-pkgutil \
@@ -33,14 +33,4 @@ RDEPENDS:${PN}:class-target +=3D "\
     python3-xml \
 "
=20
-RDEPENDS:${PN}:class-nativesdk +=3D "\
-    nativesdk-python3-misc \
-    nativesdk-python3-netserver \
-    nativesdk-python3-pkgutil \
-    nativesdk-python3-pyparsing \
-    nativesdk-python3-setuptools \
-    nativesdk-python3-shell \
-    nativesdk-python3-xml \
-"
-
 BBCLASSEXTEND =3D "native nativesdk"
--=20
2.43.0

