Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10876.1796398327449482164
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 07:32:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=SRxXttbP;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3646A14BF
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 07:32:04 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id AB94A3F632
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 07:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796398327; bh=EN894KymqnYOt6OLZGFgSFghESiqdtCep9zu+FSNT90=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=SRxXttbPv4g4tz+Ao5tMsHrFNwJM8qCH3gTkrz3llW8xf6SOoODajc9ewj9ZHuIwF
	 SNNymBsztjDgLYing1RwyiCzdLOxoRSTkz1Fx/AGmmGGI8+EhXJUfy6/+VpX/vO6Jr
	 FmWRJUsS2whOeLo4bDYaM268SHCD9MHJTKwTQlpQ=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v3 3/4] pipewire: rewrite dynamic packaging
Date: Fri,  4 Dec 2026 15:32:00 +0000
Message-ID: <20261204153201.710211-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204153201.710211-1-ross.burton@arm.com>
References: <20261204153201.710211-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 15:32:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252002
Content-Type: text/plain; charset="utf-8"

This recipe split the packaging dynamically using do_split_packages() as
is idiomatic, but the author was unaware that the function returns the
list of packages it creates.

Thus, we can delete the manual iteration of the packages that have been
created and set the RDEPENDS directly.

Also remove the redundant -meta packages, and set the dynamic recommends
directly on pipewire-modules and pipewire-spa-plugins. There is no need
for those packages to contain nothing but a dependency on the -meta
packages.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../pipewire/pipewire_1.6.11.bb               | 98 ++++---------------
 1 file changed, 17 insertions(+), 81 deletions(-)

diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/r=
ecipes-multimedia/pipewire/pipewire_1.6.11.bb
index 18a586282c3..8c06c451df5 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
@@ -149,9 +149,6 @@ PACKAGECONFIG[vulkan] =3D "-Dvulkan=3Denabled,-Dvulka=
n=3Ddisabled,vulkan-headers vulka
 PACKAGECONFIG[webrtc-echo-cancelling] =3D "-Decho-cancel-webrtc=3Denable=
d,-Decho-cancel-webrtc=3Ddisabled,webrtc-audio-processing-2"
 PACKAGECONFIG[wireplumber] =3D ",,,wireplumber,,media-session"
=20
-PACKAGESPLITFUNCS:prepend =3D " split_dynamic_packages "
-PACKAGESPLITFUNCS:append =3D " set_dynamic_metapkg_rdepends "
-
 SPA_SUBDIR =3D "spa-0.2"
 PW_MODULE_SUBDIR =3D "pipewire-0.3"
=20
@@ -179,80 +176,20 @@ do_install:append() {
 }
=20
 python split_dynamic_packages () {
+    pn =3D d.getVar('PN')
+
     # Create packages for each SPA plugin. These plugins are located
     # in individual subdirectories, so a recursive search is needed.
     spa_libdir =3D d.expand('${libdir}/${SPA_SUBDIR}')
-    do_split_packages(d, spa_libdir, r'^libspa-(.*)\.so$', d.expand('${P=
N}-spa-plugins-%s'), 'PipeWire SPA plugin for %s', extra_depends=3D'', re=
cursive=3DTrue)
+    packages =3D do_split_packages(d, spa_libdir, r'^libspa-(.*)\.so$', =
d.expand('${PN}-spa-plugins-%s'), 'PipeWire SPA plugin for %s', extra_dep=
ends=3D'', recursive=3DTrue)
+    d.setVar(f'RRECOMMENDS:{pn}-spa-plugins', ' '.join(packages))
=20
     # Create packages for each PipeWire module.
     pw_module_libdir =3D d.expand('${libdir}/${PW_MODULE_SUBDIR}')
-    do_split_packages(d, pw_module_libdir, r'^libpipewire-module-(.*)\.s=
o$', d.expand('${PN}-modules-%s'), 'PipeWire %s module', extra_depends=3D=
'', recursive=3DFalse)
-}
-
-python set_dynamic_metapkg_rdepends () {
-    import os
-    import oe.utils
-
-    if bb.data.inherits_class('nativesdk', d) or bb.data.inherits_class(=
'native', d):
-        return
-
-    # Go through all generated SPA plugin and PipeWire module packages
-    # (excluding the main package and the -meta package itself) and
-    # add them to the -meta package as RDEPENDS.
-
-    base_pn =3D d.getVar('PN')
-
-    spa_pn =3D base_pn + '-spa-plugins'
-    spa_metapkg =3D  spa_pn + '-meta'
-
-    pw_module_pn =3D base_pn + '-modules'
-    pw_module_metapkg =3D  pw_module_pn + '-meta'
-
-    d.setVar('ALLOW_EMPTY:' + spa_metapkg, "1")
-    d.setVar('FILES:' + spa_metapkg, "")
-
-    d.setVar('ALLOW_EMPTY:' + pw_module_metapkg, "1")
-    d.setVar('FILES:' + pw_module_metapkg, "")
-
-    blacklist =3D [ spa_pn, spa_metapkg, pw_module_pn, pw_module_metapkg=
 ]
-    spa_metapkg_rdepends =3D []
-    pw_module_metapkg_rdepends =3D []
-    pkgdest =3D d.getVar('PKGDEST')
-
-    for pkg in oe.utils.packages_filter_out_system(d):
-        if pkg in blacklist:
-            continue
-
-        is_spa_pkg =3D pkg.startswith(spa_pn)
-        is_pw_module_pkg =3D pkg.startswith(pw_module_pn)
-        if not is_spa_pkg and not is_pw_module_pkg:
-            continue
-
-        if pkg in spa_metapkg_rdepends or pkg in pw_module_metapkg_rdepe=
nds:
-            continue
-
-        # See if the package is empty by looking at the contents of its
-        # PKGDEST subdirectory. If this subdirectory is empty, then then
-        # package is empty as well. Empty packages do not get added to
-        # the meta package's RDEPENDS.
-        pkgdir =3D os.path.join(pkgdest, pkg)
-        if os.path.exists(pkgdir):
-            dir_contents =3D os.listdir(pkgdir) or []
-        else:
-            dir_contents =3D []
-        is_empty =3D len(dir_contents) =3D=3D 0
-        if not is_empty:
-            if is_spa_pkg:
-                spa_metapkg_rdepends.append(pkg)
-            if is_pw_module_pkg:
-                pw_module_metapkg_rdepends.append(pkg)
-
-    d.setVar('RDEPENDS:' + spa_metapkg, ' '.join(spa_metapkg_rdepends))
-    d.setVar('DESCRIPTION:' + spa_metapkg, spa_pn + ' meta package')
-
-    d.setVar('RDEPENDS:' + pw_module_metapkg, ' '.join(pw_module_metapkg=
_rdepends))
-    d.setVar('DESCRIPTION:' + pw_module_metapkg, pw_module_pn + ' meta p=
ackage')
+    packages =3D do_split_packages(d, pw_module_libdir, r'^libpipewire-m=
odule-(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire %s module', ext=
ra_depends=3D'', recursive=3DFalse)
+    d.setVar(f'RRECOMMENDS:{pn}-modules', ' '.join(packages))
 }
+PACKAGESPLITFUNCS:prepend =3D " split_dynamic_packages "
=20
 PACKAGES =3D+ "\
     libpipewire \
@@ -261,18 +198,15 @@ PACKAGES =3D+ "\
     ${PN}-alsa \
     ${PN}-jack \
     ${PN}-spa-plugins \
-    ${PN}-spa-plugins-meta \
     ${PN}-spa-tools \
     ${PN}-modules \
-    ${PN}-modules-meta \
     ${PN}-alsa-card-profile \
     ${PN}-v4l2 \
     ${PN}-aes67 \
     gstreamer1.0-pipewire \
 "
=20
-PACKAGES_DYNAMIC =3D "^${PN}-spa-plugins.* ^${PN}-modules.*"
-PACKAGES_DYNAMIC:class-native =3D ""
+PACKAGES_DYNAMIC =3D "^${PN}-spa-plugins-.* ^${PN}-modules-.*"
=20
 SYSTEMD_SERVICE:${PN} =3D "${@bb.utils.contains('PACKAGECONFIG', 'system=
d-system-service', 'pipewire.service', '', d)}"
 CONFFILES:${PN} +=3D "${datadir}/pipewire/pipewire.conf"
@@ -285,9 +219,9 @@ FILES:${PN} =3D " \
     ${bindir}/pipewire-vulkan \
 "
=20
-RRECOMMENDS:${PN}:append:class-target =3D " \
-	pipewire-modules-meta \
-	pipewire-spa-plugins-meta \
+RRECOMMENDS:${PN} +=3D " \
+	pipewire-modules \
+	pipewire-spa-plugins \
 "
=20
 FILES:${PN}-dev +=3D " \
@@ -366,9 +300,10 @@ FILES:${PN}-jack =3D "\
     ${libdir}/${PW_MODULE_SUBDIR}/jack/libjack*.so.* \
 "
=20
-# Dynamic SPA plugin packages (see set_dynamic_metapkg_rdepends).
+# Dynamic SPA plugin meta-package
+DESCRIPTION:${PN}-spa-plugins =3D "Pipewire SPA plugin meta-package"
 FILES:${PN}-spa-plugins =3D ""
-RRECOMMENDS:${PN}-spa-plugins +=3D "${PN}-spa-plugins-meta"
+ALLOW_EMPTY:${PN}-spa-plugins =3D "1"
=20
 FILES:${PN}-spa-plugins-bluez5 +=3D " \
     ${datadir}/${SPA_SUBDIR}/bluez5/* \
@@ -378,9 +313,10 @@ FILES:${PN}-spa-tools =3D " \
     ${bindir}/spa-* \
 "
=20
-# Dynamic PipeWire module packages (see set_dynamic_metapkg_rdepends).
+# Dynamic PipeWire module meta-package
+DESCRIPTION:${PN}-modules =3D "Pipewire modules meta-package"
 FILES:${PN}-modules =3D ""
-RRECOMMENDS:${PN}-modules +=3D "${PN}-modules-meta"
+ALLOW_EMPTY:${PN}-modules =3D "1"
=20
 CONFFILES:${PN}-modules-rt =3D "${datadir}/pipewire/client-rt.conf"
 FILES:${PN}-modules-rt +=3D " \
--=20
2.43.0

