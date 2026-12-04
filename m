Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10730.1796398328103933735
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 07:32:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=CBRlddkH;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C97FF14BF
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 07:32:04 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4ADB83F632
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 07:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796398327; bh=Z1VRadf3lOo3i/Ivw9AApBDUav2hQOmIMLJa9iQ8gO0=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=CBRlddkHvQi4H+XrcFH647o6eDyAfVqECMogQ7dB+rJnaSIi9jKZcuemDBBIHHior
	 LOck3MtT3CfPTLU/WTMfQf6Q+u0MzUfJQvxmGMkxBvISr96aSOb3ElMUsxIxh2TqoO
	 6sJBBwlaWzBHu+7vEIBqX6wBH5Oah27u3glYum0U=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v3 4/4] gstreamer1.0: clean up generated dependencies logic
Date: Fri,  4 Dec 2026 15:32:01 +0000
Message-ID: <20261204153201.710211-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204153201.710211-1-ross.burton@arm.com>
References: <20261204153201.710211-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 15:32:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252003
Content-Type: text/plain; charset="utf-8"

The GStreamer packaging has been generating the meta-package dependencies
manually since 2009[1], but do_split_packages() has been able to return
the list of packages that it created since 2013[2].

Remove the manual logic, and set the -meta RDEPENDS to the list of
plugins that were created. Don't include the typelibs or libraries as
they will be explicitly depended on if needed.

[1] oe-classic ed4b44c68f ("gst-plugins: hook into packaging code to
    generate ${PN}-meta for gst-plugins that RDEPENDS on all plugins")
[2] oe-core 5aa52c6882d ("package.bbclass: return list of packages create=
d
    in do_split_packages")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../gstreamer1.0-plugins-packaging.inc        | 41 ++++---------------
 1 file changed, 7 insertions(+), 34 deletions(-)

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-packa=
ging.inc b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-packagi=
ng.inc
index d77aeed8a2c..c14ad971b89 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-packaging.in=
c
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-packaging.in=
c
@@ -10,59 +10,31 @@
 PACKAGES_DYNAMIC =3D "^${PN}-.* ^libgst.*"
=20
 PACKAGESPLITFUNCS =3D+ "split_gstreamer10_packages"
-PACKAGESPLITFUNCS +=3D "set_gstreamer10_metapkg_rdepends"
=20
 python split_gstreamer10_packages () {
+    metapkg =3D d.expand('${PN}-meta')
     gst_libdir =3D d.expand('${libdir}/gstreamer-1.0')
     postinst =3D d.getVar('plugin_postinst')
     glibdir =3D d.getVar('libdir')
=20
+    # GStreamer plugin shared objects
+    packages =3D do_split_packages(d, gst_libdir, r'libgst(.*)\.so$', d.=
expand('${PN}-%s'), 'GStreamer 1.0 plugin for %s', postinst=3Dpostinst, e=
xtra_depends=3D'')
+    d.setVar('RDEPENDS:' + metapkg, ' '.join(packages))
+
     # GStreamer libraries
     do_split_packages(d, glibdir, r'^lib(.*)\.so\.*', 'lib%s', 'GStreame=
r 1.0 %s library', extra_depends=3D'', allow_links=3DTrue)
-    # GStreamer plugin shared objects
-    do_split_packages(d, gst_libdir, r'libgst(.*)\.so$', d.expand('${PN}=
-%s'), 'GStreamer 1.0 plugin for %s', postinst=3Dpostinst, extra_depends=3D=
'')
     # GObject introspection files for GStreamer plugins
     do_split_packages(d, glibdir+'/girepository-1.0', r'Gst(.*)-1.0\.typ=
elib$', d.expand('${PN}-%s-typelib'), 'GStreamer 1.0 typelib file for %s'=
, postinst=3Dpostinst, extra_depends=3D'')
     # Static GStreamer libraries for development
     do_split_packages(d, gst_libdir, r'libgst(.*)\.a$', d.expand('${PN}-=
%s-staticdev'), 'GStreamer 1.0 plugin for %s (static development files)',=
 extra_depends=3D'${PN}-staticdev')
 }
=20
-python set_gstreamer10_metapkg_rdepends () {
-    import os
-    import oe.utils
-
-    # Go through all generated packages (excluding the main package and
-    # the -meta package itself) and add them to the -meta package as RDE=
PENDS.
-
-    pn =3D d.getVar('PN')
-    metapkg =3D  pn + '-meta'
-    d.setVar('ALLOW_EMPTY:' + metapkg, "1")
-    d.setVar('FILES:' + metapkg, "")
-    exclude =3D [ pn, pn + '-meta' ]
-    metapkg_rdepends =3D []
-    pkgdest =3D d.getVar('PKGDEST')
-    for pkg in oe.utils.packages_filter_out_system(d):
-        if pkg not in exclude and pkg not in metapkg_rdepends:
-            # See if the package is empty by looking at the contents of =
its PKGDEST subdirectory.
-            # If this subdirectory is empty, then the package is.
-            # Empty packages do not get added to the meta package's RDEP=
ENDS
-            pkgdir =3D os.path.join(pkgdest, pkg)
-            if os.path.exists(pkgdir):
-                dir_contents =3D os.listdir(pkgdir) or []
-            else:
-                dir_contents =3D []
-            is_empty =3D len(dir_contents) =3D=3D 0
-            if not is_empty:
-                metapkg_rdepends.append(pkg)
-    d.setVar('RDEPENDS:' + metapkg, ' '.join(metapkg_rdepends))
-    d.setVar('DESCRIPTION:' + metapkg, pn + ' meta package')
-}
-
 # each plugin-dev depends on PN-dev, plugin-staticdev on PN-staticdev
 # so we need them even when empty (like in gst-plugins-good case)
 ALLOW_EMPTY:${PN} =3D "1"
 ALLOW_EMPTY:${PN}-dev =3D "1"
 ALLOW_EMPTY:${PN}-staticdev =3D "1"
+ALLOW_EMPTY:${PN}-meta =3D "1"
=20
 PACKAGES +=3D "${PN}-apps ${PN}-meta ${PN}-glib"
=20
@@ -71,3 +43,4 @@ FILES:${PN}-apps =3D "${bindir}"
 FILES:${PN}-glib =3D "${datadir}/glib-2.0"
=20
 RRECOMMENDS:${PN} +=3D "${PN}-meta"
+DESCRIPTION:${PN}-meta =3D "${PN} meta package (all plugins)"
--=20
2.43.0

