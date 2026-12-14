Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76622.1797259813285857496
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 06:50:13 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=dWuGrdZe;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 052CB1476
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:50:10 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 517993F8C6
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797259812; bh=uO3vy9RA5/lvYAukesqwBVRBVuXyxySM188wJLYtrJs=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=dWuGrdZekD3x6RtnwnRWv2/yZPOOT0KtU2XA3R/i9NzaEhN46+4iW6K7kV3QWPiXI
	 4D6L+sjT+Rkj023BG+AMDMvOxVlOLEPl/f7NQ3TE7bFJEdX0I55jszyfhMRoDf0+Ve
	 gBFF2NGFtneHtlel8ZGOeCjqfBm4vaiYjiG9N9kc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] packagegroup-core-base-utils: remove unzip
Date: Mon, 14 Dec 2026 14:50:09 +0000
Message-ID: <20261214145010.1771494-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214145010.1771494-1-ross.burton@arm.com>
References: <20261214145010.1771494-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 14:50:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252805
Content-Type: text/plain; charset="utf-8"

busybox provides an unzip that is featureful enough, so we don't need to
directly depend on Info-ZIP's unmaintained unzip.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../packagegroups/packagegroup-core-base-utils.bb                | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-extended/packagegroups/packagegroup-core-base-u=
tils.bb b/meta/recipes-extended/packagegroups/packagegroup-core-base-util=
s.bb
index 4bf8007afed..8893b9c30a2 100644
--- a/meta/recipes-extended/packagegroups/packagegroup-core-base-utils.bb
+++ b/meta/recipes-extended/packagegroups/packagegroup-core-base-utils.bb
@@ -50,7 +50,6 @@ RDEPENDS:${PN} =3D "\
     shadow-base \
     tar \
     time \
-    unzip \
     util-linux \
     ${VIRTUAL-RUNTIME_vim} \
     wget \
--=20
2.43.0

