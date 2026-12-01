Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17685.1796149035478102944
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 10:17:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=QmrwQkX/;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 19655497
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 10:17:12 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 866993F86F
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 10:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796149034; bh=UrkGzeNzvR6FGndyZGrsmR19mviB+AHDt2FxiYQSd0Y=;
	h=From:To:Subject:Date:From;
	b=QmrwQkX/lJgCpCzBPlNMqjR3tujHQfBS8hUzpyMYwTGPAK1IqX8H1rwPnR41tVR+u
	 qw++QdfDOr+x3rh7dOyDeT/tNNqef0QM8MudU1+S1JnZl2v6IACYPmIcDk/qC4Vs6W
	 ptzBeHluB0f60PZ1V7v/0QF3HpaF8HmUmu8+mvoc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] blueprint-compiler: don't split the packaging
Date: Tue,  1 Dec 2026 18:17:09 +0000
Message-ID: <20261201181710.3598526-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 18:17:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251769
Content-Type: text/plain; charset="utf-8"

There's no point splitting the Python library code into a separate
package as the binary in /usr/bin is an entrypoint that calls directly
into it.  Just package everything into ${PN}.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../blueprint-compiler/blueprint-compiler_0.22.2.bb          | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.2=
2.2.bb b/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.22.2.=
bb
index a9e271f6ad1..82c1e61623f 100644
--- a/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.22.2.bb
+++ b/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.22.2.bb
@@ -20,9 +20,6 @@ do_install:append () {
     sed -i -e '1s|^#!.*|#!${USRBINPATH}/env python3|' ${D}${bindir}/blue=
print-compiler
 }
=20
-PACKAGES +=3D "${PN}-python"
-
-FILES:${PN}-python =3D "${PYTHON_SITEPACKAGES_DIR}"
-RDEPENDS:${PN}-python =3D "python3-pygobject"
+RDEPENDS:${PN} =3D "python3-pygobject"
=20
 BBCLASSEXTEND =3D "native"
--=20
2.43.0

