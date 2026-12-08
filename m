Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.607.1796763214097449514
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 12:53:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=qBPpN8hw;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D93AC1476
	for <openembedded-core@lists.openembedded.org>; Tue,  8 Dec 2026 12:53:30 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 3EAD53F632
	for <openembedded-core@lists.openembedded.org>; Tue,  8 Dec 2026 12:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796763213; bh=4UEQVblAEsjq0+OoTUjJxIDuZL2a2nPiNXjDsCr4JaM=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=qBPpN8hwNmGipOEDA/NpF85u2hbh5g5hfGjg9UIyLI2efjmQqwrKb6Qrk4mBFUlde
	 dX23hazMVbkRYGvQfJMlK5lqU/mCIRoylJAYMJQYXuO88TqAlvThYvSLYuQKc8As/6
	 p49l+gg/uuMMo2T9JDNbnbDEyWaeMHK9AEoHlEp0=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 2/2] classes/gtk-icon-cache: use gtk-update-icon-cache-native recipe
Date: Tue,  8 Dec 2026 20:53:30 +0000
Message-ID: <20261208205330.4028139-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208205330.4028139-1-ross.burton@arm.com>
References: <20261208205330.4028139-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 20:53:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252307
Content-Type: text/plain; charset="utf-8"

Instead of depending on the native build of all of GTK, depend on the
new gtk-update-icon-cache-native recipe. This removes some complication
where the exact binary that would be used could change so the end result
is actually tidier, and 24 native recipes are removed from the
core-image-sato build.

Verified with diffoscope that the rootfs before and after is identical.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/gtk-icon-cache.bbclass        | 4 ++--
 scripts/postinst-intercepts/update_gtk_icon_cache | 8 ++------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/meta/classes-recipe/gtk-icon-cache.bbclass b/meta/classes-re=
cipe/gtk-icon-cache.bbclass
index 2161a908ae0..fe9eb59186a 100644
--- a/meta/classes-recipe/gtk-icon-cache.bbclass
+++ b/meta/classes-recipe/gtk-icon-cache.bbclass
@@ -19,10 +19,10 @@ ANY_OF_DISTRO_FEATURES =3D "${GTK3DISTROFEATURES}"
 DEPENDS +=3D "${@ '' if d.getVar('BPN') =3D=3D 'hicolor-icon-theme' else=
 'hicolor-icon-theme' } \
             ${@ '' if d.getVar('BPN') =3D=3D 'gdk-pixbuf' else 'gdk-pixb=
uf' } \
             ${@ '' if d.getVar('BPN') =3D=3D d.getVar('GTKPN') else d.ge=
tVar('GTKPN') } \
-            ${GTKPN}-native \
+            gtk-update-icon-cache-native \
 "
=20
-PACKAGE_WRITE_DEPS +=3D "${GTKPN}-native gdk-pixbuf-native"
+PACKAGE_WRITE_DEPS +=3D "gtk-update-icon-cache-native gdk-pixbuf-native"
=20
 gtk_icon_cache_postinst() {
 if [ "x$D" !=3D "x" ]; then
diff --git a/scripts/postinst-intercepts/update_gtk_icon_cache b/scripts/=
postinst-intercepts/update_gtk_icon_cache
index a92bd840c6b..799a198bd44 100644
--- a/scripts/postinst-intercepts/update_gtk_icon_cache
+++ b/scripts/postinst-intercepts/update_gtk_icon_cache
@@ -9,13 +9,9 @@ set -e
 # Update native pixbuf loaders
 $STAGING_DIR_NATIVE/${libdir_native}/gdk-pixbuf-2.0/gdk-pixbuf-query-loa=
ders --update-cache
=20
+# Update GTK icon caches
 for icondir in $D/usr/share/icons/*/ ; do
     if [ -d $icondir ] ; then
-        for gtkuic_cmd in gtk-update-icon-cache gtk4-update-icon-cache ;=
 do
-            if [ -n "$(which $gtkuic_cmd)" ]; then
-                $gtkuic_cmd -fqt  $icondir
-            fi
-        done
+        gtk-update-icon-cache --force --quiet --ignore-theme-index $icon=
dir
     fi
 done
-
--=20
2.43.0

