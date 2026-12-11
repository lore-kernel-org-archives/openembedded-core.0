Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12789.1796998272844821302
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 06:11:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=NJYmGMs3;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8009C1476
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:11:09 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DD4813F99C
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796998272; bh=CLzaFi7L/9AbXnOBNwywiJJiqkIz1My262NZUguK0TE=;
	h=From:To:Subject:Date:From;
	b=NJYmGMs3PxOHNyp2OGiRu9wXuc+oSNftL2fVr8F60FdHhPCKKGp3knYw7dNQseH1m
	 TCEO8GogDB65QgCJOUlGH9n/DOaOaJrKEMQmKET0ZbmCrTjl/Jz+kZ43J9e78lYeYe
	 Ar7ERkIaK8snY7jbFAqmBF7y6jQIPs2IkoYqF1T4=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] gzip: remove obsolete DEFS assignment
Date: Fri, 11 Dec 2026 14:11:10 +0000
Message-ID: <20261211141110.3212409-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:11:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252632
Content-Type: text/plain; charset="utf-8"

This recipe sets DEFS=3D"NO_ASM" to because if assembler is supported and
the target is 32-bit x86 with musl, textrels are generated that broke
musl[1].

However, this case is now detected upstream in 1.15[2], so we don't need
to disable assembler code anymore.

Don't get too excited about potential speed improvements: the hand-coded
assembler only exists for x86, 680x0, and ia64.

[1] oe-core cc41d3b14c7 ("gzip: Fix build with musl")
[2] gzip 3d8a75c ("build: Fix broken executable on 32-bit x86 systems
    with musl libc")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-extended/gzip/gzip.inc | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-extended/gzip/gzip.inc b/meta/recipes-extended/=
gzip/gzip.inc
index 12232dd4dac..1a15ccb16eb 100644
--- a/meta/recipes-extended/gzip/gzip.inc
+++ b/meta/recipes-extended/gzip/gzip.inc
@@ -5,7 +5,6 @@ HOMEPAGE =3D "http://www.gnu.org/software/gzip/"
 SECTION =3D "console/utils"
=20
 inherit autotools texinfo
-export DEFS =3D "NO_ASM"
=20
 EXTRA_OEMAKE:class-target =3D "GREP=3D${base_bindir}/grep"
 EXTRA_OEMAKE:append:class-nativesdk =3D " GREP=3Dgrep"
--=20
2.43.0

