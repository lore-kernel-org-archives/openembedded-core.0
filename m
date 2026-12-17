Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3147.1797543124550746449
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 13:32:04 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=ScBzZQmb;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A9B4143D
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:32:01 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9DA8A3F632
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797543123; bh=0ns3MQLfeDRmiYb140FK+ufaitheFa5CjTpkZ8DJRak=;
	h=From:To:Subject:Date:From;
	b=ScBzZQmb9EtzymuTcEtRj6B5VwZq0KArE/+ovqBOAAazzEkAf7b7kI7qBGF1gz3Vr
	 Hti51YaNRNbL26cXFwbQmV6kTYtAvsRTHofE5JdknrbQgnAkXrm5UwBQMoIBq0VyOA
	 NYMKVzuBqL1gNjm5G7mz3w5d9r31FpcFuRjHqpbY=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] dpkg: remove update-alternatives package
Date: Thu, 17 Dec 2026 21:31:59 +0000
Message-ID: <20261217213159.4089696-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:32:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253235
Content-Type: text/plain; charset="utf-8"

We've deleted update-alternatives from the native package since 2011[1]
because it doesn't work with offline filesystems, and the target dpkg
has had update-alternatives disabled since 2019[2].

From this we can conclude that nobody actually uses dpkg's implementation
of update-alternatives. Disable it globally and remove the entirely
untested packaging.

[1] oe-core 300336fc4a3 ("update-alternatives: Various fixes")
[2] oe-core 5185b6fe3d4 ("dpkg: 1.18.25 -> 1.19.4")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/dpkg/dpkg.inc | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/meta/recipes-devtools/dpkg/dpkg.inc b/meta/recipes-devtools/=
dpkg/dpkg.inc
index e5a04da79ee..47810d54895 100644
--- a/meta/recipes-devtools/dpkg/dpkg.inc
+++ b/meta/recipes-devtools/dpkg/dpkg.inc
@@ -21,14 +21,15 @@ PERL_LIBDIR:class-native =3D "${libdir}/perl-native/p=
erl/${@get_perl_version(d)}"
 EXTRA_OECONF =3D "\
 		--disable-dselect \
 		--enable-start-stop-daemon \
+		--disable-update-alternatives \
 		--with-libz \
 		--with-libbz2 \
 		--without-libselinux \
 		TAR=3Dtar \
 		"
=20
-EXTRA_OECONF:append:class-target =3D " --disable-update-alternatives DEB=
_HOST_ARCH=3D${DPKG_ARCH}"
-EXTRA_OECONF:append:class-nativesdk =3D " --disable-update-alternatives =
DEB_HOST_ARCH=3D${DPKG_ARCH}"
+EXTRA_OECONF:append:class-target =3D " DEB_HOST_ARCH=3D${DPKG_ARCH}"
+EXTRA_OECONF:append:class-nativesdk =3D " DEB_HOST_ARCH=3D${DPKG_ARCH}"
=20
 PACKAGECONFIG =3D "liblzma"
 PACKAGECONFIG[liblzma] =3D "--with-liblzma,--without-liblzma, xz"
@@ -48,8 +49,6 @@ do_configure:prepend () {
=20
 do_install:append () {
 	if [ "${PN}" =3D "dpkg-native" ]; then
-		# update-alternatives doesn't have an offline mode
-		rm ${D}${bindir}/update-alternatives
 		sed -i -e 's|^#!.*${STAGING_BINDIR_NATIVE}/perl-native.*/perl|#!/usr/b=
in/env nativeperl|' ${D}${bindir}/dpkg-*
 	else
 		sed -i -e 's|^#!.*${STAGING_BINDIR_NATIVE}/perl-native.*/perl|#!/usr/b=
in/env perl|' ${D}${bindir}/dpkg-*
@@ -68,18 +67,8 @@ do_install_ptest () {
         find ${D}${PTEST_PATH}/tests -name DEBIAN -type d | xargs -n1 -I=
{} mv "{}" "{}-ptest"
 }
=20
-PROV =3D "virtual/update-alternatives"
-PROV:class-native =3D ""
-PROV:class-nativesdk =3D ""
-
-PROVIDES +=3D "${PROV}"
-
 FILES:${PN} +=3D "${datadir}/zsh"
=20
-PACKAGES =3D+ "update-alternatives-dpkg"
-FILES:update-alternatives-dpkg =3D "${bindir}/update-alternatives ${loca=
lstatedir}/lib/dpkg/alternatives ${sysconfdir}/alternatives"
-RPROVIDES:update-alternatives-dpkg +=3D "update-alternatives"
-
 PACKAGES +=3D "${PN}-perl"
 FILES:${PN}-perl =3D "${libdir}/perl5/${@get_perl_version(d)}"
=20
--=20
2.43.0

