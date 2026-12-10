Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23522.1796916882530025971
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 07:34:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=YTR0uKow;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3325F1476
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 07:34:39 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7FFAB3F7B4
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 07:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796916881; bh=UHhttpCKGBbUk+klD7M5H95lsmuPaKFuzZ28ajjz+sE=;
	h=From:To:Subject:Date:From;
	b=YTR0uKow3EVsLs8eahv7GuLJCjToKDRJZrsn2/bt/Ze8cjrDTgKDoyMQlcIH03EyV
	 11UbXbi2Qfv/YV/hKjBsgeGzQEYOaKZwbDfBE50j2n4SiidJkgfePeEy13XEqDZ7p3
	 8jwIrdb05K7USCb8oMHHZ5cZjLlu5JCkFZlUCXdQ=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] systemd-bootconf: disable default dependencies
Date: Thu, 10 Dec 2026 15:34:38 +0000
Message-ID: <20261210153438.568109-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 15:34:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252546
Content-Type: text/plain; charset="utf-8"

This recipe just writes a configuration file so there's no need to
depend on the toolchain.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-core/systemd/systemd-bootconf_1.00.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-core/systemd/systemd-bootconf_1.00.bb b/meta/re=
cipes-core/systemd/systemd-bootconf_1.00.bb
index 53b634ddc2f..733c1eefb1c 100644
--- a/meta/recipes-core/systemd/systemd-bootconf_1.00.bb
+++ b/meta/recipes-core/systemd/systemd-bootconf_1.00.bb
@@ -2,6 +2,7 @@ LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://${COREBASE}/meta/COPYING.MIT;md5=3D3da9cfbc=
b788c80a0384361b4de20420"
 SUMMARY =3D "Basic systemd-boot configuration files"
=20
+INHIBIT_DEFAULT_DEPS =3D "1"
 RPROVIDES:${PN} +=3D "virtual-systemd-bootconf"
 PACKAGE_ARCH =3D "${MACHINE_ARCH}"
=20
--=20
2.43.0

