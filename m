Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8866.1797647171119663089
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:26:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Nsh9JoIZ;
 spf=pass (domain: gmail.com, ip: 209.85.160.182, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5361e313e63so26989861cf.3
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647170; x=1798251970; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzhUPBBgIB4nunGq6FHZPGxFzoenbCQKvT6MKEOwNNg=;
        b=Nsh9JoIZMDC2HtAFs4bIOsNzjtM71GZpOJdhaEHudViWjJrLDslaXC1QZ2C+FKTHI8
         beQmRSfOrKjedjHFcJ9IK5R6QN0fnr7embeLQzRHhEp5NICjONzN53Roh8YipTK5y/rh
         xVjTs8H+Gmi/Nk82XGf5roia1FDbHip2gM5NAaFxKzEOkOhxX4t7/tPdpfd7GeAcUxwd
         3milht0a09ZvADxStWE/Qr0b9hwi/w9weRF+x4HlXA2OBO72YUOqfi59U/ERL4TrUaZL
         TfSInjLzbNMYRxUuNoByP3Pg9/EdBqkB11dXBs48C6avAwT3IComG4aiTH98RqBc69Xx
         z3xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647170; x=1798251970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RzhUPBBgIB4nunGq6FHZPGxFzoenbCQKvT6MKEOwNNg=;
        b=bMfrXYew/No/fZnK+ZEbJw6Mo0g1X9IGjf1l1DWwjfnLDJKigQlJcuvDNUA4t1739l
         TsPwEggdlYbtAdHtwLAJo9XvtoUkvnPZOI9pQ/4o4Loz4uYR9iZzbeP/oikZ5/gkJD/y
         +464eAskhhoA2OkVSg3A3vlSV0BktuxNc9lHmS9wJunw+IEGhZVxzUKhPGM+yCULDdDP
         y4QdnM7qablx0oXSTbIRHkJEEa3THeg98AupUV6eS+YXYZ3OmVDOmy3jy+c3ffNl9kGy
         hMQUucd7YCccHgIxfkpAmr2grp2no9f5KNSy2oSdbpccHUvndqflA/qEhFji6Av0Ze+o
         HlJg==
X-Gm-Message-State: AB4q+uGGKE4lwj67i/BA0RgkTLcThpkAl3O4bbGjM9cGFodP+P3oY5+s
	7beWxVj5JlTo5ZWXreip5mo4BUdiffNLrsKhN2S+2T3rpwU3b3nltmWXn3716isg
X-Gm-Gg: AZFdTZf8L8rU3j5ecHQ6q9nmTXa85cktvHJaEjxTWWtEtKlJWwVXqI+UdkzWVT/Esc6
	H2k4wLIlnwBW+UQKs3/ik6S8f53QjqgOcRDzLw0BkuaDzRr0oU7Y9KPLoEXlP4plQVyfDZuLn8G
	d53VCEzZAjYiIjMgH5ntTldLYNA4XQrItEN8Mm2WN+sYu5X/6QwZgbnQTn4fhgJZ2ngIHWRROq3
	9XdWPiPh788WeIwLneCrvfaonsoYrGSpG8+4qB8XiTLmZtNTboTRajF92r67P1tVyAve+cXvqDJ
	+Sj7Pfx+dkzdEcHAIgVe4AxVJcCmuXRG6frzQmqOLhxDTp2bQk2yOdx+cdAfBkZsp7K2Pw1OIwx
	sw6pAqvHVRBUjtNnIrS1rAuPZU1trkTKslqOzQMNWDrMECTy3Afb0Q3THDj2s3q4gtpq8XA9Kz/
	vby7GFqxq3hYtnR7mie7P+twxrYBQr+sDm78KTnU22MmJkMiksbLAMkEbt5GaO/p9RKgvDZNLBk
	Qc6tDgkb8ccPOvee5bft+4Fv6tm7GMTG1WhHE50fHBC1HplKxoaLNU0G2oJ/oi+PDUaejQ9O4GS
	5L6Gwkac0+LWD9NFgKxL9p2XZNnzh+u9LsBbIvZ/X64zyKgUAZR1qGpW/BwlymmGAA2OZ5zgKsR
	klQo62gHbxkj0xVz2EDRjSI6LsRRJ5+qePtlyzZ+iExJjjF+C+uuydndF8tGBgxeRD0tOFBNgLk
	IMNr4eMBFRWSFGkCOJqDAF4Th+kUCA+yg3G5fDi1jITHHZjadfuVQ8sqzUEtBE4jl6
X-Received: by 2002:a05:622a:1901:b0:560:565a:6edb with SMTP id d75a77b69052e-5606a505a14mr9059261cf.13.1797647169974;
        Fri, 18 Dec 2026 18:26:09 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653c03sm3988571cf.12.2026.12.18.18.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:26:09 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: mengcc@amazon.com,
	raj.khem@gmail.com
Subject: [RFC PATCH 2/3] kernel-arch: define the kernel tool assignments once
Date: Fri, 18 Dec 2026 21:26:06 -0500
Message-ID: <20261219022607.3045537-3-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
References: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:26:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253349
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
The two python tasks get explicit vardeps, since the signature parser
doesn't see variables read from oe library code.

Add KERNEL_NM to the list, so a clang kernel uses llvm-ar and llvm-nm
throughout, which LTO_CLANG requires. Passing kbuild's tools
explicitly changes the task signatures of every kernel and module.
With gcc the tools are the same ${HOST_PREFIX} ones kbuild picks
itself.

The do_kernel_configme assignments only reach make once merge_config.sh
passes them on (a separate kern-tools change); kbuild's own
assignments win over the environment.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/classes-recipe/kernel-arch.bbclass         |  9 +++++++++
 meta/classes-recipe/kernel-devicetree.bbclass   |  2 +-
 meta/classes-recipe/kernel-yocto.bbclass        | 17 ++++++++---------
 meta/classes-recipe/kernel.bbclass              |  2 +-
 meta/classes-recipe/module.bbclass              |  7 ++-----
 meta/lib/oe/kernel_module.py                    | 11 ++++++-----
 .../make-mod-scripts/make-mod-scripts_1.0.bb    |  4 +---
 7 files changed, 28 insertions(+), 24 deletions(-)

diff --git a/meta/classes-recipe/kernel-arch.bbclass b/meta/classes-recipe/kernel-arch.bbclass
index 91cceb8dc1..7fee0f727a 100644
--- a/meta/classes-recipe/kernel-arch.bbclass
+++ b/meta/classes-recipe/kernel-arch.bbclass
@@ -19,6 +19,7 @@ KERNEL_CC:toolchain-gcc = "${CCACHE}${HOST_PREFIX}gcc ${TARGET_CC_KERNEL_ARCH} \
 "
 KERNEL_LD:toolchain-gcc = "${HOST_PREFIX}ld.bfd ${TARGET_LD_KERNEL_ARCH}"
 KERNEL_AR:toolchain-gcc = "${HOST_PREFIX}ar ${TARGET_AR_KERNEL_ARCH}"
+KERNEL_NM:toolchain-gcc = "${HOST_PREFIX}nm"
 KERNEL_OBJCOPY:toolchain-gcc = "${HOST_PREFIX}objcopy ${TARGET_OBJCOPY_KERNEL_ARCH}"
 # Code in package.py can't handle options on KERNEL_STRIP
 KERNEL_STRIP:toolchain-gcc = "${HOST_PREFIX}strip"
@@ -31,9 +32,17 @@ KERNEL_CC:toolchain-clang = "${CCACHE}clang ${TARGET_CC_KERNEL_ARCH} \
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
index abf2a5065c..f1bf7a975f 100644
--- a/meta/classes-recipe/kernel-devicetree.bbclass
+++ b/meta/classes-recipe/kernel-devicetree.bbclass
@@ -73,7 +73,7 @@ kernel_do_compile:append() {
 
 	for dtbf in ${KERNEL_DEVICETREE}; do
 		dtb=`normalize_dtb "$dtbf"`
-		oe_runmake $dtb CC="${KERNEL_CC} $cc_extra " LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}" ${KERNEL_EXTRA_ARGS}
+		oe_runmake $dtb ${KERNEL_TOOLCHAIN_ARGS} CC="${KERNEL_CC} $cc_extra " ${KERNEL_EXTRA_ARGS}
 	done
 }
 
diff --git a/meta/classes-recipe/kernel-yocto.bbclass b/meta/classes-recipe/kernel-yocto.bbclass
index 44500a595a..22ec67fbef 100644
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
@@ -518,6 +518,9 @@ addtask config_analysis
 
 do_config_analysis[depends] = "virtual/kernel:do_configure"
 do_config_analysis[depends] += "kern-tools-native:do_populate_sysroot"
+# kernel_toolchain_env() reads it in oe.kernel_module, out of sight of the
+# signature parser
+do_config_analysis[vardeps] += "KERNEL_TOOLCHAIN_ARGS"
 
 CONFIG_AUDIT_FILE ?= "${WORKDIR}/config-audit.txt"
 CONFIG_ANALYSIS_FILE ?= "${WORKDIR}/config-analysis.txt"
@@ -542,10 +545,7 @@ python do_config_analysis() {
 
     env = os.environ.copy()
     env['PATH'] = "%s:%s%s" % (d.getVar('PATH'), s, "/scripts/util/")
-    env['LD'] = d.getVar('KERNEL_LD')
-    env['CC'] = d.getVar('KERNEL_CC')
-    env['OBJCOPY'] = d.getVar('KERNEL_OBJCOPY')
-    env['STRIP'] = d.getVar('KERNEL_STRIP')
+    env.update(oe.kernel_module.kernel_toolchain_env(d))
     env['ARCH'] = d.getVar('ARCH')
     env['srctree'] = s
 
@@ -585,6 +585,8 @@ python do_config_analysis() {
                 bb.warn( analysis )
 }
 
+# See do_config_analysis
+do_kernel_configcheck[vardeps] += "KERNEL_TOOLCHAIN_ARGS"
 python do_kernel_configcheck() {
     import re, string, sys, subprocess
 
@@ -604,10 +606,7 @@ python do_kernel_configcheck() {
 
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

