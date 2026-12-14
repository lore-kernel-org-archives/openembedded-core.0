Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77550.1797261721890902194
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=K2c8w8s2;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so2165753f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261720; x=1797866520; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tjRX07pzDZQgHnZD75UQhG45vfivkMudNuAizQyL2aU=;
        b=K2c8w8s2Mr/qnBmfzjl9FOnc9kRE7j6kE1CPTHkfueHit5a+FygIN7+5//C1IWsCxv
         +gJHSraxDFNA6MskOKOyTvUSJgtjYtROvqDD3Zo/ogI4Z4LfbLxcfu36GJ7IYEjikVRP
         wKpkfGjsXJF3YSwYt4Tju4TBkikFKeQM9eBC8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261720; x=1797866520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tjRX07pzDZQgHnZD75UQhG45vfivkMudNuAizQyL2aU=;
        b=cNfWIWivNpzIaRq+SVAopXGf0ELBYf1m408H6pHHC65AgatNYhb9JiuQaygYTtaMan
         defEv4DtCN22zNgmMKBnRMhc7ulXE811jIb3iT2DvaZIOV3B/AvUbKu7E5Qku467o8Vc
         LcOPB2+L6xoyiCTGhyUWlXlwUuf3BTNGC1Fvythe1sGAtaYqgaO9oSyh0CKpI5ccTPKV
         0F2XpGgI3L/PzU8t+Tqv4FUgIQd0sz5i2z6/9yukBbxOWnhgcnpnOQk12uhdOdWr5yzH
         wDghy7hgGoxsbUp1sntO+AqQQRm12i0A63EdFB7VKXfXiCOrjdYao14aEqJPKpHZ2kko
         jeaA==
X-Gm-Message-State: APuU4Z8n8M/eFKijLVryBrbjjcQlUaH155c8jGAKC+wo06KWEssGfclj
	APTFXlz/K88Chi74M5rMZlVnxkMwXAAhaOcLswQeFeZvZZBSooA6BdUZMV8RQoNmjWbYko4lvPe
	pJzslE3k=
X-Gm-Gg: AZFdTZfsdLKiJ+U4LtjkhCJg5Ain54rM0RJPP7DB0WEsVjitbVYBBp9uCK70xHFTtc/
	i0u0/tqTHtOGrqghibyz+5bLxvXq4Gy9wEflidYLYljPJEhTW2/7aMDD3bB+zsw+SZsSJUIuCzp
	lFt+hYDZv6eWlJRRzFjegJT7xC3iVE1+H9MSMRRQM7mqnn5ND5QXfpTuXLRX74a2YiQOZulc8Uw
	6SYft7t0VMiXgw814ZKO6HMI85k1mtSXR8CcG5MvbBasaPC5RcFbkH3TghsacpCCESAt9doyaDo
	wGMyE3NMau4UoJwkocJGNbf0Uz9kcvVKIw9j0hUjqb7nQLQFkrlqzzFRmzKqsJucHq0ptlj57va
	Ku+FL0dEMJ/Ftq4+tYeYO9J0k2gdf8y6Wj2JjQRWMVrb5X+pahFXZIGji3XX4DB7jKa5oYJC9/Q
	U5PFCcdPt6BLcZ6qDowoxBmyv/pJ1fp9Biflzv1qU//bdm/ZyVKElgBZjPi3FTm4Rn64U2pz99m
	vFhhRtpQrz++/te9CmZVe2CSH0huUc05uFp97BDr9QjSqDkgYBJFIOa01eVQIznWCrXkVLXWUTW
	iw1R0WMa48/Vxq+SDNiQgBtm87cKHY6SS0/nBj8UZiAy3tEuMDOm6UfvHZLWAtx69tgRY6AfJPy
	CKA==
X-Received: by 2002:a05:600c:83c7:b0:4bc:252a:19f7 with SMTP id 5b1f17b1804b1-4bc368cae19mr103362655e9.27.1797261719908;
        Mon, 14 Dec 2026 07:21:59 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.21.59
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:21:59 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 02/26] classes/recipes: Use getBool() for GI_DATA_ENABLED and GIDOCGEN_ENABLED
Date: Mon, 14 Dec 2026 15:21:33 +0000
Message-ID: <20261214152157.592491-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252812
Content-Type: text/plain; charset="utf-8"

Convert both variables to use boolean value and getBool as the access
mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/gi-docgen.bbclass                     | 8 ++++----
 meta/classes-recipe/gobject-introspection.bbclass         | 6 +++---
 meta/recipes-connectivity/bluez5/bluez5.inc               | 2 +-
 meta/recipes-connectivity/ofono/ofono_2.19.bb             | 2 +-
 meta/recipes-core/glib-2.0/glib.inc                       | 4 ++--
 meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb   | 2 +-
 meta/recipes-devtools/python/python3-pygobject_3.58.1.bb  | 2 +-
 .../blueprint-compiler/blueprint-compiler_0.22.2.bb       | 2 +-
 meta/recipes-gnome/gcr/gcr_4.4.1.bb                       | 2 +-
 .../gobject-introspection/gobject-introspection_1.86.0.bb | 2 +-
 meta/recipes-gnome/libadwaita/libadwaita_1.10.0.bb        | 2 +-
 meta/recipes-gnome/libportal/libportal_0.11.0.bb          | 2 +-
 meta/recipes-gnome/librsvg/librsvg_2.63.4.bb              | 2 +-
 meta/recipes-graphics/pango/pango_1.58.3.bb               | 2 +-
 .../gstreamer/gstreamer1.0-python_1.28.9.bb               | 2 +-
 meta/recipes-sato/webkit/webkitgtk_2.54.4.bb              | 8 ++++----
 meta/recipes-support/appstream/appstream_1.2.3.bb         | 2 +-
 meta/recipes-support/atk/at-spi2-core_2.62.2.bb           | 2 +-
 meta/recipes-support/libical/libical_4.0.9.bb             | 2 +-
 meta/recipes-support/vte/vte_0.84.3.bb                    | 6 +++---
 20 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/meta/classes-recipe/gi-docgen.bbclass b/meta/classes-recipe/gi-docgen.bbclass
index b178d1c3877..1404d86d235 100644
--- a/meta/classes-recipe/gi-docgen.bbclass
+++ b/meta/classes-recipe/gi-docgen.bbclass
@@ -15,8 +15,8 @@ GIDOCGEN_ENABLED ?= "${@bb.utils.contains('DISTRO_FEATURES', 'api-documentation
 
 # When building native recipes, disable gi-docgen, as it is not necessary,
 # pulls in additional dependencies, and makes build times longer
-GIDOCGEN_ENABLED:class-native = "False"
-GIDOCGEN_ENABLED:class-nativesdk = "False"
+GIDOCGEN_ENABLED:class-native = False
+GIDOCGEN_ENABLED:class-nativesdk = False
 
 # meson: default option name to enable/disable gi-docgen. This matches most
 # projects' configuration. In doubts - check meson_options.txt in project's
@@ -26,7 +26,7 @@ GIDOCGEN_MESON_ENABLE_FLAG ?= 'true'
 GIDOCGEN_MESON_DISABLE_FLAG ?= 'false'
 
 # Auto enable/disable based on GIDOCGEN_ENABLED
-EXTRA_OEMESON:prepend = "-D${GIDOCGEN_MESON_OPTION}=${@bb.utils.contains('GIDOCGEN_ENABLED', 'True', '${GIDOCGEN_MESON_ENABLE_FLAG}', '${GIDOCGEN_MESON_DISABLE_FLAG}', d)} "
+EXTRA_OEMESON:prepend = "-D${GIDOCGEN_MESON_OPTION}=${@'${GIDOCGEN_MESON_ENABLE_FLAG}' if d.getBool('GIDOCGEN_ENABLED') else '${GIDOCGEN_MESON_DISABLE_FLAG}'} "
 
-DEPENDS:append = "${@' gi-docgen-native gi-docgen' if d.getVar('GIDOCGEN_ENABLED') == 'True' else ''}"
+DEPENDS:append = "${@' gi-docgen-native gi-docgen' if d.getBool('GIDOCGEN_ENABLED') else ''}"
 
diff --git a/meta/classes-recipe/gobject-introspection.bbclass b/meta/classes-recipe/gobject-introspection.bbclass
index 3f6ccaa02e2..675fae3095e 100644
--- a/meta/classes-recipe/gobject-introspection.bbclass
+++ b/meta/classes-recipe/gobject-introspection.bbclass
@@ -21,10 +21,10 @@ GIR_MESON_ENABLE_FLAG ?= 'true'
 GIR_MESON_DISABLE_FLAG ?= 'false'
 
 # Define g-i options such that they can be disabled completely when GIR_MESON_OPTION is empty
-GIRMESONTARGET = "-D${GIR_MESON_OPTION}=${@bb.utils.contains('GI_DATA_ENABLED', 'True', '${GIR_MESON_ENABLE_FLAG}', '${GIR_MESON_DISABLE_FLAG}', d)} "
+GIRMESONTARGET = "-D${GIR_MESON_OPTION}=${@'${GIR_MESON_ENABLE_FLAG}' if d.getBool('GI_DATA_ENABLED') else '${GIR_MESON_DISABLE_FLAG}'} "
 GIRMESONBUILD = "-D${GIR_MESON_OPTION}=${GIR_MESON_DISABLE_FLAG} "
 # Auto enable/disable based on GI_DATA_ENABLED
-EXTRA_OECONF:prepend:class-target = "${@bb.utils.contains('GI_DATA_ENABLED', 'True', '--enable-introspection', '--disable-introspection', d)} "
+EXTRA_OECONF:prepend:class-target = "${@'--enable-introspection' if d.getBool('GI_DATA_ENABLED') else '--disable-introspection'} "
 EXTRA_OEMESON:prepend:class-target = "${@['', '${GIRMESONTARGET}'][d.getVar('GIR_MESON_OPTION') != '']}"
 # When building native recipes, disable introspection, as it is not necessary,
 # pulls in additional dependencies, and makes build times longer
@@ -35,7 +35,7 @@ EXTRA_OEMESON:prepend:class-nativesdk = "${@['', '${GIRMESONBUILD}'][d.getVar('G
 
 # Generating introspection data depends on a combination of native and target
 # introspection tools, and qemu to run the target tools.
-DEPENDS:append:class-target = " ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'gobject-introspection qemu-native', '', d)}"
+DEPENDS:append:class-target = " ${@'gobject-introspection qemu-native' if d.getBool('GI_DATA_ENABLED') else ''}"
 
 # Even when introspection is disabled, the gobject-introspection package is still needed for m4 macros.
 DEPENDS:append = " gobject-introspection-native"
diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-connectivity/bluez5/bluez5.inc
index 5339ec753b7..5f1d4178cdf 100644
--- a/meta/recipes-connectivity/bluez5/bluez5.inc
+++ b/meta/recipes-connectivity/bluez5/bluez5.inc
@@ -142,7 +142,7 @@ def get_noinst_tools_paths (d, bb, tools):
 FILES:${PN}-noinst-tools = "${@get_noinst_tools_paths(d, bb, d.getVar('NOINST_TOOLS'))}"
 
 RDEPENDS:${PN}-testtools += "python3-core python3-dbus"
-RDEPENDS:${PN}-testtools += "${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'python3-pygobject', '', d)}"
+RDEPENDS:${PN}-testtools += "${@'python3-pygobject' if d.getBool('GI_DATA_ENABLED') else ''}"
 
 SYSTEMD_SERVICE:${PN} = "${@bb.utils.contains('PACKAGECONFIG', 'systemd', 'bluetooth.service', '', d)}"
 INITSCRIPT_PACKAGES = "${PN}"
diff --git a/meta/recipes-connectivity/ofono/ofono_2.19.bb b/meta/recipes-connectivity/ofono/ofono_2.19.bb
index 74fa70f609b..d8f9fa63ea2 100644
--- a/meta/recipes-connectivity/ofono/ofono_2.19.bb
+++ b/meta/recipes-connectivity/ofono/ofono_2.19.bb
@@ -41,7 +41,7 @@ FILES:${PN}-tests = "${libdir}/${BPN}/test"
 RDEPENDS:${PN}-tests = "\
     python3-core \
     python3-dbus \
-    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'python3-pygobject', '', d)} \
+    ${@'python3-pygobject' if d.getBool('GI_DATA_ENABLED') else ''} \
 "
 
 RRECOMMENDS:${PN} += "kernel-module-tun mobile-broadband-provider-info"
diff --git a/meta/recipes-core/glib-2.0/glib.inc b/meta/recipes-core/glib-2.0/glib.inc
index ba9bf2a7701..fb62258a908 100644
--- a/meta/recipes-core/glib-2.0/glib.inc
+++ b/meta/recipes-core/glib-2.0/glib.inc
@@ -39,7 +39,7 @@ S = "${UNPACKDIR}/${GNOMEBN}-${PV}"
 GIDOCGEN_MESON_OPTION = "documentation"
 
 PACKAGECONFIG ??= "libmount \
-                   ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'introspection', '', d)} \
+                   ${@'introspection' if d.getBool('GI_DATA_ENABLED') else ''} \
                    ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
 PACKAGECONFIG:class-native = ""
 
@@ -189,7 +189,7 @@ RDEPENDS:${PN}-ptest += "\
             ${PN}-utils \
             python3-core \
             python3-modules \
-            ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'python3-dbusmock', '', d)} \
+            ${@'python3-dbusmock' if d.getBool('GI_DATA_ENABLED') else ''} \
             ${PN}-codegen \
             locale-base-de-de \
             locale-base-es-es \
diff --git a/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb b/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
index dc9d9c8664e..cf3eefe5403 100644
--- a/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
+++ b/meta/recipes-devtools/python/python3-dbusmock_0.38.2.bb
@@ -19,6 +19,6 @@ RDEPENDS:${PN} += "\
     python3-xml \
     "
 
-RRECOMMENDS:${PN} = "${@bb.utils.contains('GI_DATA_ENABLED', 'True', '${MLPREFIX}python3-pygobject', '', d)}"
+RRECOMMENDS:${PN} = "${@'${MLPREFIX}python3-pygobject' if d.getBool('GI_DATA_ENABLED') else ''}"
 
 BBCLASSEXTEND = "native"
diff --git a/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb b/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb
index a26c7b182c6..e2100df8c3b 100644
--- a/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb
+++ b/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb
@@ -10,7 +10,7 @@ GIR_MESON_OPTION = ""
 inherit gnomebase setuptools3-base gobject-introspection upstream-version-is-even ptest-python-pytest
 
 python() {
-    if d.getVar('CLASSOVERRIDE') == "class-target" and not bb.utils.to_boolean(d.getVar("GI_DATA_ENABLED")):
+    if d.getVar('CLASSOVERRIDE') == "class-target" and not d.getBool("GI_DATA_ENABLED"):
         raise bb.parse.SkipRecipe("GI not available")
 }
 
diff --git a/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.22.2.bb b/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.22.2.bb
index 4fd655f335d..f16e41bd1bf 100644
--- a/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.22.2.bb
+++ b/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.22.2.bb
@@ -11,7 +11,7 @@ inherit python_mesonpy pkgconfig gobject-introspection-data
 # The compiler needs python3-pygobject on target, which is skipped without
 # GI data (which also depends on qemu-usermode), so skip along with it.
 python() {
-    if d.getVar('CLASSOVERRIDE') == "class-target" and not bb.utils.to_boolean(d.getVar("GI_DATA_ENABLED")):
+    if d.getVar('CLASSOVERRIDE') == "class-target" and not d.getBool("GI_DATA_ENABLED"):
         raise bb.parse.SkipRecipe("GI not available")
 }
 
diff --git a/meta/recipes-gnome/gcr/gcr_4.4.1.bb b/meta/recipes-gnome/gcr/gcr_4.4.1.bb
index f2f7e5633d0..63573389d75 100644
--- a/meta/recipes-gnome/gcr/gcr_4.4.1.bb
+++ b/meta/recipes-gnome/gcr/gcr_4.4.1.bb
@@ -18,7 +18,7 @@ UPSTREAM_CHECK_REGEX = "gcr-(?P<pver>\d+\.\d+\.(?!9\d+)\d+(\.\d+)?)"
 
 SRC_URI[archive.sha256sum] = "c4442c15d4330f17a1f5194df08c576877af68412ab2521446a93bd5e24c931b"
 
-PACKAGECONFIG ??= "${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'vapi', '', d)}"
+PACKAGECONFIG ??= "${@'vapi' if d.getBool('GI_DATA_ENABLED') else ''}"
 PACKAGECONFIG[ssh_agent] = "-Dssh_agent=true,-Dssh_agent=false,libsecret"
 # Socket activation for the ssh-agent
 PACKAGECONFIG[systemd] = "-Dsystemd=enabled,-Dsystemd=disabled,systemd"
diff --git a/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb b/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb
index b03a9cf4156..5e6eceeb060 100644
--- a/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb
+++ b/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.86.0.bb
@@ -48,7 +48,7 @@ EXTRA_OEMESON:append:class-target = " \
     -Dgi_cross_binary_wrapper=${B}/g-ir-scanner-qemuwrapper \
     -Dgi_cross_ldd_wrapper=${B}/g-ir-scanner-lddwrapper \
     -Dgi_cross_pkgconfig_sysroot_path=${PKG_CONFIG_SYSROOT_DIR} \
-    ${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-Dbuild_introspection_data=true', '-Dbuild_introspection_data=false', d)} \
+    ${@'-Dbuild_introspection_data=true' if d.getBool('GI_DATA_ENABLED') else '-Dbuild_introspection_data=false'} \
     ${@'-Dgir_dir_prefix=${libdir}' if d.getVar('MULTILIBS') else ''} \
 "
 
diff --git a/meta/recipes-gnome/libadwaita/libadwaita_1.10.0.bb b/meta/recipes-gnome/libadwaita/libadwaita_1.10.0.bb
index 21c0395b844..2f74f961c95 100644
--- a/meta/recipes-gnome/libadwaita/libadwaita_1.10.0.bb
+++ b/meta/recipes-gnome/libadwaita/libadwaita_1.10.0.bb
@@ -25,4 +25,4 @@ PACKAGECONFIG[examples] = "-Dexamples=true,-Dexamples=false"
 
 FILES:${PN} += "${datadir}/metainfo"
 
-EXTRA_OEMESON += "${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-Dvapi=true', '-Dvapi=false', d)}"
+EXTRA_OEMESON += "${@'-Dvapi=true' if d.getBool('GI_DATA_ENABLED') else '-Dvapi=false'}"
diff --git a/meta/recipes-gnome/libportal/libportal_0.11.0.bb b/meta/recipes-gnome/libportal/libportal_0.11.0.bb
index 9e5e84947e0..a942d126658 100644
--- a/meta/recipes-gnome/libportal/libportal_0.11.0.bb
+++ b/meta/recipes-gnome/libportal/libportal_0.11.0.bb
@@ -22,7 +22,7 @@ PACKAGECONFIG ??= "${@oe.utils.vartrue('CAN_GTK', 'gtk3', '', d)} \
 PACKAGECONFIG[gtk3] = "-Dbackend-gtk3=enabled,-Dbackend-gtk3=disabled,gtk+3"
 PACKAGECONFIG[gtk4] = "-Dbackend-gtk4=enabled,-Dbackend-gtk4=disabled,gtk4"
 
-EXTRA_OEMESON = "${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-Dvapi=true', '-Dvapi=false', d)} \
+EXTRA_OEMESON = "${@'-Dvapi=true' if d.getBool('GI_DATA_ENABLED') else '-Dvapi=false'} \
                  -Dbackend-qt5=disabled -Dbackend-qt6=disabled"
 
 PACKAGES =+ "${PN}-gtk3 ${PN}-gtk4"
diff --git a/meta/recipes-gnome/librsvg/librsvg_2.63.4.bb b/meta/recipes-gnome/librsvg/librsvg_2.63.4.bb
index a6fd4cea286..94ab29ea928 100644
--- a/meta/recipes-gnome/librsvg/librsvg_2.63.4.bb
+++ b/meta/recipes-gnome/librsvg/librsvg_2.63.4.bb
@@ -57,7 +57,7 @@ BUILD_LDFLAGS += " -ldl"
 
 PACKAGECONFIG ??= "gdkpixbuf gdkpixbuf-loader \
                    ${@bb.utils.contains('PTEST_ENABLED', '1', 'apitest', '', d)} \
-                   ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'vala', '', d)}"
+                   ${@'vala' if d.getBool('GI_DATA_ENABLED') else ''}"
 
 PACKAGECONFIG[avif] = "-Davif=enabled,-Davif=disabled,dav1d"
 PACKAGECONFIG[gdkpixbuf] = "-Dpixbuf=enabled,-Dpixbuf=disabled,gdk-pixbuf"
diff --git a/meta/recipes-graphics/pango/pango_1.58.3.bb b/meta/recipes-graphics/pango/pango_1.58.3.bb
index f1e6560f191..1eb9851a2da 100644
--- a/meta/recipes-graphics/pango/pango_1.58.3.bb
+++ b/meta/recipes-graphics/pango/pango_1.58.3.bb
@@ -21,7 +21,7 @@ GIR_MESON_DISABLE_FLAG = "disabled"
 SRC_URI[archive.sha256sum] = "bab2411e28bfa926997be9846761ca67f6eb333f57d3bd6ef27fc576f9a38aac"
 
 DEPENDS = "glib-2.0 glib-2.0-native fontconfig freetype virtual/libiconv cairo harfbuzz fribidi"
-DEPENDS += "${@' python3-docutils-native' if d.getVar('GIDOCGEN_ENABLED') == 'True' else ''}"
+DEPENDS += "${@' python3-docutils-native' if d.getBool('GIDOCGEN_ENABLED') else ''}"
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'x11', d)}"
 
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
index 08ba2e30b56..7d10f0d4847 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
@@ -32,6 +32,6 @@ REQUIRED_DISTRO_FEATURES = "gobject-introspection-data"
 # python3-pygobject is skipped without GI data, which also depends on
 # qemu-usermode in MACHINE_FEATURES, so skip along with it.
 python() {
-    if not bb.utils.to_boolean(d.getVar("GI_DATA_ENABLED")):
+    if not d.getBool("GI_DATA_ENABLED"):
         raise bb.parse.SkipRecipe("GI not available")
 }
diff --git a/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
index 505b58aa592..adc6476fb06 100644
--- a/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
+++ b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
@@ -86,8 +86,8 @@ PACKAGECONFIG[bubblewrap] = "-DENABLE_BUBBLEWRAP_SANDBOX=ON -DBWRAP_EXECUTABLE=$
 
 EXTRA_OECMAKE = " \
                  -DPORT=GTK \
-                 ${@oe.utils.vartrue('GI_DATA_ENABLED', '-DENABLE_INTROSPECTION=ON', '-DENABLE_INTROSPECTION=OFF', d)} \
-                 ${@oe.utils.vartrue('GIDOCGEN_ENABLED', '-DENABLE_DOCUMENTATION=ON', '-DENABLE_DOCUMENTATION=OFF', d)} \
+                 ${@'-DENABLE_INTROSPECTION=ON' if d.getBool('GI_DATA_ENABLED') else '-DENABLE_INTROSPECTION=OFF'} \
+                 ${@'-DENABLE_DOCUMENTATION=ON' if d.getBool('GIDOCGEN_ENABLED') else '-DENABLE_DOCUMENTATION=OFF'} \
                  ${@oe.utils.vartrue('DEBUG_BUILD', '-DWEBKIT_NO_INLINE_HINTS=ON', '-DWEBKIT_NO_INLINE_HINTS=OFF', d)} \
                  -DENABLE_MINIBROWSER=ON \
                  -DUSE_GTK4=ON \
@@ -158,8 +158,8 @@ COMPATIBLE_HOST:x86 = "null"
 
 # introspection inside qemu-arm hangs forever on musl/arm builds
 # therefore disable GI_DATA
-GI_DATA_ENABLED:libc-musl:armv7a = "False"
-GI_DATA_ENABLED:libc-musl:armv7ve = "False"
+GI_DATA_ENABLED:libc-musl:armv7a = False
+GI_DATA_ENABLED:libc-musl:armv7ve = False
 
 # Can't be built with ccache
 CCACHE_DISABLE = "1"
diff --git a/meta/recipes-support/appstream/appstream_1.2.3.bb b/meta/recipes-support/appstream/appstream_1.2.3.bb
index 84e5791e650..0a01c9b11a4 100644
--- a/meta/recipes-support/appstream/appstream_1.2.3.bb
+++ b/meta/recipes-support/appstream/appstream_1.2.3.bb
@@ -37,7 +37,7 @@ PACKAGECONFIG[wayland] = "-Ddisplay-detection=wayland,-Ddisplay-detection=none,w
 
 FILES:${PN} += "${datadir}"
 
-EXTRA_OEMESON += "${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-Dvapi=true', '-Dvapi=false', d)} -Dman=false"
+EXTRA_OEMESON += "${@'-Dvapi=true' if d.getBool('GI_DATA_ENABLED') else '-Dvapi=false'} -Dman=false"
 
 BBCLASSEXTEND = "native"
 
diff --git a/meta/recipes-support/atk/at-spi2-core_2.62.2.bb b/meta/recipes-support/atk/at-spi2-core_2.62.2.bb
index bc9c8fa0c21..802d3ee0b1b 100644
--- a/meta/recipes-support/atk/at-spi2-core_2.62.2.bb
+++ b/meta/recipes-support/atk/at-spi2-core_2.62.2.bb
@@ -16,7 +16,7 @@ DEPENDS = " \
 	glib-2.0 \
 	glib-2.0-native \
 	libxml2 \
-	${@'python3-sphinx-native' if d.getVar('GIDOCGEN_ENABLED') == 'True' else ''} \
+	${@'python3-sphinx-native' if d.getBool('GIDOCGEN_ENABLED') else ''} \
 "
 
 # For backwards compatibility
diff --git a/meta/recipes-support/libical/libical_4.0.9.bb b/meta/recipes-support/libical/libical_4.0.9.bb
index ca8c129da85..b00034ab15b 100644
--- a/meta/recipes-support/libical/libical_4.0.9.bb
+++ b/meta/recipes-support/libical/libical_4.0.9.bb
@@ -18,7 +18,7 @@ inherit cmake pkgconfig gobject-introspection vala github-releases
 DEPENDS += "libical-native"
 
 PACKAGECONFIG ??= "icu glib \
-                   ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'introspection vala', '', d)}"
+                   ${@'introspection vala' if d.getBool('GI_DATA_ENABLED') else ''}"
 PACKAGECONFIG[bdb] = ",-DCMAKE_DISABLE_FIND_PACKAGE_BerkeleyDB=True,db"
 PACKAGECONFIG[glib] = "-DLIBICAL_GLIB=True,-DLIBICAL_GLIB=False,glib-2.0-native libxml2-native glib-2.0 libxml2"
 # ICU is used for RSCALE (RFC7529) support
diff --git a/meta/recipes-support/vte/vte_0.84.3.bb b/meta/recipes-support/vte/vte_0.84.3.bb
index af6b16b8df6..4e387cc08c7 100644
--- a/meta/recipes-support/vte/vte_0.84.3.bb
+++ b/meta/recipes-support/vte/vte_0.84.3.bb
@@ -24,8 +24,8 @@ SRC_URI[archive.sha256sum] = "eb3cfccf16d394956ab3f339115aa20b0c736ffbd279daf980
 
 ANY_OF_DISTRO_FEATURES = "${GTK3DISTROFEATURES}"
 
-EXTRA_OEMESON += "${@bb.utils.contains('GI_DATA_ENABLED', 'True', '-Dvapi=true', '-Dvapi=false', d)}"
-EXTRA_OEMESON:append = " ${@bb.utils.contains('GI_DATA_ENABLED', 'False', '-Ddocs=false', '', d)}"
+EXTRA_OEMESON += "${@'-Dvapi=true' if d.getBool('GI_DATA_ENABLED') else '-Dvapi=false'}"
+EXTRA_OEMESON:append = " ${@'' if d.getBool('GI_DATA_ENABLED') else '-Ddocs=false'}"
 
 PACKAGECONFIG ??= " \
 	gnutls \
@@ -61,4 +61,4 @@ FILES:${PN}-dev += "${datadir}/glade/"
 # Bail out! VTE:ERROR:../sources/vte-0.80.3/src/vtegtk.cc:158:void style_provider_parsing_error_cb(GtkCssProvider *, void *, GError *): assertion failed (error == NULL): Expected an identifier (gtk-css-parser-error-quark, 1)
 # qemu: uncaught target signal 6 (Aborted) - core dumped
 # https://gitlab.gnome.org/GNOME/vte/-/issues/2910
-GI_DATA_ENABLED:toolchain-clang:arm = "False"
+GI_DATA_ENABLED:toolchain-clang:arm = False
