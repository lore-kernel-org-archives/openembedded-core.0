Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77560.1797261749212362254
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=cUaRy0iA;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2260205f8f.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261748; x=1797866548; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=06qNIMGYn0GG1JDcbZBttIPJZmJyAFZugAwz1hLdp4I=;
        b=cUaRy0iAuBjZHss4HFFHFWJeqG2EfpYrxfQkXyHDme+idNL4mCprPaBjllmNhSAGLN
         Zmk+TLxMAKR5U4Jav2dJAAWealK42yNMEb+xP+ABwYMgBqYMXmLcRX/6i46X1ii55ywm
         lRBf5KhzC/sC2k+F7+wEH4nWeBG0NS7GOG6Ro=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261748; x=1797866548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=06qNIMGYn0GG1JDcbZBttIPJZmJyAFZugAwz1hLdp4I=;
        b=fbB1JfOPBCJ63xfZjLOVRCXDClHo30kan1k4/VOgnvoeWiqN2Lwmmh7QbjPOu8L9go
         CPGjEIiHxE91jMeJxxVaDIb0tpzu3JUQgmFIBOEoo4tJ09L3cgyzoGxTSo+0bJ7GEk9F
         b7LDmGxwSNQwMazsXfkZNJiMTKM+vlpfjITtLpjHwCQtNGIE0jmYlcN2yBvraOZ1u33r
         vSnihL4aHopMuljeAFPvUrzqzgSKqb2kSrzlK2kUS9QsHksBCT65QtP9Y77dD7XRlSq7
         9Hi49n8QhJYmqgVSVThseom/eJScR15XyTHiIHTzr5zD48eza4LfTaECMexoA4DXZKUx
         maLw==
X-Gm-Message-State: APuU4Z9Z7IXrksX7WUWcUzfwz+KKR3DWRZmbx5NwNQRkCEHuZMff6TTL
	B1oV+bEEfH6DawGoNkeqy6+re6Q5aRrRNCavmGoxqNKValWkvNjwQCuI1QhqIsND8JDflqXWEPy
	zg5D3Pw0=
X-Gm-Gg: AZFdTZdWsmIp8afCQwyQgtBkEBKPYeIOZ540fP8857fSwY644ocxrdYZJtY/sJHSZFO
	s5AqCjZrLcT6hnUa8vZYepQILu4x7qy1ACk8w3/jDkJDXvkXnU7H4VIKFoMm4zD+kQDlISE1SSo
	p72B2Ed5bPAmIPvdPUaFN1QPi/9YQgKKKuNVIU7VBsdD2+CTPaN3m7l9QY7Tf1TnQpQfSLYYOZQ
	J0iqQXFZnpgXO+K0lbjcPZbNVnRmA1X6n4fQc+Mr0Cx+ANBzNYqc0tGnn+Pdt9y21T+XMutecD5
	EHFCgFyq1VvmeBPL98qyGLq27gH1kwjDR65lkJnpzF6Be+YMo4mZHnZ+g+5XTQOkblY5ye2qpiM
	x2GWc1LsdDtU4/N8ZchK+i9Ml+C7ALSo/zkcdsQAZD72Xm+5UOuNFXFBNC7oPGRIm0fCsqdIdLf
	LqCkd7WAuVh1iXrgLpzrVFquh0RJPOL68fFN6cTsAtByGLqRsVLtYSvLo1r6hUb4UjzVGf6QptE
	IM1m969mEwvD717EcJIqwPzflVdwf5THlHs85AKLNwLJmHOM9IUWb1TSgOvEB1dtVhHitFEn2RA
	aA3kMyr9jRZLOAQhLnFJ7yHBsyK5y0/YHrNQjSkN/42XhVZmv227nCK4
X-Received: by 2002:a05:600c:83c7:b0:4bc:355e:a1e7 with SMTP id 5b1f17b1804b1-4bc36818cebmr115079245e9.4.1797261746781;
        Mon, 14 Dec 2026 07:22:26 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.25
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:25 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 22/26] classes/recipes/scripts: Use booleans for noexec/nostamp/network/fakeroot
Date: Mon, 14 Dec 2026 15:21:53 +0000
Message-ID: <20261214152157.592491-22-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252835
Content-Type: text/plain; charset="utf-8"

BitBake now reads these task flags with getBoolFlag(), so switch to
boolean values and access get getBoolFlag.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-selftest/classes/localpkgfeed.bbclass       |  2 +-
 meta-selftest/recipes-test/delay/delay.bb        |  2 +-
 .../pseudo-pyc-test/pseudo-pyc-test.bb           |  4 ++--
 meta/classes-global/base.bbclass                 | 16 ++++++++--------
 meta/classes-global/devshell.bbclass             | 14 +++++++-------
 meta/classes-global/insane.bbclass               |  2 +-
 meta/classes-global/package_deb.bbclass          |  2 +-
 meta/classes-global/package_ipk.bbclass          |  2 +-
 meta/classes-global/package_rpm.bbclass          |  2 +-
 meta/classes-global/sstate.bbclass               |  4 ++--
 meta/classes-global/utility-tasks.bbclass        |  8 ++++----
 meta/classes-global/yocto-check-layer.bbclass    |  2 +-
 meta/classes-recipe/bin_package.bbclass          |  4 ++--
 .../cargo-update-recipe-crates.bbclass           |  2 +-
 meta/classes-recipe/cml1.bbclass                 |  8 ++++----
 .../classes-recipe/go-mod-update-modules.bbclass |  4 ++--
 meta/classes-recipe/image.bbclass                | 16 ++++++++--------
 meta/classes-recipe/kernel-fit-image.bbclass     |  2 +-
 meta/classes-recipe/kernelsrc.bbclass            |  2 +-
 .../npm-update-dependencies.bbclass              |  2 +-
 meta/classes-recipe/populate_sdk_ext.bbclass     |  2 +-
 meta/classes-recipe/ptest-perl.bbclass           |  2 +-
 meta/classes-recipe/ptest.bbclass                |  2 +-
 meta/classes-recipe/testexport.bbclass           |  2 +-
 meta/classes-recipe/testimage.bbclass            |  4 ++--
 meta/classes-recipe/testsdk.bbclass              |  8 ++++----
 meta/classes/archiver.bbclass                    |  2 +-
 meta/classes/ccache.bbclass                      |  2 +-
 meta/classes/ccmake.bbclass                      |  4 ++--
 meta/classes/create-spdx-3.0.bbclass             |  2 +-
 meta/classes/externalsrc.bbclass                 |  2 +-
 meta/classes/recipe_sanity.bbclass               |  4 ++--
 meta/classes/rm_work.bbclass                     |  4 ++--
 meta/lib/oe/spdx_common.py                       |  4 +---
 meta/lib/oeqa/selftest/cases/bblock.py           |  2 +-
 meta/recipes-core/glibc/glibc-collateral.inc     |  4 ++--
 meta/recipes-core/glibc/glibc-testsuite_2.44.bb  |  4 ++--
 .../images/build-appliance-image_15.0.0.bb       |  2 +-
 meta/recipes-core/images/core-image-ptest-all.bb |  2 +-
 .../initscripts/init-system-helpers_1.69.bb      |  4 ++--
 meta/recipes-core/meta/build-sysroots.bb         |  4 ++--
 meta/recipes-core/meta/meta-extsdk-toolchain.bb  |  2 +-
 meta/recipes-core/meta/meta-world-pkgdata.bb     |  2 +-
 meta/recipes-core/meta/package-index.bb          |  2 +-
 meta/recipes-core/musl/bsd-headers.bb            |  4 ++--
 meta/recipes-core/musl/libssp-nonshared.bb       |  2 +-
 meta/recipes-core/musl/musl-legacy-error.bb      |  4 ++--
 meta/recipes-core/os-release/os-release.bb       |  8 ++++----
 .../binutils/binutils-testsuite_2.47.bb          |  2 +-
 meta/recipes-devtools/clang/common-source.inc    |  2 +-
 meta/recipes-devtools/gcc/gcc-cross.inc          | 10 +++++-----
 meta/recipes-devtools/gcc/gcc-runtime.inc        |  4 ++--
 meta/recipes-devtools/gcc/gcc-shared-source.inc  |  2 +-
 .../gnu-config/gnu-config_git.bb                 |  2 +-
 meta/recipes-devtools/go/go-cross-canadian.inc   |  2 +-
 meta/recipes-devtools/go/go-cross.inc            |  2 +-
 meta/recipes-devtools/go/go-crosssdk.inc         |  2 +-
 meta/recipes-devtools/go/go-target.inc           |  2 +-
 meta/recipes-devtools/ninja/ninja_1.13.2.bb      |  2 +-
 meta/recipes-devtools/rust/common-source.inc     |  2 +-
 .../recipes-devtools/rust/rust-source_1.100.1.bb |  2 +-
 .../recipes-extended/man-pages/man-pages_6.20.bb |  4 ++--
 .../cryptodev/cryptodev-linux_1.14.bb            |  2 +-
 .../kernel-signing-keys-native.bb                | 10 +++++-----
 .../linux-libc-headers/linux-libc-headers.inc    |  4 ++--
 meta/recipes-kernel/linux/kernel-devsrc.bb       |  4 ++--
 meta/recipes-support/hwdata/hwdata_0.414.bb      |  2 +-
 .../libjitterentropy/libjitterentropy_3.7.0.bb   |  2 +-
 scripts/lib/devtool/standard.py                  |  6 +++---
 scripts/lib/devtool/utilcmds.py                  |  2 +-
 70 files changed, 130 insertions(+), 132 deletions(-)

diff --git a/meta-selftest/classes/localpkgfeed.bbclass b/meta-selftest/classes/localpkgfeed.bbclass
index b796375e55c..f3413fdf7d8 100644
--- a/meta-selftest/classes/localpkgfeed.bbclass
+++ b/meta-selftest/classes/localpkgfeed.bbclass
@@ -5,7 +5,7 @@ LOCALPKGFEED_DIR = "${WORKDIR}/localpkgfeed"
 
 addtask localpkgfeed after do_build
 do_localpkgfeed[cleandirs] = "${LOCALPKGFEED_DIR}"
-do_localpkgfeed[nostamp] = "1"
+do_localpkgfeed[nostamp] = True
 
 def get_packaging_class(d):
     package_class = d.getVar("PACKAGE_CLASSES").split()[0]
diff --git a/meta-selftest/recipes-test/delay/delay.bb b/meta-selftest/recipes-test/delay/delay.bb
index f92d3d99e28..3164303df11 100644
--- a/meta-selftest/recipes-test/delay/delay.bb
+++ b/meta-selftest/recipes-test/delay/delay.bb
@@ -8,5 +8,5 @@ EXCLUDE_FROM_WORLD = "1"
 do_delay() {
 	sleep 5
 }
-do_delay[nostamp] = "1"
+do_delay[nostamp] = True
 addtask delay
\ No newline at end of file
diff --git a/meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb b/meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb
index f6b31b63cd8..7020ae9ad61 100644
--- a/meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb
+++ b/meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb
@@ -35,7 +35,7 @@ addtask tinfoil_shell after do_tinfoil_dep
 do_tinfoil_shell_fakeroot() {
     write_tinfoil_shell_marker shell-fakeroot
 }
-do_tinfoil_shell_fakeroot[fakeroot] = "1"
+do_tinfoil_shell_fakeroot[fakeroot] = True
 do_tinfoil_shell_fakeroot[depends] += "virtual/fakeroot-native:do_populate_sysroot"
 addtask tinfoil_shell_fakeroot after do_tinfoil_dep
 
@@ -55,6 +55,6 @@ addtask tinfoil_python after do_tinfoil_dep
 python do_tinfoil_python_fakeroot() {
     write_tinfoil_marker(d, 'python-fakeroot')
 }
-do_tinfoil_python_fakeroot[fakeroot] = "1"
+do_tinfoil_python_fakeroot[fakeroot] = True
 do_tinfoil_python_fakeroot[depends] += "virtual/fakeroot-native:do_populate_sysroot"
 addtask tinfoil_python_fakeroot after do_tinfoil_dep
diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index 4d0e5c0ad43..6b003144f57 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -167,7 +167,7 @@ do_fetch[dirs] = "${DL_DIR}"
 do_fetch[file-checksums] = "${@bb.fetch.get_checksum_file_list(d)}"
 do_fetch[file-checksums] += " ${@get_lic_checksum_file_list(d)}"
 do_fetch[prefuncs] += "fetcher_hashes_dummyfunc"
-do_fetch[network] = "1"
+do_fetch[network] = True
 do_fetch[umask] = "${OE_SHARED_UMASK}"
 python base_do_fetch() {
 
@@ -441,7 +441,7 @@ base_do_install() {
 }
 
 addtask build after do_populate_sysroot
-do_build[noexec] = "1"
+do_build[noexec] = True
 do_build[recrdeptask] += "do_deploy"
 do_build () {
 	:
@@ -597,12 +597,12 @@ python () {
     if not bb.data.inherits_class('native', d) and not bb.data.inherits_class('cross', d):
         d.appendVarFlag('do_prepare_recipe_sysroot', 'depends', ' virtual/fakeroot-native:do_populate_sysroot')
         d.appendVarFlag('do_install', 'depends', ' virtual/fakeroot-native:do_populate_sysroot')
-        d.setVarFlag('do_install', 'fakeroot', '1')
+        d.setVarFlag('do_install', 'fakeroot', True)
         d.appendVarFlag('do_package', 'depends', ' virtual/fakeroot-native:do_populate_sysroot')
-        d.setVarFlag('do_package', 'fakeroot', '1')
-        d.setVarFlag('do_package_setscene', 'fakeroot', '1')
+        d.setVarFlag('do_package', 'fakeroot', True)
+        d.setVarFlag('do_package_setscene', 'fakeroot', True)
         d.appendVarFlag('do_package_setscene', 'depends', ' virtual/fakeroot-native:do_populate_sysroot')
-        d.setVarFlag('do_devshell', 'fakeroot', '1')
+        d.setVarFlag('do_devshell', 'fakeroot', True)
         d.appendVarFlag('do_devshell', 'depends', ' virtual/fakeroot-native:do_populate_sysroot')
 
     need_machine = d.getVar('COMPATIBLE_MACHINE')
@@ -782,7 +782,7 @@ python do_cleansstate() {
         sstate_clean_cachefiles(d)
 }
 addtask cleanall after do_cleansstate
-do_cleansstate[nostamp] = "1"
+do_cleansstate[nostamp] = True
 
 python do_cleanall() {
     src_uri = (d.getVar('SRC_URI') or "").split()
@@ -795,7 +795,7 @@ python do_cleanall() {
     except bb.fetch.BBFetchException as e:
         bb.fatal(str(e))
 }
-do_cleanall[nostamp] = "1"
+do_cleanall[nostamp] = True
 
 
 EXPORT_FUNCTIONS do_fetch do_unpack do_configure do_compile do_install
diff --git a/meta/classes-global/devshell.bbclass b/meta/classes-global/devshell.bbclass
index 1c9eb25696d..f5590d4e852 100644
--- a/meta/classes-global/devshell.bbclass
+++ b/meta/classes-global/devshell.bbclass
@@ -9,7 +9,7 @@ inherit terminal
 DEVSHELL = "${SHELL}"
 
 python do_devshell () {
-    if d.getVarFlag("do_devshell", "manualfakeroot"):
+    if d.getBoolFlag("do_devshell", "manualfakeroot"):
        d.prependVar("DEVSHELL", "pseudo ")
        fakeenv = d.getVar("FAKEROOTENV").split()
        for f in fakeenv:
@@ -26,18 +26,18 @@ addtask devshell after do_patch do_prepare_recipe_sysroot
 # The directory that the terminal starts in
 DEVSHELL_STARTDIR ?= "${S}"
 do_devshell[dirs] = "${DEVSHELL_STARTDIR}"
-do_devshell[nostamp] = "1"
-do_devshell[network] = "1"
+do_devshell[nostamp] = True
+do_devshell[network] = True
 
 # devshell and fakeroot/pseudo need careful handling since only the final
 # command should run under fakeroot emulation, any X connection should
 # be done as the normal user. We therfore carefully construct the envionment
 # manually
 python () {
-    if d.getVarFlag("do_devshell", "fakeroot"):
+    if d.getBoolFlag("do_devshell", "fakeroot"):
        # We need to signal our code that we want fakeroot however we
        # can't manipulate the environment and variables here yet (see YOCTO #4795)
-       d.setVarFlag("do_devshell", "manualfakeroot", "1")
+       d.setVarFlag("do_devshell", "manualfakeroot", True)
        d.delVarFlag("do_devshell", "fakeroot")
 }
 
@@ -160,5 +160,5 @@ python do_pydevshell() {
 }
 addtask pydevshell after do_patch
 
-do_pydevshell[nostamp] = "1"
-do_pydevshell[network] = "1"
+do_pydevshell[nostamp] = True
+do_pydevshell[network] = True
diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insane.bbclass
index fc349083c47..f4dcf2f5413 100644
--- a/meta/classes-global/insane.bbclass
+++ b/meta/classes-global/insane.bbclass
@@ -1596,7 +1596,7 @@ python () {
                 issues.append(var)
 
         if bb.utils.contains('ERROR_QA', 'host-user-contaminated', True, False, d) or bb.utils.contains('WARN_QA', 'host-user-contaminated', True, False, d):
-            d.setVarFlag('do_package_qa', 'fakeroot', '1')
+            d.setVarFlag('do_package_qa', 'fakeroot', True)
             d.appendVarFlag('do_package_qa', 'depends', ' virtual/fakeroot-native:do_populate_sysroot')
     else:
         d.setVarFlag('do_package_qa', 'rdeptask', '')
diff --git a/meta/classes-global/package_deb.bbclass b/meta/classes-global/package_deb.bbclass
index 38c9d16c503..74cc33189d0 100644
--- a/meta/classes-global/package_deb.bbclass
+++ b/meta/classes-global/package_deb.bbclass
@@ -311,7 +311,7 @@ python () {
     if d.getVar('PACKAGES') != '':
         deps = ' dpkg-native:do_populate_sysroot virtual/fakeroot-native:do_populate_sysroot'
         d.appendVarFlag('do_package_write_deb', 'depends', deps)
-        d.setVarFlag('do_package_write_deb', 'fakeroot', "1")
+        d.setVarFlag('do_package_write_deb', 'fakeroot', True)
 
         # Needed to ensure PKG_xxx renaming of dependency packages works
         d.setVarFlag('do_package_write_deb', 'deptask', "do_packagedata")
diff --git a/meta/classes-global/package_ipk.bbclass b/meta/classes-global/package_ipk.bbclass
index 3e72c4c4941..0fc678b17d1 100644
--- a/meta/classes-global/package_ipk.bbclass
+++ b/meta/classes-global/package_ipk.bbclass
@@ -279,7 +279,7 @@ python () {
     if d.getVar('PACKAGES') != '':
         deps = ' opkg-utils-native:do_populate_sysroot virtual/fakeroot-native:do_populate_sysroot zstd-native:do_populate_sysroot'
         d.appendVarFlag('do_package_write_ipk', 'depends', deps)
-        d.setVarFlag('do_package_write_ipk', 'fakeroot', "1")
+        d.setVarFlag('do_package_write_ipk', 'fakeroot', True)
 
         # Needed to ensure PKG_xxx renaming of dependency packages works
         d.setVarFlag('do_package_write_ipk', 'deptask', "do_packagedata")
diff --git a/meta/classes-global/package_rpm.bbclass b/meta/classes-global/package_rpm.bbclass
index ad249511742..c3ee66b28c6 100644
--- a/meta/classes-global/package_rpm.bbclass
+++ b/meta/classes-global/package_rpm.bbclass
@@ -636,7 +636,7 @@ python () {
     if d.getVar('PACKAGES') != '':
         deps = ' rpm-native:do_populate_sysroot virtual/fakeroot-native:do_populate_sysroot'
         d.appendVarFlag('do_package_write_rpm', 'depends', deps)
-        d.setVarFlag('do_package_write_rpm', 'fakeroot', '1')
+        d.setVarFlag('do_package_write_rpm', 'fakeroot', True)
 
         # Needed to ensure PKG_xxx renaming of dependency packages works
         d.setVarFlag('do_package_write_rpm', 'deptask', "do_packagedata")
diff --git a/meta/classes-global/sstate.bbclass b/meta/classes-global/sstate.bbclass
index 4d9549f71ce..ae490b0e8a3 100644
--- a/meta/classes-global/sstate.bbclass
+++ b/meta/classes-global/sstate.bbclass
@@ -155,8 +155,8 @@ python () {
         postfuncs = (d.getVarFlag(task, 'postfuncs') or "").split()
         newpostfuncs = [p for p in postfuncs if "buildhistory" not in p] + ["sstate_task_postfunc"] + [p for p in postfuncs if "buildhistory" in p]
         d.setVarFlag(task, 'postfuncs', " ".join(newpostfuncs))
-        d.setVarFlag(task, 'network', '1')
-        d.setVarFlag(task + "_setscene", 'network', '1')
+        d.setVarFlag(task, 'network', True)
+        d.setVarFlag(task + "_setscene", 'network', True)
 }
 
 def sstate_init(task, d):
diff --git a/meta/classes-global/utility-tasks.bbclass b/meta/classes-global/utility-tasks.bbclass
index a6adc38aa10..271279aa4a5 100644
--- a/meta/classes-global/utility-tasks.bbclass
+++ b/meta/classes-global/utility-tasks.bbclass
@@ -5,7 +5,7 @@
 #
 
 addtask listtasks
-do_listtasks[nostamp] = "1"
+do_listtasks[nostamp] = True
 python do_listtasks() {
     taskdescs = {}
     maxlen = 0
@@ -26,7 +26,7 @@ CLEANFUNCS ?= ""
 
 T:task-clean = "${LOG_DIR}/cleanlogs/${PN}"
 addtask clean
-do_clean[nostamp] = "1"
+do_clean[nostamp] = True
 python do_clean() {
     """clear the build and temp directories"""
     dir = d.expand("${WORKDIR}")
@@ -42,8 +42,8 @@ python do_clean() {
 }
 
 addtask checkuri
-do_checkuri[nostamp] = "1"
-do_checkuri[network] = "1"
+do_checkuri[nostamp] = True
+do_checkuri[network] = True
 python do_checkuri() {
     src_uri = (d.getVar('SRC_URI') or "").split()
     if len(src_uri) == 0:
diff --git a/meta/classes-global/yocto-check-layer.bbclass b/meta/classes-global/yocto-check-layer.bbclass
index ba93085325f..03edcf2e8a7 100644
--- a/meta/classes-global/yocto-check-layer.bbclass
+++ b/meta/classes-global/yocto-check-layer.bbclass
@@ -52,7 +52,7 @@ def check_network_flag(d):
         deps = d.getVarFlag(task, "deps") or []
         stack |= {d for d in deps if d not in seen}
 
-        network = bb.utils.to_boolean(d.getVarFlag(task, "network"))
+        network = d.getBoolFlag(task, "network")
         if network and not is_allowed(bpn, task):
             bb.error(f"QA Issue: task {task} has network enabled")
 
diff --git a/meta/classes-recipe/bin_package.bbclass b/meta/classes-recipe/bin_package.bbclass
index 3a1befc29c5..3c18ce50af3 100644
--- a/meta/classes-recipe/bin_package.bbclass
+++ b/meta/classes-recipe/bin_package.bbclass
@@ -21,8 +21,8 @@
 #
 
 # Skip the unwanted steps
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 # Install the files to ${D}
 bin_package_do_install () {
diff --git a/meta/classes-recipe/cargo-update-recipe-crates.bbclass b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
index 7e0dbf7b9c2..7a3b02b311e 100644
--- a/meta/classes-recipe/cargo-update-recipe-crates.bbclass
+++ b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
@@ -14,7 +14,7 @@
 ## To perform the update: bitbake -c update_crates recipe-name
 
 addtask do_update_crates after do_patch
-do_update_crates[nostamp] = "1"
+do_update_crates[nostamp] = True
 do_update_crates[doc] = "Update the recipe by reading Cargo.lock and write in ${THISDIR}/${BPN}-crates.inc"
 
 RECIPE_UPGRADE_EXTRA_TASKS += "do_update_crates"
diff --git a/meta/classes-recipe/cml1.bbclass b/meta/classes-recipe/cml1.bbclass
index d952dda251c..cf89c004fd0 100644
--- a/meta/classes-recipe/cml1.bbclass
+++ b/meta/classes-recipe/cml1.bbclass
@@ -70,7 +70,7 @@ python do_menuconfig() {
         bb.build.write_taint('do_compile', d)
 }
 do_menuconfig[depends] += "ncurses-native:do_populate_sysroot"
-do_menuconfig[nostamp] = "1"
+do_menuconfig[nostamp] = True
 do_menuconfig[dirs] = "${KCONFIG_CONFIG_ROOTDIR}"
 addtask menuconfig after do_configure
 
@@ -102,19 +102,19 @@ python do_diffconfig() {
             os.unlink(fragment)
 }
 
-do_diffconfig[nostamp] = "1"
+do_diffconfig[nostamp] = True
 do_diffconfig[dirs] = "${KCONFIG_CONFIG_ROOTDIR}"
 addtask diffconfig
 
 do_showconfig() {
     bbplain "Config file written to ${KCONFIG_CONFIG_ROOTDIR}/.config"
 }
-do_showconfig[nostamp] = "1"
+do_showconfig[nostamp] = True
 addtask showconfig after do_configure
 
 do_savedefconfig() {
     bbplain "Saving defconfig to:\n${KCONFIG_CONFIG_ROOTDIR}/defconfig"
     oe_runmake -C ${KCONFIG_CONFIG_ROOTDIR} savedefconfig
 }
-do_savedefconfig[nostamp] = "1"
+do_savedefconfig[nostamp] = True
 addtask savedefconfig after do_configure
diff --git a/meta/classes-recipe/go-mod-update-modules.bbclass b/meta/classes-recipe/go-mod-update-modules.bbclass
index fc618dd7503..e5f020427cd 100644
--- a/meta/classes-recipe/go-mod-update-modules.bbclass
+++ b/meta/classes-recipe/go-mod-update-modules.bbclass
@@ -1,6 +1,6 @@
 addtask do_update_modules after do_configure
-do_update_modules[nostamp] = "1"
-do_update_modules[network] = "1"
+do_update_modules[nostamp] = True
+do_update_modules[network] = True
 
 # This class maintains two files, BPN-go-mods.inc and BPN-licenses.inc.
 #
diff --git a/meta/classes-recipe/image.bbclass b/meta/classes-recipe/image.bbclass
index 12406506830..58ba40612e1 100644
--- a/meta/classes-recipe/image.bbclass
+++ b/meta/classes-recipe/image.bbclass
@@ -525,7 +525,7 @@ python () {
 
         d.setVar(task, '\n'.join(cmds))
         d.setVarFlag(task, 'func', '1')
-        d.setVarFlag(task, 'fakeroot', '1')
+        d.setVarFlag(task, 'fakeroot', True)
         d.setVarFlag(task, 'imagetype', t)
 
         d.appendVarFlag(task, 'prefuncs', ' ' + debug + ' set_image_size')
@@ -672,15 +672,15 @@ MULTILIB_TEMP_ROOTFS = "${WORKDIR}/multilib"
 
 PSEUDO_INCLUDE_PATHS .= ",${MULTILIB_TEMP_ROOTFS}"
 
-do_fetch[noexec] = "1"
-do_unpack[noexec] = "1"
-do_patch[noexec] = "1"
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
-do_install[noexec] = "1"
+do_fetch[noexec] = True
+do_unpack[noexec] = True
+do_patch[noexec] = True
+do_configure[noexec] = True
+do_compile[noexec] = True
+do_install[noexec] = True
 deltask do_populate_lic
 deltask do_populate_sysroot
-do_package[noexec] = "1"
+do_package[noexec] = True
 deltask do_package_qa
 deltask do_packagedata
 deltask do_package_write_ipk
diff --git a/meta/classes-recipe/kernel-fit-image.bbclass b/meta/classes-recipe/kernel-fit-image.bbclass
index fc58d012de6..87afcc26c3b 100644
--- a/meta/classes-recipe/kernel-fit-image.bbclass
+++ b/meta/classes-recipe/kernel-fit-image.bbclass
@@ -45,7 +45,7 @@ python () {
         d.appendVarFlag('do_compile', 'vardeps', ' ' + ' '.join(loadable_vars))
 }
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 INITRAMFS_DEPLOY_DIR_IMAGE ?= "${DEPLOY_DIR_IMAGE}"
 UBOOT_MKIMAGE_KERNEL_TYPE ?= "kernel"
diff --git a/meta/classes-recipe/kernelsrc.bbclass b/meta/classes-recipe/kernelsrc.bbclass
index fa204a007a3..705fef4fb3f 100644
--- a/meta/classes-recipe/kernelsrc.bbclass
+++ b/meta/classes-recipe/kernelsrc.bbclass
@@ -8,7 +8,7 @@ S = "${STAGING_KERNEL_DIR}"
 deltask do_fetch
 deltask do_unpack
 do_patch[depends] += "virtual/kernel:do_shared_workdir"
-do_patch[noexec] = "1"
+do_patch[noexec] = True
 do_package[depends] += "virtual/kernel:do_populate_sysroot"
 KERNEL_VERSION = "${@oe.kernel.get_version_file("${STAGING_KERNEL_BUILDDIR}")}"
 LOCAL_VERSION = "${@oe.kernel.get_localversion_file("${STAGING_KERNEL_BUILDDIR}")}"
diff --git a/meta/classes-recipe/npm-update-dependencies.bbclass b/meta/classes-recipe/npm-update-dependencies.bbclass
index bf9e84ba898..225c74dc241 100644
--- a/meta/classes-recipe/npm-update-dependencies.bbclass
+++ b/meta/classes-recipe/npm-update-dependencies.bbclass
@@ -15,7 +15,7 @@
 ## To perform the update: bitbake -c update_npm_deps recipe-name
 
 addtask do_update_npm_deps after do_patch
-do_update_npm_deps[nostamp] = "1"
+do_update_npm_deps[nostamp] = True
 do_update_npm_deps[doc] = "Update the recipe by reading npm-shrinkwrap.json and write in ${THISDIR}/${BPN}-npm-deps.inc"
 
 RECIPE_UPGRADE_EXTRA_TASKS += "do_update_npm_deps"
diff --git a/meta/classes-recipe/populate_sdk_ext.bbclass b/meta/classes-recipe/populate_sdk_ext.bbclass
index 00b41ec0cbf..4baa1be74ef 100644
--- a/meta/classes-recipe/populate_sdk_ext.bbclass
+++ b/meta/classes-recipe/populate_sdk_ext.bbclass
@@ -841,7 +841,7 @@ do_populate_sdk_ext[vardeps] += "copy_buildsystem \
 # Since any change in the metadata of any layer should cause a rebuild of the
 # sdk(since the layers are put in the sdk) set the task to nostamp so it
 # always runs.
-do_populate_sdk_ext[nostamp] = "1"
+do_populate_sdk_ext[nostamp] = True
 
 SDKEXTDEPLOYDIR = "${WORKDIR}/deploy-${PN}-populate-sdk-ext"
 
diff --git a/meta/classes-recipe/ptest-perl.bbclass b/meta/classes-recipe/ptest-perl.bbclass
index 64c15905979..894dfac8b22 100644
--- a/meta/classes-recipe/ptest-perl.bbclass
+++ b/meta/classes-recipe/ptest-perl.bbclass
@@ -27,7 +27,7 @@ addtask install_ptest_perl after do_install_ptest_base before do_package do_popu
 
 python () {
     if not bb.data.inherits_class('native', d) and not bb.data.inherits_class('cross', d):
-        d.setVarFlag('do_install_ptest_perl', 'fakeroot', '1')
+        d.setVarFlag('do_install_ptest_perl', 'fakeroot', True)
 
     # Remove all '*ptest_perl' tasks when ptest is not enabled
     if not(d.getVar('PTEST_ENABLED') == "1"):
diff --git a/meta/classes-recipe/ptest.bbclass b/meta/classes-recipe/ptest.bbclass
index de770890025..6a716d684e2 100644
--- a/meta/classes-recipe/ptest.bbclass
+++ b/meta/classes-recipe/ptest.bbclass
@@ -129,7 +129,7 @@ addtask install_ptest_base   after do_install   before do_package do_populate_sy
 
 python () {
     if not bb.data.inherits_class('native', d) and not bb.data.inherits_class('cross', d):
-        d.setVarFlag('do_install_ptest_base', 'fakeroot', '1')
+        d.setVarFlag('do_install_ptest_base', 'fakeroot', True)
         d.setVarFlag('do_install_ptest_base', 'umask', '022')
 
     # Remove all '*ptest_base' tasks when ptest is not enabled
diff --git a/meta/classes-recipe/testexport.bbclass b/meta/classes-recipe/testexport.bbclass
index 655f4267244..b351b18a9bd 100644
--- a/meta/classes-recipe/testexport.bbclass
+++ b/meta/classes-recipe/testexport.bbclass
@@ -33,7 +33,7 @@ TEST_EXPORT_DEPENDS += "${@bb.utils.contains('TEST_EXPORT_SDK_ENABLED', '1', 'te
 TEST_EXPORT_LOCK = "${TMPDIR}/testimage.lock"
 
 addtask testexport
-do_testexport[nostamp] = "1"
+do_testexport[nostamp] = True
 do_testexport[depends] += "${TEST_EXPORT_DEPENDS} ${TESTIMAGEDEPENDS}"
 do_testexport[lockfiles] += "${TEST_EXPORT_LOCK}"
 
diff --git a/meta/classes-recipe/testimage.bbclass b/meta/classes-recipe/testimage.bbclass
index 95f7bab9fba..bf48528702a 100644
--- a/meta/classes-recipe/testimage.bbclass
+++ b/meta/classes-recipe/testimage.bbclass
@@ -133,8 +133,8 @@ python do_testimage() {
 }
 
 addtask testimage
-do_testimage[nostamp] = "1"
-do_testimage[network] = "1"
+do_testimage[nostamp] = True
+do_testimage[network] = True
 do_testimage[depends] += "${TESTIMAGEDEPENDS}"
 do_testimage[lockfiles] += "${TESTIMAGELOCK}"
 
diff --git a/meta/classes-recipe/testsdk.bbclass b/meta/classes-recipe/testsdk.bbclass
index 0f3bf3b4cb8..163f6b3a823 100644
--- a/meta/classes-recipe/testsdk.bbclass
+++ b/meta/classes-recipe/testsdk.bbclass
@@ -41,15 +41,15 @@ python do_testsdk() {
     import_and_run('TESTSDK_CLASS_NAME', d)
 }
 addtask testsdk
-do_testsdk[nostamp] = "1"
-do_testsdk[network] = "1"
+do_testsdk[nostamp] = True
+do_testsdk[network] = True
 
 python do_testsdkext() {
     import_and_run('TESTSDKEXT_CLASS_NAME', d)
 }
 addtask testsdkext
-do_testsdkext[nostamp] = "1"
-do_testsdkext[network] = "1"
+do_testsdkext[nostamp] = True
+do_testsdkext[network] = True
 
 python () {
     if d.getBool("TESTIMAGE_AUTO"):
diff --git a/meta/classes/archiver.bbclass b/meta/classes/archiver.bbclass
index f53a840ab93..f34d52d3000 100644
--- a/meta/classes/archiver.bbclass
+++ b/meta/classes/archiver.bbclass
@@ -111,7 +111,7 @@ python () {
         d.setVar('ARCHIVER_ARCH', "allarch")
 
     def hasTask(task):
-        return bool(d.getVarFlag(task, "task", False)) and not bool(d.getVarFlag(task, "noexec", False))
+        return d.getBoolFlag(task, "task", False) and not d.getBoolFlag(task, "noexec", False)
 
     ar_src = d.getVarFlag('ARCHIVER_MODE', 'src')
     ar_dumpdata = d.getVarFlag('ARCHIVER_MODE', 'dumpdata')
diff --git a/meta/classes/ccache.bbclass b/meta/classes/ccache.bbclass
index c8e866e1889..a470749870d 100644
--- a/meta/classes/ccache.bbclass
+++ b/meta/classes/ccache.bbclass
@@ -71,4 +71,4 @@ python do_cleanccache() {
         bb.note("%s doesn't exist" % ccache_dir)
 }
 addtask cleanall after do_cleanccache
-do_cleanccache[nostamp] = "1"
+do_cleanccache[nostamp] = True
diff --git a/meta/classes/ccmake.bbclass b/meta/classes/ccmake.bbclass
index c5b4bf62601..9bedc946c86 100644
--- a/meta/classes/ccmake.bbclass
+++ b/meta/classes/ccmake.bbclass
@@ -27,7 +27,7 @@ python do_ccmake() {
 
 }
 do_ccmake[depends] += "cmake-native:do_populate_sysroot"
-do_ccmake[nostamp] = "1"
+do_ccmake[nostamp] = True
 do_ccmake[dirs] = "${B}"
 addtask ccmake after do_configure
 
@@ -97,7 +97,7 @@ python do_ccmake_diffconfig() {
     else:
         bb.fatal("No config files found. Did you run ccmake?")
 }
-do_ccmake_diffconfig[nostamp] = "1"
+do_ccmake_diffconfig[nostamp] = True
 do_ccmake_diffconfig[dirs] = "${B}"
 addtask ccmake_diffconfig
 
diff --git a/meta/classes/create-spdx-3.0.bbclass b/meta/classes/create-spdx-3.0.bbclass
index 3c37a50a695..a8083b1840a 100644
--- a/meta/classes/create-spdx-3.0.bbclass
+++ b/meta/classes/create-spdx-3.0.bbclass
@@ -321,7 +321,7 @@ python do_create_recipe_sbom() {
 
 SSTATETASKS += "do_create_recipe_sbom"
 do_create_recipe_sbom[recrdeptask] = "do_create_recipe_spdx"
-do_create_recipe_sbom[nostamp] = "1"
+do_create_recipe_sbom[nostamp] = True
 do_create_recipe_sbom[sstate-inputdirs] = "${SPDXRECIPESBOMDEPLOY}"
 do_create_recipe_sbom[sstate-outputdirs] = "${DEPLOY_DIR_IMAGE}"
 do_create_recipe_sbom[file-checksums] += "${SPDX3_DEP_FILES}"
diff --git a/meta/classes/externalsrc.bbclass b/meta/classes/externalsrc.bbclass
index 3d93e53fc99..e3c59be6fbb 100644
--- a/meta/classes/externalsrc.bbclass
+++ b/meta/classes/externalsrc.bbclass
@@ -206,7 +206,7 @@ python externalsrc_compile_prefunc() {
 }
 
 do_buildclean[dirs] = "${S} ${B}"
-do_buildclean[nostamp] = "1"
+do_buildclean[nostamp] = True
 do_buildclean[doc] = "Call 'make clean' or equivalent in ${B}"
 externalsrc_do_buildclean() {
 	if [ -e Makefile -o -e makefile -o -e GNUmakefile ]; then
diff --git a/meta/classes/recipe_sanity.bbclass b/meta/classes/recipe_sanity.bbclass
index 3c763de1f20..7fb143f743c 100644
--- a/meta/classes/recipe_sanity.bbclass
+++ b/meta/classes/recipe_sanity.bbclass
@@ -109,10 +109,10 @@ python do_recipe_sanity () {
     req_vars(cfgdata, d)
     bad_runtime_vars(cfgdata, d)
 }
-do_recipe_sanity[nostamp] = "1"
+do_recipe_sanity[nostamp] = True
 addtask recipe_sanity
 
-do_recipe_sanity_all[nostamp] = "1"
+do_recipe_sanity_all[nostamp] = True
 do_recipe_sanity_all[recrdeptask] = "do_recipe_sanity_all do_recipe_sanity"
 do_recipe_sanity_all () {
     :
diff --git a/meta/classes/rm_work.bbclass b/meta/classes/rm_work.bbclass
index 7cb8a325b2e..f9d8f61d071 100644
--- a/meta/classes/rm_work.bbclass
+++ b/meta/classes/rm_work.bbclass
@@ -128,7 +128,7 @@ do_rm_work_all () {
     :
 }
 do_rm_work_all[recrdeptask] = "do_rm_work"
-do_rm_work_all[noexec] = "1"
+do_rm_work_all[noexec] = True
 addtask rm_work_all before do_build
 
 do_populate_sdk[postfuncs] += "rm_work_populatesdk"
@@ -154,7 +154,7 @@ RM_WORK_BUILD_WITHOUT = "do_build_without_rm_work"
 do_build_without_rm_work () {
     :
 }
-do_build_without_rm_work[noexec] = "1"
+do_build_without_rm_work[noexec] = True
 
 # We have to add these tasks already now, because all tasks are
 # meant to be defined before the RecipeTaskPreProcess event triggers.
diff --git a/meta/lib/oe/spdx_common.py b/meta/lib/oe/spdx_common.py
index 9a862d9f5ae..235927e6f8f 100644
--- a/meta/lib/oe/spdx_common.py
+++ b/meta/lib/oe/spdx_common.py
@@ -222,9 +222,7 @@ def get_patched_src(d):
 
 
 def has_task(d, task):
-    return bool(d.getVarFlag(task, "task", False)) and not bool(
-        d.getVarFlag(task, "noexec", False)
-    )
+    return d.getBoolFlag(task, "task", False) and not d.getBoolFlag(task, "noexec", False)
 
 
 def fetch_data_to_uri(fd, name):
diff --git a/meta/lib/oeqa/selftest/cases/bblock.py b/meta/lib/oeqa/selftest/cases/bblock.py
index a18ebee46fd..7266cc270d3 100644
--- a/meta/lib/oeqa/selftest/cases/bblock.py
+++ b/meta/lib/oeqa/selftest/cases/bblock.py
@@ -163,7 +163,7 @@ class BBLock(OESelftestTestCase):
                         task = line.split()[0]
                         if "setscene" in task:
                             continue
-                        if d.getVarFlag(task, "nostamp"):
+                        if d.getBoolFlag(task, "nostamp"):
                             continue
                         tasks.append(task)
 
diff --git a/meta/recipes-core/glibc/glibc-collateral.inc b/meta/recipes-core/glibc/glibc-collateral.inc
index 4f81f07da77..d18b61c913c 100644
--- a/meta/recipes-core/glibc/glibc-collateral.inc
+++ b/meta/recipes-core/glibc/glibc-collateral.inc
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/GPL-2.0-only;md5=801f80980d171d
 deltask do_fetch
 deltask do_unpack
 deltask do_patch
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install[depends] += "virtual/${MLPREFIX}libc:do_stash_locale"
diff --git a/meta/recipes-core/glibc/glibc-testsuite_2.44.bb b/meta/recipes-core/glibc/glibc-testsuite_2.44.bb
index 899955adfb6..a30fbf26276 100644
--- a/meta/recipes-core/glibc/glibc-testsuite_2.44.bb
+++ b/meta/recipes-core/glibc/glibc-testsuite_2.44.bb
@@ -47,8 +47,8 @@ TOOLCHAIN_TEST_HOST ??= "localhost"
 TOOLCHAIN_TEST_HOST_USER ??= "root"
 TOOLCHAIN_TEST_HOST_PORT ??= "2222"
 
-do_check[nostamp] = "1"
-do_check[network] = "1"
+do_check[nostamp] = True
+do_check[network] = True
 do_check:append () {
     chmod 0755 ${UNPACKDIR}/check-test-wrapper
 
diff --git a/meta/recipes-core/images/build-appliance-image_15.0.0.bb b/meta/recipes-core/images/build-appliance-image_15.0.0.bb
index 719c8a37e80..3ba94ec7f8f 100644
--- a/meta/recipes-core/images/build-appliance-image_15.0.0.bb
+++ b/meta/recipes-core/images/build-appliance-image_15.0.0.bb
@@ -127,7 +127,7 @@ fakeroot do_tweak_image () {
 
 IMAGE_PREPROCESS_COMMAND += "do_populate_poky_src do_tweak_image"
 # For pip usage above
-do_image[network] = "1"
+do_image[network] = True
 
 addtask rootfs after do_unpack
 
diff --git a/meta/recipes-core/images/core-image-ptest-all.bb b/meta/recipes-core/images/core-image-ptest-all.bb
index d4edb0fd058..2c14c19d2ec 100644
--- a/meta/recipes-core/images/core-image-ptest-all.bb
+++ b/meta/recipes-core/images/core-image-ptest-all.bb
@@ -11,7 +11,7 @@ require conf/distro/include/ptest-packagelists.inc
 # Include the full set of ptests
 PTESTS = "${PTESTS_FAST} ${PTESTS_SLOW}"
 
-do_testimage[noexec] = "1"
+do_testimage[noexec] = True
 do_testimage[depends] = "${@' '.join(['core-image-ptest-'+x+':do_testimage' for x in d.getVar('PTESTS').split()])}"
 
 do_build[depends] = "${@' '.join(['core-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS').split()])}"
diff --git a/meta/recipes-core/initscripts/init-system-helpers_1.69.bb b/meta/recipes-core/initscripts/init-system-helpers_1.69.bb
index 50fa17befb5..d5eb6bcd9ab 100644
--- a/meta/recipes-core/initscripts/init-system-helpers_1.69.bb
+++ b/meta/recipes-core/initscripts/init-system-helpers_1.69.bb
@@ -20,8 +20,8 @@ SRCREV = "592518fcedf96c9b763f214a9acbdc1109aaa385"
 SRC_URI = "git://salsa.debian.org/debian/init-system-helpers.git;protocol=https;branch=master;tag=debian/${PV}"
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>(\d+(\.\d+)+))(?!_exp)"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
 	install -d -m 0755 ${D}${sbindir}
diff --git a/meta/recipes-core/meta/build-sysroots.bb b/meta/recipes-core/meta/build-sysroots.bb
index c094b8ae532..da65f0a2750 100644
--- a/meta/recipes-core/meta/build-sysroots.bb
+++ b/meta/recipes-core/meta/build-sysroots.bb
@@ -27,7 +27,7 @@ python do_build_native_sysroot () {
     staging_populate_sysroot_dir(targetsysroot, nativesysroot, True, d)
 }
 do_build_native_sysroot[cleandirs] = "${STANDALONE_SYSROOT_NATIVE}"
-do_build_native_sysroot[nostamp] = "1"
+do_build_native_sysroot[nostamp] = True
 do_build_native_sysroot[lockfiles] = "${WORKDIR}/build-sysroots.lock"
 addtask do_build_native_sysroot before do_build
 
@@ -39,7 +39,7 @@ python do_build_target_sysroot () {
     staging_populate_sysroot_dir(targetsysroot, nativesysroot, False, d)
 }
 do_build_target_sysroot[cleandirs] = "${STANDALONE_SYSROOT}"
-do_build_target_sysroot[nostamp] = "1"
+do_build_target_sysroot[nostamp] = True
 do_build_target_sysroot[lockfiles] = "${WORKDIR}/build-sysroots.lock"
 addtask do_build_target_sysroot before do_build
 
diff --git a/meta/recipes-core/meta/meta-extsdk-toolchain.bb b/meta/recipes-core/meta/meta-extsdk-toolchain.bb
index 22b8cd045da..c4f94c4da7e 100644
--- a/meta/recipes-core/meta/meta-extsdk-toolchain.bb
+++ b/meta/recipes-core/meta/meta-extsdk-toolchain.bb
@@ -34,7 +34,7 @@ do_locked_sigs[sstate-inputdirs] = "${LOCKED_SIGS_INDIR}"
 do_locked_sigs[sstate-outputdirs] = "${STAGING_DIR}/${PACKAGE_ARCH}/${PN}/locked-sigs"
 # If a taskhash changes we need to use the latest hash changes. With unihash we may not rebuild.
 # eSDK which uses this is nostamp anyway
-do_locked_sigs[nostamp] = "1"
+do_locked_sigs[nostamp] = True
 
 python do_locked_sigs() {
     import oe.copy_buildsystem
diff --git a/meta/recipes-core/meta/meta-world-pkgdata.bb b/meta/recipes-core/meta/meta-world-pkgdata.bb
index 1bfaf2c1e3e..f54f7b68a71 100644
--- a/meta/recipes-core/meta/meta-world-pkgdata.bb
+++ b/meta/recipes-core/meta/meta-world-pkgdata.bb
@@ -10,7 +10,7 @@ do_allpackagedata() {
 	:
 }
 do_allpackagedata[recrdeptask] = "do_packagedata do_allpackagedata"
-do_allpackagedata[noexec] = "1"
+do_allpackagedata[noexec] = True
 
 WORLD_PKGDATADIR = "${D}/world-pkgdata"
 
diff --git a/meta/recipes-core/meta/package-index.bb b/meta/recipes-core/meta/package-index.bb
index 98c5bcb3724..916316f7018 100644
--- a/meta/recipes-core/meta/package-index.bb
+++ b/meta/recipes-core/meta/package-index.bb
@@ -15,7 +15,7 @@ deltask do_install
 deltask do_populate_lic
 deltask do_populate_sysroot
 
-do_package_index[nostamp] = "1"
+do_package_index[nostamp] = True
 do_package_index[depends] += "${PACKAGEINDEXDEPS}"
 
 python do_package_index() {
diff --git a/meta/recipes-core/musl/bsd-headers.bb b/meta/recipes-core/musl/bsd-headers.bb
index 3a3d37be7d4..f73577151f1 100644
--- a/meta/recipes-core/musl/bsd-headers.bb
+++ b/meta/recipes-core/musl/bsd-headers.bb
@@ -10,8 +10,8 @@ SRC_URI = "file://sys-queue.h \
            file://sys-tree.h \
            file://sys-cdefs.h \
           "
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 INHIBIT_DEFAULT_DEPS = "1"
 
diff --git a/meta/recipes-core/musl/libssp-nonshared.bb b/meta/recipes-core/musl/libssp-nonshared.bb
index 4bcbaef7ea4..d69a5b205f6 100644
--- a/meta/recipes-core/musl/libssp-nonshared.bb
+++ b/meta/recipes-core/musl/libssp-nonshared.bb
@@ -15,7 +15,7 @@ DEPENDS = "virtual/cross-binutils \
            virtual/cross-cc \
 "
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 S = "${UNPACKDIR}"
 
diff --git a/meta/recipes-core/musl/musl-legacy-error.bb b/meta/recipes-core/musl/musl-legacy-error.bb
index b40075c0b6b..cd9162f1b34 100644
--- a/meta/recipes-core/musl/musl-legacy-error.bb
+++ b/meta/recipes-core/musl/musl-legacy-error.bb
@@ -8,8 +8,8 @@ SECTION = "devel"
 
 SRC_URI = "file://error.h"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 INHIBIT_DEFAULT_DEPS = "1"
 
diff --git a/meta/recipes-core/os-release/os-release.bb b/meta/recipes-core/os-release/os-release.bb
index bbbf9e3e114..c4d47387e4b 100644
--- a/meta/recipes-core/os-release/os-release.bb
+++ b/meta/recipes-core/os-release/os-release.bb
@@ -6,10 +6,10 @@ HOMEPAGE = "https://www.freedesktop.org/software/systemd/man/os-release.html"
 LICENSE = "MIT"
 INHIBIT_DEFAULT_DEPS = "1"
 
-do_fetch[noexec] = "1"
-do_unpack[noexec] = "1"
-do_patch[noexec] = "1"
-do_configure[noexec] = "1"
+do_fetch[noexec] = True
+do_unpack[noexec] = True
+do_patch[noexec] = True
+do_configure[noexec] = True
 
 # See: https://www.freedesktop.org/software/systemd/man/os-release.html
 # Other valid fields: BUILD_ID ID_LIKE ANSI_COLOR CPE_NAME
diff --git a/meta/recipes-devtools/binutils/binutils-testsuite_2.47.bb b/meta/recipes-devtools/binutils/binutils-testsuite_2.47.bb
index 2219da7c7a9..dcb2383f8e2 100644
--- a/meta/recipes-devtools/binutils/binutils-testsuite_2.47.bb
+++ b/meta/recipes-devtools/binutils/binutils-testsuite_2.47.bb
@@ -76,7 +76,7 @@ CHECK_TARGETS ??= "binutils gas ld"
 
 do_check[dirs] = "${B} ${B}/binutils/testsuite ${B}/gas/testsuite ${B}/ld/testsuite"
 do_check[prefuncs] += "check_prepare"
-do_check[nostamp] = "1"
+do_check[nostamp] = True
 do_check() {
     export LC_ALL=C
 
diff --git a/meta/recipes-devtools/clang/common-source.inc b/meta/recipes-devtools/clang/common-source.inc
index d8a0f68175c..7498463c404 100644
--- a/meta/recipes-devtools/clang/common-source.inc
+++ b/meta/recipes-devtools/clang/common-source.inc
@@ -1,7 +1,7 @@
 do_fetch() {
         :
 }
-do_fetch[noexec] = "1"
+do_fetch[noexec] = True
 deltask do_unpack
 deltask do_patch
 
diff --git a/meta/recipes-devtools/gcc/gcc-cross.inc b/meta/recipes-devtools/gcc/gcc-cross.inc
index 80b85fb0546..4692eedcbd7 100644
--- a/meta/recipes-devtools/gcc/gcc-cross.inc
+++ b/meta/recipes-devtools/gcc/gcc-cross.inc
@@ -115,11 +115,11 @@ do_install () {
 	ln -sf ${LIBRELPATH}/liblto_plugin.so ${D}${libdir}/bfd-plugins/liblto_plugin.so
 }
 
-do_package[noexec] = "1"
-do_packagedata[noexec] = "1"
-do_package_write_ipk[noexec] = "1"
-do_package_write_rpm[noexec] = "1"
-do_package_write_deb[noexec] = "1"
+do_package[noexec] = True
+do_packagedata[noexec] = True
+do_package_write_ipk[noexec] = True
+do_package_write_rpm[noexec] = True
+do_package_write_deb[noexec] = True
 
 inherit chrpath
 
diff --git a/meta/recipes-devtools/gcc/gcc-runtime.inc b/meta/recipes-devtools/gcc/gcc-runtime.inc
index 626bf955f8f..140f7e1a756 100644
--- a/meta/recipes-devtools/gcc/gcc-runtime.inc
+++ b/meta/recipes-devtools/gcc/gcc-runtime.inc
@@ -311,8 +311,8 @@ do_check[prefuncs] += "extend_recipe_sysroot"
 do_check[vardepsexclude] += "extend_recipe_sysroot"
 do_check[prefuncs] += "check_prepare"
 do_check[dirs] = "${WORKDIR}/dejagnu ${B}"
-do_check[nostamp] = "1"
-do_check[network] = "1"
+do_check[nostamp] = True
+do_check[network] = True
 do_check() {
     export DEJAGNU="${WORKDIR}/dejagnu/site.exp"
 
diff --git a/meta/recipes-devtools/gcc/gcc-shared-source.inc b/meta/recipes-devtools/gcc/gcc-shared-source.inc
index c01410b47ad..c78127cc298 100644
--- a/meta/recipes-devtools/gcc/gcc-shared-source.inc
+++ b/meta/recipes-devtools/gcc/gcc-shared-source.inc
@@ -1,7 +1,7 @@
 do_fetch() {
 	:
 }
-do_fetch[noexec] = "1"
+do_fetch[noexec] = True
 deltask do_unpack
 deltask do_patch
 
diff --git a/meta/recipes-devtools/gnu-config/gnu-config_git.bb b/meta/recipes-devtools/gnu-config/gnu-config_git.bb
index d5b41895735..3f6a8695216 100644
--- a/meta/recipes-devtools/gnu-config/gnu-config_git.bb
+++ b/meta/recipes-devtools/gnu-config/gnu-config_git.bb
@@ -18,7 +18,7 @@ UPSTREAM_CHECK_COMMITS = "1"
 
 CLEANBROKEN = "1"
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_install () {
 	install -d ${D}${datadir}/gnu-config \
diff --git a/meta/recipes-devtools/go/go-cross-canadian.inc b/meta/recipes-devtools/go/go-cross-canadian.inc
index 4a6f2f4c360..03c207f62dd 100644
--- a/meta/recipes-devtools/go/go-cross-canadian.inc
+++ b/meta/recipes-devtools/go/go-cross-canadian.inc
@@ -20,7 +20,7 @@ export CGO_CFLAGS = "${CFLAGS}"
 export CGO_LDFLAGS = "${LDFLAGS}"
 export GO_LDFLAGS = '-extld ${HOST_PREFIX}gcc -extldflags "--sysroot=${STAGING_DIR_HOST} ${SECURITY_NOPIE_CFLAGS} ${HOST_CC_ARCH} ${LDFLAGS}"'
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
 	export CC_FOR_${HOST_GOTUPLE}="${HOST_PREFIX}gcc --sysroot=${STAGING_DIR_HOST} ${SECURITY_NOPIE_CFLAGS}"
diff --git a/meta/recipes-devtools/go/go-cross.inc b/meta/recipes-devtools/go/go-cross.inc
index 09260a43e2c..c5e37715a5c 100644
--- a/meta/recipes-devtools/go/go-cross.inc
+++ b/meta/recipes-devtools/go/go-cross.inc
@@ -10,7 +10,7 @@ CCACHE_DISABLE = True
 export GOCACHE = "${B}/.cache"
 CC = "${@d.getVar('BUILD_CC').strip()}"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
 	export CC_FOR_${TARGET_GOTUPLE}="${TARGET_PREFIX}gcc ${TARGET_CC_ARCH} --sysroot=${STAGING_DIR_TARGET}"
diff --git a/meta/recipes-devtools/go/go-crosssdk.inc b/meta/recipes-devtools/go/go-crosssdk.inc
index 4f19025ba7f..e63a6cf7b09 100644
--- a/meta/recipes-devtools/go/go-crosssdk.inc
+++ b/meta/recipes-devtools/go/go-crosssdk.inc
@@ -6,7 +6,7 @@ PROVIDES = "virtual/${TARGET_PREFIX}go"
 
 export GOCACHE = "${B}/.cache"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
 	export CC_FOR_${TARGET_GOTUPLE}="${TARGET_PREFIX}gcc ${TARGET_CC_ARCH} --sysroot=${STAGING_DIR_TARGET}${SDKPATHNATIVE}"
diff --git a/meta/recipes-devtools/go/go-target.inc b/meta/recipes-devtools/go/go-target.inc
index 981c7abd313..8ec4af2b56b 100644
--- a/meta/recipes-devtools/go/go-target.inc
+++ b/meta/recipes-devtools/go/go-target.inc
@@ -17,7 +17,7 @@ export GO_LDFLAGS = ""
 export GOBUILDFLAGS = "-gcflags=-trimpath=$GOPATH -asmflags=-trimpath=$GOPATH -trimpath"
 CC:append:class-nativesdk = " ${SECURITY_NOPIE_CFLAGS}"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
 	export CC_FOR_${TARGET_GOOS}_${TARGET_GOARCH}="${CC}"
diff --git a/meta/recipes-devtools/ninja/ninja_1.13.2.bb b/meta/recipes-devtools/ninja/ninja_1.13.2.bb
index e750c78c463..5470c003bb1 100644
--- a/meta/recipes-devtools/ninja/ninja_1.13.2.bb
+++ b/meta/recipes-devtools/ninja/ninja_1.13.2.bb
@@ -15,7 +15,7 @@ SRCREV = "3441b633c2fe2c494e958780ba0f4227b1327634"
 SRC_URI = "git://github.com/ninja-build/ninja.git;branch=release;protocol=https;tag=v${PV}"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>.*)"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile:class-native() {
 	python3 ./configure.py --bootstrap
diff --git a/meta/recipes-devtools/rust/common-source.inc b/meta/recipes-devtools/rust/common-source.inc
index a0d4dc542cb..6516c315a5b 100644
--- a/meta/recipes-devtools/rust/common-source.inc
+++ b/meta/recipes-devtools/rust/common-source.inc
@@ -9,7 +9,7 @@
 do_fetch() {
         :
 }
-do_fetch[noexec] = "1"
+do_fetch[noexec] = True
 deltask do_unpack
 deltask do_patch
 
diff --git a/meta/recipes-devtools/rust/rust-source_1.100.1.bb b/meta/recipes-devtools/rust/rust-source_1.100.1.bb
index 5649c3e9374..9fa599ce9c1 100644
--- a/meta/recipes-devtools/rust/rust-source_1.100.1.bb
+++ b/meta/recipes-devtools/rust/rust-source_1.100.1.bb
@@ -56,7 +56,7 @@ RUST_BUILD_ARCH = "${@{'ppc': 'powerpc', 'ppc64': 'powerpc64', 'ppc64le': 'power
 EXCLUDE_FROM_WORLD = "1"
 
 addtask do_update_snapshot after do_patch
-do_update_snapshot[nostamp] = "1"
+do_update_snapshot[nostamp] = True
 
 # Run with `bitbake rust-source-${PV} -c update_snapshot` to update `rust-snapshot.inc`
 # with the checksums for the rust snapshot associated with this rustc-src tarball.
diff --git a/meta/recipes-extended/man-pages/man-pages_6.20.bb b/meta/recipes-extended/man-pages/man-pages_6.20.bb
index a3ac2f53802..c506a650a35 100644
--- a/meta/recipes-extended/man-pages/man-pages_6.20.bb
+++ b/meta/recipes-extended/man-pages/man-pages_6.20.bb
@@ -29,8 +29,8 @@ MAN_PKG = "${PN}"
 PACKAGECONFIG ??= ""
 PACKAGECONFIG[manpages] = ""
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 EXTRA_OEMAKE += "-R"
 do_install() {
diff --git a/meta/recipes-kernel/cryptodev/cryptodev-linux_1.14.bb b/meta/recipes-kernel/cryptodev/cryptodev-linux_1.14.bb
index 451a8d7ef87..1167122d192 100644
--- a/meta/recipes-kernel/cryptodev/cryptodev-linux_1.14.bb
+++ b/meta/recipes-kernel/cryptodev/cryptodev-linux_1.14.bb
@@ -2,7 +2,7 @@ require cryptodev.inc
 
 SUMMARY = "A /dev/crypto device driver header file"
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_install() {
 	oe_runmake headers_install DESTDIR="${D}"
diff --git a/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb b/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
index bce415f875e..d32ba316bac 100644
--- a/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
+++ b/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
@@ -22,11 +22,11 @@ DEPENDS += "openssl-native"
 
 inherit native
 
-do_fetch[noexec] = "1"
-do_unpack[noexec] = "1"
-do_patch[noexec] = "1"
-do_configure[noexec] = "1"
-do_install[noexec] = "1"
+do_fetch[noexec] = True
+do_unpack[noexec] = True
+do_patch[noexec] = True
+do_configure[noexec] = True
+do_install[noexec] = True
 
 do_compile() {
 	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "False" ] && [ "${FIT_GENERATE_KEYS}" = "1" ]; then
diff --git a/meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc b/meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc
index a9376894dec..0b8e7db0555 100644
--- a/meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc
+++ b/meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc
@@ -66,9 +66,9 @@ S = "${UNPACKDIR}/linux-${PV}"
 
 EXTRA_OEMAKE = " ARCH="${@oe.kernel.map_kernel_arch(d)}" HOSTCC="${BUILD_CC}" HOSTCPP="${BUILD_CPP}""
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_install() {
 	oe_runmake headers_install INSTALL_HDR_PATH=${D}${exec_prefix}
diff --git a/meta/recipes-kernel/linux/kernel-devsrc.bb b/meta/recipes-kernel/linux/kernel-devsrc.bb
index 7da7e270c36..64aa08bb81c 100644
--- a/meta/recipes-kernel/linux/kernel-devsrc.bb
+++ b/meta/recipes-kernel/linux/kernel-devsrc.bb
@@ -20,8 +20,8 @@ do_install[depends] += "virtual/kernel:do_shared_workdir"
 do_install[depends] += "virtual/kernel:do_install"
 
 # There's nothing to do here, except install the source where we can package it
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 deltask do_populate_sysroot
 
 B = "${STAGING_KERNEL_BUILDDIR}"
diff --git a/meta/recipes-support/hwdata/hwdata_0.414.bb b/meta/recipes-support/hwdata/hwdata_0.414.bb
index 6e1786d0f77..d5c135cf1c5 100644
--- a/meta/recipes-support/hwdata/hwdata_0.414.bb
+++ b/meta/recipes-support/hwdata/hwdata_0.414.bb
@@ -16,7 +16,7 @@ do_configure() {
     ${S}/configure --datadir=${datadir} --libdir=${libdir}
 }
 
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_install() {
     oe_runmake install DESTDIR=${D}
diff --git a/meta/recipes-support/libjitterentropy/libjitterentropy_3.7.0.bb b/meta/recipes-support/libjitterentropy/libjitterentropy_3.7.0.bb
index 2186127b769..f49034be174 100644
--- a/meta/recipes-support/libjitterentropy/libjitterentropy_3.7.0.bb
+++ b/meta/recipes-support/libjitterentropy/libjitterentropy_3.7.0.bb
@@ -14,7 +14,7 @@ SRC_URI = "git://github.com/smuellerDD/jitterentropy-library.git;branch=master;p
            "
 SRCREV = "e783cf1c450bce4d72f95c9f9c84546a6094976a"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 # The Makefile builds with -std=c11, which hides clock_gettime() on
 # targets without a cycle counter in jitterentropy-base-user.h (arm, mips,
diff --git a/scripts/lib/devtool/standard.py b/scripts/lib/devtool/standard.py
index ef9a2020624..9038a1b66ca 100644
--- a/scripts/lib/devtool/standard.py
+++ b/scripts/lib/devtool/standard.py
@@ -464,7 +464,7 @@ def _extract_source(srctree, keep_temp, devbranch, sync, config, basepath, works
                 raise DevtoolError("output path %s already exists and is "
                                    "non-empty" % srctree)
 
-        if 'noexec' in (d.getVarFlags('do_unpack', False) or []):
+        if d.getBoolFlag('do_unpack', 'noexec', False):
             raise DevtoolError("The %s recipe has do_unpack disabled, unable to "
                                "extract source" % pn, 4)
 
@@ -554,7 +554,7 @@ def _extract_source(srctree, keep_temp, devbranch, sync, config, basepath, works
             else:
                 task = 'do_patch'
 
-                if 'noexec' in (d.getVarFlags(task, False) or []) or 'task' not in (d.getVarFlags(task, False) or []):
+                if d.getBoolFlag(task, 'noexec', False) or not d.getBoolFlag(task, 'task', False):
                     logger.info('The %s recipe has %s disabled. Running only '
                                        'do_configure task dependencies' % (pn, task))
 
@@ -575,7 +575,7 @@ def _extract_source(srctree, keep_temp, devbranch, sync, config, basepath, works
         if not res:
             raise DevtoolError('Extracting source for %s failed' % pn)
 
-        if not is_kernel_yocto and ('noexec' in (d.getVarFlags('do_patch', False) or []) or 'task' not in (d.getVarFlags('do_patch', False) or [])):
+        if not is_kernel_yocto and (d.getBoolFlag('do_patch', 'noexec', False) or not d.getBoolFlag('do_patch', 'task', False)):
             workshareddir = d.getVar('S')
             if os.path.islink(srctree):
                 os.unlink(srctree)
diff --git a/scripts/lib/devtool/utilcmds.py b/scripts/lib/devtool/utilcmds.py
index bf39f71b118..9ec6d4d1976 100644
--- a/scripts/lib/devtool/utilcmds.py
+++ b/scripts/lib/devtool/utilcmds.py
@@ -64,7 +64,7 @@ def configure_help(args, config, basepath, workspace):
         b = rd.getVar('B')
         s = rd.getVar('S')
         configurescript = os.path.join(s, 'configure')
-        confdisabled = 'noexec' in rd.getVarFlags('do_configure') or 'do_configure' not in (bb.build.listtasks(rd))
+        confdisabled = rd.getBoolFlag('do_configure', 'noexec') or 'do_configure' not in (bb.build.listtasks(rd))
         configureopts = oe.utils.squashspaces(rd.getVar('CONFIGUREOPTS') or '')
         extra_oeconf = oe.utils.squashspaces(rd.getVar('EXTRA_OECONF') or '')
         extra_oecmake = oe.utils.squashspaces(rd.getVar('EXTRA_OECMAKE') or '')
