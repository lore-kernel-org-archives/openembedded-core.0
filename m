Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103429.1797350485535511740
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:01:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=gNe7TTzF;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.218.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559e9bf774so132003866b.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797350484; x=1797955284; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4ZU8gm3Ox++Or6IkcMiLEoc+uyt23Xy685liMpgLc+Q=;
        b=gNe7TTzFqsq+LyBVRyuvEfIKieApA3Tku39REabK78EQBayihvpOmFTAY4L4y7e7Fo
         6miECBE7kqnmOiLhJPA6g9vx5Fh+vHthv+vzdX9j6iP3w3fAyt1BT1TzMcIwuOjdciWU
         pkSgV/Da/lZl1vtv0Q2Cwue325nojDxee6MfU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350484; x=1797955284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4ZU8gm3Ox++Or6IkcMiLEoc+uyt23Xy685liMpgLc+Q=;
        b=CDHmlu9axlqE/99Cw8jmw7en1/OWrwKq4QIGx4AyWKUVotgKRwU8LvVXndsk+y8gxb
         4FRKROGoyGAorOYFE6KJ7n5rNUHUARJOeYKog1kR68fJ+FKcWrqiRLawPOLiwuw5gxPq
         uKdQ6Xf9U5ZjbGjVwCJJFAzrlINmxsGpYkFo4wgvwwFH+DiLIN3nUSWcBWA5uUBkY46D
         JZiVel/IvE73exBg1FMID5aZaJ0qogfHmT2hZmDYJB2pKexplkhCR5tUmHkFQoFiCcgh
         I5X290V2v7QnXbgvsyykNn167jBO5eTdd632MmRNo91TP/Z4GvIoZEmQVNc6Y8ZTJn6V
         mkkA==
X-Gm-Message-State: APuU4Z9P1YzJsBdxFHxz0cFdskfutp2/kChTvZcP69V+o6LPbdPU1fn1
	B0sjL/3aGrN4xv3Ko0r/uq32WbkIWhFxG2iazGXlHpGillzAnD0K8qM2/LKmhvaX4U357L5FhNe
	KEMi5oPs=
X-Gm-Gg: AZFdTZfUi23Uv56+KCr8OFEx3GBkWUkE3bnB5iJa+MKooMg0wGAUor3T31FulK5IIXT
	zw1UmUrc6MwmZ1wAZ+FCui05dV1u6h4WNOZSoEl+jQEkalALUtBj5rziSC6u7C+ykne8ZxXBfDU
	2dq4556jYbGovnJtAK2wPkGplODPViLa7IBqCQN8Oh5ufzJUK+3Jwjfy9wZXdVT+CiC/nbrcjFk
	5lK5qf4YBc21hu6VOsTlrktkUZVo5lcjbXWhInuEOXKiNl5o7Yg3zDWUAv8TX/2IrPN4DLeMYXh
	AoThM3MYMErHMtA3IjDrkzxv87DqrbTXoku17G+l77pZu7j/lkXEeeY7IpnEZE471RkSnOMa4Vd
	vc2Z502kAbiIbpIobqufdcY0acWWoU9PBk9jov8MdNNXHvpHpGDrArz1sRv8R9GraYhM2MbAA1p
	EniFnGzKE1865+CC1qQCOuZOoBLILrVn2R/MJSJY1ELBLqMkM3ZTYxhUKV5MZKlQ2Qh+w05x5Sf
	pzcHMVUXIjd92cYCqxM7qE0gmlC/geLl2NyaJHjsBMDe3eG+5jqr60nFpo8A4FlKoPRcCBotQ71
	4LYQHJCxNllHRbycB6VsLHuHCrR9pCYvVrpEwcwNUsYEjCke01BMPv2G
X-Received: by 2002:a17:907:d2a:b0:c55:9bbe:99dd with SMTP id a640c23a62f3a-c55f39a662dmr699934366b.33.1797350483333;
        Tue, 15 Dec 2026 08:01:23 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4419846f8f.16.2026.12.15.08.01.21
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:01:21 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 6/6] classes/recipes: Use booleans for packaging and kernel variables
Date: Tue, 15 Dec 2026 16:01:11 +0000
Message-ID: <20261215160111.477877-6-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
References: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:01:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252918
Content-Type: text/plain; charset="utf-8"

Convert the values for INHIBIT_PACKAGE_STRIP, EXCLUDE_FROM_SHLIBS,
KERNEL_VERSION_SANITY_SKIP, PACKAGE_STRIP_STATIC and PACKAGE_DEBUG_STATIC_SPLIT
to use booleans.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-test/selftest-hardlink/selftest-hardlink.bb       | 4 ++--
 meta/classes-recipe/kernel.bbclass                            | 2 +-
 meta/conf/documentation.conf                                  | 2 +-
 meta/lib/oe/utils.py                                          | 4 ++--
 meta/recipes-core/newlib/libgloss_git.bb                      | 2 +-
 meta/recipes-devtools/gcc/gcc-cross.inc                       | 2 +-
 meta/recipes-devtools/go/go-runtime.inc                       | 2 +-
 meta/recipes-graphics/piglit/piglit_git.bb                    | 2 +-
 meta/recipes-kernel/linux/linux-yocto-dev.bb                  | 2 +-
 9 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/meta-selftest/recipes-test/selftest-hardlink/selftest-hardlink.bb b/meta-selftest/recipes-test/selftest-hardlink/selftest-hardlink.bb
index 8b2aa6c7376..ec9ab259ae8 100644
--- a/meta-selftest/recipes-test/selftest-hardlink/selftest-hardlink.bb
+++ b/meta-selftest/recipes-test/selftest-hardlink/selftest-hardlink.bb
@@ -39,5 +39,5 @@ RDEPENDS:${PN}-gdb += "gdb"
 PACKAGES =+ "${PN}-gdb"
 FILES:${PN}-gdb = "${bindir}/gdb.sh"
 
-PACKAGE_STRIP_STATIC = "1"
-PACKAGE_DEBUG_STATIC_SPLIT = "1"
+PACKAGE_STRIP_STATIC = True
+PACKAGE_DEBUG_STATIC_SPLIT = True
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 15c5c51b08e..5f558e600e3 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -511,7 +511,7 @@ do_kernel_version_sanity_check() {
 	reg="${reg}${EXTRAVERSION}"
 
 	if [ -z `echo ${PV} | grep -E "${reg}"` ]; then
-		bbfatal "Package Version (${PV}) does not match of kernel being built (${vers}). Please update the PV variable to match the kernel source or set KERNEL_VERSION_SANITY_SKIP=\"1\" in your recipe."
+		bbfatal "Package Version (${PV}) does not match of kernel being built (${vers}). Please update the PV variable to match the kernel source or set KERNEL_VERSION_SANITY_SKIP = True in your recipe."
 	fi
 	exit 0
 }
diff --git a/meta/conf/documentation.conf b/meta/conf/documentation.conf
index 6cac06692ba..08455ece320 100644
--- a/meta/conf/documentation.conf
+++ b/meta/conf/documentation.conf
@@ -213,7 +213,7 @@ IMAGE_TYPES[doc] = "Specifies the complete list of supported image types by defa
 INCOMPATIBLE_LICENSE[doc] = "Specifies a space-separated list of SPDX Licenses or SPDX Exceptions (as they would appear in LICENSE) that should be excluded from the build. Wildcard is supported, such as '*GPL-3.0*'"
 INCOMPATIBLE_LICENSE_EXCEPTIONS[doc] = "Specifies a space-separated list of SPDX Licenses or SPDX Exceptions (as they would appear in LICENSE) that should be allowed in the build, even if they would otherwise match INCOMPATIBLE_LICENSE"
 INHIBIT_DEFAULT_DEPS[doc] = "Prevents the default dependencies, namely the C compiler and standard C library (libc), from being added to DEPENDS."
-INHIBIT_PACKAGE_STRIP[doc] = "If set to "1", causes the build to not strip binaries in resulting packages."
+INHIBIT_PACKAGE_STRIP[doc] = "If set to True, causes the build to not strip binaries in resulting packages."
 INHERIT[doc] = "Causes the named class to be inherited at this point during parsing. The variable is only valid in configuration files."
 INHERIT_DISTRO[doc] = "Lists classes that will be inherited at the distribution level. It is unlikely that you want to edit this variable."
 INITRAMFS_FSTYPES[doc] = "Defines the format for the output image of an initial RAM disk (initramfs), which is used during boot."
diff --git a/meta/lib/oe/utils.py b/meta/lib/oe/utils.py
index 0eec86635c2..90f6e2c7cf5 100644
--- a/meta/lib/oe/utils.py
+++ b/meta/lib/oe/utils.py
@@ -646,9 +646,9 @@ def make_arch_independent(d):
     d.setVar("LDFLAGS", "")
 
     # No need to do shared library processing or debug symbol handling
-    d.setVar("EXCLUDE_FROM_SHLIBS", "1")
+    d.setVar("EXCLUDE_FROM_SHLIBS", True)
     d.setVar("INHIBIT_PACKAGE_DEBUG_SPLIT", True)
-    d.setVar("INHIBIT_PACKAGE_STRIP", "1")
+    d.setVar("INHIBIT_PACKAGE_STRIP", True)
 
     # These multilib values shouldn't change allarch packages so exclude them
     d.appendVarFlag("emit_pkgdata", "vardepsexclude", " MULTILIB_VARIANTS")
diff --git a/meta/recipes-core/newlib/libgloss_git.bb b/meta/recipes-core/newlib/libgloss_git.bb
index a0f9a6c2631..9ab48546958 100644
--- a/meta/recipes-core/newlib/libgloss_git.bb
+++ b/meta/recipes-core/newlib/libgloss_git.bb
@@ -44,5 +44,5 @@ FILES:${PN}-dev += "${libdir}/cpu-init/*"
 # RiscV installation moved the syscall header to this location
 FILES:${PN}-dev += "${prefix}/${TARGET_SYS}/include/machine/*.h"
 
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_STRIP = True
 INHIBIT_PACKAGE_DEBUG_SPLIT = True
diff --git a/meta/recipes-devtools/gcc/gcc-cross.inc b/meta/recipes-devtools/gcc/gcc-cross.inc
index a5270522fbf..12c4c82429b 100644
--- a/meta/recipes-devtools/gcc/gcc-cross.inc
+++ b/meta/recipes-devtools/gcc/gcc-cross.inc
@@ -68,7 +68,7 @@ do_compile () {
 	(cd ${B}/${TARGET_SYS}/libgcc; oe_runmake enable-execute-stack.c unwind.h md-unwind-support.h sfp-machine.h gthr-default.h)
 }
 
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_STRIP = True
 
 # Compute how to get from libexecdir to bindir in python (easier than shell)
 BINRELPATH = "${@os.path.relpath(d.expand("${STAGING_DIR_NATIVE}${prefix_native}/bin/${TARGET_SYS}"), d.expand("${libexecdir}/gcc/${TARGET_SYS}/${BINV}"))}"
diff --git a/meta/recipes-devtools/go/go-runtime.inc b/meta/recipes-devtools/go/go-runtime.inc
index dedf6b4548f..b809c6511e5 100644
--- a/meta/recipes-devtools/go/go-runtime.inc
+++ b/meta/recipes-devtools/go/go-runtime.inc
@@ -87,7 +87,7 @@ FILES:${PN}-staticdev = "${libdir}/go/pkg/${TARGET_GOTUPLE}"
 # runtime are also required in -dev.
 INSANE_SKIP:${PN}-dev = "staticdev file-rdeps arch"
 
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_STRIP = True
 INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INHIBIT_SYSROOT_STRIP = True
 
diff --git a/meta/recipes-graphics/piglit/piglit_git.bb b/meta/recipes-graphics/piglit/piglit_git.bb
index b82ee615eb7..a535313fe03 100644
--- a/meta/recipes-graphics/piglit/piglit_git.bb
+++ b/meta/recipes-graphics/piglit/piglit_git.bb
@@ -55,7 +55,7 @@ do_configure:prepend() {
 
 # Forcibly strip because Piglit is *huge*, and don't bother trying to split/strip the result.
 OECMAKE_TARGET_INSTALL = "install/strip"
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_STRIP = True
 INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 RDEPENDS:${PN} = "waffle waffle-bin python3 python3-mako python3-json \
diff --git a/meta/recipes-kernel/linux/linux-yocto-dev.bb b/meta/recipes-kernel/linux/linux-yocto-dev.bb
index 267bfb41643..e81b255eaba 100644
--- a/meta/recipes-kernel/linux/linux-yocto-dev.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-dev.bb
@@ -49,4 +49,4 @@ KERNEL_FEATURES:append = " ${@bb.utils.contains("TUNE_FEATURES", "mx32", " cfg/x
 KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "ptest", " features/scsi/scsi-debug.scc", "", d)}"
 KERNEL_FEATURES:append = " ${@bb.utils.contains("DISTRO_FEATURES", "ptest", " features/gpio/mockup.scc features/gpio/sim.scc", "", d)}"
 
-KERNEL_VERSION_SANITY_SKIP = "1"
+KERNEL_VERSION_SANITY_SKIP = True
