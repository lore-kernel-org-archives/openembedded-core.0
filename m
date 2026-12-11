Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15958.1797006921426959791
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:35:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=OcwBFsKJ;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0D2E11476
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:35:18 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 63D083F632
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797006920; bh=5Op14y/EvTq/j9vMYQFJ6wzudoDnl11Us0QyW1oA/Xg=;
	h=From:To:Subject:Date:From;
	b=OcwBFsKJ2OEXyLfhlbCC5Bno4WmoRyRl1K/pzqlEY6Bhw3NdIWmmwTWFqKEF0dXBC
	 8+k8NVWDzXhlOpgdrc6bYJsdwlx9SQhOmsqOVOvm1hxhkHDgau6AR+2hhrIsPSje0W
	 YGmQeKDjJsFfDO8Hx8c8TBUuFoA//cfReVD7vLc0=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [RFC PATCH 1/2] pipewire: rename pipewire-modules-FOO to pipewire-FOO-module
Date: Fri, 11 Dec 2026 16:35:17 +0000
Message-ID: <20261211163518.1896842-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:35:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252668
Content-Type: text/plain; charset="utf-8"

Pipewire has a lot of modules (37, in my build) and using their name as
the end of the generated package is problematic when we have special
handling for some package suffixes and prefixes.

Specifically, there is special logic for -native, but there is a
module called "protocol-native".

Instead of working around this problem in one specific case, rename the
packages so that they're called pipewire-[NAME]-module instead. This
gives us a known suffix, and also means PACKAGES_DYNAMIC can anchor at
the end too.

This wasn't a problem with the recipe in meta-oe because it unset
PACKAGES_DYNAMIC in native builds, to avoid the confusion from a package
having the same name as the -native suffix.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../pipewire/pipewire_1.6.12.bb                | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb b/meta/r=
ecipes-multimedia/pipewire/pipewire_1.6.12.bb
index e31f2e2443d..39a39818a1c 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -185,7 +185,7 @@ python split_dynamic_packages () {
=20
     # Create packages for each PipeWire module.
     pw_module_libdir =3D d.expand('${libdir}/${PW_MODULE_SUBDIR}')
-    packages =3D do_split_packages(d, pw_module_libdir, r'^libpipewire-m=
odule-(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire %s module', ext=
ra_depends=3D'', recursive=3DFalse)
+    packages =3D do_split_packages(d, pw_module_libdir, r'^libpipewire-m=
odule-(.*)\.so$', d.expand('${PN}-%s-module'), 'PipeWire %s module', extr=
a_depends=3D'', recursive=3DFalse)
     d.setVar(f'RRECOMMENDS:{pn}-modules', ' '.join(packages))
 }
 PACKAGESPLITFUNCS:prepend =3D " split_dynamic_packages "
@@ -205,7 +205,7 @@ PACKAGES =3D+ "\
     gstreamer1.0-pipewire \
 "
=20
-PACKAGES_DYNAMIC =3D "^${PN}-spa-plugins-.* ^${PN}-modules-.*"
+PACKAGES_DYNAMIC =3D "^${PN}-spa-plugins-.* ^${PN}-.*-module$"
=20
 SYSTEMD_SERVICE:${PN} =3D "${@bb.utils.contains('PACKAGECONFIG', 'system=
d-system-service', 'pipewire.service', '', d)}"
 CONFFILES:${PN} +=3D "${datadir}/pipewire/pipewire.conf"
@@ -236,8 +236,8 @@ FILES:libpipewire =3D " \
 # Add the bare minimum modules and plugins required to be able
 # to use libpipewire. Without these, it is essentially unusable.
 RDEPENDS:libpipewire +=3D " \
-    ${PN}-modules-client-node \
-    ${PN}-modules-protocol-native \
+    ${PN}-client-node-module \
+    ${PN}-protocol-native-module \
     ${PN}-spa-plugins-support \
 "
=20
@@ -280,7 +280,7 @@ FILES:${PN}-pulse =3D " \
 # This uses :append:class-target rather than +=3D to avoid a dependency =
from
 # pipewire-native to pipewire.
 RDEPENDS:${PN}-pulse:append:class-target =3D " \
-    ${PN}-modules-protocol-pulse \
+    ${PN}-protocol-pulse-module \
 "
=20
 # ALSA plugin to redirect audio to pipewire.
@@ -317,14 +317,14 @@ DESCRIPTION:${PN}-modules =3D "Pipewire modules met=
a-package"
 FILES:${PN}-modules =3D ""
 ALLOW_EMPTY:${PN}-modules =3D "1"
=20
-CONFFILES:${PN}-modules-rt =3D "${datadir}/pipewire/client-rt.conf"
-FILES:${PN}-modules-rt +=3D " \
+CONFFILES:${PN}-rt-module =3D "${datadir}/pipewire/client-rt.conf"
+FILES:${PN}-rt-module +=3D " \
     ${datadir}/pipewire/client-rt.conf \
     ${sysconfdir}/security/limits.d/* \
     "
=20
-CONFFILES:${PN}-modules-filter-chain =3D "${datadir}/pipewire/filter-cha=
in/*"
-FILES:${PN}-modules-filter-chain +=3D " \
+CONFFILES:${PN}-filter-chain-module =3D "${datadir}/pipewire/filter-chai=
n/*"
+FILES:${PN}-filter-chain-module +=3D " \
     ${datadir}/pipewire/filter-chain/* \
 "
=20
--=20
2.43.0

