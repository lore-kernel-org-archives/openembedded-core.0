Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34542.1796052414022684156
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:26:54 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=KajLX2dm;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5A0531595
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:26:50 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id BE8E03F86F
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796052413; bh=AcreXVRRaIqy8/av6TDhuQ+hWnucbgyJ5EYYH+wj8kg=;
	h=From:To:Subject:Date:From;
	b=KajLX2dm/GnfNasoijHCJAJMb8U9AIF4bghgzn1P/1QOdhPusGPLvB6nCwOJ+YjrQ
	 ZgopVaG8ScTIBOF2zCY+qbQYAjol1UdKELAGx4c21bYGKAMgb0mQUHc2mbeTZEd+xO
	 JtqVdof3q8zsn8YSmH4XzyOjajqUT60RLzG4Ihyc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] ltp: remove obsolete zip-native DEPENDS
Date: Mon, 30 Nov 2026 15:26:45 +0000
Message-ID: <20261130152646.3527782-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:26:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251609
Content-Type: text/plain; charset="utf-8"

This is no longer needed, since 2016[1] LTP provides a reference zip file
instead of needing to assemble one at build time.

[1] ltp e1eaa03b5 ("unzip_tests.sh: Rewrite && convert to new library.")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-extended/ltp/ltp_20260930.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/ltp/ltp_20260930.bb b/meta/recipes-ext=
ended/ltp/ltp_20260930.bb
index 7e6aa4f815f..c5f3f2c9df7 100644
--- a/meta/recipes-extended/ltp/ltp_20260930.bb
+++ b/meta/recipes-extended/ltp/ltp_20260930.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM =3D "\
     file://testcases/network/can/filter-tests/COPYING;md5=3D5b155ea7d7f8=
6eae8e8832955d8b70bc \
 "
=20
-DEPENDS =3D "attr libaio libcap acl openssl zip-native"
+DEPENDS =3D "attr libaio libcap acl openssl"
 DEPENDS:append:libc-musl =3D " fts "
 EXTRA_OEMAKE:append:libc-musl =3D " LIBC=3Dmusl "
 EXTRA_OECONF:append:libc-musl =3D " LIBS=3D-lfts "
--=20
2.43.0

