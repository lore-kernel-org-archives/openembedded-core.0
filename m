Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77557.1797261741604244764
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=gxRs0dCt;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e47347279so2160245f8f.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261740; x=1797866540; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EmmSeQDjf+mB7ToB07dvPjoNdYGSDl23AtVxfkhjO3U=;
        b=gxRs0dCt5A6DIG3EjtmMMr0m7ECvs0P+AguCHA+ZYI0GqG7kfZ6bmnCyAJwAQnWyV/
         0lXU3aY/k/dYqqWeF+wqaVO0cAA6KIEzYhjuzkxY7pKqxKCa1ezz6HxInsLQVKse4Ibg
         6mQqh08Efg8yQ/SQP1bmbI1fFbpei+s0mVk1g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261740; x=1797866540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EmmSeQDjf+mB7ToB07dvPjoNdYGSDl23AtVxfkhjO3U=;
        b=0BoosxCGyo8OJ4kV/ApEeENvSXm3Uwa57hVcBg0lkIvGvAQhxylt7k+kfWhJx9mXD8
         A9iADRCbEDaEXtAMyHayX7HNm1iBUbKCGxeEFcL/fT2CEOZEyvwZK9sP7ypQtT+9ffZH
         evi1+IRg9Ex9JmXjfexpez/WK/jx9QYO58AxmYAMfu+etNNhWiS2RnG3Q0wJxWFcjC3c
         g1ryTVRniTVzQrUeCzl2gbVftzmCYA0k/LyvbTWH9QK3207ANlJjKb54w5WcvGxBqFVJ
         3HNst6VgC6JagPe0tANFqeyRfwNcj0R5F71dHhedzLOMND1np5TrpI3qyQd2c9O7O1FQ
         kgxg==
X-Gm-Message-State: APuU4Z9DhxnBDcseSlep4uspx4zt8gMoS1Vhr9Z3m4iRU+zO1OmCef04
	v7/jhnHmzQQWqUxbW0RpJKiyypM6SgPhDL88bpg7kozpZbm1h7DG4u9UzibMKfsJHAQNPi+AdiQ
	ZLRApFrg=
X-Gm-Gg: AZFdTZfTlXLRf0CCOqOk56ZghISS4Au9BWXuUkmoruRFUccIO16Fr0P7i8RQR6aZFjv
	o1vNLx74nGvxB7J/LcmgTYbr12yjgaxg02+LH+mgxewy+t2QzhVCSw7twTA+W9/cdjkFnXxfwPL
	QrQMgkGx5fRloIYkoRQduHctmE27E6y4hzZdsaOF40SB4lNuWr30EEtTo17Wwir6UhyBG/pY/da
	L7UJordfw/tBxN6KseizTy0zpV24ktZfuw51noRpPLd0ZDnme37AcopIm3CXgXXgyItgtBjDTMr
	46+ZgXo/w3Z7/aRxle2LIN/gYA9e4+Qrk36EE6BS0TtDmlkyCCMXGhcBosRYop+GCc9GaKuz1Ta
	5MtOCLoHYl343BDoxhkO/QjPR4Wkm80qwlto4eMjSrtr5oB8mvsj6WTccWiLz675VUQXhzpBbVi
	G6j/CGQtvkAfvlsYwjntnizzirAb6PybjdjCRVmjSN9EuQf3+6QAV/aiRJ328Xe9CF6zzXivCos
	rPhCM7AZ9RIG1NuRa+BtlUGgwH08eXZLTFw16zCwQY3HrhEQ1T1Inot2G+ozgRSnqBqTJfSAhLJ
	B3YXJqQjUlLLHoPwmkNE9ms8AUI+cwYQiviWSEOCLECtLXlv/F6yJixd
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr125801005e9.24.1797261739682;
        Mon, 14 Dec 2026 07:22:19 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.18
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:18 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 16/26] classes/recipes: Use getBool() for DEBUG_BUILD
Date: Mon, 14 Dec 2026 15:21:47 +0000
Message-ID: <20261214152157.592491-16-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252829
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism instead of
vartrue() and other forms.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/cargo_common.bbclass                    | 2 +-
 meta/classes-recipe/meson.bbclass                           | 2 +-
 meta/conf/bitbake.conf                                      | 4 ++--
 meta/conf/documentation.conf                                | 2 +-
 meta/conf/templates/default/local.conf.sample.extended      | 2 +-
 meta/recipes-devtools/debugedit/debugedit_5.4.bb            | 2 +-
 meta/recipes-devtools/qemu/qemu.inc                         | 2 +-
 .../vulkan/vulkan-validation-layers_1.4.363.1.bb            | 2 +-
 meta/recipes-kernel/lttng/lttng-ust_2.16.0.bb               | 2 +-
 meta/recipes-sato/webkit/webkitgtk_2.54.4.bb                | 2 +-
 meta/recipes-support/vim/vim_9.2.bb                         | 2 +-
 scripts/lib/devtool/ide_sdk.py                              | 6 +++---
 scripts/lib/devtool/standard.py                             | 4 ++--
 13 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/meta/classes-recipe/cargo_common.bbclass b/meta/classes-recipe/cargo_common.bbclass
index 37ae729ea64..3dcb9c377ed 100644
--- a/meta/classes-recipe/cargo_common.bbclass
+++ b/meta/classes-recipe/cargo_common.bbclass
@@ -30,7 +30,7 @@ RUSTFLAGS ??= ""
 # The cargo profile to use. Defaults to release or dev based on DEBUG_BUILD, but
 # can be set to any valid profile.
 # https://doc.rust-lang.org/cargo/reference/profiles.html
-CARGO_PROFILE ?= "${@oe.utils.vartrue('DEBUG_BUILD', 'dev', 'release', d)}"
+CARGO_PROFILE ?= "${@'dev' if d.getBool('DEBUG_BUILD') else 'release'}"
 
 # --frozen flag will prevent network access (which is required since only
 # the do_fetch step is authorized to access network)
diff --git a/meta/classes-recipe/meson.bbclass b/meta/classes-recipe/meson.bbclass
index 553f63872de..6e2ffb38f88 100644
--- a/meta/classes-recipe/meson.bbclass
+++ b/meta/classes-recipe/meson.bbclass
@@ -26,7 +26,7 @@ MESON_TARGET ?= ""
 # Since 0.60.0 you can specify custom tags to install
 MESON_INSTALL_TAGS ?= ""
 
-MESON_BUILDTYPE ?= "${@oe.utils.vartrue('DEBUG_BUILD', 'debug', 'plain', d)}"
+MESON_BUILDTYPE ?= "${@'debug' if d.getBool('DEBUG_BUILD') else 'plain'}"
 MESON_BUILDTYPE[vardeps] += "DEBUG_BUILD"
 
 MESONOPTS = " --buildtype ${MESON_BUILDTYPE} \
diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 24a0c74c4bb..ee0833bc047 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -654,10 +654,10 @@ DEBUG_LEVELFLAG ?= "-g"
 
 FULL_OPTIMIZATION = "-O2 ${DEBUG_LEVELFLAG}"
 DEBUG_OPTIMIZATION = "-Og ${DEBUG_LEVELFLAG}"
-SELECTED_OPTIMIZATION = "${@d.getVar(oe.utils.vartrue('DEBUG_BUILD', 'DEBUG_OPTIMIZATION', 'FULL_OPTIMIZATION', d))}"
+SELECTED_OPTIMIZATION = "${@d.getVar('DEBUG_OPTIMIZATION' if d.getBool('DEBUG_BUILD') else 'FULL_OPTIMIZATION')}"
 SELECTED_OPTIMIZATION[vardeps] += "FULL_OPTIMIZATION DEBUG_OPTIMIZATION DEBUG_BUILD"
 # compiler flags for native/nativesdk
-BUILD_OPTIMIZATION = "${@oe.utils.vartrue('DEBUG_BUILD', '-Og -g', '-O2', d)}"
+BUILD_OPTIMIZATION = "${@'-Og -g' if d.getBool('DEBUG_BUILD') else '-O2'}"
 BUILD_OPTIMIZATION[vardeps] += "DEBUG_BUILD"
 
 ##################################################################
diff --git a/meta/conf/documentation.conf b/meta/conf/documentation.conf
index 5952f26c726..6cac06692ba 100644
--- a/meta/conf/documentation.conf
+++ b/meta/conf/documentation.conf
@@ -368,7 +368,7 @@ SDK_OUTPUT[doc] = "The location used by the OpenEmbedded build system when creat
 SDKIMAGE_FEATURES[doc] = "Equivalent to IMAGE_FEATURES. However, this variable applies to the SDK generated from an image using the command 'bitbake -c populate_sdk imagename'."
 SDKMACHINE[doc] = "Specifies the architecture (i.e. i686 or x86_64) for which to build SDK and ADT items."
 SECTION[doc] = "The section in which packages should be categorized. Package management utilities can make use of this variable."
-SELECTED_OPTIMIZATION[doc] = "The variable takes the value of FULL_OPTIMIZATION unless DEBUG_BUILD = '1'. In this case, the value of DEBUG_OPTIMIZATION is used."
+SELECTED_OPTIMIZATION[doc] = "The variable takes the value of FULL_OPTIMIZATION unless DEBUG_BUILD = True. In this case, the value of DEBUG_OPTIMIZATION is used."
 SERIAL_CONSOLES[doc] = "Defines the serial consoles (TTYs) to enable using getty."
 SIGGEN_EXCLUDE_SAFE_RECIPE_DEPS[doc] = "A list of recipe dependencies that should not be used to determine signatures of tasks from one recipe when they depend on tasks from another recipe."
 SIGGEN_EXCLUDERECIPES_ABISAFE[doc] = "A list of recipes that are completely stable and will never change."
diff --git a/meta/conf/templates/default/local.conf.sample.extended b/meta/conf/templates/default/local.conf.sample.extended
index 88256e01071..4ae5a4b0d25 100644
--- a/meta/conf/templates/default/local.conf.sample.extended
+++ b/meta/conf/templates/default/local.conf.sample.extended
@@ -61,7 +61,7 @@
 #
 # Uncomment this to change the optimization to make debugging easer, at the
 # possible cost of performance.
-# DEBUG_BUILD = "1"
+# DEBUG_BUILD = True
 #
 # Uncomment this to disable the stripping of the installed binaries
 # INHIBIT_PACKAGE_STRIP = "1"
diff --git a/meta/recipes-devtools/debugedit/debugedit_5.4.bb b/meta/recipes-devtools/debugedit/debugedit_5.4.bb
index d80462500a9..a4aefe0d79b 100644
--- a/meta/recipes-devtools/debugedit/debugedit_5.4.bb
+++ b/meta/recipes-devtools/debugedit/debugedit_5.4.bb
@@ -23,7 +23,7 @@ inherit pkgconfig autotools multilib_script
 
 RDEPENDS:${PN} += "bash elfutils-binutils"
 
-EXTRA_OECONF = "${@oe.utils.vartrue('DEBUG_BUILD', '--disable-inlined-xxhash', '', d)}"
+EXTRA_OECONF = "${@'--disable-inlined-xxhash' if d.getBool('DEBUG_BUILD') else ''}"
 
 BBCLASSEXTEND = "native nativesdk"
 
diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 83367d52b7d..5c682a8676d 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -70,7 +70,7 @@ COMPATIBLE_HOST:class-nativesdk = "(aarch64|x86_64|ppc64|ppc64le|riscv64|loongar
 
 # Per https://lists.nongnu.org/archive/html/qemu-devel/2020-09/msg03873.html
 # upstream states qemu doesn't work without optimization
-DEBUG_BUILD = "0"
+DEBUG_BUILD = False
 
 do_install:append() {
     # Prevent QA warnings about installed ${localstatedir}/run
diff --git a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
index 58aa70e9e4d..9087e0c4f4e 100644
--- a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
@@ -27,7 +27,7 @@ EXTRA_OECMAKE = "\
     -DUPDATE_DEPS=OFF \
     "
 
-CXXFLAGS:append = " ${@oe.utils.vartrue('DEBUG_BUILD', '-DXXH_NO_INLINE_HINTS=1', '', d)}"
+CXXFLAGS:append = " ${@'-DXXH_NO_INLINE_HINTS=1' if d.getBool('DEBUG_BUILD') else ''}"
 
 PACKAGECONFIG[x11] = "-DBUILD_WSI_XLIB_SUPPORT=ON -DBUILD_WSI_XCB_SUPPORT=ON, -DBUILD_WSI_XLIB_SUPPORT=OFF -DBUILD_WSI_XCB_SUPPORT=OFF, libxcb libx11 libxrandr"
 PACKAGECONFIG[wayland] = "-DBUILD_WSI_WAYLAND_SUPPORT=ON, -DBUILD_WSI_WAYLAND_SUPPORT=OFF, wayland"
diff --git a/meta/recipes-kernel/lttng/lttng-ust_2.16.0.bb b/meta/recipes-kernel/lttng/lttng-ust_2.16.0.bb
index abc701cb79d..492cf7b8ca8 100644
--- a/meta/recipes-kernel/lttng/lttng-ust_2.16.0.bb
+++ b/meta/recipes-kernel/lttng/lttng-ust_2.16.0.bb
@@ -18,7 +18,7 @@ inherit autotools lib_package manpages python3native pkgconfig upstream-stable-r
 include lttng-platforms.inc
 
 EXTRA_OECONF = "--disable-numa"
-CPPFLAGS:append:arm = "${@oe.utils.vartrue('DEBUG_BUILD', '-DUATOMIC_NO_LINK_ERROR', '', d)}"
+CPPFLAGS:append:arm = "${@'-DUATOMIC_NO_LINK_ERROR' if d.getBool('DEBUG_BUILD') else ''}"
 
 DEPENDS = "liburcu util-linux"
 RDEPENDS:${PN}-bin = "python3-core"
diff --git a/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
index ef1d293fd34..44da5f96897 100644
--- a/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
+++ b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
@@ -88,7 +88,7 @@ EXTRA_OECMAKE = " \
                  -DPORT=GTK \
                  ${@'-DENABLE_INTROSPECTION=ON' if d.getBool('GI_DATA_ENABLED') else '-DENABLE_INTROSPECTION=OFF'} \
                  ${@'-DENABLE_DOCUMENTATION=ON' if d.getBool('GIDOCGEN_ENABLED') else '-DENABLE_DOCUMENTATION=OFF'} \
-                 ${@oe.utils.vartrue('DEBUG_BUILD', '-DWEBKIT_NO_INLINE_HINTS=ON', '-DWEBKIT_NO_INLINE_HINTS=OFF', d)} \
+                 ${@'-DWEBKIT_NO_INLINE_HINTS=ON' if d.getBool('DEBUG_BUILD') else '-DWEBKIT_NO_INLINE_HINTS=OFF'} \
                  -DENABLE_MINIBROWSER=ON \
                  -DUSE_GTK4=ON \
                  -DCMAKE_EXPORT_COMPILE_COMMANDS=OFF \
diff --git a/meta/recipes-support/vim/vim_9.2.bb b/meta/recipes-support/vim/vim_9.2.bb
index d31d277faee..3dea71a38a7 100644
--- a/meta/recipes-support/vim/vim_9.2.bb
+++ b/meta/recipes-support/vim/vim_9.2.bb
@@ -22,4 +22,4 @@ ALTERNATIVE_LINK_NAME[xxd] = "${bindir}/xxd"
 # We override the default in security_flags.inc because vim (not vim-tiny!) will abort
 # in many places for _FORTIFY_SOURCE=2.  Security flags become part of CC.
 #
-lcl_maybe_fortify = "${@oe.utils.conditional('DEBUG_BUILD','1','','-D_FORTIFY_SOURCE=1',d)}"
+lcl_maybe_fortify = "${@'' if d.getBool('DEBUG_BUILD') else '-D_FORTIFY_SOURCE=1'}"
diff --git a/scripts/lib/devtool/ide_sdk.py b/scripts/lib/devtool/ide_sdk.py
index ba9bc18d22c..8a28f434d90 100644
--- a/scripts/lib/devtool/ide_sdk.py
+++ b/scripts/lib/devtool/ide_sdk.py
@@ -979,7 +979,7 @@ class RecipeModified:
         self.cc = recipe_d.getVar('CC')
         self.cxx = recipe_d.getVar('CXX')
         self.d = recipe_d.getVar('D')
-        self.debug_build = recipe_d.getVar('DEBUG_BUILD')
+        self.debug_build = recipe_d.getBool('DEBUG_BUILD')
         self.fakerootcmd = recipe_d.getVar('FAKEROOTCMD')
         self.fakerootenv = recipe_d.getVar('FAKEROOTENV')
         self.libdir = recipe_d.getVar('libdir')
@@ -1970,10 +1970,10 @@ def ide_setup(args, config, basepath, workspace):
                 ide.setup_modified_recipe(
                     args, recipe_image, recipe_modified)
 
-            if recipe_modified.wants_debug_build and recipe_modified.debug_build != '1':
+            if recipe_modified.wants_debug_build and not recipe_modified.debug_build:
                 logger.warn(
                     'Recipe %s is compiled with release build configuration. '
-                    'You might want to add DEBUG_BUILD = "1" to %s. '
+                    'You might want to add DEBUG_BUILD = True to %s. '
                     'Note that devtool modify --debug-build can do this automatically.',
                     recipe_modified.name, recipe_modified.bbappend)
 
diff --git a/scripts/lib/devtool/standard.py b/scripts/lib/devtool/standard.py
index 2d06c4b9bd6..ef9a2020624 100644
--- a/scripts/lib/devtool/standard.py
+++ b/scripts/lib/devtool/standard.py
@@ -938,7 +938,7 @@ def modify(args, config, basepath, workspace):
                     f.write('# patches_%s: %s\n' % (branch, ','.join(branch_patches[branch])))
             if args.debug_build:
                 f.write('\n# Optimize for debugging. Use e.g. -Og instead of -O2\n')
-                f.write('DEBUG_BUILD = "1"\n')
+                f.write('DEBUG_BUILD = True\n')
                 f.write('\n# Keep the paths to the source files for remote debugging\n')
                 f.write('# DEBUG_PREFIX_MAP = ""\n')
                 f.write('# WARN_QA:remove = "buildpaths"\n')
@@ -2327,7 +2327,7 @@ def register_commands(subparsers, context):
     parser_modify.add_argument('--branch', '-b', default="devtool", help='Name for development branch to checkout (when not using -n/--no-extract) (default "%(default)s")')
     parser_modify.add_argument('--no-overrides', '-O', action="store_true", help='Do not create branches for other override configurations')
     parser_modify.add_argument('--keep-temp', help='Keep temporary directory (for debugging)', action="store_true")
-    parser_modify.add_argument('--debug-build', action="store_true", help='Add DEBUG_BUILD = "1" to the modified recipe')
+    parser_modify.add_argument('--debug-build', action="store_true", help='Add DEBUG_BUILD = True to the modified recipe')
     parser_modify.set_defaults(func=modify, fixed_setup=context.fixed_setup)
 
     parser_extract = subparsers.add_parser('extract', help='Extract the source for an existing recipe',
