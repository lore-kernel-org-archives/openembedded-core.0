Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20268.1797513583358178428
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:19:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=U/ogRcde;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0A8D7143D
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:19:40 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 615793F86F
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797513582; bh=A4DEEPj7LTVTSR5CGwOW9PfM3AcZkYCqBFbaWIuxL70=;
	h=From:To:Subject:Date:From;
	b=U/ogRcdelVg6JpDtNk9+KVQgEfiqlYwJ4fn2G84APEBjEnOX8BumuMvtZhWHFKpxt
	 ebvH84kZAx8bKxm89aYdwAAPSZSPtbuuZFqUBbiiRK0Z+/Emqpvz11FGpjCArz5boY
	 Dov8FFmKPpPX0LEzX/YFLyX3ywQ1xzTeYFSE0xvc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] bitbake.conf: nonarch_libdir should use prefix not exec_prefix
Date: Thu, 17 Dec 2026 13:19:37 +0000
Message-ID: <20261217131937.2647314-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:19:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253198
Content-Type: text/plain; charset="utf-8"

We use autoconf-style directory name variables, and as per the
documentation[1]:

  exec_prefix: The installation prefix for architecture-dependent files.
  By default it's the same as prefix. You should avoid installing
  anything directly to exec_prefix. However, the default value for
  directories containing architecture-dependent files should be relative
  to exec_prefix.

  prefix: The common installation prefix for all files. If exec_prefix
  is defined to a different value, prefix is used only for
  architecture-independent files.

We mostly follow this logical split (datadir uses prefix, libdir uses
exec_prefix), but nonarch_libdir should be using prefix as it is
*non-arch*itecture-specific.

[1] https://www.gnu.org/software/autoconf/manual/autoconf-2.73/html_node/=
Installation-Directory-Variables.html

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/conf/bitbake.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 2c3f111b1c1..520f4484d35 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -40,7 +40,7 @@ export mandir =3D "${datadir}/man"
 export docdir =3D "${datadir}/doc"
 export systemd_unitdir =3D "${nonarch_base_libdir}/systemd"
 export systemd_system_unitdir =3D "${nonarch_base_libdir}/systemd/system=
"
-export nonarch_libdir =3D "${exec_prefix}/lib"
+export nonarch_libdir =3D "${prefix}/lib"
 export systemd_user_unitdir =3D "${nonarch_libdir}/systemd/user"
 firmwaredir =3D "${nonarch_base_libdir}/firmware"
=20
--=20
2.43.0

