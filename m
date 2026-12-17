Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3081.1797543236950974334
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 13:33:57 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=lZprRgUk;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CDF5D1476
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:33:53 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 1919D3F632
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797543236; bh=+72vDpNVus2zNPHKCzfLdhF2SQciQJDF/NZ8aXvq6Ko=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=lZprRgUkAVW1Wa01oXwX0fOFl0qjnotVRQb5AW0UiQHj8fKmCyx1zCPYfhEsgxs6c
	 PdWtk610bzwhHjUAOUbYbvaopYAuGmSBYT6zX4bhwcLhIuwbiafAn4cpX2XhMh30Sv
	 OcylNkIOqemN0jCr+6xG4pAzv5juIfxIxzx8BS5A=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/4] file: clean up bzip2 DEPENDS
Date: Thu, 17 Dec 2026 21:33:51 +0000
Message-ID: <20261217213352.4091339-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217213352.4091339-1-ross.burton@arm.com>
References: <20261217213352.4091339-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:34:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253239
Content-Type: text/plain; charset="utf-8"

Now that we don't have bzip2-replacement-native[1] we can remove spurious
bzip2-native DEPENDS. This is already added if the bz2 PACKAGECONFIG is
enabled.

[1] oe-core c52ce524b86 ("bzip2: drop the bzip2-replacement-native provid=
er")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/file/file_5.48.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/file/file_5.48.bb b/meta/recipes-devto=
ols/file/file_5.48.bb
index e05feb53c2c..4d602714285 100644
--- a/meta/recipes-devtools/file/file_5.48.bb
+++ b/meta/recipes-devtools/file/file_5.48.bb
@@ -9,7 +9,7 @@ LICENSE =3D "BSD-2-Clause"
 LIC_FILES_CHKSUM =3D "file://COPYING;beginline=3D2;md5=3D0251eaec1188b20=
d9a72c502ecfdda1b"
=20
 DEPENDS =3D "file-replacement-native"
-DEPENDS:class-native =3D "bzip2-native"
+DEPENDS:class-native =3D ""
=20
 GIT_TAG =3D "FILE${@d.getVar('PV').replace('.', '_')}"
 SRC_URI =3D "git://github.com/file/file.git;branch=3Dmaster;protocol=3Dh=
ttps;tag=3D${GIT_TAG} \
--=20
2.43.0

