Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3079.1797543235490315163
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 13:33:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=s0P+Fm4Q;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5DA6D143D
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:33:52 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A56E53F632
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797543235; bh=rt2Lz4Fg4/nPPqDHxcnxrN6nNYYkRN0TQASrLqtrYzg=;
	h=From:To:Subject:Date:From;
	b=s0P+Fm4QfBc1shHTHbfQkvWWTLa2nVQHH6enn1YYqrAo32c71+ZOx/v8kaqdKlipT
	 iXVTpg4qKwy20DmGMkOKvf+NI/GD1uDc7DfM4SScTgaw5DcgNkgzZeNFkhrKCItc6D
	 QBYwBmOlYsuQ7u+j01weJ58pQ1K958Yyv3ORRrsc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/4] libarchive: clean up bzip2 DEPENDS
Date: Thu, 17 Dec 2026 21:33:49 +0000
Message-ID: <20261217213352.4091339-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:34:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253238
Content-Type: text/plain; charset="utf-8"

Now that we don't have bzip2-replacement-native[1], we can clean up the
bzip2 dependencies further when indirection was previously used.

[1] oe-core c52ce524b86 ("bzip2: drop the bzip2-replacement-native provid=
er")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-extended/libarchive/libarchive_3.8.11.bb | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/meta/recipes-extended/libarchive/libarchive_3.8.11.bb b/meta=
/recipes-extended/libarchive/libarchive_3.8.11.bb
index e236a41babf..93b26a4eaec 100644
--- a/meta/recipes-extended/libarchive/libarchive_3.8.11.bb
+++ b/meta/recipes-extended/libarchive/libarchive_3.8.11.bb
@@ -9,13 +9,10 @@ DEPENDS =3D "e2fsprogs-native"
=20
 PACKAGECONFIG ?=3D "zlib bz2 xz zstd ${@bb.utils.filter('DISTRO_FEATURES=
', 'acl xattr', d)}"
=20
-DEPENDS_BZIP2 =3D "bzip2-native"
-DEPENDS_BZIP2:class-target =3D "bzip2"
-
 PACKAGECONFIG[acl] =3D "--enable-acl,--disable-acl,acl,"
 PACKAGECONFIG[xattr] =3D "--enable-xattr,--disable-xattr,attr,"
 PACKAGECONFIG[zlib] =3D "--with-zlib,--without-zlib,zlib,"
-PACKAGECONFIG[bz2] =3D "--with-bz2lib,--without-bz2lib,${DEPENDS_BZIP2},=
"
+PACKAGECONFIG[bz2] =3D "--with-bz2lib,--without-bz2lib,bzip2"
 PACKAGECONFIG[xz] =3D "--with-lzma,--without-lzma,xz,"
 PACKAGECONFIG[openssl] =3D "--with-openssl,--without-openssl,openssl,"
 PACKAGECONFIG[libb2] =3D "--with-libb2,--without-libb2,libb2,"
--=20
2.43.0

