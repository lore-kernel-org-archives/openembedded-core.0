Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9356.1796127467709292875
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:17:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=HZMdcgKX;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 522181477
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 04:17:44 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id CAB773F86F
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 04:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796127467; bh=hI2b95mDsFlqm/w4DqE5MBY0QwID1Qer8oGYCpL8xyE=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=HZMdcgKXX8UnbrLRNbrUk1PB0wByA6zwXMCeC81+cANvuAJnsy7pCuFcn+ycyBTdg
	 oisRQlvyXJPxmczT4WCta9AmAi8EnUWfI2zlbUYW4FEIbNRePO/zCBg0/dR2c38yWc
	 cwiV4egT93n2/gXLf4uZqu6UzDQ708v6Tm8XynE4=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/8] classes/image_types: use bsdtar instead of zip to create the .zip
Date: Tue,  1 Dec 2026 12:17:37 +0000
Message-ID: <20261201121743.1889751-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201121743.1889751-1-ross.burton@arm.com>
References: <20261201121743.1889751-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:17:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251725
Content-Type: text/plain; charset="utf-8"

Info-Zip was last released in 2008 and is both entirely unmaintained and
accumulating CVEs.

libarchive's 'bsdtar' can create zip files, so use that to create the
zip file instead.

We need to change the default value for ZIP_COMPRESSION_LEVEL. Any users
who had set this explicitly will need to update it appropriately.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/image_types.bbclass | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/classes-recipe/image_types.bbclass b/meta/classes-recip=
e/image_types.bbclass
index a5637c2226c..99bf54a1588 100644
--- a/meta/classes-recipe/image_types.bbclass
+++ b/meta/classes-recipe/image_types.bbclass
@@ -61,7 +61,7 @@ def imagetypes_getdepends(d):
 XZ_COMPRESSION_LEVEL ?=3D "-6"
 XZ_INTEGRITY_CHECK ?=3D "crc32"
=20
-ZIP_COMPRESSION_LEVEL ?=3D "-9"
+ZIP_COMPRESSION_LEVEL ?=3D "9"
=20
 7ZIP_COMPRESSION_LEVEL ?=3D "9"
 7ZIP_COMPRESSION_METHOD ?=3D "BZip2"
@@ -382,7 +382,7 @@ CONVERSION_CMD:bz2 =3D "pbzip2 -f -k ${IMAGE_NAME}.${=
type}"
 CONVERSION_CMD:xz =3D "xz -f -k -c ${XZ_COMPRESSION_LEVEL} ${XZ_DEFAULTS=
} --check=3D${XZ_INTEGRITY_CHECK} ${IMAGE_NAME}.${type} > ${IMAGE_NAME}.$=
{type}.xz"
 CONVERSION_CMD:lz4 =3D "lz4 -f -9 -z -l ${IMAGE_NAME}.${type} ${IMAGE_NA=
ME}.${type}.lz4"
 CONVERSION_CMD:lzo =3D "lzop -f -9 ${IMAGE_NAME}.${type}"
-CONVERSION_CMD:zip =3D "zip ${ZIP_COMPRESSION_LEVEL} ${IMAGE_NAME}.${typ=
e}.zip ${IMAGE_NAME}.${type}"
+CONVERSION_CMD:zip =3D "bsdtar -c --format zip --options zip:compression=
-level=3D${ZIP_COMPRESSION_LEVEL} -f ${IMAGE_NAME}.${type}.zip ${IMAGE_NA=
ME}.${type}"
 CONVERSION_CMD:7zip =3D "7za a -mx=3D${7ZIP_COMPRESSION_LEVEL} -mm=3D${7=
ZIP_COMPRESSION_METHOD} ${IMAGE_NAME}.${type}.${7ZIP_EXTENSION} ${IMAGE_N=
AME}.${type}"
 CONVERSION_CMD:zst =3D "zstd -f -k -c ${ZSTD_DEFAULTS} ${IMAGE_NAME}.${t=
ype} > ${IMAGE_NAME}.${type}.zst"
 CONVERSION_CMD:sum =3D "sumtool -i ${IMAGE_NAME}.${type} -o ${IMAGE_NAME=
}.${type}.sum ${JFFS2_SUM_EXTRA_ARGS}"
@@ -408,7 +408,7 @@ CONVERSION_DEPENDS_bz2 =3D "pbzip2-native"
 CONVERSION_DEPENDS_xz =3D "xz-native"
 CONVERSION_DEPENDS_lz4 =3D "lz4-native"
 CONVERSION_DEPENDS_lzo =3D "lzop-native"
-CONVERSION_DEPENDS_zip =3D "zip-native"
+CONVERSION_DEPENDS_zip =3D "libarchive-native"
 CONVERSION_DEPENDS_7zip =3D "7zip-native"
 CONVERSION_DEPENDS_zst =3D "zstd-native"
 CONVERSION_DEPENDS_sum =3D "mtd-utils-native"
--=20
2.43.0

