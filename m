Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76623.1797259813415420446
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 06:50:13 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=tliPwQiX;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CC196143D
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:50:09 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A42363F628
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797259812; bh=dw9kXa9xdlvoI2W3HclfDbByblpWIufFbj7iQO2l32s=;
	h=From:To:Subject:Date:From;
	b=tliPwQiX7eJECyKQfIBM1DDSowgJDGGSRWErMgH0H3mx2YY+tw3f13pvGFbK0dsHU
	 0tpxvS9YxJ7+77nrzql0lQxxXNdCMjCL0Z7OBg2pk3WH4oLrXZQ/Ko0PVp9tsKOBJh
	 bl9Vnw1dxEBkDbW4xfeVdRVjbxtsyuR7dmalKbns=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] packagegroup-self-hosted: remove unzip
Date: Mon, 14 Dec 2026 14:50:08 +0000
Message-ID: <20261214145010.1771494-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 14:50:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252806
Content-Type: text/plain; charset="utf-8"

busybox provides an unzip that is featureful enough, so we don't need to
directly depend on Info-ZIP's unmaintained unzip.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-core/packagegroups/packagegroup-self-hosted.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-core/packagegroups/packagegroup-self-hosted.bb =
b/meta/recipes-core/packagegroups/packagegroup-self-hosted.bb
index a17ff3eb9a6..6c72b5ffd8d 100644
--- a/meta/recipes-core/packagegroups/packagegroup-self-hosted.bb
+++ b/meta/recipes-core/packagegroups/packagegroup-self-hosted.bb
@@ -166,7 +166,6 @@ RDEPENDS:packagegroup-self-hosted-extended =3D "\
     tar \
     tcl \
     texinfo \
-    unzip \
     usbutils \
     watchdog \
     wget \
--=20
2.43.0

