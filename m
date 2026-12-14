Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77578.1797261755730649884
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Hh19f8An;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so27748225e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261754; x=1797866554; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nu597OfnMMyI2ncZdBDd7joznLy/Air7s0qi8BqM3vA=;
        b=Hh19f8AnugHTMN2e9irGY7nGmijgQdLk86IDLx85XSNGfk48xFDn3/1dJ2+MgW4/QD
         wF35oU4cVf9CJIZ7AbjcIgRFXMUbWhBVUevJgf2BsmxEE/2MAX1ViSEA7F6p+cQ0id5X
         tcZ1TIMvjnpVxsnNiVZfzPUXu/Nf+/nH5Tup8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261754; x=1797866554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nu597OfnMMyI2ncZdBDd7joznLy/Air7s0qi8BqM3vA=;
        b=LBLVZk3pAwcd9co9Lk22PcrHV7dhlI4Xryh2gqH7ZD0dgenlYIXzptJVo9PqaeV/9Z
         g0R1NdxLjsOLncmP1OykXvXRGxXwuQxdV4UTqC7oVOkrkUpsPJvesYIgcOJxJWVp19NR
         POhQavJuIYqljTrAdVH3rSllkWdTrOGBLn/j6Ip18mz2GZlU0/Q4c6rvi1sBfv2B/vkj
         Yer8TWpOdeai6hPntfD2BqyGNkY2nTERkpwvsFJYJTWWm78wIgOM2Tpo0QPfPOdarMKO
         zalWZ1WH2PAltc0Jl9Q3CHQP9agzeksTRGleU45btuBsOFNNkXjZ4uoyGPI9TdNp8rl8
         Q2JQ==
X-Gm-Message-State: APuU4Z+gFyByhVjFpoX/X7CEULl3b4azUidaEhje/cQuUkvIBkL2+nKy
	aJhQw7ktd1BTB6tgpVqDdsTNljJO3ezkFhof6xSoOZzE08iqSobBZobxEbW5+P3IoBfsNeawNxM
	1xZblxrc=
X-Gm-Gg: AZFdTZeYRrNNYrnSotlZDcXC4z2ciHaHHn9ADM+nopn12DDaBX4kzEukMhrEQ7tVJTN
	hfrKMSxnVMQTg0H6jDwTwurmrCmPJ/TEV65JEx8COa3rYbczOMTY3E5n5utcgTn/Jpoo2NwL3Fr
	FDfUgs8vjLcXYorb9bV0+P+aPfwAEybkm5kisZjmwY4oYafn62WcejVIDESBIGROn6p/6gdHOOq
	r814+5YnyC07HhpSPfQUs34YhhD4F2NV4Z/PHTFKAvN+oq1d9mF0U4A01XuS6T/jDNyl2/92unN
	C3LRLvr5psL0uDyay8u289bvVjwB1BD8Kuxf0hJqXTYTSkhilIOSD0AFU5l1Vkr0YYTI33Rq9Sh
	hjLgHWy6kF28aXRdeDPTBV+CrRAnM5a8HT95IuP6ViI0ui59C4U9taPz7ody1C4SGOAD5pc6Vyd
	ybceLrBAHsNc7hZAbMTCJfObtIuXWVPYKHDo7fxCXkJTcgenL7yQqZmgXzU/bt3QC38a21yP7HX
	vlH/DWA5oaT0c14PmO88l0SZDBGyd+N79n1OU94L9VFS1lRx8NZmhhN8Tw91kFsA0Gb9hdbhKT3
	Sls5TCNu3tMyiwUluEB2h7SjvahXlkip2C+iBS5BQN5bgYKL5kS4mNArOI51kW3ze9FAirZkbon
	DhQ==
X-Received: by 2002:a05:600c:6287:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc368be6cfmr125017845e9.30.1797261754083;
        Mon, 14 Dec 2026 07:22:34 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.32
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:32 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 26/26] classes/recipes: Use getBool() for GTKDOC_ENABLED, KERNEL_DEBUG, EXEWRAPPER_ENABLED
Date: Mon, 14 Dec 2026 15:21:57 +0000
Message-ID: <20261214152157.592491-26-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252839
Content-Type: text/plain; charset="utf-8"

Convert to use boolean values and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/gtk-doc.bbclass            | 13 ++++++-------
 meta/classes-recipe/meson.bbclass              |  8 ++++----
 meta/recipes-graphics/cairo/cairo_1.18.6.bb    |  4 ++--
 meta/recipes-kernel/linux/linux-yocto.inc      |  6 +++---
 meta/recipes-kernel/linux/linux-yocto_6.18.bb  |  2 +-
 meta/recipes-kernel/linux/linux-yocto_7.2.bb   |  2 +-
 meta/recipes-support/p11-kit/p11-kit_0.26.6.bb |  2 +-
 7 files changed, 18 insertions(+), 19 deletions(-)

diff --git a/meta/classes-recipe/gtk-doc.bbclass b/meta/classes-recipe/gtk-doc.bbclass
index 5f4745e433c..52887146a3b 100644
--- a/meta/classes-recipe/gtk-doc.bbclass
+++ b/meta/classes-recipe/gtk-doc.bbclass
@@ -13,7 +13,7 @@
 #
 # It should be used in recipes to determine whether gtk-doc based documentation should be built,
 # so that qemu use can be avoided when necessary.
-GTKDOC_ENABLED:class-native = "False"
+GTKDOC_ENABLED:class-native = False
 GTKDOC_ENABLED ?= "${@bb.utils.contains('DISTRO_FEATURES', 'api-documentation', \
                       bb.utils.contains('MACHINE_FEATURES', 'qemu-usermode', 'True', 'False', d), 'False', d)}"
 
@@ -25,9 +25,8 @@ GTKDOC_MESON_ENABLE_FLAG ?= 'true'
 GTKDOC_MESON_DISABLE_FLAG ?= 'false'
 
 # Auto enable/disable based on GTKDOC_ENABLED
-EXTRA_OECONF:prepend = "${@bb.utils.contains('GTKDOC_ENABLED', 'True', '--enable-gtk-doc --enable-gtk-doc-html --disable-gtk-doc-pdf', \
-                                                                                    '--disable-gtk-doc', d)} "
-EXTRA_OEMESON:prepend = "-D${GTKDOC_MESON_OPTION}=${@bb.utils.contains('GTKDOC_ENABLED', 'True', '${GTKDOC_MESON_ENABLE_FLAG}', '${GTKDOC_MESON_DISABLE_FLAG}', d)} "
+EXTRA_OECONF:prepend = "${@'--enable-gtk-doc --enable-gtk-doc-html --disable-gtk-doc-pdf' if d.getBool('GTKDOC_ENABLED') else '--disable-gtk-doc'} "
+EXTRA_OEMESON:prepend = "-D${GTKDOC_MESON_OPTION}=${@'${GTKDOC_MESON_ENABLE_FLAG}' if d.getBool('GTKDOC_ENABLED') else '${GTKDOC_MESON_DISABLE_FLAG}'} "
 
 # Even though gtkdoc is disabled on -native, gtk-doc package is still
 # needed for m4 macros.
@@ -36,12 +35,12 @@ DEPENDS:append = " gtk-doc-native"
 export STAGING_DIR_HOST
 
 inherit pkgconfig qemu
-DEPENDS:append = "${@' qemu-native docbook-xml-dtd4-native docbook-xsl-stylesheets-native python3-pygments-native' if d.getVar('GTKDOC_ENABLED') == 'True' else ''}"
+DEPENDS:append = "${@' qemu-native docbook-xml-dtd4-native docbook-xsl-stylesheets-native python3-pygments-native' if d.getBool('GTKDOC_ENABLED') else ''}"
 
-inherit_defer ${@bb.utils.contains('GTKDOC_ENABLED', 'True', 'python3native', '', d)}
+inherit_defer ${@'python3native' if d.getBool('GTKDOC_ENABLED') else ''}
 
 do_compile:prepend:class-target () {
-    if [ ${GTKDOC_ENABLED} = True ]; then
+    if [ "${@d.getBool('GTKDOC_ENABLED')}" = "True" ]; then
         # Write out a qemu wrapper that will be given to gtkdoc-scangobj so that it
         # can run target helper binaries through that.
         qemu_binary="${@qemu_wrapper_cmdline(d, '$STAGING_DIR_HOST', ['\\$GIR_EXTRA_LIBS_PATH','$STAGING_DIR_HOST/${libdir}','$STAGING_DIR_HOST/${base_libdir}'])}"
diff --git a/meta/classes-recipe/meson.bbclass b/meta/classes-recipe/meson.bbclass
index 6e2ffb38f88..c31dab284b7 100644
--- a/meta/classes-recipe/meson.bbclass
+++ b/meta/classes-recipe/meson.bbclass
@@ -8,10 +8,10 @@ inherit python3native meson-routines qemu
 
 DEPENDS:append = " meson-native ninja-native"
 
-EXEWRAPPER_ENABLED:class-native = "False"
-EXEWRAPPER_ENABLED:allarch = "False"
+EXEWRAPPER_ENABLED:class-native = False
+EXEWRAPPER_ENABLED:allarch = False
 EXEWRAPPER_ENABLED ?= "${@bb.utils.contains('MACHINE_FEATURES', 'qemu-usermode', 'True', 'False', d)}"
-DEPENDS:append = "${@' qemu-native' if d.getVar('EXEWRAPPER_ENABLED') == 'True' else ''}"
+DEPENDS:append = "${@' qemu-native' if d.getBool('EXEWRAPPER_ENABLED') else ''}"
 
 # As Meson enforces out-of-tree builds we can just use cleandirs
 B = "${WORKDIR}/build"
@@ -87,7 +87,7 @@ cups-config = 'cups-config'
 g-ir-scanner = '${STAGING_BINDIR}/g-ir-scanner-wrapper'
 g-ir-compiler = '${STAGING_BINDIR}/g-ir-compiler-wrapper'
 ${@rust_tool(d, "RUST_HOST_SYS")}
-${@"exe_wrapper = '${WORKDIR}/meson-qemuwrapper'" if d.getVar('EXEWRAPPER_ENABLED') == 'True' else ""}
+${@"exe_wrapper = '${WORKDIR}/meson-qemuwrapper'" if d.getBool('EXEWRAPPER_ENABLED') else ""}
 
 [built-in options]
 c_args = ${@meson_array('CFLAGS', d)}
diff --git a/meta/recipes-graphics/cairo/cairo_1.18.6.bb b/meta/recipes-graphics/cairo/cairo_1.18.6.bb
index 8582438aef4..b513459f35f 100644
--- a/meta/recipes-graphics/cairo/cairo_1.18.6.bb
+++ b/meta/recipes-graphics/cairo/cairo_1.18.6.bb
@@ -43,8 +43,8 @@ do_write_config:append() {
 ipc_rmid_deferred_release = 'true'
 EOF
 }
-EXTRA_OEMESON:append:class-nativesdk = "${@' --cross-file ${WORKDIR}/cairo.cross' if d.getVar('EXEWRAPPER_ENABLED') == 'False' else ''}"
-EXTRA_OEMESON:append:class-target = "${@' --cross-file ${WORKDIR}/cairo.cross' if d.getVar('EXEWRAPPER_ENABLED') == 'False' else ''}"
+EXTRA_OEMESON:append:class-nativesdk = "${@' --cross-file ${WORKDIR}/cairo.cross' if not d.getBool('EXEWRAPPER_ENABLED') else ''}"
+EXTRA_OEMESON:append:class-target = "${@' --cross-file ${WORKDIR}/cairo.cross' if not d.getBool('EXEWRAPPER_ENABLED') else ''}"
 
 GTKDOC_MESON_OPTION = "gtk_doc"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto.inc b/meta/recipes-kernel/linux/linux-yocto.inc
index 477eecb0ee7..4d769ece24e 100644
--- a/meta/recipes-kernel/linux/linux-yocto.inc
+++ b/meta/recipes-kernel/linux/linux-yocto.inc
@@ -75,7 +75,7 @@ do_install:append(){
 # enable kernel-sample for oeqa/runtime/cases's ksample.py test
 KERNEL_FEATURES:append:qemuall = " features/kernel-sample/kernel-sample.scc"
 
-KERNEL_DEBUG ?= ""
+KERNEL_DEBUG ?= False
 # These used to be version specific, but are now common dependencies.  New
 # tools / dependencies will continue to be added in version specific recipes.
 DEPENDS += '${@bb.utils.contains_any("ARCH", [ "x86", "arm64", "powerpc" ], "elfutils-native", "", d)}'
@@ -83,9 +83,9 @@ DEPENDS += "openssl-native util-linux-native"
 DEPENDS += "gmp-native libmpc-native"
 
 # Some options depend on CONFIG_PAHOLE_VERSION, so need to make pahole-native available before do_kernel_configme
-do_kernel_configme[depends] += '${@bb.utils.contains("KERNEL_DEBUG", "True", "pahole-native:do_populate_sysroot", "", d)}'
+do_kernel_configme[depends] += '${@"pahole-native:do_populate_sysroot" if d.getBool("KERNEL_DEBUG") else ""}'
 
-EXTRA_OEMAKE += '${@bb.utils.contains("KERNEL_DEBUG", "True", "", "PAHOLE=false", d)}'
+EXTRA_OEMAKE += '${@"" if d.getBool("KERNEL_DEBUG") else "PAHOLE=false"}'
 
 do_devshell:prepend() {
     d.setVar("HOSTPKG_CONFIG", "pkg-config-native")
diff --git a/meta/recipes-kernel/linux/linux-yocto_6.18.bb b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
index 80d59edaf2f..6444f4bf0a9 100644
--- a/meta/recipes-kernel/linux/linux-yocto_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
@@ -63,7 +63,7 @@ KERNEL_FEATURES:append:qemux86-64 = " cfg/sound.scc cfg/paravirt_kvm.scc"
 KERNEL_FEATURES:append = " ${@bb.utils.contains("TUNE_FEATURES", "mx32", " cfg/x32.scc", "", d)}"
 KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "ptest", " features/scsi/scsi-debug.scc features/nf_tables/nft_test.scc", "", d)}"
 KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "ptest", " features/gpio/mockup.scc features/gpio/sim.scc", "", d)}"
-KERNEL_FEATURES:append = " ${@bb.utils.contains("KERNEL_DEBUG", "True", " features/reproducibility/reproducibility.scc features/debug/debug-btf.scc", "", d)}"
+KERNEL_FEATURES:append = " ${@" features/reproducibility/reproducibility.scc features/debug/debug-btf.scc" if d.getBool('KERNEL_DEBUG') else ""}"
 # libteam ptests from meta-oe needs it
 KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "ptest", " features/net/team/team.scc", "", d)}"
 # openl2tp tests from meta-networking needs it
diff --git a/meta/recipes-kernel/linux/linux-yocto_7.2.bb b/meta/recipes-kernel/linux/linux-yocto_7.2.bb
index d02e127ff43..45a3622ce84 100644
--- a/meta/recipes-kernel/linux/linux-yocto_7.2.bb
+++ b/meta/recipes-kernel/linux/linux-yocto_7.2.bb
@@ -63,7 +63,7 @@ KERNEL_FEATURES:append:qemux86-64 = " cfg/sound.scc cfg/paravirt_kvm.scc"
 KERNEL_FEATURES:append = " ${@bb.utils.contains("TUNE_FEATURES", "mx32", " cfg/x32.scc", "", d)}"
 KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "ptest", " features/scsi/scsi-debug.scc features/nf_tables/nft_test.scc", "", d)}"
 KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "ptest", " features/gpio/mockup.scc features/gpio/sim.scc", "", d)}"
-KERNEL_FEATURES:append = " ${@bb.utils.contains("KERNEL_DEBUG", "True", " features/reproducibility/reproducibility.scc features/debug/debug-btf.scc", "", d)}"
+KERNEL_FEATURES:append = " ${@" features/reproducibility/reproducibility.scc features/debug/debug-btf.scc" if d.getBool('KERNEL_DEBUG') else ""}"
 # libteam ptests from meta-oe needs it
 KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "ptest", " features/net/team/team.scc", "", d)}"
 # openl2tp tests from meta-networking needs it
diff --git a/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb b/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb
index 18430f0a743..33ea8f301c9 100644
--- a/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb
+++ b/meta/recipes-support/p11-kit/p11-kit_0.26.6.bb
@@ -8,7 +8,7 @@ inherit meson gettext pkgconfig gtk-doc bash-completion manpages lib_package
 
 DEPENDS = "libffi"
 
-DEPENDS:append = "${@' glib-2.0' if d.getVar('GTKDOC_ENABLED') == 'True' else ''}"
+DEPENDS:append = "${@' glib-2.0' if d.getBool('GTKDOC_ENABLED') else ''}"
 
 SRC_URI = "gitsm://github.com/p11-glue/p11-kit;branch=master;protocol=https;tag=${PV}"
 SRCREV = "f9813f90a51761dc75b5dcd8d9766466b8904f5c"
