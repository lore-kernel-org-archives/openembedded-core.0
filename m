Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77561.1797261732403495887
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=DjYkXQ5q;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so10043405e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261731; x=1797866531; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=peW+o/jOxgL35eABrdJwzJzqM4uBwlL3YUSYBsWAuhE=;
        b=DjYkXQ5qmTUe7knxwuoZdZ0wrM9gS3yr2CaCXLvbXlu0jUWqMtZidq7foKxQM92+lX
         KXaC8smKPYeBuIePPnE29+5h4zp02aP8ixYOptuzIOkoQYfRGr5GwZGl4aUXS7VjQIVJ
         tRs3iIveZHB7gshWu+0g4XxKFRjCekNdSaW1A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261731; x=1797866531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=peW+o/jOxgL35eABrdJwzJzqM4uBwlL3YUSYBsWAuhE=;
        b=auBr5a+fpYE2823Fx5rQjkxcXjwstUD1mB4wYfvfpKlUce1lXvaQO2IfVsBO8Cwc8B
         a5vvl1K/2677ot3TKUzcKQLjqD144z+YqQpSv7ULsaPa/ZOe6OQd1O5MVPYRQEB4/5Jv
         E9FBlYFzUoUfIb2Q+q+ifMVYcZoTsTLz9AZ8YLYHEJTaX6thDZ+pLb44j0QsxIl3h904
         muGzEHY4Pdu+i5ZxHTS484QzphyMBVpxaRa6lrtmbewuwVma1yrHzHCf8DFXqRRaqTgr
         0bkr9cnd6CF0OUI4rZ3k2SRZ9nZ24rftyaTgWuEtPJ6H7ptDM1wq5VcM032S9EUkPJMb
         qwpg==
X-Gm-Message-State: APuU4Z8xpKnTjTp/cCyH19r4c2SIvsmUKbqf7bZwtLhYbIL/sZB9Holi
	yOdZB54Ral1EkB6qQmV0EfuddmwcDOP81W5s5f2BhtP8NP/103ZR1G7fxgKqc3l4rIYhyl4FtPe
	PGmuCr/E=
X-Gm-Gg: AZFdTZcFgvilciWz6GNsFYcamIpllAT99fuUOKD1RvuSgdcx9lGA/1qZHV6l0Q6FRF8
	CSRka/k1aG3GIFxHJrlb4y35bsS8eXbYS+wBXfTWRW+MoDLmAt3aODumZeHYmGrFhJ2kvlfIBvH
	ZsOvA62alnIxwuzC9t+bZaTGxbIBlZesh1IkSc3LgmmPPv1+5WGxlSs+cFFUUcf6UB/rYYDViey
	3I7Be94gDIgdJXc3e7M05giRPhzEVovd444bCLxw0+IdXr4SQTNBRIZI4rHufKvbMEeiwHTSHpp
	i58ualPJ/i9TV4O9ATlS2/s0QYftm5HjHdQRcTyFtj7YLlBHc/7a3Q7J3OVoiRjHFfTQeOg/mS1
	9uXt5IKEiE2OfQmyTMT8B6sW1niBsS6Arsb3R3H9D4Npykn1aU+jxIebugeks5xGx5ZQh0X3PM5
	0dFRGS7BxDt4mC6baq8Q2jmBEAvg26urAd2hWbNi3JuNLSgjoojLfVA/xKJvS9ONd741BxVthqL
	gH9IcE6qlbA5xa1EWKMu5sZE+0HKHvFyCh7bRxuDvWUc9pATxjGQzQ8ZEtx+LKVHQgDXDA8zldF
	excZd/ojzuk9zKVW4sJRSRQ8siCw2Dui5RElkHPD3d71ESfu/VbqGgAl
X-Received: by 2002:a05:600c:a108:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bc38f27146mr87190695e9.3.1797261730862;
        Mon, 14 Dec 2026 07:22:10 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:10 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 10/26] ccache: Use getBool() for CCACHE_DISABLE
Date: Mon, 14 Dec 2026 15:21:41 +0000
Message-ID: <20261214152157.592491-10-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252822
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/goarch.bbclass                           | 2 +-
 meta/classes-recipe/kernel-yocto-rust.bbclass                | 2 +-
 meta/classes/ccache.bbclass                                  | 4 ++--
 meta/recipes-devtools/go/go-cross.inc                        | 2 +-
 meta/recipes-graphics/piglit/piglit_git.bb                   | 2 +-
 meta/recipes-kernel/lttng/babeltrace2_2.1.2.bb               | 2 +-
 meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb | 2 +-
 meta/recipes-sato/webkit/webkitgtk_2.54.4.bb                 | 2 +-
 8 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/meta/classes-recipe/goarch.bbclass b/meta/classes-recipe/goarch.bbclass
index 0e9ef3a6ec6..b384d0948ff 100644
--- a/meta/classes-recipe/goarch.bbclass
+++ b/meta/classes-recipe/goarch.bbclass
@@ -68,7 +68,7 @@ SECURITY_NOPIE_CFLAGS ??= ""
 
 # go can't be built with ccache:
 # gcc: fatal error: no input files
-CCACHE_DISABLE ?= "1"
+CCACHE_DISABLE ?= True
 
 def go_map_arch(a, d):
     arch = oe.go.map_arch(a)
diff --git a/meta/classes-recipe/kernel-yocto-rust.bbclass b/meta/classes-recipe/kernel-yocto-rust.bbclass
index c7dc01ba1c7..24fd7a2214a 100644
--- a/meta/classes-recipe/kernel-yocto-rust.bbclass
+++ b/meta/classes-recipe/kernel-yocto-rust.bbclass
@@ -24,7 +24,7 @@ do_kernel_configme:append () {
 # Quick summary: There are 2 issues: $HOSTCC is not escaped and rustc expect a path (and not a command)
 # More details in: https://lists.openembedded.org/g/openembedded-core/message/229336
 # Disable ccache for kernel build if kernel rust support is enabled to workaround this.
-CCACHE_DISABLE ?= "1"
+CCACHE_DISABLE ?= True
 
 python () {
     if d.getVar('TARGET_ARCH') == 'riscv64' and d.getVar('TOOLCHAIN') != 'clang':
diff --git a/meta/classes/ccache.bbclass b/meta/classes/ccache.bbclass
index f6bd972ff42..c8e866e1889 100644
--- a/meta/classes/ccache.bbclass
+++ b/meta/classes/ccache.bbclass
@@ -12,7 +12,7 @@
 #
 # - Disable ccache for a recipe
 #   Add the following line to the recipe if it can't be built with ccache:
-#   CCACHE_DISABLE = "1"
+#   CCACHE_DISABLE = True
 #
 # - Share ccache files between different builds
 #   Set CCACHE_TOP_DIR to a shared dir
@@ -51,7 +51,7 @@ python() {
     Enable ccache for the recipe
     """
     pn = d.getVar('PN')
-    if (not bb.utils.to_boolean(d.getVar('CCACHE_DISABLE')) and
+    if (not d.getBool('CCACHE_DISABLE') and
         ("ccache" in d.getVar("HOSTTOOLS").split() or
         pn in d.getVar('CCACHE_NATIVE_RECIPES_ALLOWED') or
         not bb.data.inherits_class("native", d))):
diff --git a/meta/recipes-devtools/go/go-cross.inc b/meta/recipes-devtools/go/go-cross.inc
index ebee2e53cde..09260a43e2c 100644
--- a/meta/recipes-devtools/go/go-cross.inc
+++ b/meta/recipes-devtools/go/go-cross.inc
@@ -5,7 +5,7 @@ DEPENDS = "go-native"
 
 PN = "go-cross-${TUNE_PKGARCH}"
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 export GOCACHE = "${B}/.cache"
 CC = "${@d.getVar('BUILD_CC').strip()}"
diff --git a/meta/recipes-graphics/piglit/piglit_git.bb b/meta/recipes-graphics/piglit/piglit_git.bb
index 539eb7b5a9a..8ed812a9649 100644
--- a/meta/recipes-graphics/piglit/piglit_git.bb
+++ b/meta/recipes-graphics/piglit/piglit_git.bb
@@ -72,4 +72,4 @@ INSANE_SKIP:${PN} += "dev-so already-stripped"
 SYSROOT_DIRS:remove = "${libdir}"
 
 # Can't be built with ccache
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
diff --git a/meta/recipes-kernel/lttng/babeltrace2_2.1.2.bb b/meta/recipes-kernel/lttng/babeltrace2_2.1.2.bb
index dcababa8ac3..1d7d581729c 100644
--- a/meta/recipes-kernel/lttng/babeltrace2_2.1.2.bb
+++ b/meta/recipes-kernel/lttng/babeltrace2_2.1.2.bb
@@ -26,7 +26,7 @@ inherit autotools pkgconfig ptest setuptools3-base upstream-stable-release-point
 
 EXTRA_OECONF = "--disable-debug-info --disable-Werror --enable-python-plugins --enable-python-bindings"
 
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 export DISTSETUPOPTS = " --install-lib=${PYTHON_SITEPACKAGES_DIR}"
 
diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
index 18768c1ec4a..98c72a72c60 100644
--- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
+++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
@@ -45,7 +45,7 @@ do_configure() {
 # Quick summary: There are 2 issues: $HOSTCC is not escaped and rustc expect a path (and not a command)
 # More details in: https://lists.openembedded.org/g/openembedded-core/message/229336
 # Disable ccache for kernel build if kernel rust support is enabled to workaround this
-CCACHE_DISABLE ?= "${@bb.utils.contains('KERNEL_FEATURES', 'rust', "1", "0", d)}"
+CCACHE_DISABLE ?= "${@bb.utils.contains('KERNEL_FEATURES', 'rust', "True", "False", d)}"
 
 #Fixes buildpath issues when compiling rust-out-of-tree module
 RUST_DEBUG_REMAP ?= "--remap-path-prefix=${TMPDIR}/work-shared=${TARGET_DBGSRC_DIR} \
diff --git a/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
index adc6476fb06..ef1d293fd34 100644
--- a/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
+++ b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
@@ -162,7 +162,7 @@ GI_DATA_ENABLED:libc-musl:armv7a = False
 GI_DATA_ENABLED:libc-musl:armv7ve = False
 
 # Can't be built with ccache
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 PACKAGE_PREPROCESS_FUNCS += "src_package_preprocess"
 src_package_preprocess () {
