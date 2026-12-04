Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7906.1796390124034340319
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:15:24 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=GiMm3pw2;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C61481655
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 05:15:20 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 41F2E3F632
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 05:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796390123; bh=OxXTPLa1fx7pQc+HF/7Z44MGdfJZLYaOI2j/ai1927I=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=GiMm3pw2xQx95kimR59xN/mMG5TcMHB4fkyG2vAq1x1sl3rnAI9hYMDTK9D0TttH7
	 MuhJV2yKuvKq4iotFNroty78tVPwuV1RGJ/Bn0SR0veJDCYBajtbp8V0TW/XlQtKCS
	 ZocwicmGhb8zRD98hE32DY0fHEk/xodCrTku2Q+Y=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 2/8] python3-flit-core: remove native dependency on unzip-native
Date: Fri,  4 Dec 2026 13:15:13 +0000
Message-ID: <20261204131519.3476966-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131519.3476966-1-ross.burton@arm.com>
References: <20261204131519.3476966-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:15:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251970
Content-Type: text/plain; charset="utf-8"

python_pep517_do_bootstrap_install doesn't use unzip anymore, so we can
remove this dependency.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/python/python3-flit-core_4.2.0.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb b/me=
ta/recipes-devtools/python/python3-flit-core_4.2.0.bb
index 5f490ca3032..a13147ba930 100644
--- a/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb
+++ b/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb
@@ -14,7 +14,6 @@ inherit pypi python_flit_core
=20
 # Need to install by hand as there's a dependency loop
 DEPENDS:remove:class-native =3D " python3-build-native python3-installer=
-native"
-DEPENDS:append:class-native =3D " unzip-native"
=20
 do_compile:class-native () {
     python_flit_core_do_manual_build
--=20
2.43.0

