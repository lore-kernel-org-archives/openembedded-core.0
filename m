Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7713.1796390127180075965
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:15:27 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=ayISp4t4;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F219D14BF
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 05:15:23 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 6AE493F632
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 05:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796390126; bh=hvkNdIQWlVuUZwXqLlaku0XL/7K1N1xFnFh+1KzH2tE=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=ayISp4t4Iq2C9RiNrC/mPshvKV6EilBDXXzD9GkHmJlZA7T2C7IBpOSuhUg/6nSp9
	 q1MoZ53a3nNYZlXWgV2apmixtOUvOYxnUMEuASRjNgJuAr2X7MGQmwfU89KDxgZXGC
	 iUEwplR6UZMD0pqJO2GgvDvwguwvIpftd5h4smAk=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 7/8] populate_sdk_base: fix typo in error message
Date: Fri,  4 Dec 2026 13:15:18 +0000
Message-ID: <20261204131519.3476966-7-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131519.3476966-1-ross.burton@arm.com>
References: <20261204131519.3476966-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:15:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251975
Content-Type: text/plain; charset="utf-8"

When listing the valid SDK_ARCHIVE_TYPEs, the value should be "7zip" not
"7z".

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/populate_sdk_base.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-recipe/populate_sdk_base.bbclass b/meta/classes=
-recipe/populate_sdk_base.bbclass
index 35d2f203399..f29e12c27c1 100644
--- a/meta/classes-recipe/populate_sdk_base.bbclass
+++ b/meta/classes-recipe/populate_sdk_base.bbclass
@@ -115,7 +115,7 @@ python () {
        d.setVar('SDK_ARCHIVE_CMD',
          'cd ${SDK_OUTPUT}/${SDKPATH}; tar ${SDKTAROPTS} -cf - . | xz ${=
SDK_XZ_OPTIONS} > ${SDKDEPLOYDIR}/${TOOLCHAIN_OUTPUTNAME}.${SDK_ARCHIVE_T=
YPE}')
     else:
-        bb.fatal("Invalid SDK_ARCHIVE_TYPE: %s, the supported SDK archiv=
e types are: zip, 7z, tar.xz, tar.zst" % d.getVar('SDK_ARCHIVE_TYPE'))
+        bb.fatal("Invalid SDK_ARCHIVE_TYPE: %s, the supported SDK archiv=
e types are: zip, 7zip, tar.xz, tar.zst" % d.getVar('SDK_ARCHIVE_TYPE'))
 }
=20
 SDK_RDEPENDS =3D "${TOOLCHAIN_TARGET_TASK} ${TOOLCHAIN_HOST_TASK}"
--=20
2.43.0

