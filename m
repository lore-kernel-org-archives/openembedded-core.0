Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2187.1796328382578523822
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 12:06:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=ENvD0+lj;
 spf=pass (domain: baylibre.com, ip: 209.85.128.43, mailfrom: ddrake@baylibre.com)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso11712825e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 12:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796328381; x=1796933181; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ii67D5s8m+Mg8FLhROK6ClEcabJuWjEC6TDADQc6lkA=;
        b=ENvD0+ljCRv7vobRKIwLYEFV/qlk+MqXo0XL4NUX1mZXTfY2qvOLZjXppWMB2OddIM
         F0m0RRQU45jP132O4mWHhUbrvglfjbMBYmrp9h82ee773hwjv1YQZ6BDdJAx02D9Zasc
         KlT9zQL98oxTPLSoju1O7WTHhud8jZ1F/5rQHc3c+cKdUGb/QCDI8ERvdWZXwdy4O9iB
         nvs/TeSpvzNVu8Q50xlKclcqva9og24IRlKWK4ShC698KX7uHICOscRDLBTSdmMhivUT
         7u82o3mxcZMHTbKFcsWu55AiO5uiVck1JmoH0UiEBhvojNzG26LMY5ECvOQ8Gd+VsoY0
         eqrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328381; x=1796933181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ii67D5s8m+Mg8FLhROK6ClEcabJuWjEC6TDADQc6lkA=;
        b=QgfiaMSOZtCQE8xcEDhyHc1oAjIJ5OeJMJx7s0s2B4gFSRBbhjDWkNNkdssUuSGwo+
         xp8uWCWqfQrJNgfcQlGhavy8e3rjLqFW1CQFKd0V4bmhsNtTQ/f/YjKMLoyqPxaiTvXP
         /47slt2FENURW1GBEtZ5ZZDgpRwhTSUq8kH8gQicPUAoFN5kkUEanrQgvpEmYupHphoA
         SrFYehkV+S9SbuGxTn0xxNS0PTuuZUws0N2nMQ7eO1n0FCjoMPTsWTmgju9Eecex/adA
         PYOe47+bCcFkhWFWz8F89hJ3b/+j1+AiH8E7mbEKERCfdorp/5lbu3tX8bkcqarMXsi0
         bWMg==
X-Gm-Message-State: APuU4Z+N6jjcaZXnj8cEeI03CNjP78iav8vNeD0vqJBPq4zSpF9gABXL
	iIeBlhKw5cekvvOxZJYFTj0C5CJer9XAEXcwpJaMPsphuqzLOYAWhbQNJtkyYfmpNR49JfCajD7
	T8yDfWg8=
X-Gm-Gg: AZFdTZf/dXqlsCxj4jL8pmlH1S3aJcOezagrYEfL8piBxpF/pLTpyHoNo+0zNkFS7t7
	+nOckeceS+6Ibi2r/9XwQQvRx3B+3z+W+jHIpc3Bcp7VRUnnH/qf7Acq6qiVvLdr5wmQV65IvSn
	Yt+k1Qx38Y20f2k8igytBPgkYJ7uLM60xRanbr1k+EOoqVJyLTR7TVOI5NmBqvf6e63wapDcHX+
	200e87X+0bWVvY81Gq5mB6Q9dOqTs036Can6TkbQldc/IezYCTYrF3pyLbaeCFVZMMrXUwfWq11
	gQiwxoOztq4Lpe7et2UQxQeapIXTC9hot9FTw3C/FqXMfbd5wkdCdU74HoggsVgPmUtDTLLACuM
	viHoKBDQ+RSca4fdXgg2o7oXrVSs0UDpUFyAUjC+i9FQzTs1bmUOXK6zqllyCYXkmgT393MI3E6
	Ae79m0LbfZy7C+vx+jodMfW/vxu9NOlVgvWCaUmzWUm6pNLLiwEWM00SRyNG30ebl7mgal13joT
	QwkDp367j/m49b9m6dz/U8qxUpJOO9jA7rY2BtRF8GMfoWucbg3Oys7NfR3PpHV1k8jg8TbnZEQ
	9loqNU66/ZVk8CHpk65SLh032P5CKf+ePr9tGFVP65bkX1vl8i9qmuY97vN0spqtlwFdmxy/oRe
	8BGE=
X-Received: by 2002:a05:600c:5397:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bbe19647f2mr59078805e9.1.1796328380689;
        Thu, 03 Dec 2026 12:06:20 -0800 (PST)
Return-Path: <ddrake@baylibre.com>
Received: from numbers.tailscale.baylibre.com ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm89535215e9.15.2026.12.03.12.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:06:20 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
To: openembedded-core@lists.openembedded.org
Cc: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>,
	Ross Burton <ross.burton@arm.com>,
	Daniel Drake <ddrake@baylibre.com>
Subject: [PATCH v2] mesa,mesa-tools-native: upgrade 26.2.4 -> 26.3.1
Date: Thu,  3 Dec 2026 20:05:28 +0000
Message-ID: <20261203200616.271000-1-ddrake@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 20:06:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251915
Content-Type: text/plain; charset="utf-8"

Release notes:
https://docs.mesa3d.org/relnotes/26.3.0.html
https://docs.mesa3d.org/relnotes/26.3.1.html

The Venus (virtio) Vulkan driver now requires venus-protocol 1.1.3
instead of carrying the protocol headers in-tree.

Removed patches, included in 26.3:
* 0001-addrlib-avoid-builtin_cpu_supports-for-avx2-detecti.patch
  (part of 265a2d4f0f8 "amd: import addrlib v10.9")
* 0001-gallivm-adapt-for-JITLink-in-LLVM-23.patch
  (aac5108bbfa "gallivm: adapt for JITLink in LLVM 23")

Removed patches, no longer needed:
* 0001-src-intel-compiler-jay-jay_ir.h-do-not-used-typed-en.patch
  The jay_predication typed enum is gone and the upstream code now
  compiles fine with gcc 12.

Tested-by: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 ...uiltin_cpu_supports-for-avx2-detecti.patch | 55 -------------------
 ...gallivm-adapt-for-JITLink-in-LLVM-23.patch | 51 -----------------
 ...er-jay-jay_ir.h-do-not-used-typed-en.patch | 36 ------------
 meta/recipes-graphics/mesa/mesa.inc           | 12 ++--
 4  files changed, 6 insertions(+), 148 deletions(-)
 delete mode 100644 meta/recipes-graphics/mesa/files/0001-addrlib-avoid-builtin_cpu_supports-for-avx2-detecti.patch
 delete mode 100644 meta/recipes-graphics/mesa/files/0001-gallivm-adapt-for-JITLink-in-LLVM-23.patch
 delete mode 100644 meta/recipes-graphics/mesa/files/0001-src-intel-compiler-jay-jay_ir.h-do-not-used-typed-en.patch

v2: use += instead of :append (Ross); retitle as mesa,mesa-tools-native (Venky)

diff --git a/meta/recipes-graphics/mesa/files/0001-addrlib-avoid-builtin_cpu_supports-for-avx2-detecti.patch b/meta/recipes-graphics/mesa/files/0001-addrlib-avoid-builtin_cpu_supports-for-avx2-detecti.patch
deleted file mode 100644
index 2b30c1b5c7..0000000000
--- a/meta/recipes-graphics/mesa/files/0001-addrlib-avoid-builtin_cpu_supports-for-avx2-detecti.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From b00409956cd1a58f1c676de9cbfd2c688ca3fc9f Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Thu, 13 Aug 2026 00:00:00 +0000
-Subject: [PATCH] addrlib: avoid __builtin_cpu_supports for avx2 detection
-
-__builtin_cpu_supports("avx2") lowers to a PC-relative reference to the
-libgcc/compiler-rt __cpu_model global. With clang+lld, linking that
-reference into a shared library fails because __cpu_model is treated as
-preemptible there:
-
-  relocation R_X86_64_PC32 cannot be used against symbol '__cpu_model';
-  recompile with -fPIC
-
-Check CPUID directly instead, which avoids the __cpu_model reference
-entirely and works with both GCC and Clang.
-
-Upstream-Status: Submitted [https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43820]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- src/amd/addrlib/src/core/addrswizzlersimd.h | 15 ++++++++++++++-
- 1 file changed, 14 insertions(+), 1 deletion(-)
-
-diff --git a/src/amd/addrlib/src/core/addrswizzlersimd.h b/src/amd/addrlib/src/core/addrswizzlersimd.h
-index fd53e40..ce30204 100644
---- a/src/amd/addrlib/src/core/addrswizzlersimd.h
-+++ b/src/amd/addrlib/src/core/addrswizzlersimd.h
-@@ -57,6 +57,8 @@
- #if ADDR_HAS_AVX2
- #if _MSC_VER
- #include <Windows.h>
-+#else
-+#include <cpuid.h>
- #endif
- #include <immintrin.h>
- 
-@@ -85,7 +87,18 @@ static inline bool CpuSupportsAvx2() {
- #if _MSC_VER
-     return IsProcessorFeaturePresent(PF_AVX2_INSTRUCTIONS_AVAILABLE);
- #elif defined(__GNUC__)
--    return __builtin_cpu_supports("avx2");
-+    // __builtin_cpu_supports() lowers to a PC-relative reference to the
-+    // libgcc/compiler-rt __cpu_model global, which some clang+lld
-+    // configurations reject when linking into a shared library (the
-+    // symbol is treated as preemptible: "relocation R_X86_64_PC32 cannot
-+    // be used against symbol '__cpu_model'"). Check CPUID directly instead.
-+    unsigned int eax, ebx, ecx, edx;
-+    if (__get_cpuid_max(0, nullptr) < 7)
-+    {
-+        return false;
-+    }
-+    __cpuid_count(7, 0, eax, ebx, ecx, edx);
-+    return (ebx & bit_AVX2) != 0;
- #else
- #error "What platform is this?"
- #endif
diff --git a/meta/recipes-graphics/mesa/files/0001-gallivm-adapt-for-JITLink-in-LLVM-23.patch b/meta/recipes-graphics/mesa/files/0001-gallivm-adapt-for-JITLink-in-LLVM-23.patch
deleted file mode 100644
index 756b68a898..0000000000
--- a/meta/recipes-graphics/mesa/files/0001-gallivm-adapt-for-JITLink-in-LLVM-23.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-From cda383625f5d1fd06657fb998b7d1370a7fabd8f Mon Sep 17 00:00:00 2001
-Message-ID: <cda383625f5d1fd06657fb998b7d1370a7fabd8f.1791114851.git.marcel@ziswiler.com>
-From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
-Date: Wed, 30 Sep 2026 14:10:14 +0800
-Subject: [PATCH] gallivm: adapt for JITLink in LLVM 23
-
-In LLVM 23, the ObjectLinkingLayerCreator callback now takes an
-additional memory manager argument.
-
-Adapt for this API change.
-
-This argument eliminates the need to create a InProcessMemoryManager
-by ourselves so a dedicated implementation is added.
-
-Closes: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16325
-Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
-
-Upstream-Status: Submitted [https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16325]
----
- src/gallium/auxiliary/gallivm/lp_bld_init_orc.cpp | 8 ++++++++
- 1 file changed, 8 insertions(+)
-
-diff --git a/src/gallium/auxiliary/gallivm/lp_bld_init_orc.cpp b/src/gallium/auxiliary/gallivm/lp_bld_init_orc.cpp
-index 09d56e543ee..bc9d7837ecd 100644
---- a/src/gallium/auxiliary/gallivm/lp_bld_init_orc.cpp
-+++ b/src/gallium/auxiliary/gallivm/lp_bld_init_orc.cpp
-@@ -346,6 +346,13 @@ LPJit::LPJit() :jit_dylib_count(0) {
-          .setJITTargetMachineBuilder(std::move(JTMB))
- #ifdef USE_JITLINK
-          .setObjectLinkingLayerCreator(
-+#if LLVM_VERSION_MAJOR >= 23
-+            /* LLVM 23 added a JITLinkMemoryManager argument, use it as our
-+             * JITLinkMemoryManager. */
-+            [&](ExecutionSession &ES, llvm::jitlink::JITLinkMemoryManager &MM) {
-+               return std::make_unique<ObjectLinkingLayer>(ES, MM);
-+            })
-+#else
- #if LLVM_VERSION_MAJOR >= 21
-             /* LLVM 21 removed the Triple argument */
-             [&](ExecutionSession &ES) {
-@@ -355,6 +362,7 @@ LPJit::LPJit() :jit_dylib_count(0) {
-                return std::make_unique<ObjectLinkingLayer>(
-                   ES, ExitOnErr(llvm::jitlink::InProcessMemoryManager::Create()));
-             })
-+#endif
- #else
- #if LLVM_USE_INTEL_JITEVENTS
-          .RegisterJITEventListener(
--- 
-2.52.0
-
diff --git a/meta/recipes-graphics/mesa/files/0001-src-intel-compiler-jay-jay_ir.h-do-not-used-typed-en.patch b/meta/recipes-graphics/mesa/files/0001-src-intel-compiler-jay-jay_ir.h-do-not-used-typed-en.patch
deleted file mode 100644
index b923c4c1fb..0000000000
--- a/meta/recipes-graphics/mesa/files/0001-src-intel-compiler-jay-jay_ir.h-do-not-used-typed-en.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From ccfa5a6555f6eb035ace12cba1ce3e785a47895f Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex@linutronix.de>
-Date: Sun, 14 Jun 2026 17:42:19 +0200
-Subject: [PATCH] src/intel/compiler/jay/jay_ir.h: do not used typed enum
-
-This is a C23 feature and not supported by gcc < 13, which
-many host distros still have (e.g. Debian 12).
-
-Upstream-Status: Inappropriate [yocto host distro requirements]
-Signed-off-by: Alexander Kanavin <alex@linutronix.de>
----
- src/intel/compiler/jay/jay_ir.h | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/intel/compiler/jay/jay_ir.h b/src/intel/compiler/jay/jay_ir.h
-index 3b819cb..34b8877 100644
---- a/src/intel/compiler/jay/jay_ir.h
-+++ b/src/intel/compiler/jay/jay_ir.h
-@@ -518,7 +518,7 @@ jay_type_is_any_float(enum jay_type t)
-    return jay_base_type(t) == JAY_TYPE_F || jay_base_type(t) == JAY_TYPE_BF;
- }
- 
--enum jay_predication : uint8_t {
-+enum jay_predication {
-    /** No predication. */
-    JAY_NOT_PREDICATED = 0,
- 
-@@ -592,7 +592,7 @@ typedef struct jay_inst {
-    bool decrement_dep:1;
-    uint8_t padding   :1;
- 
--   enum jay_predication predication;
-+   uint8_t predication;
-    gen_condition conditional_mod;
- 
-    jay_def cond_flag; /**< conditional flag */
diff --git a/meta/recipes-graphics/mesa/mesa.inc b/meta/recipes-graphics/mesa/mesa.inc
index 6ef725c9a7..ee12f66eb8 100644
--- a/meta/recipes-graphics/mesa/mesa.inc
+++ b/meta/recipes-graphics/mesa/mesa.inc
@@ -17,15 +17,12 @@ PE = "2"
 SRC_URI = "https://archive.mesa3d.org/mesa-${PV}.tar.xz \
            file://0001-meson-misdetects-64bit-atomics-on-mips-clang.patch \
            file://0001-freedreno-don-t-encode-build-path-into-binaries.patch \
-           file://0001-src-intel-compiler-jay-jay_ir.h-do-not-used-typed-en.patch \
            file://0001-src-util-u_math.c-do-not-use-arm-fpu-instructions-if.patch \
-           file://0001-addrlib-avoid-builtin_cpu_supports-for-avx2-detecti.patch \
-           file://0001-gallivm-adapt-for-JITLink-in-LLVM-23.patch \
            file://0001-meson-check-TLSDESC-support-with-a-shared-library.patch \
            "
 
-SRC_URI[sha256sum] = "bce5f7fbebb934373b86c999a064d52fb5065878dc57f287f95346648ec832e9"
-PV = "26.2.4"
+SRC_URI[sha256sum] = "4e4e438eac7b840a9383988cbb7c08dad8041da544b9319fc26d319fa7348961"
+PV = "26.3.1"
 
 UPSTREAM_CHECK_GITTAGREGEX = "mesa-(?P<pver>\d+(\.\d+)+)"
 
@@ -164,7 +161,10 @@ VULKAN_DRIVERS .= "${@bb.utils.contains('PACKAGECONFIG', 'panfrost libclc', ',pa
 VULKAN_DRIVERS .= "${@bb.utils.contains('PACKAGECONFIG', 'gallium-llvm', '${VULKAN_DRIVERS_SWRAST}', '', d)}"
 VULKAN_DRIVERS .= "${@bb.utils.contains('PACKAGECONFIG', 'virtio', '${VULKAN_DRIVERS_VIRTIO}', '', d)}"
 
-PACKAGECONFIG[vulkan] = "-Dvulkan-drivers=${@strip_comma('${VULKAN_DRIVERS}')}, -Dvulkan-drivers='',glslang-native vulkan-loader vulkan-headers libdrm"
+VULKAN_DEPS = "glslang-native vulkan-loader vulkan-headers libdrm"
+VULKAN_DEPS += "${@bb.utils.contains('PACKAGECONFIG', 'virtio', 'venus-protocol', '', d)}"
+
+PACKAGECONFIG[vulkan] = "-Dvulkan-drivers=${@strip_comma('${VULKAN_DRIVERS}')}, -Dvulkan-drivers='',${VULKAN_DEPS}"
 PACKAGECONFIG[vulkan-beta] = "-Dvulkan-beta=true,-Dvulkan-beta=false"
 
 # mesa development and testing tools support, per driver
-- 
2.56.1

