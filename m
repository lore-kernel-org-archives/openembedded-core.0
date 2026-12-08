Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.605.1796763213410129225
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 12:53:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=mEVQ3Ajv;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2C23C1476
	for <openembedded-core@lists.openembedded.org>; Tue,  8 Dec 2026 12:53:30 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 862013F632
	for <openembedded-core@lists.openembedded.org>; Tue,  8 Dec 2026 12:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796763212; bh=zx0rIZ5En8e2Py1BAa8vRsqB5wO658AWD5i7VOFhZyU=;
	h=From:To:Subject:Date:From;
	b=mEVQ3AjvxDoWV8lkThQsSrB+jq17hMbdDkzV6aTJwhw7uAUGSHtiqk1arFIcC9wiX
	 hiQ8CG4dji46ZWH1DHP7x0SimnTkuKG5Iv7jw6WIQ9BkbFH96SvnWEDNltQ06tBUCq
	 Xgu8ZXN+OeowqakuKvCxV0WM1ItlH5MpUW9ZZywA=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 1/2] gtk+3: add minimal and native-only gtk-update-icon-cache-native recipe
Date: Tue,  8 Dec 2026 20:53:29 +0000
Message-ID: <20261208205330.4028139-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 20:53:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252306
Content-Type: text/plain; charset="utf-8"

GTK needs a native gtk-update-icon-cache binary when building a rootfs,
because ideally we generate the caches at build time instead of first
boot. Currently that means building a native GTK+3 or GTK4, and all of
it's dependencies (an entire graphics stack)...

Create a minimal recipe that uses the GTK+3 source tarball but manually
builds _just_ gtk-update-icon-cache, that only needs gdk-pixbuf and glib
to build.  Add a dependency on this in the GTK+ recipe and other recipes
won't know the difference.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/conf/distro/include/maintainers.inc      |  1 +
 meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb      |  6 ++-
 .../gtk-update-icon-cache-native_3.24.52.bb   | 44 +++++++++++++++++++
 3 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_=
3.24.52.bb

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/=
include/maintainers.inc
index 86074ebb5d1..6760ebd27d0 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -263,6 +263,7 @@ RECIPE_MAINTAINER:pn-gstreamer1.0-python =3D "Unassig=
ned <unassigned@yoctoproject.
 RECIPE_MAINTAINER:pn-gstreamer1.0-rtsp-server =3D "Unassigned <unassigne=
d@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-gtk+3 =3D "Ross Burton <ross.burton@arm.com>"
 RECIPE_MAINTAINER:pn-gtk-doc =3D "Unassigned <unassigned@yoctoproject.or=
g>"
+RECIPE_MAINTAINER:pn-gtk-update-icon-cache-native =3D "Ross Burton <ross=
.burton@arm.com>"
 RECIPE_MAINTAINER:pn-gtk4 =3D "Markus Volk <f_l_k@t-online.de>"
 RECIPE_MAINTAINER:pn-gzip =3D "Denys Dmytriyenko <denis@denix.org>"
 RECIPE_MAINTAINER:pn-harfbuzz =3D "Unassigned <unassigned@yoctoproject.o=
rg>"
diff --git a/meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb b/meta/recipes-gnom=
e/gtk+/gtk+3_3.24.52.bb
index a71386c2adb..767610e0534 100644
--- a/meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb
+++ b/meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb
@@ -12,6 +12,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D5f30f0716dfd=
d0d91eb439ebec522ec2 \
 CVE_PRODUCT =3D "gnome:gtk gtk:gtk+"
=20
 DEPENDS =3D "glib-2.0 cairo pango atk jpeg libpng gdk-pixbuf gdk-pixbuf-=
native"
+DEPENDS:append:class-native =3D " gtk-update-icon-cache-native"
=20
 LICENSE =3D "LGPL-2.0-only AND LGPL-2.0-or-later AND LGPL-2.1-or-later"
=20
@@ -79,8 +80,9 @@ do_install:append:class-nativesdk() {
 }
=20
 do_install:append:class-native() {
-        create_wrapper ${D}/${bindir}/gtk-update-icon-cache \
-                GDK_PIXBUF_MODULE_FILE=3D${STAGING_LIBDIR_NATIVE}/gdk-pi=
xbuf-2.0/2.10.0/loaders.cache
+        # This is provided by gtk-update-icon-cache-native
+        rm -f ${D}/${bindir}/gtk-update-icon-cache
+
         create_wrapper ${D}/${bindir}/gtk-encode-symbolic-svg \
                 GDK_PIXBUF_MODULE_FILE=3D${STAGING_LIBDIR_NATIVE}/gdk-pi=
xbuf-2.0/2.10.0/loaders.cache
 }
diff --git a/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_3.24.52=
.bb b/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_3.24.52.bb
new file mode 100644
index 00000000000..276b1981e9e
--- /dev/null
+++ b/meta/recipes-gnome/gtk+/gtk-update-icon-cache-native_3.24.52.bb
@@ -0,0 +1,44 @@
+SUMMARY =3D "Tool to create GTK icon caches"
+HOMEPAGE =3D "http://www.gtk.org"
+DEPENDS =3D "gdk-pixbuf-native glib-2.0-native"
+
+# This recipe is currently based on GTK+ 3 simply because that version o=
f the
+# gtk-icon-cache-update sources are slightly easier to build standalone.=
 The end
+# result is identical.
+
+LICENSE =3D "LGPL-2.0-only AND LGPL-2.0-or-later AND LGPL-2.1-or-later"
+LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D5f30f0716dfdd0d91eb439ebec522=
ec2 \
+                    file://gtk/gtk.h;endline=3D25;md5=3D1d8dc0fccdbfa262=
87a271dce88af737 \
+                    file://gdk/gdk.h;endline=3D25;md5=3Dc920ce39dc88c6f0=
6d3e7c50e08086f2 \
+                    file://tests/testgtk.c;endline=3D25;md5=3Dcb732daee1=
d82af7a2bf953cf3cf26f1"
+
+SRC_URI[archive.sha256sum] =3D "80931fa472a77b9a164f6740e3c0b444fac67700=
54632d35a7ff9d679e5e7b9f"
+
+GNOMEBN =3D "gtk"
+S =3D "${UNPACKDIR}/${GNOMEBN}-${PV}"
+
+# We manually build a single file, so there's no need to inherit a build=
 class
+GNOMEBASEBUILDCLASS =3D ""
+
+inherit gettext gnomebase native
+
+do_configure() {
+    :
+}
+
+do_compile() {
+    touch ${S}/config.h
+    ${BUILD_CC} \
+        ${BUILD_CPPFLAGS} ${BUILD_CFLAGS} ${BUILD_LDFLAGS} \
+        ${S}/gtk/updateiconcache.c -o ${WORKDIR}/gtk-update-icon-cache \
+        -I${S} -DGETTEXT_PACKAGE=3D\"gtk30\" \
+        $(pkg-config --cflags --libs glib-2.0 gdk-pixbuf-2.0)
+}
+
+do_install() {
+    install -d ${D}${bindir}
+    install ${WORKDIR}/gtk-update-icon-cache ${D}${bindir}/gtk-update-ic=
on-cache
+    create_wrapper ${D}/${bindir}/gtk-update-icon-cache \
+                GDK_PIXBUF_MODULE_FILE=3D${STAGING_LIBDIR_NATIVE}/gdk-pi=
xbuf-2.0/2.10.0/loaders.cache
+  =20
+}
--=20
2.43.0

