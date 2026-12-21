Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.61131.1797893667966715239
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 14:54:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vD4lRPdE;
 spf=pass (domain: gmail.com, ip: 209.85.160.170, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55f19d45cf4so2253191cf.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893667; x=1798498467; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NjLjiISs5WyAmJbOb7ZKy1yefRjCQnnl/R5c3oHIds=;
        b=vD4lRPdE4f9JrwZ2M7VX4YdA0BSMZptHevJLjVZTn6hZCE23SZhZYvyWG+WxpNUBz9
         x/TnMunjPFt1DgulnB1Fd0sThDcgGsWMej/asJYyol642mDpNY+yPsm0zvoVxkXr66bH
         igUzNrWj2Cico777D7mZOlNURGNVfFVjfchYiJVnNGZS6o5gsUU5gSM0OriGeclankYp
         xfRrfKWsBIzjqom1Uf1/AblzTYR6FlJDKHCd4/tRcrvs4eCrO3tohs8bzTWs/fBtvLD7
         cLNblcqiOi57XacrWYLjf+H6r82JtsvTyE1MpIOrY5Me3/eLIZ5infKF2mVu6zGQNi3j
         gvaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893667; x=1798498467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4NjLjiISs5WyAmJbOb7ZKy1yefRjCQnnl/R5c3oHIds=;
        b=yIzRfZprkcGJSIuLG0RtkIu2xm3nxOgzBQY43ZOCv/5cy6PNv25KQ+zOIuSn5mCNF8
         JfQIeJm8NZEPQSOvd9q1X3KPs1E3s3c0XPOU441eJtVc7o7/eMaSymAbbK5w94LrP4+2
         xm7Plw+a0/CNC7IdgUwLhquwu5ft0G2wRp0rlnVBW/4TewS2x8DFvKW7w5RwRUGcSDsj
         y2cwm5TuWMHVSiI5JnaNuCHXbTM7DMktBQncd1W8HkmDR9RiRhKg75zFf9TYiLyItvD/
         V+KFMXUdyil1/wjLDVeIgKAscnDxASWYWqLzRFPb4Od6/EENvBvY0KMePK5y/FwBosYS
         zTAg==
X-Gm-Message-State: AB4q+uG2oHXSbgws6MukeEaPpzf3yt6959FG7TZZj6UWwwrIWLHWDVkG
	lf2wyhMg/AvjNAJR41AT1LJOOvVja5GoJ/G3BiBsBpCf+dm0i7WQ7OWeAETxlHgE
X-Gm-Gg: AZFdTZfdpVWBKc55jRflsDYhKk6/OAkjbnFGIeq5KUAWvGdbdJfUDj2uIvmtxQGaNDn
	2YeuwAHF+K0tvJnRRYh2ktqkFk8bpVQLSRJImE50P6RgNO+qImXw256/m06pZH3e5HkCEPzjtt7
	/32xm0vjxd8P3Ep0EDJfn7C+sDg/GzZWgyDEoaaUQtyCCYVRUYHT+DCm0FBVsJTbqF/mv/hF5gN
	NL0xUmna63mZb08NzH8mqlYtVGTsLVfEnCK+WcZx7FLqzbqBSDWk0tC4wqQ1MGvD2WqbIYCeMg+
	e2zm1GtOGE4OO8J2p84lDeaAytqbkcPprUVXlt8j+pfYOIm1qelEvHXgRLSex5Ouvg9WVHL0g+t
	KfWR3n/zvYmJndpT7jREZZmk4+9fgmKk7NGrvsGAgHwcaTNIbgPHPruWkJRdd8WFjHnp3j7Sxki
	QKwrQmxBJtwjlV0ElpJAqGHe1UF6MmQel67n8cZHcn6K5YBpq061c9Lrnn5MDhGs+hRhVSGdtqR
	ESDikERR6++6w+eg2GCRUAnMdItfM0KbFfKzDrBfYoIcRmlboyKRNMx9cCjh/7rw49ukQko9A4G
	WjbAYvuvT47G65VKgru861/WhWSI8Gp/cxVTlAIVS/6bzsDJMZ4aHR91yq11CA9V0/Wggb2Pbd9
	rneEBz+Yc9/UkJyMFmhVWj6TF4mIrpiebra0/sb4VkR+V1GHXBF4BXeCbp6jO6Kj6IY9J1Nk+aj
	Llpn+CgmrQvKWe6stId14FqhQ6InaYKdnhSVq1umuxW3SbOxwUqHCJB5jzFhczWYnV
X-Received: by 2002:a05:622b:1d4:20b0:560:82f8:2a86 with SMTP id d75a77b69052e-5608f458765mr5982011cf.18.1797893666887;
        Mon, 21 Dec 2026 14:54:26 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm53632896d6.28.2026.12.21.14.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:54:26 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: mengcc@amazon.com,
	raj.khem@gmail.com,
	richard.purdie@linuxfoundation.org
Subject: [RFC PATCH v2 2/2] kernel-arch: define the kernel tool assignments once
Date: Mon, 21 Dec 2026 17:54:23 -0500
Message-ID: <20261221225423.3863921-3-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221225423.3863921-1-bruce.ashfield@gmail.com>
References: <20261221225423.3863921-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 22:54:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253501
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

The kernel's CC/LD/AR/OBJCOPY/STRIP are passed to kbuild by hand at
every callsite: the kernel's EXTRA_OEMAKE, module.bbclass compile and
install, make-mod-scripts, kernel-devicetree, the merge_config.sh call
in do_kernel_configme, do_config_analysis, do_kernel_configcheck and
oe.kernel_module.kernel_module_os_env(). The copies have drifted (the
kernel make and module install never got AR), and adding a tool, such
as NM for clang LTO, means finding and editing all of them.

Define KERNEL_TOOLCHAIN_ARGS in kernel-arch.bbclass, which the kernel,
module-base and make-mod-scripts all inherit, and use it everywhere:
as make arguments, as an environment prefix for merge_config.sh, and
through oe.kernel_module.kernel_toolchain_env() for python callers.

kernel-devicetree's DTB make also passed CC="${KERNEL_CC} $cc_extra ",
which would now have to follow the list to override its CC. Nothing
sets $cc_extra since get_cc_option() was removed (5d56de8cd6
"kernel.bbclass: remove unnecessary dead code"), so drop it and use
the list as is.

Add KERNEL_NM to the list, so a clang kernel uses llvm-ar and llvm-nm
throughout, which LTO_CLANG requires. Passing kbuild's tools
explicitly changes the task signatures of every kernel and module.
With gcc the tools are the same ${HOST_PREFIX} ones kbuild picks
itself. On powerpc that includes the --synthetic arch/powerpc/Makefile
adds to NM, since NM on the make command line overrides it.

The do_kernel_configme assignments only reach make once merge_config.sh
passes them on (a separate kern-tools change); kbuild's own
assignments win over the environment.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/classes-recipe/kernel-arch.bbclass              | 11 +++++++++++
 meta/classes-recipe/kernel-devicetree.bbclass        |  2 +-
 meta/classes-recipe/kernel-yocto.bbclass             | 12 +++---------
 meta/classes-recipe/kernel.bbclass                   |  2 +-
 meta/classes-recipe/module.bbclass                   |  7 ++-----
 meta/lib/oe/kernel_module.py                         | 11 ++++++-----
 .../make-mod-scripts/make-mod-scripts_1.0.bb         |  4 +---
 7 files changed, 25 insertions(+), 24 deletions(-)

diff --git a/meta/classes-recipe/kernel-arch.bbclass b/meta/classes-recipe/kernel-arch.bbclass
index 91cceb8dc1..258faf1701 100644
--- a/meta/classes-recipe/kernel-arch.bbclass
+++ b/meta/classes-recipe/kernel-arch.bbclass
@@ -19,6 +19,9 @@ KERNEL_CC:toolchain-gcc = "${CCACHE}${HOST_PREFIX}gcc ${TARGET_CC_KERNEL_ARCH} \
 "
 KERNEL_LD:toolchain-gcc = "${HOST_PREFIX}ld.bfd ${TARGET_LD_KERNEL_ARCH}"
 KERNEL_AR:toolchain-gcc = "${HOST_PREFIX}ar ${TARGET_AR_KERNEL_ARCH}"
+# arch/powerpc/Makefile adds --synthetic to NM, which a command line NM
+# overrides, so pass it here
+KERNEL_NM:toolchain-gcc = "${HOST_PREFIX}nm${@' --synthetic' if oe.kernel.map_kernel_arch(d) == 'powerpc' else ''}"
 KERNEL_OBJCOPY:toolchain-gcc = "${HOST_PREFIX}objcopy ${TARGET_OBJCOPY_KERNEL_ARCH}"
 # Code in package.py can't handle options on KERNEL_STRIP
 KERNEL_STRIP:toolchain-gcc = "${HOST_PREFIX}strip"
@@ -31,9 +34,17 @@ KERNEL_CC:toolchain-clang = "${CCACHE}clang ${TARGET_CC_KERNEL_ARCH} \
 "
 KERNEL_LD:toolchain-clang = "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', 'ld.lld', '${HOST_PREFIX}ld.bfd', d)} ${TARGET_LD_KERNEL_ARCH}"
 KERNEL_AR:toolchain-clang = "llvm-ar ${TARGET_AR_KERNEL_ARCH}"
+KERNEL_NM:toolchain-clang = "llvm-nm"
 KERNEL_OBJCOPY:toolchain-clang = "llvm-objcopy ${TARGET_OBJCOPY_KERNEL_ARCH}"
 KERNEL_STRIP:toolchain-clang = "llvm-strip"
 KERNEL_TOOLCHAIN ?= "gcc"
+
+# The tools kbuild must use, as VAR="value" assignments. Every make
+# invocation on the kernel tree takes them as arguments, shell callers as
+# an environment prefix, and python callers through
+# oe.kernel_module.kernel_toolchain_env(). Add a tool here, not at the
+# callsites.
+KERNEL_TOOLCHAIN_ARGS = 'CC="${KERNEL_CC}" LD="${KERNEL_LD}" AR="${KERNEL_AR}" NM="${KERNEL_NM}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}"'
 TOOLCHAIN = "${KERNEL_TOOLCHAIN}"
 
 export KBUILD_BUILD_VERSION = "1"
diff --git a/meta/classes-recipe/kernel-devicetree.bbclass b/meta/classes-recipe/kernel-devicetree.bbclass
index abf2a5065c..0c9c4206ac 100644
--- a/meta/classes-recipe/kernel-devicetree.bbclass
+++ b/meta/classes-recipe/kernel-devicetree.bbclass
@@ -73,7 +73,7 @@ kernel_do_compile:append() {
 
 	for dtbf in ${KERNEL_DEVICETREE}; do
 		dtb=`normalize_dtb "$dtbf"`
-		oe_runmake $dtb CC="${KERNEL_CC} $cc_extra " LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}" ${KERNEL_EXTRA_ARGS}
+		oe_runmake $dtb ${KERNEL_TOOLCHAIN_ARGS} ${KERNEL_EXTRA_ARGS}
 	done
 }
 
diff --git a/meta/classes-recipe/kernel-yocto.bbclass b/meta/classes-recipe/kernel-yocto.bbclass
index 44500a595a..f4d5ca7a02 100644
--- a/meta/classes-recipe/kernel-yocto.bbclass
+++ b/meta/classes-recipe/kernel-yocto.bbclass
@@ -497,7 +497,7 @@ do_kernel_configme() {
 		bbfatal_log "Could not find configuration queue (${meta_dir}/config.queue)"
 	fi
 
-	if ! CFLAGS="${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC="${BUILD_CC} ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP="${BUILD_CPP}" CC="${KERNEL_CC}" LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}" ARCH=${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} > ${meta_dir}/cfg/merge_config_build.log 2>&1 ||
+	if ! CFLAGS="${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC="${BUILD_CC} ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP="${BUILD_CPP}" ${KERNEL_TOOLCHAIN_ARGS} ARCH=${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} > ${meta_dir}/cfg/merge_config_build.log 2>&1 ||
 	   [ ! -f ${B}/.config ]; then
 		bberror "Could not generate a .config for ${KMACHINE}-${LINUX_KERNEL_TYPE}"
 		if [ ${KCONF_AUDIT_LEVEL} -gt 1 ]; then
@@ -542,10 +542,7 @@ python do_config_analysis() {
 
     env = os.environ.copy()
     env['PATH'] = "%s:%s%s" % (d.getVar('PATH'), s, "/scripts/util/")
-    env['LD'] = d.getVar('KERNEL_LD')
-    env['CC'] = d.getVar('KERNEL_CC')
-    env['OBJCOPY'] = d.getVar('KERNEL_OBJCOPY')
-    env['STRIP'] = d.getVar('KERNEL_STRIP')
+    env.update(oe.kernel_module.kernel_toolchain_env(d))
     env['ARCH'] = d.getVar('ARCH')
     env['srctree'] = s
 
@@ -604,10 +601,7 @@ python do_kernel_configcheck() {
 
     env = os.environ.copy()
     env['PATH'] = "%s:%s%s" % (d.getVar('PATH'), s, "/scripts/util/")
-    env['LD'] = d.getVar('KERNEL_LD')
-    env['CC'] = d.getVar('KERNEL_CC')
-    env['OBJCOPY'] = d.getVar('KERNEL_OBJCOPY')
-    env['STRIP'] = d.getVar('KERNEL_STRIP')
+    env.update(oe.kernel_module.kernel_toolchain_env(d))
     env['ARCH'] = d.getVar('ARCH')
     env['srctree'] = s
     toolchain = d.getVar('TOOLCHAIN') or ''
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index ba7f8c54e5..46a6fe96d3 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -253,7 +253,7 @@ KERNEL_EXTRA_ARGS ?= ""
 KERNEL_CC:append = " -ffile-prefix-map=${B}=${KERNEL_SRC_PATH}"
 
 EXTRA_OEMAKE += ' ARCH="${@oe.kernel.map_kernel_arch(d)}"'
-EXTRA_OEMAKE += ' CC="${KERNEL_CC}" LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}"'
+EXTRA_OEMAKE += ' ${KERNEL_TOOLCHAIN_ARGS}'
 EXTRA_OEMAKE += ' HOSTCC="${BUILD_CC}" HOSTCFLAGS="${BUILD_CFLAGS}" HOSTLDFLAGS="${BUILD_LDFLAGS}" HOSTCPP="${BUILD_CPP}"'
 EXTRA_OEMAKE += ' HOSTCXX="${BUILD_CXX}" HOSTCXXFLAGS="${BUILD_CXXFLAGS}"'
 EXTRA_OEMAKE += ' HOSTPKG_CONFIG="pkg-config-native"'
diff --git a/meta/classes-recipe/module.bbclass b/meta/classes-recipe/module.bbclass
index 2c8eace887..93bfcdcb45 100644
--- a/meta/classes-recipe/module.bbclass
+++ b/meta/classes-recipe/module.bbclass
@@ -35,9 +35,7 @@ module_do_compile() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
 	oe_runmake KERNEL_PATH=${STAGING_KERNEL_DIR}   \
 		   KERNEL_VERSION=${KERNEL_VERSION}    \
-		   CC="${KERNEL_CC}" LD="${KERNEL_LD}" \
-		   AR="${KERNEL_AR}" OBJCOPY="${KERNEL_OBJCOPY}" \
-		   STRIP="${KERNEL_STRIP}" \
+		   ${KERNEL_TOOLCHAIN_ARGS} \
 	           O=${STAGING_KERNEL_BUILDDIR} \
 		   KBUILD_EXTRA_SYMBOLS="${KBUILD_EXTRA_SYMBOLS}" \
 		   ${MAKE_TARGETS}
@@ -47,8 +45,7 @@ module_do_install() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
 	oe_runmake DEPMOD=echo MODLIB="${D}${KERNEL_MODULE_INSTALL_PREFIX}" \
 	           INSTALL_FW_PATH="${D}${firmwaredir}" \
-	           CC="${KERNEL_CC}" LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}" \
-	           STRIP="${KERNEL_STRIP}" \
+	           ${KERNEL_TOOLCHAIN_ARGS} \
 	           O=${STAGING_KERNEL_BUILDDIR} \
 		   KBUILD_EXTRA_SYMBOLS="${KBUILD_EXTRA_SYMBOLS}" \
 	           ${MODULES_INSTALL_TARGET}
diff --git a/meta/lib/oe/kernel_module.py b/meta/lib/oe/kernel_module.py
index 0d27fbaa57..48ac873844 100644
--- a/meta/lib/oe/kernel_module.py
+++ b/meta/lib/oe/kernel_module.py
@@ -4,6 +4,11 @@
 # SPDX-License-Identifier: MIT
 #
 
+# The kernel tools from KERNEL_TOOLCHAIN_ARGS, as a dict for an environment
+def kernel_toolchain_env(d):
+    import shlex
+    return dict(a.split('=', 1) for a in shlex.split(d.getVar('KERNEL_TOOLCHAIN_ARGS')))
+
 # Set up the environment for building kernel modules
 def kernel_module_os_env(d, env_dict):
     env_dict['CFLAGS'] = ''
@@ -14,11 +19,7 @@ def kernel_module_os_env(d, env_dict):
     env_dict['KERNEL_PATH'] = d.getVar('STAGING_KERNEL_DIR')
     env_dict['KERNEL_SRC'] = d.getVar('STAGING_KERNEL_DIR')
     env_dict['KERNEL_VERSION'] = d.getVar('KERNEL_VERSION')
-    env_dict['CC'] = d.getVar('KERNEL_CC')
-    env_dict['LD'] = d.getVar('KERNEL_LD')
-    env_dict['AR'] = d.getVar('KERNEL_AR')
-    env_dict['OBJCOPY'] = d.getVar('KERNEL_OBJCOPY')
-    env_dict['STRIP'] = d.getVar('KERNEL_STRIP')
+    env_dict.update(kernel_toolchain_env(d))
     env_dict['O'] = d.getVar('STAGING_KERNEL_BUILDDIR')
     kbuild_extra_symbols = d.getVar('KBUILD_EXTRA_SYMBOLS')
     if kbuild_extra_symbols:
diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
index eb50c52763..3635ec92e8 100644
--- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
+++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
@@ -33,9 +33,7 @@ export LOCALVERSION = "${KERNEL_LOCALVERSION}"
 do_configure() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
 	for t in prepare scripts_basic scripts modules_prepare; do
-		oe_runmake CC="${KERNEL_CC}" LD="${KERNEL_LD}" \
-		AR="${KERNEL_AR}" OBJCOPY="${KERNEL_OBJCOPY}" \
-		STRIP="${KERNEL_STRIP}" \
+		oe_runmake ${KERNEL_TOOLCHAIN_ARGS} \
 		-C ${STAGING_KERNEL_DIR} O=${STAGING_KERNEL_BUILDDIR} $t
 	done
 }
-- 
2.43.0

