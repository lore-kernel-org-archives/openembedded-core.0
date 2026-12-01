Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9534.1796127466468108004
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:17:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=jHsn69cB;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1604E1570
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 04:17:43 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 8E5383F871
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 04:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796127465; bh=rYv/N9kRCXLvu406AoSfBg9GNbkn2ZCQqqsSGMWHI5U=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=jHsn69cBGrk7zuEPQwUIZMAPDm3AlE2vw4HA5h+PifTGNbyEBnv7vJeoDQCgs/iqJ
	 iFBRp0BEBdY2zo8rc9j4p8uBJ25vG5zpzdHi2pBIaJAK+er7udCBX0Y7b/I5jWEthW
	 kLrw4fI0Vms9xRrMOmnnplgG+VpVN0ub3l6IMld0=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/8] build-appliance-image: use bsdtar instead of zip to create the .zip
Date: Tue,  1 Dec 2026 12:17:35 +0000
Message-ID: <20261201121743.1889751-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201121743.1889751-1-ross.burton@arm.com>
References: <20261201121743.1889751-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:17:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251723
Content-Type: text/plain; charset="utf-8"

Info-Zip was last released in 2008 and is both entirely unmaintained and
accumulating CVEs.

libarchive's 'bsdtar' can create zip files, so use that to create the
zip file instead.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-core/images/build-appliance-image_15.0.0.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/images/build-appliance-image_15.0.0.bb b/m=
eta/recipes-core/images/build-appliance-image_15.0.0.bb
index 80ff2f775c0..2045b67df60 100644
--- a/meta/recipes-core/images/build-appliance-image_15.0.0.bb
+++ b/meta/recipes-core/images/build-appliance-image_15.0.0.bb
@@ -19,7 +19,7 @@ IMAGE_ROOTFS_EXTRA_SPACE =3D "41943040"
 # Do a quiet boot with limited console messages
 APPEND +=3D "rootfstype=3Dext4 quiet"
=20
-DEPENDS =3D "zip-native python3-pip-native"
+DEPENDS =3D "libarchive-native python3-pip-native"
 IMAGE_FSTYPES =3D "wic.vmdk wic.vhd wic.vhdx"
=20
 inherit core-image features_check
@@ -149,7 +149,7 @@ create_bundle_files () {
 	ln -sf ${IMGDEPLOYDIR}/${IMAGE_NAME}.wic.vmdk Yocto_Build_Appliance/Yoc=
to_Build_Appliance.vmdk
 	ln -sf ${IMGDEPLOYDIR}/${IMAGE_NAME}.wic.vhdx Yocto_Build_Appliance/Yoc=
to_Build_Appliance.vhdx
 	ln -sf ${IMGDEPLOYDIR}/${IMAGE_NAME}.wic.vhd Yocto_Build_Appliance/Yoct=
o_Build_Appliance.vhd
-	zip -r ${IMGDEPLOYDIR}/Yocto_Build_Appliance-${DATETIME}.zip Yocto_Buil=
d_Appliance
+	bsdtar -caf ${IMGDEPLOYDIR}/Yocto_Build_Appliance-${DATETIME}.zip Yocto=
_Build_Appliance/
 	ln -sf Yocto_Build_Appliance-${DATETIME}.zip ${IMGDEPLOYDIR}/Yocto_Buil=
d_Appliance.zip
 }
 create_bundle_files[vardepsexclude] =3D "DATETIME"
--=20
2.43.0

