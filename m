Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9216.1797423928469995730
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:25:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=N9PobqlD;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so15468895e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 04:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797423927; x=1798028727; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VhNx09f40Hqw+bqVxPttxLucTEwOfP4fE5yoP4w1gRU=;
        b=N9PobqlDerpri6eorMuMcU3cUWEX24l6RTCoXXrl/YOHpR1Wg38AYRrU6512pK1CzW
         VWczv4PhCBxDAZxhGqWlmqZfAQpuJIErbG6eDhnq8x0e3qiJg8hziGo5V1+rDAZcIrao
         4vjEZKbPk2fI6qVzhOPuEYyG/rVs7KJinnY18=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423927; x=1798028727;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VhNx09f40Hqw+bqVxPttxLucTEwOfP4fE5yoP4w1gRU=;
        b=2540Bhmq440uay5zDxHHts1vhpW7EK3P8I/b0SMTR0KrVlovjlHvaB0Jfyq7SZJ9Qr
         Kd6Ch8HUS+rq7n0VKkQTBn7diAFADDsmGJCpdNtr/JpAZrXYHKFnlAI2cLEoAIgIkySW
         oVqtDeDiyfkoNyqJmoXGu/ig6l9W44svxT4gOALubeiXR2Xl/3sU3v1xZQSJG3aiQkNp
         0TvtvAhKfuLyfGTxX/XL7EapyMUdQqKTuNaryUb2B5W/+4rABnOG+s7QbjjmuAUVnGCm
         LiERIeOt2SUU93MA3kC4EwKw8h3iDVk3LLKzc4TNYi4dqG2H1beNNAYAQLXKec7a1LDr
         ORcA==
X-Gm-Message-State: AB4q+uFvcLztWCC69uUs8TDY52CX8F+pcMFFjhM95BCnnay+zG/7Hqic
	oYl+Dy9pGljcPWHYRhRorSpgHrp34qNBSDthsmiyYqLXDYBuxq/UYf6QKi4cPRTYvkrpA0N81jR
	Jpd7uxUk=
X-Gm-Gg: AZFdTZf+FJ6uTMh84TLitOqugHks/0u6lNj70BEUQ+mtteuN9cNbUgYN1zzIpFkg3Pk
	H4TSm758EeMy0dir2nl408xX7XZMHE2gY/mDkmaR33GAbjBxVa60zG0eqOJ/o0ZSNCI3h3ZUx8f
	QgMFoXSXIvGdyM2YodZjdeNDuTAOHxGWDpJDcc+y2fUPncvz4H+KJXjckD5ULczbRcIdZL123q/
	g5nhse0R9Q9qrk+XtPe/oL5pQu8jhzykv8ODyGcliei2MXmbN1fKyffUYa+SyKQos2Oi1vqzvmx
	z8t/Z+uch8e0Ai5Bo5krBF/ilWUh11upxxuGEYfys+jWhVKWlkOFH0hAzbuZndB00AHJO5iKpW6
	lRU0RkWOrr4kHtnjx3Yvsb9o8L1UnFp/OZokp1s4AdvdNL9whdmJSrU7W07oOK+HfvT+Nj09ycV
	zfVBHam+elmpRs3lRGterTOk5J0ZSRizXWbhyITTIbsi0nJMKMtt38JhtfbiBciPExt3ZnKhze6
	Mg4B06QkeFHId2XpnzxvgWsffBNly0M1Ebh1SLMWi9Z2+bGad1WLAnvaJSirQtfbVquzzESTfjl
	1TZV8c325RwLXBk2Sfb1oFejy5Dv302mXhsGj3cw4agXubUxrAYVhhIDHA019Tko
X-Received: by 2002:a05:600c:a01:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bd936b289amr40729625e9.16.1797423925977;
        Wed, 16 Dec 2026 04:25:25 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm112321535e9.4.2026.12.16.04.25.24
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:25 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/4] classes/recipes: Use to_boolean() for PTEST_ENABLED
Date: Wed, 16 Dec 2026 12:25:20 +0000
Message-ID: <20261216122523.1137437-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:25:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253094
Content-Type: text/plain; charset="utf-8"

Convert checks to use to_boolean() so that we can ultimately convert the
value sites. This one is complicated by wide use outside OE-Core. The loss
of contains usage is a slight loss for taskhash reuse however that should
improve once again as we switch to boolean values.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/native.bbclass                        | 2 +-
 meta/classes-recipe/ptest-cargo.bbclass                   | 2 +-
 meta/classes-recipe/ptest-gnome.bbclass                   | 2 +-
 meta/classes-recipe/ptest-perl.bbclass                    | 2 +-
 meta/classes-recipe/ptest.bbclass                         | 8 ++++----
 meta/recipes-connectivity/openssl/openssl_4.1.1.bb        | 2 +-
 meta/recipes-core/dbus/dbus_1.16.6.bb                     | 2 +-
 meta/recipes-core/glib-2.0/glib.inc                       | 2 +-
 .../glib-networking/glib-networking_2.90.1.bb             | 2 +-
 meta/recipes-devtools/flex/flex_2.7.18.bb                 | 4 ++--
 meta/recipes-devtools/fmt/fmt_12.2.1.bb                   | 2 +-
 meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb        | 2 +-
 meta/recipes-devtools/python/python3-pygobject_3.58.1.bb  | 2 +-
 meta/recipes-devtools/quilt/quilt.inc                     | 4 ++--
 meta/recipes-extended/cpio/cpio_2.15.bb                   | 4 ++--
 meta/recipes-gnome/gdk-pixbuf/gdk-pixbuf_2.44.8.bb        | 2 +-
 meta/recipes-gnome/json-glib/json-glib_1.10.8.bb          | 2 +-
 meta/recipes-gnome/librsvg/librsvg_2.63.4.bb              | 2 +-
 meta/recipes-gnome/libxmlb/libxmlb_0.3.30.bb              | 2 +-
 meta/recipes-graphics/wayland/libinput_1.32.0.bb          | 2 +-
 meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb  | 2 +-
 meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb | 2 +-
 meta/recipes-support/curl/curl_8.24.0.bb                  | 2 +-
 meta/recipes-support/libnl/libnl_3.12.0.bb                | 2 +-
 meta/recipes-support/libsoup/libsoup_3.8.1.bb             | 2 +-
 meta/recipes-support/utfcpp/utfcpp_5.0.1.bb               | 2 +-
 26 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/meta/classes-recipe/native.bbclass b/meta/classes-recipe/native.bbclass
index 38d303ed2e2..e5722b62a27 100644
--- a/meta/classes-recipe/native.bbclass
+++ b/meta/classes-recipe/native.bbclass
@@ -144,7 +144,7 @@ python native_virtclass_handler () {
     for varname in ["RDEPENDS", "RRECOMMENDS", "RSUGGESTS", "RPROVIDES", "RREPLACES"]:
         d.setVarFilter(varname, "native_filter(val, '" + pn + "', '" + bpn + "')")
 
-    # We need to handle things like ${@bb.utils.contains('PTEST_ENABLED', '1', '${PN}-ptest', '', d)}
+    # We need to handle things like ${@'${PN}-ptest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}
     # and not pass ${PN}-test since in the native case it would be ignored. This does mean we ignore
     # anonymous python derived PACKAGES entries.
     for pkg in re.split(r"\${@(?:{.*?}|.)+?}|\s", d.getVar("PACKAGES", False)):
diff --git a/meta/classes-recipe/ptest-cargo.bbclass b/meta/classes-recipe/ptest-cargo.bbclass
index 8f4f003a9a7..1d49d924d5c 100644
--- a/meta/classes-recipe/ptest-cargo.bbclass
+++ b/meta/classes-recipe/ptest-cargo.bbclass
@@ -137,6 +137,6 @@ do_install_ptest_base[postfuncs] += "do_install_ptest_cargo"
 
 python () {
     # Remove all '*ptest_cargo' tasks when ptest is not enabled
-    if not(d.getVar('PTEST_ENABLED') == "1"):
+    if not bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False):
         bb.build.deltask('do_compile_ptest_cargo', d)
 }
diff --git a/meta/classes-recipe/ptest-gnome.bbclass b/meta/classes-recipe/ptest-gnome.bbclass
index d4ad22d85d5..113c3f1cbf5 100644
--- a/meta/classes-recipe/ptest-gnome.bbclass
+++ b/meta/classes-recipe/ptest-gnome.bbclass
@@ -6,7 +6,7 @@
 
 inherit ptest
 
-EXTRA_OECONF:append = " ${@bb.utils.contains('PTEST_ENABLED', '1', '--enable-installed-tests', '--disable-installed-tests', d)}"
+EXTRA_OECONF:append = " ${@'--enable-installed-tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else '--disable-installed-tests'}"
 
 FILES:${PN}-ptest += "${libexecdir}/installed-tests/ \
                       ${datadir}/installed-tests/"
diff --git a/meta/classes-recipe/ptest-perl.bbclass b/meta/classes-recipe/ptest-perl.bbclass
index 894dfac8b22..ed3424d8a5a 100644
--- a/meta/classes-recipe/ptest-perl.bbclass
+++ b/meta/classes-recipe/ptest-perl.bbclass
@@ -30,7 +30,7 @@ python () {
         d.setVarFlag('do_install_ptest_perl', 'fakeroot', True)
 
     # Remove all '*ptest_perl' tasks when ptest is not enabled
-    if not(d.getVar('PTEST_ENABLED') == "1"):
+    if not bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False):
         for i in ['do_install_ptest_perl']:
             bb.build.deltask(i, d)
 }
diff --git a/meta/classes-recipe/ptest.bbclass b/meta/classes-recipe/ptest.bbclass
index 84388efa0e9..e582dae6002 100644
--- a/meta/classes-recipe/ptest.bbclass
+++ b/meta/classes-recipe/ptest.bbclass
@@ -28,7 +28,7 @@ RDEPENDS:${PN}-ptest:class-native = ""
 RDEPENDS:${PN}-ptest:class-nativesdk = ""
 RRECOMMENDS:${PN}-ptest += "ptest-runner"
 
-PACKAGES =+ "${@bb.utils.contains('PTEST_ENABLED', '1', '${PN}-ptest', '', d)}"
+PACKAGES =+ "${@'${PN}-ptest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 require conf/distro/include/ptest-packagelists.inc
 
@@ -92,7 +92,7 @@ PTEST_BINDIR_PKGD_PATH = "${PKGD}${PTEST_PATH}/bin"
 # aforementioned function will update the ALTERNATIVE_LINK_NAME flag. Append is
 # used here to make this function to run as late as possible.
 PACKAGE_PREPROCESS_FUNCS:append = "${@bb.utils.contains('PTEST_BINDIR', '1', \
-                                    bb.utils.contains('PTEST_ENABLED', '1', ' ptest_update_alternatives', '', d), '', d)}"
+                                    ' ptest_update_alternatives' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else '', '', d)}"
 
 python ptest_update_alternatives() {
     """
@@ -133,7 +133,7 @@ python () {
         d.setVarFlag('do_install_ptest_base', 'umask', '022')
 
     # Remove all '*ptest_base' tasks when ptest is not enabled
-    if not(d.getVar('PTEST_ENABLED') == "1"):
+    if not bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False):
         for i in ['do_configure_ptest_base', 'do_compile_ptest_base', 'do_install_ptest_base']:
             bb.build.deltask(i, d)
 }
@@ -142,7 +142,7 @@ QARECIPETEST[missing-ptest] = "package_qa_check_missing_ptest"
 def package_qa_check_missing_ptest(pn, d):
     # This checks that ptest package is actually included
     # in standard oe-core ptest images - only for oe-core recipes
-    if not 'meta/recipes' in d.getVar('FILE') or not(d.getVar('PTEST_ENABLED') == "1"):
+    if not 'meta/recipes' in d.getVar('FILE') or not bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False):
         return
 
     enabled_ptests = " ".join([d.getVar('PTESTS_FAST'), d.getVar('PTESTS_SLOW'), d.getVar('PTESTS_PROBLEMS')]).split()
diff --git a/meta/recipes-connectivity/openssl/openssl_4.1.1.bb b/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
index 9bfb6687936..fb5a26fcc89 100644
--- a/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
+++ b/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
@@ -39,7 +39,7 @@ PACKAGECONFIG[fips] = "enable-fips"
 B = "${WORKDIR}/build"
 do_configure[cleandirs] = "${B}"
 
-EXTRA_OECONF = "${@bb.utils.contains('PTEST_ENABLED', '1', '', 'no-tests', d)}"
+EXTRA_OECONF = "${@'' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'no-tests'}"
 
 #| ./libcrypto.so: undefined reference to `getcontext'
 #| ./libcrypto.so: undefined reference to `setcontext'
diff --git a/meta/recipes-core/dbus/dbus_1.16.6.bb b/meta/recipes-core/dbus/dbus_1.16.6.bb
index 26a4eb02c7c..27fa41e2705 100644
--- a/meta/recipes-core/dbus/dbus_1.16.6.bb
+++ b/meta/recipes-core/dbus/dbus_1.16.6.bb
@@ -34,7 +34,7 @@ EXTRA_OEMESON = "-Dxml_docs=disabled \
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'audit systemd x11', d)} \
                    message-bus traditional-activation user-session \
-                  ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+                  ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
                   "
 PACKAGECONFIG:class-native = ""
 PACKAGECONFIG:class-nativesdk = ""
diff --git a/meta/recipes-core/glib-2.0/glib.inc b/meta/recipes-core/glib-2.0/glib.inc
index fb62258a908..3cdd36e52b9 100644
--- a/meta/recipes-core/glib-2.0/glib.inc
+++ b/meta/recipes-core/glib-2.0/glib.inc
@@ -40,7 +40,7 @@ GIDOCGEN_MESON_OPTION = "documentation"
 
 PACKAGECONFIG ??= "libmount \
                    ${@'introspection' if d.getBool('GI_DATA_ENABLED') else ''} \
-                   ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+                   ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG:class-native = ""
 
 PACKAGECONFIG[libmount] = "-Dlibmount=enabled,-Dlibmount=disabled,util-linux"
diff --git a/meta/recipes-core/glib-networking/glib-networking_2.90.1.bb b/meta/recipes-core/glib-networking/glib-networking_2.90.1.bb
index b214bab78cb..8b9499b9de0 100644
--- a/meta/recipes-core/glib-networking/glib-networking_2.90.1.bb
+++ b/meta/recipes-core/glib-networking/glib-networking_2.90.1.bb
@@ -17,7 +17,7 @@ SRC_URI[archive.sha256sum] = "ea95636590098355a05e3027579dba1a9a950b05e456b2488e
 
 # Upstream note that for the openssl backend, half the tests where this backend don't return
 # the expected error code or don't work as expected so default to gnutls
-PACKAGECONFIG ??= "gnutls environment ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "gnutls environment ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 PACKAGECONFIG[gnutls] = "-Dgnutls=enabled,-Dgnutls=disabled,gnutls,ca-certificates"
 PACKAGECONFIG[openssl] = "-Dopenssl=enabled,-Dopenssl=disabled,openssl,ca-certificates"
diff --git a/meta/recipes-devtools/flex/flex_2.7.18.bb b/meta/recipes-devtools/flex/flex_2.7.18.bb
index 6ab0c9d84f9..ce0902871ca 100644
--- a/meta/recipes-devtools/flex/flex_2.7.18.bb
+++ b/meta/recipes-devtools/flex/flex_2.7.18.bb
@@ -6,7 +6,7 @@ SECTION = "devel"
 LICENSE = "BSD-3-Clause AND LGPL-2.0-or-later"
 LICENSE:${PN}-libfl = "BSD-3-Clause"
 
-DEPENDS = "${@bb.utils.contains('PTEST_ENABLED', '1', 'bison-native flex-native', '', d)}"
+DEPENDS = "${@'bison-native flex-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 BBCLASSEXTEND = "native nativesdk"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=2bd5c4986acf2ffb98ed66dc59d8e967 \
@@ -38,7 +38,7 @@ EXTRA_OECONF += "ac_cv_path_M4=${M4} ac_cv_func_reallocarray=no"
 # instead of the target/SDK path that configure hardcodes into config_for_build.h.
 EXTRA_OEMAKE += "m4=${STAGING_BINDIR_NATIVE}/m4 M4=${STAGING_BINDIR_NATIVE}/m4"
 
-EXTRA_OEMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', 'FLEX=${STAGING_BINDIR_NATIVE}/flex', '', d)}"
+EXTRA_OEMAKE += "${@'FLEX=${STAGING_BINDIR_NATIVE}/flex' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 do_install:append:class-native() {
 	create_wrapper ${D}/${bindir}/flex M4=${M4}
diff --git a/meta/recipes-devtools/fmt/fmt_12.2.1.bb b/meta/recipes-devtools/fmt/fmt_12.2.1.bb
index 0f3eeec20ea..c6e8870f9ac 100644
--- a/meta/recipes-devtools/fmt/fmt_12.2.1.bb
+++ b/meta/recipes-devtools/fmt/fmt_12.2.1.bb
@@ -15,7 +15,7 @@ SRCREV = "208219daff58f2a7438f6931cc2ddc358acf33ef"
 inherit cmake ptest
 
 EXTRA_OECMAKE += "-DBUILD_SHARED_LIBS=ON"
-EXTRA_OECMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', '-DFMT_TEST=ON', '', d)}"
+EXTRA_OECMAKE += "${@'-DFMT_TEST=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 do_install_ptest(){
 	for t in ${B}/bin/*-test; do
diff --git a/meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb b/meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb
index 2de738662ba..9bb42c29ce8 100644
--- a/meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb
+++ b/meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb
@@ -27,7 +27,7 @@ inherit cmake ptest
 CXXFLAGS:append:toolchain-clang = " -Wno-error=c2y-extensions"
 
 EXTRA_OECMAKE += "-DTOML11_PRECOMPILE=ON \
-                  -DTOML11_BUILD_TESTS=${@bb.utils.contains("PTEST_ENABLED", "1", "ON", "OFF", d)} \
+                  -DTOML11_BUILD_TESTS=${@"ON" if bb.utils.to_boolean(d.getVar("PTEST_ENABLED"), False) else "OFF"} \
 "
 
 ALLOW_EMPTY:${PN} = True
diff --git a/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb b/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb
index e2100df8c3b..1cb34336bc7 100644
--- a/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb
+++ b/meta/recipes-devtools/python/python3-pygobject_3.58.1.bb
@@ -25,7 +25,7 @@ SRC_URI[archive.sha256sum] = "4c80598ade17fbaa7798e01a25d0bf29ce109740786026a074
 S = "${UNPACKDIR}/${GNOMEBN}-${PV}"
 
 PACKAGECONFIG ??= "${@bb.utils.contains_any('DISTRO_FEATURES', [ 'directfb', 'wayland', 'x11' ], 'cairo', '', d)} \
-                   ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+                   ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 RDEPENDS:${PN} += " \
     python3-asyncio \
diff --git a/meta/recipes-devtools/quilt/quilt.inc b/meta/recipes-devtools/quilt/quilt.inc
index 7a1e565f504..7c7d9ab7eaf 100644
--- a/meta/recipes-devtools/quilt/quilt.inc
+++ b/meta/recipes-devtools/quilt/quilt.inc
@@ -59,8 +59,8 @@ do_install:append:class-native () {
 }
 
 # The tests need to run as a non-root user, so pull in the ptest user
-DEPENDS:append:class-target = "${@bb.utils.contains('PTEST_ENABLED', '1', ' ptest-runner', '', d)}"
-PACKAGE_WRITE_DEPS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'ptest-runner', '', d)}"
+DEPENDS:append:class-target = "${@' ptest-runner' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
+PACKAGE_WRITE_DEPS += "${@'ptest-runner' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 do_install_ptest() {
 	install ${UNPACKDIR}/test.sh ${D}${PTEST_PATH}
diff --git a/meta/recipes-extended/cpio/cpio_2.15.bb b/meta/recipes-extended/cpio/cpio_2.15.bb
index 4dac7b46df2..a1ceb39b51e 100644
--- a/meta/recipes-extended/cpio/cpio_2.15.bb
+++ b/meta/recipes-extended/cpio/cpio_2.15.bb
@@ -70,8 +70,8 @@ do_install_ptest_base:append() {
 }
 
 # The tests need to run as a non-root user, so pull in the ptest user
-DEPENDS:append:class-target = " ${@bb.utils.contains('PTEST_ENABLED', '1', 'ptest-runner', '', d)}"
-PACKAGE_WRITE_DEPS:append:class-target = " ${@bb.utils.contains('PTEST_ENABLED', '1', 'ptest-runner', '', d)}"
+DEPENDS:append:class-target = " ${@'ptest-runner' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
+PACKAGE_WRITE_DEPS:append:class-target = " ${@'ptest-runner' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 RDEPENDS:${PN}-ptest += "coreutils file"
 
diff --git a/meta/recipes-gnome/gdk-pixbuf/gdk-pixbuf_2.44.8.bb b/meta/recipes-gnome/gdk-pixbuf/gdk-pixbuf_2.44.8.bb
index 71749280764..2f516a53971 100644
--- a/meta/recipes-gnome/gdk-pixbuf/gdk-pixbuf_2.44.8.bb
+++ b/meta/recipes-gnome/gdk-pixbuf/gdk-pixbuf_2.44.8.bb
@@ -32,7 +32,7 @@ GIDOCGEN_MESON_OPTION = "documentation"
 LIBV = "2.10.0"
 
 PACKAGECONFIG ??= "png jpeg gif others \
-                   ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+                   ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 PACKAGECONFIG[png] = "-Dpng=enabled,-Dpng=disabled,libpng"
 PACKAGECONFIG[jpeg] = "-Djpeg=enabled,-Djpeg=disabled,jpeg"
diff --git a/meta/recipes-gnome/json-glib/json-glib_1.10.8.bb b/meta/recipes-gnome/json-glib/json-glib_1.10.8.bb
index 1f68fb8c515..d13c5eebc33 100644
--- a/meta/recipes-gnome/json-glib/json-glib_1.10.8.bb
+++ b/meta/recipes-gnome/json-glib/json-glib_1.10.8.bb
@@ -21,7 +21,7 @@ GIDOCGEN_MESON_DISABLE_FLAG = 'disabled'
 SRC_URI += " file://run-ptest"
 SRC_URI[archive.sha256sum] = "55c5c141a564245b8f8fbe7698663c87a45a7333c2a2c56f06f811ab73b212dd"
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[manpages] = "-Dman=true,-Dman=false,libxslt-native xmlto-native python3-docutils-native"
 PACKAGECONFIG[tests] = "-Dtests=true,-Dtests=false"
 
diff --git a/meta/recipes-gnome/librsvg/librsvg_2.63.4.bb b/meta/recipes-gnome/librsvg/librsvg_2.63.4.bb
index 94ab29ea928..a49dc099b29 100644
--- a/meta/recipes-gnome/librsvg/librsvg_2.63.4.bb
+++ b/meta/recipes-gnome/librsvg/librsvg_2.63.4.bb
@@ -56,7 +56,7 @@ LDFLAGS += " -L${B}/rsvg"
 BUILD_LDFLAGS += " -ldl"
 
 PACKAGECONFIG ??= "gdkpixbuf gdkpixbuf-loader \
-                   ${@bb.utils.contains('PTEST_ENABLED', '1', 'apitest', '', d)} \
+                   ${@'apitest' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
                    ${@'vala' if d.getBool('GI_DATA_ENABLED') else ''}"
 
 PACKAGECONFIG[avif] = "-Davif=enabled,-Davif=disabled,dav1d"
diff --git a/meta/recipes-gnome/libxmlb/libxmlb_0.3.30.bb b/meta/recipes-gnome/libxmlb/libxmlb_0.3.30.bb
index 16089a31878..c59fb6b929c 100644
--- a/meta/recipes-gnome/libxmlb/libxmlb_0.3.30.bb
+++ b/meta/recipes-gnome/libxmlb/libxmlb_0.3.30.bb
@@ -14,7 +14,7 @@ DEPENDS = "glib-2.0 xz zstd"
 
 inherit gobject-introspection gtk-doc meson ptest-gnome lib_package pkgconfig
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[tests] = "-Dtests=true,-Dtests=false"
 
 GTKDOC_MESON_OPTION = "gtkdoc"
diff --git a/meta/recipes-graphics/wayland/libinput_1.32.0.bb b/meta/recipes-graphics/wayland/libinput_1.32.0.bb
index daac1e5a20f..b7c4e632b3d 100644
--- a/meta/recipes-graphics/wayland/libinput_1.32.0.bb
+++ b/meta/recipes-graphics/wayland/libinput_1.32.0.bb
@@ -30,7 +30,7 @@ do_configure:append() {
     fi
 }
 
-PACKAGECONFIG ??= "mtdev ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "mtdev ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[gui] = "-Ddebug-gui=true,-Ddebug-gui=false,cairo gtk+3 wayland-native"
 PACKAGECONFIG[lua] = "-Dlua-plugins=enabled,-Dlua-plugins=disabled,lua"
 PACKAGECONFIG[libwacom] = "-Dlibwacom=true,-Dlibwacom=false,libwacom"
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
index 3f66201be35..78d5e76c702 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
@@ -24,7 +24,7 @@ SRC_URI = "https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-${PV}.tar.x
            "
 SRC_URI[sha256sum] = "6dbf744f583131a34845cc641e803843766a9ba80ce00378a9043fd6d8d5fb38"
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+PACKAGECONFIG ??= "${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
                    check \
                    debug \
                    tools"
diff --git a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
index f82f5cdf8e0..ea5f1066a4a 100644
--- a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
+++ b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
@@ -35,7 +35,7 @@ EXTRA_OEMESON += " \
 
 PACKAGECONFIG ??= " dbus \
     ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'systemd systemd-system-service systemd-user-service', '', d)} \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'test', '', d)} \
+    ${@'test' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 
 PACKAGECONFIG[systemd] = "-Dsystemd=enabled,-Dsystemd=disabled,systemd"
diff --git a/meta/recipes-support/curl/curl_8.24.0.bb b/meta/recipes-support/curl/curl_8.24.0.bb
index d83de7f8de5..7e8ebbb9e57 100644
--- a/meta/recipes-support/curl/curl_8.24.0.bb
+++ b/meta/recipes-support/curl/curl_8.24.0.bb
@@ -141,7 +141,7 @@ do_install_ptest() {
 	cat ${UNPACKDIR}/disable-tests >>${D}${PTEST_PATH}/tests/data/DISABLED
 }
 
-DEPENDS:append:class-target = "${@bb.utils.contains('PTEST_ENABLED', '1', ' openssl-native', '', d)}"
+DEPENDS:append:class-target = "${@' openssl-native' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 RDEPENDS:${PN}-ptest += " \
 	locale-base-en-us \
diff --git a/meta/recipes-support/libnl/libnl_3.12.0.bb b/meta/recipes-support/libnl/libnl_3.12.0.bb
index 2b46fb69d99..b84f081d43d 100644
--- a/meta/recipes-support/libnl/libnl_3.12.0.bb
+++ b/meta/recipes-support/libnl/libnl_3.12.0.bb
@@ -53,7 +53,7 @@ FILES:${PN}-xfrm  = "${libdir}/libnl-xfrm-3.so.*"
 RREPLACES:${PN}-genl = "libnl-genl2"
 RCONFLICTS:${PN}-genl = "libnl-genl2"
 
-DEPENDS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'libcheck', '', d)}"
+DEPENDS += "${@'libcheck' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 RRECOMMENDS:${PN}-ptest += "kernel-module-dummy kernel-module-bonding"
 RDEPENDS:${PN}-ptest += "iproute2-ip"
 
diff --git a/meta/recipes-support/libsoup/libsoup_3.8.1.bb b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
index 073a76bd7cf..4a03d9feccf 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
@@ -22,7 +22,7 @@ PROVIDES = "libsoup-3.0"
 GIR_MESON_ENABLE_FLAG = 'enabled'
 GIR_MESON_DISABLE_FLAG = 'disabled'
 
-PACKAGECONFIG ??= "${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[brotli] = "-Dbrotli=enabled,-Dbrotli=disabled,brotli"
 PACKAGECONFIG[gssapi] = "-Dgssapi=enabled,-Dgssapi=disabled,krb5"
 PACKAGECONFIG[ntlm] = "-Dntlm=enabled,-Dntlm=disabled"
diff --git a/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb b/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
index e07eddef308..b4fb10a3520 100644
--- a/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
+++ b/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
@@ -17,7 +17,7 @@ inherit cmake ptest
 
 FILES:${PN}-dev += "${datadir}/utf8cpp/cmake"
 
-EXTRA_OECMAKE += "${@bb.utils.contains('PTEST_ENABLED', '1', '-DUTF8CPP_ENABLE_TESTS=ON', '', d)}"
+EXTRA_OECMAKE += "${@'-DUTF8CPP_ENABLE_TESTS=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 do_install_ptest(){
 	install -d ${D}${PTEST_PATH}/tests/test_data
