Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22183.1796913718199661234
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:41:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OaGybag6;
 spf=pass (domain: gmail.com, ip: 209.85.208.182, mailfrom: oo.hehir@gmail.com)
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so6364461fa.3
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913716; x=1797518516; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cy8y7embnQns98XJAhxcSDVtBFlfOLdi4sKb0KUQlXo=;
        b=OaGybag6WLw798uMLRWQaZJZyR0tfWSSHsnt4iR937WGXp+PfuXpYi+Fz8qJrOUIF5
         +tmjAgEc4sg865qgjdQxB+JwaUh7upzSPmyYf1CR+0CZQsVw+WMGJnAS4A+GD83RpdP9
         jU3LBUDbITC5UabccPcdmVT8tYQYS9Mc0D76FdVL3JHWysi8qjw9QUtI2LK4IzkYoyFc
         Ov8k4CroGdk8zsO0NuUpHDh3FW2h8mKDLt7g9eNjb6eVDHkCjxr6q5Uce3qvzKykP39B
         Ntj1OmWynpTrahTEXIAs1+92zgxBvPnpS8a2cU0hci1YNfND6gtMqdXU+SrUfijG9p8D
         GAjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913716; x=1797518516;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cy8y7embnQns98XJAhxcSDVtBFlfOLdi4sKb0KUQlXo=;
        b=U7vI7d67HGhfM5R2g/qMh6zUnWl4zMknlPqdGndZiCB4v7Iuq23aNxMOljBIrq88qL
         yUBfft+0nmgpmO7GOkTkVUme0J+XlmZHV7wh/5wjyDL/bUytxq1BjAvInWP/98E7L23u
         KwS5ggW5iDSB9ZRFs+VzY5yxScqR294j7q8sqoMASAtLYZG7VpDnf3cyjQzcyWLJfurz
         xDe0v60X/iwj+x6T+nh8fvypvGkPOey/S+pb5SgR+++XM/QJjk2zIwfOB8mYJ4A85jOy
         22F6+N/ijhbEuwD3BWALpwT6nFhY0ds1T2URHL0irqYDG3bpW8/a+Fe6qwpf1WZ569dh
         QwbQ==
X-Gm-Message-State: AB4q+uGuuRjYPFSp6r8GGIW/BkiCiIbA5vvQuCpv2KHTzml6OuGxnbWm
	VXBnHNV3av3Ecc8lAmrOTSFXk6ZeMV1nJn/KWMECNjHast9a846DtoBdI8Gvs98F
X-Gm-Gg: AZFdTZeVgyzEoCNlBzgSoLqBdovARsjmZvm6ZEBIYrrNl6QuEdDm24oygP24rKTm2ql
	14K486dT8br4r2Y2PcPZ4DrZX8HONUDN2b9Y+mTIDDuHozolUgAvczutOnqvm0MLxl5eznKwrWP
	IqOPttSBxj1RvcpAXnPvMGMFt5FudsRHiBAvi+1MK1MGIJnEx2TblTFdeImFLL1nYYqQ1txc0/3
	B/lerop1AqDZ4A4C7G6cjp5nW604DnwuQVunI0/JpnqQkjRgcfMCbZfJimGTNX1+OFoC3qIjE58
	VZr92EObuYZyLs7JIwvC7eOpurYjhPsy2DEZssOWTw6q2gzi3JMMIjq93CchXcOtRe1zSyFkuwi
	QMtGqbeqRHpdKmZd7fgBCLoJLLPFKHwEwJqGQeAK99DjQQ1LVm8mD7PniwyEvcZKxrfGsdSY0hp
	Jf52F/eGGkRnipHM5axwN/f8Mtajxi0FLhx/DLmKQqp3owT1MtTA3A2gtQ1F0v8H1zcpigeD/wG
	7QYkSx/eXDniWW0/WK4XfgbTs/RMevbL8rnMCq2xdaEPni+83OTjqE0Zoio1Wg694TI+K4QQpCm
	rWRSt+qnLqegAHFeJj4SLrL5yYv21cOWLw==
X-Received: by 2002:a5d:5d82:0:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4e048f42183mr11872927f8f.29.1796913314231;
        Thu, 10 Dec 2026 06:35:14 -0800 (PST)
Return-Path: <oo.hehir@gmail.com>
Received: from hp-z640.fritz.box ([165.65.54.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e192e12b29sm7043262f8f.8.2026.12.10.06.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:35:13 -0800 (PST)
From: OOHehir <oo.hehir@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Otavio Salvador <otavio.salvador@ossystems.com.br>,
	meta-freescale@lists.yoctoproject.org,
	Owen O'Hehir <oo.hehir@gmail.com>
Subject: [PATCH] vulkan-wsi-layer: add recipe
Date: Thu, 10 Dec 2026 14:35:11 +0000
Message-ID: <20261210143511.4055461-1-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 15:39:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252547
Content-Type: text/plain; charset="utf-8"

From: Owen O'Hehir <oo.hehir@gmail.com>

Arm's WSI layer adds surface & swapchain support to a Vulkan ICD that has
none, such as the PowerVR DDK on the StarFive JH7110. meta-freescale &
meta-riscv each carry a recipe of this name, which clash in a multi-BSP
setup. A common recipe here lets each BSP extend it with a bbappend.

The udev rule giving the video group access to the dma-buf heap is in its
own package & not installed by default: any member could then use up CMA
memory the display also needs (not tested).

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
---
Why OE-Core rather than a BSP layer: meta-freescale & meta-riscv each carry a recipe of
this name, & NXP's meta-imx appends to it, so a distro with more than one of these BSPs
gets clashing recipes. Khem suggested a common recipe in OE-Core with the board parts kept
in BSP bbappends [1]. The layer is maintained upstream by Arm on freedesktop.org & is needed
by any Vulkan driver without its own window system support, such as Mali & PowerVR. With
'vulkan' in the default DISTRO_FEATURES, world builds will build it. I can maintain it,
unless someone better placed would rather.

Upstream has no release tags, so the recipe follows main at a fixed SRCREV.

The one patch drops upstream's -Werror. Builds for musl, 32-bit targets & GCC 16 hit four
separate warnings-as-errors. Two are reported upstream [2][3], neither merged. A patch per
warning, & another each time a compiler or libc adds one, seemed worse than one patch that
keeps the warnings but stops them failing the build.

Once this is merged I will send a meta-riscv patch replacing its recipe with a bbappend.
That bbappend keeps the PowerVR fix (submitted as !269) until upstream merges it.
meta-freescale is copied so NXP can decide whether to do the same.

Tested: built for qemuriscv64, qemux86-64, qemuarm & qemux86 (glibc), qemux86-64 (musl),
& lib32 multilib on qemux86-64. Run on a StarFive VisionFive 2 (PowerVR BXE-4-32, vendor
6.12 kernel) with the planned meta-riscv bbappend: headless & VK_KHR_display presentation
work, including as a non-root user in the video group.

[1] https://github.com/riscv/meta-riscv/pull/737#issuecomment-6448631829
[2] https://gitlab.freedesktop.org/mesa/vulkan-wsi-layer/-/work_items/33
[3] https://gitlab.freedesktop.org/mesa/vulkan-wsi-layer/-/merge_requests/270

 meta/conf/distro/include/maintainers.inc      |  1 +
 .../0001-Do-not-build-with-Werror.patch       | 44 +++++++++++++
 .../vulkan/vulkan-wsi-layer_git.bb            | 61 +++++++++++++++++++
 3 files changed, 106 insertions(+)
 create mode 100644 meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
 create mode 100644 meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index 86074ebb5d..72f91d31b6 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -885,6 +885,7 @@ RECIPE_MAINTAINER:pn-vulkan-tools = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-vulkan-utility-libraries = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-vulkan-validation-layers = "Vincent Davis Jr <vince@underview.tech>"
 RECIPE_MAINTAINER:pn-vulkan-volk = "Unassigned <unassigned@yoctoproject.org>"
+RECIPE_MAINTAINER:pn-vulkan-wsi-layer = "Owen O'Hehir <oo.hehir@gmail.com>"
 RECIPE_MAINTAINER:pn-waffle = "Ross Burton <ross.burton@arm.com>"
 RECIPE_MAINTAINER:pn-watchdog = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-watchdog-config = "Unassigned <unassigned@yoctoproject.org>"
diff --git a/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch b/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
new file mode 100644
index 0000000000..2b567c3602
--- /dev/null
+++ b/meta/recipes-graphics/vulkan/vulkan-wsi-layer/0001-Do-not-build-with-Werror.patch
@@ -0,0 +1,44 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Owen O'Hehir <oo.hehir@gmail.com>
+Date: Wed, 9 Dec 2026 16:08:43 +0000
+Subject: [PATCH] Do not build with -Werror
+
+Upstream adds -Werror to the C & C++ flags, so any new warning fails the
+build. OE builds with many compiler versions, C libraries & target
+architectures, & has already hit four such failures: a GCC 16 macro
+redefinition, a maybe-uninitialized stride, a size_t conversion on
+32-bit targets & the ioctl request type on musl. Keep the warnings, but
+not as errors.
+
+Upstream-Status: Inappropriate [oe-core specific]
+
+Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
+---
+ CMakeLists.txt | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b43b1ad..f332b98 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -38,7 +38,7 @@ if (NOT CLANG_TIDY STREQUAL "CLANG_TIDY-NOTFOUND")
+ endif()
+ 
+ string(APPEND CMAKE_CXX_FLAGS
+-    " -Wall -Werror -Wextra"
++    " -Wall -Wextra"
+     " -Wshadow -Wconversion"
+     " -Wdouble-promotion -Wnon-virtual-dtor -Wdelete-non-virtual-dtor"
+     " -Wcast-qual -Wmissing-format-attribute"
+@@ -46,7 +46,7 @@ string(APPEND CMAKE_CXX_FLAGS
+ )
+ 
+ string(APPEND CMAKE_C_FLAGS
+-    " -Wall -Werror -Wextra"
++    " -Wall -Wextra"
+     " -Wshadow -Wconversion"
+     " -Wstrict-prototypes"
+     " -fPIC"
+-- 
+2.43.0
+
diff --git a/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb b/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb
new file mode 100644
index 0000000000..81e61d83b4
--- /dev/null
+++ b/meta/recipes-graphics/vulkan/vulkan-wsi-layer_git.bb
@@ -0,0 +1,61 @@
+SUMMARY = "Vulkan layer implementing window system integration on top of a Vulkan ICD"
+DESCRIPTION = "Implicit Vulkan layer that provides VK_KHR_surface, VK_KHR_swapchain, \
+               VK_KHR_wayland_surface, VK_EXT_headless_surface & VK_KHR_display for ICDs that \
+               do not implement window system integration themselves."
+HOMEPAGE = "https://gitlab.freedesktop.org/mesa/vulkan-wsi-layer"
+BUGTRACKER = "https://gitlab.freedesktop.org/mesa/vulkan-wsi-layer/-/issues"
+SECTION = "graphics"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=c2e771b72d60a13d2de384cb49055d00"
+
+DEPENDS = "libdrm vulkan-headers vulkan-loader"
+
+PV = "0+git"
+
+SRC_URI = "git://gitlab.freedesktop.org/mesa/vulkan-wsi-layer.git;protocol=https;branch=main \
+           file://0001-Do-not-build-with-Werror.patch \
+           "
+SRCREV = "56e7a91f04f4e922a7869119b256770a07524518"
+
+UPSTREAM_CHECK_COMMITS = "1"
+
+inherit cmake pkgconfig features_check
+
+REQUIRED_DISTRO_FEATURES = "vulkan"
+
+# Name of the dma-buf heap under /dev/dma_heap that swapchain images come from
+# Since Linux 6.17 the CMA heap is named default_cma_region; older kernels use "linux,cma" or "reserved"
+WSI_LAYER_HEAP ?= "default_cma_region"
+
+PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'wayland', d)} display"
+PACKAGECONFIG[wayland] = "-DBUILD_WSI_WAYLAND=ON,-DBUILD_WSI_WAYLAND=OFF,wayland wayland-native wayland-protocols"
+PACKAGECONFIG[display] = "-DBUILD_WSI_DISPLAY=ON,-DBUILD_WSI_DISPLAY=OFF"
+
+EXTRA_OECMAKE = "-DSELECT_EXTERNAL_ALLOCATOR=dma_buf_heaps \
+                 -DWSIALLOC_MEMORY_HEAP_NAME=${WSI_LAYER_HEAP} \
+                 -DKERNEL_HEADER_DIR=${STAGING_INCDIR} \
+                 "
+
+do_install() {
+    install -d ${D}${libdir} ${D}${datadir}/vulkan/implicit_layer.d
+    install -m 0755 ${B}/libVkLayer_window_system_integration.so ${D}${libdir}
+    # A bare library name, so each multilib variant loads its own
+    # library & multilib images get no conflicting manifests
+    sed -e 's|"library_path": "./|"library_path": "|' \
+        ${B}/VkLayer_window_system_integration.json \
+        > ${D}${datadir}/vulkan/implicit_layer.d/VkLayer_window_system_integration.json
+    # Only root can open the dma-buf heap by default
+    # Give the video group access, as it has to /dev/dri/card*
+    install -d ${D}${nonarch_base_libdir}/udev/rules.d
+    echo 'SUBSYSTEM=="dma_heap", KERNEL=="${WSI_LAYER_HEAP}", GROUP="video", MODE="0660"' \
+        > ${D}${nonarch_base_libdir}/udev/rules.d/60-vulkan-wsi-layer-dma-heap.rules
+}
+
+# Kept out of the main package: any member of the video group could use up
+# CMA memory the display also needs
+PACKAGES =+ "${PN}-udev-rules"
+
+FILES:${PN} += "${libdir}/libVkLayer_window_system_integration.so ${datadir}/vulkan"
+FILES:${PN}-udev-rules += "${nonarch_base_libdir}/udev/rules.d"
+
+FILES_SOLIBSDEV = ""
-- 
2.43.0

