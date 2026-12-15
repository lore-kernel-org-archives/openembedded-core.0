Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.180.1797353809160315260
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:56:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Bk0NWZD1;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1A303497
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:46 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5C60B3F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353808; bh=yS76s5Ji+7V9BCepd67vv5sAWo9kc5cOAuxOK8YnSO8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Bk0NWZD1XS7O2W4Q6P+U6AD+8m3vgHfK+h7ytyl5JhjUC2wZ92f4EzwbvBDkuGlzp
	 jnX43WypqJeQVy1mZzmU7SyXFSURXGWtebSI2/o1EKt0C2EsfWhGJUyBulrhDCa8xC
	 4EtND0FuinWeKwWQ00cJGxKfCxGgVdFA7ZJK87Oc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 8/8] kbd: add PACKAGECONFIGs for other compression types
Date: Tue, 15 Dec 2026 16:56:38 +0000
Message-ID: <20261215165638.3352156-8-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215165638.3352156-1-ross.burton@arm.com>
References: <20261215165638.3352156-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:56:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252932
Content-Type: text/plain; charset="utf-8"

kbd supports bzip2/lzma/zlib/zstd compression for the data files, so add
PACKAGECONFIGs for those.

Note that the default compression remains gzip unless the compression
command is changed.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-core/kbd/kbd_2.10.0.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-core/kbd/kbd_2.10.0.bb b/meta/recipes-core/kbd/=
kbd_2.10.0.bb
index 475736f64d9..4e671eb19f2 100644
--- a/meta/recipes-core/kbd/kbd_2.10.0.bb
+++ b/meta/recipes-core/kbd/kbd_2.10.0.bb
@@ -33,7 +33,10 @@ PACKAGECONFIG ?=3D "${@bb.utils.filter('DISTRO_FEATURE=
S', 'pam', d)} \
                   "
=20
 PACKAGECONFIG[pam] =3D "--enable-vlock, --disable-vlock, libpam,"
+PACKAGECONFIG[bzip2] =3D "--with-bzip2=3Dyes, --with-bzip2=3Dno, bzip2"
+PACKAGECONFIG[lzma] =3D "--with-lzma=3Dyes, --with-lzma=3Dno, xz"
 PACKAGECONFIG[zlib] =3D "--with-zlib=3Dyes, --with-zlib=3Dno, zlib"
+PACKAGECONFIG[zstd] =3D "--with-zstd=3Dyes, --with-zstd=3Dno, zstd"
=20
 PACKAGES +=3D "${PN}-consolefonts ${PN}-keymaps-pine ${PN}-keymaps ${PN}=
-unimaps ${PN}-consoletrans"
=20
--=20
2.43.0

