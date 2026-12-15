Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.884.1797375921308035711
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:05:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=bor2dYuT;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EE923143D
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:05:17 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 391973F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797375920; bh=6hY9EWw3Yn5KJPxgDLjBm9QogOUQ29nwit1HKHfphcc=;
	h=From:To:Subject:Date:From;
	b=bor2dYuT/i8Z9C/qKtyrLLnrE+YpH1nKcB3Pk3tpWBm3XolDTUTXkhjkuOkjJRpyY
	 xp114fBqc/gYvv9ctd6PyfPHT889IK3J78qaGn9TqORX1PaAyErWSTK1sRHki8P9MF
	 2dS9nytratDVnqgGJ8L5iV2BBSYZGGBNzIU1z8gs=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] libx11: remove redundant xorgproto-native DEPENDS
Date: Tue, 15 Dec 2026 23:05:12 +0000
Message-ID: <20261215230512.2547392-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:05:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252955
Content-Type: text/plain; charset="utf-8"

Since libX11 1.6.8[1] the native tool makekeys doesn't depend on X
headers being available, so we no longer need to depend on
xorgproto-native.

[1] libx11 a121b7b0 ("Remove makekeys dependency on X headers")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb b/meta/recip=
es-graphics/xorg-lib/libx11_1.8.14.bb
index 3f02ffd2461..18ba53245ca 100644
--- a/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
+++ b/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
@@ -9,11 +9,7 @@ require xorg-lib-common.inc
 LICENSE =3D "BSD-1-Clause AND HPND AND HPND-sell-variant AND ISC AND MIT=
"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D8f2a1d92c4a50eedcf7c12672b908=
851"
=20
-DEPENDS +=3D "xorgproto \
-            xtrans \
-            libxcb \
-            xorgproto-native \
-            "
+DEPENDS +=3D "xorgproto xtrans libxcb"
=20
 PROVIDES =3D "virtual/libx11"
=20
--=20
2.43.0

