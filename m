Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11608.1797472186609246135
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 17:49:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amazon.com header.s=amazoncorp2 header.b=ACa3RhI5;
 spf=pass (domain: amazon.com, ip: 44.245.243.92, mailfrom: prvs=804bd4b3e=mengcc@amazon.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797472186; x=1829008186;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=tNwh3vJn7Xz43RwZ0en2mUiAf9zgUPTOsWF8ZkvE32o=;
  b=ACa3RhI5yyAuKTV5FhUWCYpeRIYPT7TrPFc6WE2efLyWnMjs5KhmA4ID
   aQ668JdMUDeREU7G9DYWLdVkpwLwvtCydd5eJnT1kopTI+VqXsgDrK8JG
   ZE7lMXPgweMHdnPh0R7i3Z35wqyjJ4ogJgBT1QGQrZxIeJ142uCllq+2X
   kuOwZWoJOG+GA3NST9u4KI5MirnCJPGlraD6k5mQ40QGtc5/rDra+39Dm
   kI8dSevZ1cpBNiqAB8E+VtNVP/sp98FrRkj0vc5rM9SrHw/Kh7ykZdXz2
   ILAFoARbK5pFors6peWkTz3MaWCzVxlALOkVptUNtSrW0jyhmcPvsZe/k
   A==;
X-CSE-ConnectionGUID: OVvu8Y4zRWiiowG0Qpqv7A==
X-CSE-MsgGUID: PL5aF0iISsilnonH0z+6FQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36748362"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 01:49:45 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:29096]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id 3b8c560a-8d29-4a12-b93f-bfd60fa024d1; Thu, 17 Dec 2026 01:49:45 +0000 (UTC)
X-Farcaster-Flow-ID: 3b8c560a-8d29-4a12-b93f-bfd60fa024d1
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 01:49:45 +0000
Received: from u3e8e27f4765f5f.ant.amazon.com (10.187.171.27) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 01:49:45 +0000
From: Mengchi Cheng <mengcc@amazon.com>
To: <openembedded-core@lists.openembedded.org>
CC: Bruce Ashfield <bruce.ashfield@gmail.com>, Khem Raj <raj.khem@gmail.com>,
	Olof Johansson <olofj@amazon.com>, Mengchi Cheng <mengcc@amazon.com>
Subject: [PATCH] kernel: pass the kernel's AR and NM when building with clang
Date: Wed, 16 Dec 2026 17:49:25 -0800
Message-ID: <20261217014925.2167347-1-mengcc@amazon.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: mengcc@amazon.com
X-Originating-IP: [10.187.171.27]
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:49:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253127
Content-Type: text/plain; charset="utf-8"

With KERNEL_TOOLCHAIN = "clang", the kernel make, make-mod-scripts and
do_kernel_configme do not get AR and NM, so kbuild uses GNU ar and nm.
HAS_LTO_CLANG requires the LLVM tools, so LTO and CFI cannot be enabled.

Add KERNEL_NM and pass AR and NM to every task that runs Kconfig on the
kernel tree: the kernel make, make-mod-scripts, do_kernel_configme and
do_kernel_configcheck.

Signed-off-by: Mengchi Cheng <mengcc@amazon.com>
---

Notes:
    Depends on the yocto-kernel-tools patch "merge_config.sh: pass AR and NM
    to make when they are set":
    https://lists.yoctoproject.org/g/linux-yocto/topic/yocto_kernel_tools_patch/122802349
    and on a kern-tools-native SRCREV bump that includes it.
    
    Tested on qemuarm64 (gcc; clang; clang + ld-is-lld +
    CONFIG_LTO_CLANG_THIN=y, booted) and qemux86-64.

 meta/classes-recipe/kernel-arch.bbclass                      | 2 ++
 meta/classes-recipe/kernel-yocto.bbclass                     | 4 +++-
 meta/classes-recipe/kernel.bbclass                           | 1 +
 meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb | 2 +-
 4 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/meta/classes-recipe/kernel-arch.bbclass b/meta/classes-recipe/kernel-arch.bbclass
index 91cceb8dc1..8128a3bf2c 100644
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
@@ -31,6 +32,7 @@ KERNEL_CC:toolchain-clang = "${CCACHE}clang ${TARGET_CC_KERNEL_ARCH} \
 "
 KERNEL_LD:toolchain-clang = "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', 'ld.lld', '${HOST_PREFIX}ld.bfd', d)} ${TARGET_LD_KERNEL_ARCH}"
 KERNEL_AR:toolchain-clang = "llvm-ar ${TARGET_AR_KERNEL_ARCH}"
+KERNEL_NM:toolchain-clang = "llvm-nm"
 KERNEL_OBJCOPY:toolchain-clang = "llvm-objcopy ${TARGET_OBJCOPY_KERNEL_ARCH}"
 KERNEL_STRIP:toolchain-clang = "llvm-strip"
 KERNEL_TOOLCHAIN ?= "gcc"
diff --git a/meta/classes-recipe/kernel-yocto.bbclass b/meta/classes-recipe/kernel-yocto.bbclass
index 86fa2a9954..8151162cd8 100644
--- a/meta/classes-recipe/kernel-yocto.bbclass
+++ b/meta/classes-recipe/kernel-yocto.bbclass
@@ -497,7 +497,7 @@ do_kernel_configme() {
 		bbfatal_log "Could not find configuration queue (${meta_dir}/config.queue)"
 	fi
 
-	CFLAGS="${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC="${BUILD_CC} ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP="${BUILD_CPP}" CC="${KERNEL_CC}" LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}" ARCH=${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} > ${meta_dir}/cfg/merge_config_build.log 2>&1
+	CFLAGS="${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC="${BUILD_CC} ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP="${BUILD_CPP}" CC="${KERNEL_CC}" LD="${KERNEL_LD}" AR="${KERNEL_AR}" NM="${KERNEL_NM}" OBJCOPY="${KERNEL_OBJCOPY}" STRIP="${KERNEL_STRIP}" ARCH=${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} > ${meta_dir}/cfg/merge_config_build.log 2>&1
 	if [ $? -ne 0 -o ! -f ${B}/.config ]; then
 		bberror "Could not generate a .config for ${KMACHINE}-${LINUX_KERNEL_TYPE}"
 		if [ ${KCONF_AUDIT_LEVEL} -gt 1 ]; then
@@ -602,6 +602,8 @@ python do_kernel_configcheck() {
     env['PATH'] = "%s:%s%s" % (d.getVar('PATH'), s, "/scripts/util/")
     env['LD'] = d.getVar('KERNEL_LD')
     env['CC'] = d.getVar('KERNEL_CC')
+    env['AR'] = d.getVar('KERNEL_AR')
+    env['NM'] = d.getVar('KERNEL_NM')
     env['OBJCOPY'] = d.getVar('KERNEL_OBJCOPY')
     env['STRIP'] = d.getVar('KERNEL_STRIP')
     env['ARCH'] = d.getVar('ARCH')
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 46da867a63..3fa157c969 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -251,6 +251,7 @@ EXTRA_OEMAKE += ' CC="${KERNEL_CC}" LD="${KERNEL_LD}" OBJCOPY="${KERNEL_OBJCOPY}
 EXTRA_OEMAKE += ' HOSTCC="${BUILD_CC}" HOSTCFLAGS="${BUILD_CFLAGS}" HOSTLDFLAGS="${BUILD_LDFLAGS}" HOSTCPP="${BUILD_CPP}"'
 EXTRA_OEMAKE += ' HOSTCXX="${BUILD_CXX}" HOSTCXXFLAGS="${BUILD_CXXFLAGS}"'
 EXTRA_OEMAKE += ' HOSTPKG_CONFIG="pkg-config-native"'
+EXTRA_OEMAKE += ' AR="${KERNEL_AR}" NM="${KERNEL_NM}"'
 
 KERNEL_ALT_IMAGETYPE ??= ""
 
diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
index 18768c1ec4..f55a0d9995 100644
--- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
+++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
@@ -34,7 +34,7 @@ do_configure() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
 	for t in prepare scripts_basic scripts; do
 		oe_runmake CC="${KERNEL_CC}" LD="${KERNEL_LD}" \
-		AR="${KERNEL_AR}" OBJCOPY="${KERNEL_OBJCOPY}" \
+		AR="${KERNEL_AR}" NM="${KERNEL_NM}" OBJCOPY="${KERNEL_OBJCOPY}" \
 		STRIP="${KERNEL_STRIP}" \
 		-C ${STAGING_KERNEL_DIR} O=${STAGING_KERNEL_BUILDDIR} $t
 	done
