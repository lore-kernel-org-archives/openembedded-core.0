Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25668.1798673927271670004
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 15:38:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ku3zIpbb;
 spf=pass (domain: konsulko.com, ip: 209.85.221.43, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f16819c856so2612039f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798673926; x=1799278726; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oJxjcyoJH1y2AzSuvQeNBCWskOPSPsrr5/UR53hCpoo=;
        b=ku3zIpbb1h1x5/MH/i6vu3lts6ovP1QKzlAV9636lo6U0m7VcBoMPe3b+HIZwg3xAf
         pPMKYkfuGJqLqDcCpjysK0xNhCMffdZtuKIgyGg2shkbkq2SJOeduiudysdIVSbT+hOX
         4tO9sJ6Mf3QoPO7EkrPd2mLuIx63FVR2fYQuE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673926; x=1799278726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJxjcyoJH1y2AzSuvQeNBCWskOPSPsrr5/UR53hCpoo=;
        b=PX83sxVqkdkD2Gq9+TUojCIX3mZKZh4VL7AK9cBQ79re65QO+MZpvR2GvTx+UZy/ta
         WMmP6MGHyA4ivnNZx6z/t+HX9GqltbuEuNQxI9UxdnBvQgbEOOPRd4CUMSrP9FmNf2ZP
         piu9JJHzXNeVZA/uuwclMLc+kc9/paAc2XDKuEMvT1aBvntgvApvq1++hlNozNmqAHyh
         Obj6FMPjBb+oVo61IHSvZJtSjkSgl28AqhhR5tEfxP/dwFOVCfwYpsU2EisHiRwME/aC
         KBpMFQyh9eM/WlmGUcQXAI/PbYrIjEITbsJpbEMAgMdtw+FHMODAnvSVy7VS/UzUMPA9
         cWhw==
X-Gm-Message-State: AB4q+uE10M3N/6lUH1G0SIbzMhet9KS4qWkWQMRoGSONb8AB2/GIDJL4
	4jxW3htDPMI9jXqDAZFCH+G4dK+CbwMWLAFMkl37L/VAewwkn6pT1O6cCu6IPwMq3t2HbKc3cxz
	9+AXdnV0=
X-Gm-Gg: AZFdTZd6ZqfFLypuekatAbEK7xJnkJDOW2GPL5Ug24WQUuFJQn+k9V11zpgk1O1kyTN
	a9Wg5Q9UGoJrm/7sgmjtM+s0UBU7OyR8WlDsjo9vr5jrWiFc+cBsghxj4KwTDb2JKzD4ukl1nPL
	M0SUu2EVBmtse6Mym8yI8N1ttKC53D9uihh1xAnitFD8FrLIahHG+W/qQihEcuolB8MTNBNDrLv
	b5v7jqALAPIxhYSDAsW+95IeTsRx2NPIeG5TPSsn6xDHO8tOTEA64p/MU6tTKPqkM5WAC+Tq56b
	sFn6JiUqSX2eO9x3zioJRs1o5x7xHAAvUaokr4qUTR95oH5e03V7UCJouHEZ2A2rkGYKPZxV5j1
	ysNTJED4B3wuvADfMMpTc/ek5Vt4tg6NogvDKcz2yTBRV8mOH9jP3hJJ4cdnTiP1Mvuz39uiuag
	lomnD9yqYyPICJIKs7Rt1CRKwqWUmpTp2/YIvgoBTQIdrxAbVRA624HplOKIpRM8JZuQetoDuMn
	GcncK4jEnIQRiF8Q6F8PzP9Y0HI7Ng/2w4LNF8fXRAZW5Ts239wlswosPPu8MhNflDBwkDuTSVx
	KvORAxtdvH/pWJJ0gjHYG9VWYGNYWTit26zRNk7gVfL+IlzXo5/j2pFMZaz8kR0CwHywg4vhdGH
	hTymT2SG73E+NbEsBHYz9qA==
X-Received: by 2002:a5d:64c8:0:b0:4f1:6d65:c39d with SMTP id ffacd0b85a97d-4f16d65c53cmr16358072f8f.15.1798673925590;
        Wed, 30 Dec 2026 15:38:45 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan ([2001:818:c3da:6c00:a4e3:eb54:80ab:d9ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1718a4862sm12801911f8f.46.2026.12.30.15.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:38:45 -0800 (PST)
From: Filipe Pires <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Filipe Pires <filipe.pires@konsulko.com>
Subject: [PATCH] cmake.bbclass: also search the native sysroot for CMake modules
Date: Wed, 30 Dec 2026 23:38:43 +0000
Message-ID: <20261230233843.2861273-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 23:38:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253868
Content-Type: text/plain; charset="utf-8"

The generated toolchain file only adds ${STAGING_DATADIR}/cmake/Modules
to CMAKE_MODULE_PATH, which for a target recipe is the target sysroot.
CMake modules are build time helpers run by cmake-native, so a recipe
that installs them is usually a -native one, and a target recipe that
depends on it cannot include() them. Users have to add
-DCMAKE_MODULE_PATH=${STAGING_DATADIR_NATIVE}/cmake/Modules to every
recipe as a workaround.

Append the native sysroot path after the target one, so modules from
the target sysroot still take precedence. For native recipes both paths
are the same.

The native path added by commit 79dc6a23 only goes to
toolchain-native.cmake, which is used just by the clang and llvm host
tool builds, so it does not cover this.

Add a native recipe installing a module and a target recipe including
it, and an oe-selftest that configures the latter.

[YOCTO #12760]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 .../cmake-module/cmake-module-test-native.bb  | 19 +++++++++++++++++++
 .../cmake-module/cmake-module-test.bb         | 19 +++++++++++++++++++
 .../cmake-module/files/CMakeLists.txt         | 10 ++++++++++
 .../files/OETestNativeModule.cmake            |  1 +
 meta/classes-recipe/cmake.bbclass             |  3 ++-
 meta/lib/oeqa/selftest/cases/c_cpp.py         |  8 ++++++++
 6 files changed, 59 insertions(+), 1 deletion(-)
 create mode 100644 meta-selftest/recipes-test/cmake-module/cmake-module-test-native.bb
 create mode 100644 meta-selftest/recipes-test/cmake-module/cmake-module-test.bb
 create mode 100644 meta-selftest/recipes-test/cmake-module/files/CMakeLists.txt
 create mode 100644 meta-selftest/recipes-test/cmake-module/files/OETestNativeModule.cmake

diff --git a/meta-selftest/recipes-test/cmake-module/cmake-module-test-native.bb b/meta-selftest/recipes-test/cmake-module/cmake-module-test-native.bb
new file mode 100644
index 0000000000..4cd79e2c51
--- /dev/null
+++ b/meta-selftest/recipes-test/cmake-module/cmake-module-test-native.bb
@@ -0,0 +1,19 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+SUMMARY = "Native recipe providing a CMake module for cmake-module-test"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+SRC_URI = "file://OETestNativeModule.cmake"
+
+S = "${UNPACKDIR}"
+
+inherit native
+
+do_install() {
+    install -Dm 0644 ${UNPACKDIR}/OETestNativeModule.cmake ${D}${datadir}/cmake/Modules/OETestNativeModule.cmake
+}
diff --git a/meta-selftest/recipes-test/cmake-module/cmake-module-test.bb b/meta-selftest/recipes-test/cmake-module/cmake-module-test.bb
new file mode 100644
index 0000000000..671c02559f
--- /dev/null
+++ b/meta-selftest/recipes-test/cmake-module/cmake-module-test.bb
@@ -0,0 +1,19 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+SUMMARY = "Target cmake recipe using a CMake module from a native recipe"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+SRC_URI = "file://CMakeLists.txt"
+
+S = "${UNPACKDIR}"
+
+DEPENDS = "cmake-module-test-native"
+
+inherit cmake
+
+ALLOW_EMPTY:${PN} = True
diff --git a/meta-selftest/recipes-test/cmake-module/files/CMakeLists.txt b/meta-selftest/recipes-test/cmake-module/files/CMakeLists.txt
new file mode 100644
index 0000000000..19238bcf94
--- /dev/null
+++ b/meta-selftest/recipes-test/cmake-module/files/CMakeLists.txt
@@ -0,0 +1,10 @@
+cmake_minimum_required(VERSION 3.22)
+
+project(cmake-module-test LANGUAGES NONE)
+
+# Provided by cmake-module-test-native in the native sysroot
+include(OETestNativeModule)
+
+if(NOT OE_TEST_NATIVE_MODULE_FOUND)
+  message(FATAL_ERROR "OETestNativeModule was not loaded")
+endif()
diff --git a/meta-selftest/recipes-test/cmake-module/files/OETestNativeModule.cmake b/meta-selftest/recipes-test/cmake-module/files/OETestNativeModule.cmake
new file mode 100644
index 0000000000..52247a2f55
--- /dev/null
+++ b/meta-selftest/recipes-test/cmake-module/files/OETestNativeModule.cmake
@@ -0,0 +1 @@
+set(OE_TEST_NATIVE_MODULE_FOUND TRUE)
diff --git a/meta/classes-recipe/cmake.bbclass b/meta/classes-recipe/cmake.bbclass
index a1eec6b142..ea8b406f3e 100644
--- a/meta/classes-recipe/cmake.bbclass
+++ b/meta/classes-recipe/cmake.bbclass
@@ -171,8 +171,9 @@ set( CMAKE_INSTALL_RPATH ${OECMAKE_RPATH} )
 # Use RPATHs relative to build directory for reproducibility
 set( CMAKE_BUILD_RPATH_USE_ORIGIN ON )
 
-# Use our cmake modules
+# Use our cmake modules, then those installed by native dependencies
 list(APPEND CMAKE_MODULE_PATH "${STAGING_DATADIR}/cmake/Modules/")
+list(APPEND CMAKE_MODULE_PATH "${STAGING_DATADIR_NATIVE}/cmake/Modules/")
 
 # add for non /usr/lib libdir, e.g. /usr/lib64
 set( CMAKE_LIBRARY_PATH ${libdir} ${base_libdir})
diff --git a/meta/lib/oeqa/selftest/cases/c_cpp.py b/meta/lib/oeqa/selftest/cases/c_cpp.py
index 9a70ce29f5..1a8f308fec 100644
--- a/meta/lib/oeqa/selftest/cases/c_cpp.py
+++ b/meta/lib/oeqa/selftest/cases/c_cpp.py
@@ -42,6 +42,14 @@ class CMakeTests(CCppTests):
         """
         self._qemu_usermode_failing("cmake-example")
 
+    def test_cmake_native_module(self):
+        """Test that a target recipe finds CMake modules from native dependencies
+
+        cmake-module-test includes a module installed by cmake-module-test-native.
+        """
+        self.add_command_to_tearDown("bitbake -c clean cmake-module-test cmake-module-test-native")
+        bitbake("cmake-module-test -c configure")
+
 
 class MesonTests(CCppTests):
     def test_meson_qemu(self):
-- 
2.49.0

