Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32521.1796045921630445687
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 05:38:41 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=dGYZAyke;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4D37B1650
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 05:38:38 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B4C9A3F86F
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 05:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796045921; bh=pUrjcHy6vhc9b0B7GKCy1bSRx5j8Nh4p7uRtLCR6gxA=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=dGYZAykegye3PQybZBTKnJ0VPko+pYFs9FwmoJU061srLJqfrM+8VSxudQNyn3sPA
	 qLemcri1y+9yfY35pfmsXthjBwgt3M7ttGIEGQ9CAincTgpoUpyFmbtd6Y+gF6MTtx
	 GIKBlVrimVpE5JMxkpkbO8/49na26hnjV4ACHQgY=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [RFC PATCH 1/3] pypi: add provides for the pypi package name
Date: Mon, 30 Nov 2026 13:38:31 +0000
Message-ID: <20261130133833.2868171-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130133833.2868171-1-ross.burton@arm.com>
References: <20261130133833.2868171-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 13:38:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251599
Content-Type: text/plain; charset="utf-8"

TODO: nativesdk names are missing.
---
 meta/classes-recipe/pypi.bbclass | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta/classes-recipe/pypi.bbclass b/meta/classes-recipe/pypi.=
bbclass
index e45e3115305..6a5217f3da5 100644
--- a/meta/classes-recipe/pypi.bbclass
+++ b/meta/classes-recipe/pypi.bbclass
@@ -73,3 +73,8 @@ def pypi_package_normalise(s):
     """
     import re
     return re.sub(r"[-_.]+", "-", s).lower()
+
+# virtual provide for the package name
+# TODO: better prefix than pypi-?
+RPROVIDES:${PN} +=3D "pypi-package-${PYPI_PACKAGE}"
+PROVIDES:append:class-native =3D "pypi-package-${PYPI_PACKAGE}-native"
--=20
2.43.0

