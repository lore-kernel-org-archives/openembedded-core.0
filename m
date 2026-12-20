Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30113.1797765247194361361
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 03:14:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=FylncMpN;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso68455e9.1
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 03:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797765245; x=1798370045; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NJMvRzWxkqe1t7kpM+noYSxZq2Lh3CBdZi7TQCz7mXU=;
        b=FylncMpNmR5z3oYBLMWamA90hpfhni0fQu7nz3A7WfXpbl7A/DriXgUpjP0nAEGig+
         /X5yfaotQcTyYlIoqkkLz/Z8hRlsAvzMpVkV4JpmcQYbYJUGZTR8z22DdpILLbRjien4
         hMp0pjsKEFeOsstDg/uXjXmP7rG/iqQx7QH1o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765245; x=1798370045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NJMvRzWxkqe1t7kpM+noYSxZq2Lh3CBdZi7TQCz7mXU=;
        b=q4sllJS3U8zh3YgsTBEcnOj39JYoEsouuu9lmXY0P44oxGxl4GH6Kbs0jMfN4i1D60
         NStFnN+3alx+t/l32i5j1A/Fh9kabp6heBZB6eo8wq+7WkxhAAjUeXJlMemZi1NjGKQh
         ekVV/Nn3LNoOZ/NIiyaiFdQY4gyHR+imR8PYC/Nwp5vvjfN2eVdwtGnQnZ5FWay/DQ92
         EXKp2H45Wb3WGy6MT4OSr9zX6I0sMFCJWQNa8KjBEE8W0z7STMON7pJahMG/Dc3Y8KvI
         y8yt6vDDJR994k0VM7SEBL3Ra8AT8yKDumGJ7+BjqYljLKniUg5kkruUPV0ZFnKCpqE6
         0AOA==
X-Gm-Message-State: AB4q+uGMvBceiM7DZjpLIaxRmiiAPkMPYVofvucXHkr6GgdkswWB5LZY
	K0t2WTpeAO1XRlK5LborTr0grFdEnm92vp5ZpZjHk06WWp2gzj2LehS67x+pX/zl6tWj0xZYG/J
	+RA2dcp8=
X-Gm-Gg: AZFdTZdmUQdx4L587xs6gSyHonBqmANegA5chgfw2Fu2i1dpsOn2kACpdDz1bBjgyhv
	+/4DEWA9WXjteliZDuFoIqnT+XtA4e3QaIL5KrRQLKaDmhX8/9Z/ywBboox0+36G0yaeJ2MPSgz
	lcWAepw8CCZpGbCDMLfAb36YSjGz4SqfwzUGuiueS+UuzUPdF84aDoonPi6GiWvfL6zE8dcLyA6
	3W4zWFvMEA6up7FVa7L9hGLvVILTprG9pBoRlhZK2ACSfK43jNobGJPBqjm9IC62MA1t3Td7MGK
	zZs395iHXUCZRfqGjzOY2U6p0a6PlJM8DJaG2Su3kDR8p8p6iERH2rJn8+rZg3AMmpmi0Q8y0UQ
	bGXSF+pVeJhTrKrOW+0sIpJq0tdl3D7z0Z/Vo+5MQUMKre5/09woG9dqOIfSFgjCE5L4MgdyGVr
	NGaKfDO95UaC67KBQ3SUuUZtN1UcckBABRRzKsDPASk18wLwnbBvw2SGSU7o2PeGnmX7Zxo7AaC
	yYQYp4XjVM21V3aEuO/iqQAju24ElmEfAsn2TV2iogJ0mhRpdnXoMDLEPINiTn/627uV6BH7vSH
	+MJjmU8MnEW5q0Ak6fGMbjJWub2z65aVEEaIPVIjvi1fILbAuSYKNXyGeFxRIVDj1vQaV5S9GLe
	ZJw==
X-Received: by 2002:a05:600c:4151:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdb7bef30fmr27378665e9.32.1797765245005;
        Sun, 20 Dec 2026 03:14:05 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:6e80:533:64f1:d497])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm9534437f8f.17.2026.12.20.03.14.03
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:14:04 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/3] classes/lib/recipes: Use bb.utils.to_boolean() for more variables
Date: Sun, 20 Dec 2026 11:14:01 +0000
Message-ID: <20261220111402.336008-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220111402.336008-1-richard.purdie@linuxfoundation.org>
References: <20261220111402.336008-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 11:14:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253416
Content-Type: text/plain; charset="utf-8"

Convert more variables to use to_boolean, which allows for a staged
conversion to use boolean types:

  BUILDHISTORY_COMMIT, BUSYBOX_SPLIT_SUID, CARGO_INSTALL_LIBRARIES,
  COPY_LIC_DIRS, COPY_LIC_MANIFEST, DEBIAN_NAMES,
  ENABLE_BINARY_LOCALE_GENERATION, GLIBC_SPLIT_LC_PACKAGES,
  IMAGE_CONTAINER_NO_DUMMY, INC_RPM_IMAGE_GEN, INC_IPK_IMAGE_GEN,
  INHIBIT_AUTOTOOLS_DEPS,
  INHIBIT_UPDATERCD_BBCLASS, IPK_HIERARCHICAL_FEED,
  KERNEL_DEBUG_TIMESTAMPS, KERNEL_IMAGETYPE_SYMLINK,
  LOCALE_GENERATION_WITH_CROSS-LOCALEDEF, NO32LIBS, NOAUTOPACKAGEDEBUG,
  PACKAGEGROUP_DISABLE_COMPLEMENTARY, ROOTLESS_X, SPL_SIGN_CONF,
  SPL_SIGN_ENABLE, SPL_SIGN_INDIVIDUAL, UBOOT_FITIMAGE_ENABLE,
  UBOOT_FIT_ARM_TRUSTED_FIRMWARE, UBOOT_FIT_GENERATE_KEYS and
  UBOOT_FIT_TEE

NO32LIBS keeps its three states, with unset meaning autodetect, but
NO32LIBS = "0" now runs the 32-bit header sanity check as intended
rather than skipping it.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/package_ipk.bbclass       |  2 +-
 meta/classes-recipe/autotools.bbclass         |  2 +-
 meta/classes-recipe/cargo.bbclass             |  2 +-
 meta/classes-recipe/image-container.bbclass   |  2 +-
 meta/classes-recipe/kernel-yocto.bbclass      |  6 +--
 meta/classes-recipe/kernel.bbclass            |  8 ++--
 meta/classes-recipe/libc-package.bbclass      | 18 ++++---
 meta/classes-recipe/license_image.bbclass     |  8 ++--
 meta/classes-recipe/packagegroup.bbclass      |  2 +-
 meta/classes-recipe/uboot-sign.bbclass        | 44 ++++++++---------
 meta/classes-recipe/update-rc.d.bbclass       |  2 +-
 meta/classes/buildhistory.bbclass             |  2 +-
 meta/lib/oe/package.py                        |  2 +-
 meta/lib/oe/package_manager/ipk/rootfs.py     | 10 ++--
 meta/lib/oe/package_manager/rpm/rootfs.py     | 10 ++--
 meta/lib/oe/sanity.py                         |  2 +-
 meta/lib/oeqa/selftest/cases/fitimage.py      | 48 +++++++++----------
 meta/recipes-core/busybox/busybox.inc         |  4 +-
 meta/recipes-core/glibc/glibc-package.inc     |  2 +-
 meta/recipes-core/libxml/libxml2_2.15.4.bb    |  2 +-
 meta/recipes-devtools/pseudo/pseudo.inc       |  6 +--
 meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb      |  2 +-
 meta/recipes-gnome/gtk+/gtk4_4.24.2.bb        |  2 +-
 .../x11-common/xserver-nodm-init_3.0.bb       |  6 +--
 .../xorg-driver/xf86-video-intel_git.bb       |  2 +-
 .../recipes-graphics/xorg-lib/libxft_2.3.9.bb |  2 +-
 26 files changed, 98 insertions(+), 100 deletions(-)

diff --git a/meta/classes-global/package_ipk.bbclass b/meta/classes-global/package_ipk.bbclass
index 42fe8200138..85b72556276 100644
--- a/meta/classes-global/package_ipk.bbclass
+++ b/meta/classes-global/package_ipk.bbclass
@@ -85,7 +85,7 @@ def ipk_write_pkg(pkg, d):
         basedir = os.path.join(os.path.dirname(root))
         arch = localdata.getVar('PACKAGE_ARCH')
 
-        if localdata.getVar('IPK_HIERARCHICAL_FEED', False) == "1":
+        if bb.utils.to_boolean(localdata.getVar('IPK_HIERARCHICAL_FEED', False), False):
             # Spread packages across subdirectories so each isn't too crowded
             if pkgname.startswith('lib'):
                 pkg_prefix = 'lib' + pkgname[3]
diff --git a/meta/classes-recipe/autotools.bbclass b/meta/classes-recipe/autotools.bbclass
index fe2dbfbe965..b4d036e68a9 100644
--- a/meta/classes-recipe/autotools.bbclass
+++ b/meta/classes-recipe/autotools.bbclass
@@ -5,7 +5,7 @@
 #
 
 def get_autotools_dep(d):
-    if d.getVar('INHIBIT_AUTOTOOLS_DEPS'):
+    if bb.utils.to_boolean(d.getVar('INHIBIT_AUTOTOOLS_DEPS'), False):
         return ''
 
     pn = d.getVar('PN')
diff --git a/meta/classes-recipe/cargo.bbclass b/meta/classes-recipe/cargo.bbclass
index 586071988a9..b2f73cae9cc 100644
--- a/meta/classes-recipe/cargo.bbclass
+++ b/meta/classes-recipe/cargo.bbclass
@@ -31,7 +31,7 @@ cargo_do_install () {
 	for tgt in "${B}/target/${CARGO_TARGET_SUBDIR}/"*; do
 		case $tgt in
 		*.so|*.rlib)
-			if [ -n "${CARGO_INSTALL_LIBRARIES}" ]; then
+			if [ "${@bb.utils.to_boolean(d.getVar('CARGO_INSTALL_LIBRARIES'), False)}" = "True" ]; then
 				install -d "${D}${rustlibdir}"
 				install -m755 "$tgt" "${D}${rustlibdir}"
 				have_installed=true
diff --git a/meta/classes-recipe/image-container.bbclass b/meta/classes-recipe/image-container.bbclass
index d24b0304535..36e1913ff9c 100644
--- a/meta/classes-recipe/image-container.bbclass
+++ b/meta/classes-recipe/image-container.bbclass
@@ -10,7 +10,7 @@ IMAGE_TYPEDEP:container = "tar.bz2"
 
 python __anonymous() {
     if "container" in d.getVar("IMAGE_FSTYPES") and \
-       d.getVar("IMAGE_CONTAINER_NO_DUMMY") != "1" and \
+       not bb.utils.to_boolean(d.getVar("IMAGE_CONTAINER_NO_DUMMY"), False) and \
        "linux-dummy" not in d.getVar("PREFERRED_PROVIDER_virtual/kernel"):
         msg = '"container" is in IMAGE_FSTYPES, but ' \
               'PREFERRED_PROVIDER_virtual/kernel is not "linux-dummy". ' \
diff --git a/meta/classes-recipe/kernel-yocto.bbclass b/meta/classes-recipe/kernel-yocto.bbclass
index 86fa2a99540..88a4ef4671e 100644
--- a/meta/classes-recipe/kernel-yocto.bbclass
+++ b/meta/classes-recipe/kernel-yocto.bbclass
@@ -356,14 +356,14 @@ do_patch() {
 	cd ${S}
 
 	check_git_config
-	if [ "${KERNEL_DEBUG_TIMESTAMPS}" != "1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('KERNEL_DEBUG_TIMESTAMPS'), False)}" != "True" ]; then
 		reproducible_git_committer_author
 	fi
 	meta_dir=$(kgit --meta)
 	(cd ${meta_dir}; ln -sf patch.queue series)
 	if [ -f "${meta_dir}/series" ]; then
 		kgit_extra_args=""
-		if [ "${KERNEL_DEBUG_TIMESTAMPS}" != "1" ]; then
+		if [ "${@bb.utils.to_boolean(d.getVar('KERNEL_DEBUG_TIMESTAMPS'), False)}" != "True" ]; then
 		    kgit_extra_args="--commit-sha author"
 		fi
 		kgit-s2q --gen -v $kgit_extra_args --patches .kernel-meta/
@@ -441,7 +441,7 @@ do_kernel_checkout() {
 		rm -f .gitignore
 		git init
 		check_git_config
-		if [ "${KERNEL_DEBUG_TIMESTAMPS}" != "1" ]; then
+		if [ "${@bb.utils.to_boolean(d.getVar('KERNEL_DEBUG_TIMESTAMPS'), False)}" != "True" ]; then
 			reproducible_git_committer_author
 		fi
 		git add .
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index ba7f8c54e5a..e31354aca7e 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -131,7 +131,7 @@ python __anonymous () {
         d.setVar('PKG:%s-image-%s' % (kname,typelower), '%s-image-%s-${KERNEL_VERSION_PKG_NAME}' % (kname, typelower))
         d.setVar('ALLOW_EMPTY:%s-image-%s' % (kname, typelower), True)
 
-        if d.getVar('KERNEL_IMAGETYPE_SYMLINK') == '1':
+        if bb.utils.to_boolean(d.getVar('KERNEL_IMAGETYPE_SYMLINK'), False):
             d.prependVar('pkg_postinst:%s-image-%s' % (kname,typelower), """set +e
 if [ -n "$D" ]; then
     ln -sf %s-${KERNEL_VERSION} $D/${KERNEL_IMAGEDEST}/%s > /dev/null 2>&1
@@ -364,7 +364,7 @@ KERNEL_DEBUG_TIMESTAMPS ??= "0"
 kernel_do_compile() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS MACHINE
 
-	if [ "${KERNEL_DEBUG_TIMESTAMPS}" != "1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('KERNEL_DEBUG_TIMESTAMPS'), False)}" != "True" ]; then
 		# kernel sources do not use do_unpack, so SOURCE_DATE_EPOCH may not
 		# be set....
 		if [ "${SOURCE_DATE_EPOCH}" = "" -o "${SOURCE_DATE_EPOCH}" = "0" ]; then
@@ -414,7 +414,7 @@ addtask transform_kernel after do_compile before do_install
 do_compile_kernelmodules() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS MACHINE
 
-	if [ "${KERNEL_DEBUG_TIMESTAMPS}" != "1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('KERNEL_DEBUG_TIMESTAMPS'), False)}" != "True" ]; then
 		# kernel sources do not use do_unpack, so SOURCE_DATE_EPOCH may not
 		# be set....
 		if [ "${SOURCE_DATE_EPOCH}" = "" -o "${SOURCE_DATE_EPOCH}" = "0" ]; then
@@ -851,7 +851,7 @@ kernel_do_deploy() {
 		if [ -n "${KERNEL_IMAGE_LINK_NAME}" ] ; then
 			ln -sf $baseName${KERNEL_IMAGE_BIN_EXT} $deployDir/$imageType-${KERNEL_IMAGE_LINK_NAME}${KERNEL_IMAGE_BIN_EXT}
 		fi
-		if [ "${KERNEL_IMAGETYPE_SYMLINK}" = "1" ] ; then
+		if [ "${@bb.utils.to_boolean(d.getVar('KERNEL_IMAGETYPE_SYMLINK'), False)}" = "True" ] ; then
 			ln -sf $baseName${KERNEL_IMAGE_BIN_EXT} $deployDir/$imageType
 		fi
 	done
diff --git a/meta/classes-recipe/libc-package.bbclass b/meta/classes-recipe/libc-package.bbclass
index 095f7436205..021f005062e 100644
--- a/meta/classes-recipe/libc-package.bbclass
+++ b/meta/classes-recipe/libc-package.bbclass
@@ -18,25 +18,25 @@ GLIBC_INTERNAL_USE_BINARY_LOCALE ?= "ondevice"
 GLIBC_SPLIT_LC_PACKAGES ?= "0"
 
 python __anonymous () {
-    enabled = d.getVar("ENABLE_BINARY_LOCALE_GENERATION")
+    enabled = bb.utils.to_boolean(d.getVar("ENABLE_BINARY_LOCALE_GENERATION"), False)
 
     pn = d.getVar("PN")
     if pn.endswith("-initial"):
         enabled = False
 
-    if enabled and int(enabled):
+    if enabled:
         import re
 
         target_arch = d.getVar("TARGET_ARCH")
         binary_arches = d.getVar("BINARY_LOCALE_ARCHES") or ""
-        use_cross_localedef = d.getVar("LOCALE_GENERATION_WITH_CROSS-LOCALEDEF") or ""
+        use_cross_localedef = bb.utils.to_boolean(d.getVar("LOCALE_GENERATION_WITH_CROSS-LOCALEDEF"), False)
 
         for regexp in binary_arches.split(" "):
             r = re.compile(regexp)
 
             if r.match(target_arch):
                 depends = d.getVar("DEPENDS")
-                if use_cross_localedef == "1" :
+                if use_cross_localedef:
                     depends = "%s cross-localedef-native" % depends
                 else:
                     depends = "%s qemu-native" % depends
@@ -226,8 +226,7 @@ python package_do_split_gconvs () {
 
     def output_locale_binary_rdepends(name, pkgname, locale, encoding):
         dep = legitimize_package_name('%s-binary-localedata-%s' % (bpn, name))
-        lcsplit = d.getVar('GLIBC_SPLIT_LC_PACKAGES')
-        if lcsplit and int(lcsplit):
+        if bb.utils.to_boolean(d.getVar('GLIBC_SPLIT_LC_PACKAGES'), False):
             d.appendVar('PACKAGES', ' ' + dep)
             d.setVar('ALLOW_EMPTY:%s' % dep, True)
         d.setVar('RDEPENDS:%s' % pkgname, mlprefix + dep)
@@ -242,8 +241,8 @@ python package_do_split_gconvs () {
         gconvpath = oe.path.join(treedir, "iconvdata")
         outputpath = oe.path.join(treedir, binary_locales_dir)
 
-        use_cross_localedef = d.getVar("LOCALE_GENERATION_WITH_CROSS-LOCALEDEF") or "0"
-        if use_cross_localedef == "1":
+        use_cross_localedef = bb.utils.to_boolean(d.getVar("LOCALE_GENERATION_WITH_CROSS-LOCALEDEF"), False)
+        if use_cross_localedef:
             target_arch = d.getVar('TARGET_ARCH')
             locale_arch_options = { \
                 "arc":     " --uint32-align=4 --little-endian ", \
@@ -367,8 +366,7 @@ python package_do_split_gconvs () {
         bb.build.exec_func("do_collect_bins_from_locale_tree", d)
 
     if use_bin in ('compile', 'precompiled'):
-        lcsplit = d.getVar('GLIBC_SPLIT_LC_PACKAGES')
-        if lcsplit and int(lcsplit):
+        if bb.utils.to_boolean(d.getVar('GLIBC_SPLIT_LC_PACKAGES'), False):
             do_split_packages(d, binary_locales_dir, file_regex=r'^(.*/LC_\w+)', \
                 output_pattern=bpn+'-binary-localedata-%s', \
                 description='binary locale definition for %s', recursive=True,
diff --git a/meta/classes-recipe/license_image.bbclass b/meta/classes-recipe/license_image.bbclass
index d96ae589a68..bf02263c793 100644
--- a/meta/classes-recipe/license_image.bbclass
+++ b/meta/classes-recipe/license_image.bbclass
@@ -184,9 +184,9 @@ def write_license_files(d, license_manifest, pkg_dic, rootfs):
     # - Just copy the manifest
     # - Copy the manifest and the license directories
     # With both options set we see a .5 M increase in core-image-minimal
-    copy_lic_manifest = d.getVar('COPY_LIC_MANIFEST')
-    copy_lic_dirs = d.getVar('COPY_LIC_DIRS')
-    if rootfs and copy_lic_manifest == "1":
+    copy_lic_manifest = bb.utils.to_boolean(d.getVar('COPY_LIC_MANIFEST'), False)
+    copy_lic_dirs = bb.utils.to_boolean(d.getVar('COPY_LIC_DIRS'), False)
+    if rootfs and copy_lic_manifest:
         rootfs_license_dir = rootfs + d.getVar('ROOTFS_LICENSE_DIR')
         bb.utils.mkdirhier(rootfs_license_dir)
         rootfs_license_manifest = os.path.join(rootfs_license_dir,
@@ -194,7 +194,7 @@ def write_license_files(d, license_manifest, pkg_dic, rootfs):
         if not os.path.exists(rootfs_license_manifest):
             oe.path.copyhardlink(license_manifest, rootfs_license_manifest)
 
-        if copy_lic_dirs == "1":
+        if copy_lic_dirs:
             for pkg in sorted(pkg_dic):
                 pkg_rootfs_license_dir = os.path.join(rootfs_license_dir, pkg)
                 bb.utils.mkdirhier(pkg_rootfs_license_dir)
diff --git a/meta/classes-recipe/packagegroup.bbclass b/meta/classes-recipe/packagegroup.bbclass
index 460163a1e90..4f216ec6a3b 100644
--- a/meta/classes-recipe/packagegroup.bbclass
+++ b/meta/classes-recipe/packagegroup.bbclass
@@ -30,7 +30,7 @@ inherit_defer ${@oe.utils.ifelse(d.getVar('PACKAGE_ARCH_EXPANDED') == 'all', 'al
 # Also mark all packages as ALLOW_EMPTY
 python () {
     packages = d.getVar('PACKAGES').split()
-    if d.getVar('PACKAGEGROUP_DISABLE_COMPLEMENTARY') != '1':
+    if not bb.utils.to_boolean(d.getVar('PACKAGEGROUP_DISABLE_COMPLEMENTARY'), False):
         types = ['', '-dbg', '-dev']
         if bb.utils.contains('DISTRO_FEATURES', 'ptest', True, False, d):
             types.append('-ptest')
diff --git a/meta/classes-recipe/uboot-sign.bbclass b/meta/classes-recipe/uboot-sign.bbclass
index 1fe59135f20..83587101655 100644
--- a/meta/classes-recipe/uboot-sign.bbclass
+++ b/meta/classes-recipe/uboot-sign.bbclass
@@ -179,7 +179,7 @@ DEPENDS:append = " ${@'kernel-signing-keys-native' if bb.utils.to_boolean(d.getV
 python() {
     # We need u-boot-tools-native if we're creating a U-Boot fitImage
     sign = d.getBool('UBOOT_SIGN_ENABLE')
-    if d.getVar('UBOOT_FITIMAGE_ENABLE') == '1' or sign:
+    if bb.utils.to_boolean(d.getVar('UBOOT_FITIMAGE_ENABLE'), False) or sign:
         d.appendVar('DEPENDS', " u-boot-tools-native dtc-native")
 }
 
@@ -222,7 +222,7 @@ concat_dtb() {
 
 	# If we're not using a signed u-boot fit, concatenate SPL w/o DTB & U-Boot DTB
 	# with public key (otherwise U-Boot will be packaged by uboot_fitimage_assemble)
-	if [ "${SPL_SIGN_ENABLE}" != "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" != "True" ] ; then
 		if [ ! -e "${UBOOT_DTB_BINARY}" ]; then
 			bbwarn "Failure while adding public key to u-boot binary. Verified boot won't be available."
 			return
@@ -327,11 +327,11 @@ deploy_spl_dtb() {
 }
 
 do_uboot_generate_rsa_keys() {
-	if [ "${SPL_SIGN_ENABLE}" = "0" ] && [ "${UBOOT_FIT_GENERATE_KEYS}" = "1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "False" ] && [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FIT_GENERATE_KEYS'), False)}" = "True" ]; then
 		bbwarn "UBOOT_FIT_GENERATE_KEYS is set to 1 eventhough SPL_SIGN_ENABLE is set to 0. The keys will not be generated as they won't be used."
 	fi
 
-	if [ "${SPL_SIGN_ENABLE}" = "1" ] && [ "${UBOOT_FIT_GENERATE_KEYS}" = "1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] && [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FIT_GENERATE_KEYS'), False)}" = "True" ]; then
 
 		# Generate keys only if they don't already exist
 		if [ ! -f "${SPL_SIGN_KEYDIR}/${SPL_SIGN_KEYNAME}".key ] || \
@@ -359,7 +359,7 @@ addtask uboot_generate_rsa_keys before do_uboot_assemble_fitimage after do_compi
 # Write the hash and signature nodes of the image node being written, as
 # SPL_SIGN_CONF and SPL_SIGN_INDIVIDUAL ask for them
 uboot_fitimage_image_signing() {
-	if [ "${SPL_SIGN_ENABLE}" = "1" ] && [ "${SPL_SIGN_CONF}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] && [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_CONF'), False)}" = "True" ] ; then
 		cat << EOF >> ${UBOOT_ITS}
             hash-1 {
                 algo = "${UBOOT_FIT_HASH_ALG}";
@@ -367,7 +367,7 @@ uboot_fitimage_image_signing() {
 EOF
 	fi
 
-	if [ "${SPL_SIGN_ENABLE}" = "1" ] && [ "${SPL_SIGN_INDIVIDUAL}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] && [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_INDIVIDUAL'), False)}" = "True" ] ; then
 		cat << EOF >> ${UBOOT_ITS}
             signature {
                 algo = "${UBOOT_FIT_HASH_ALG},${UBOOT_FIT_SIGN_ALG}";
@@ -493,7 +493,7 @@ uboot_fitimage_configuration() {
             ${conf_fdt}
 EOF
 
-	if [ "${SPL_SIGN_ENABLE}" = "1" ] && [ "${SPL_SIGN_CONF}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] && [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_CONF'), False)}" = "True" ] ; then
 		cat << EOF >> ${UBOOT_ITS}
             signature {
                 algo = "${UBOOT_FIT_HASH_ALG},${UBOOT_FIT_SIGN_ALG}";
@@ -513,10 +513,10 @@ EOF
 # loadables
 uboot_fitimage_user_configuration() {
 	images="uboot fdt ${UBOOT_FIT_LOADABLES}"
-	if [ "${UBOOT_FIT_TEE}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FIT_TEE'), False)}" = "True" ] ; then
 		images="$images tee"
 	fi
-	if [ "${UBOOT_FIT_ARM_TRUSTED_FIRMWARE}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FIT_ARM_TRUSTED_FIRMWARE'), False)}" = "True" ] ; then
 		images="$images atf"
 	fi
 
@@ -608,7 +608,7 @@ EOF
 	cat << EOF >> ${UBOOT_ITS}
         };
 EOF
-	if [ "${UBOOT_FIT_TEE}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FIT_TEE'), False)}" = "True" ] ; then
 		# Listed behind U-Boot: an SPL handing off to the ARM Trusted
 		# Firmware only describes the images it loaded to the next stage
 		# once it has loaded the one it appends the device tree to.
@@ -616,7 +616,7 @@ EOF
 		uboot_fitimage_tee
 	fi
 
-	if [ "${UBOOT_FIT_ARM_TRUSTED_FIRMWARE}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FIT_ARM_TRUSTED_FIRMWARE'), False)}" = "True" ] ; then
 		conf_loadables="\"atf\", ${conf_loadables}"
 		uboot_fitimage_atf
 	fi
@@ -668,16 +668,16 @@ EOF
 		-f ${UBOOT_ITS} \
 		${UBOOT_FITIMAGE_BINARY}
 
-	if [ "${SPL_SIGN_ENABLE}" = "1" ] ; then
-		if [ "${SPL_SIGN_CONF}" != "1" ] && [ "${SPL_SIGN_INDIVIDUAL}" != "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] ; then
+		if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_CONF'), False)}" != "True" ] && [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_INDIVIDUAL'), False)}" != "True" ] ; then
 			bbfatal "SPL_SIGN_ENABLE=1 requires SPL_SIGN_CONF=1 or SPL_SIGN_INDIVIDUAL=1"
 		fi
 
-		if [ "${SPL_SIGN_CONF}" != "1" ] ; then
+		if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_CONF'), False)}" != "True" ] ; then
 			bbwarn "SPL_SIGN_CONF is disabled. FIT configuration signing is recommended for SPL verified boot."
 		fi
 
-		if [ "${SPL_SIGN_INDIVIDUAL}" = "1" ] ; then
+		if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_INDIVIDUAL'), False)}" = "True" ] ; then
 			bbwarn "SPL_SIGN_INDIVIDUAL=1 is enabled for compatibility only. It is INSECURE. Individual image signatures do not replace configuration signing."
 		fi
 
@@ -732,11 +732,11 @@ uboot_assemble_fitimage_helper() {
 		concat_dtb "$type" "$binary"
 	fi
 
-	if [ "${UBOOT_FITIMAGE_ENABLE}" = "1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FITIMAGE_ENABLE'), False)}" = "True" ]; then
 		uboot_fitimage_assemble
 	fi
 
-	if [ "${SPL_SIGN_ENABLE}" = "1" ] && [ -n "${SPL_DTB_BINARY}" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] && [ -n "${SPL_DTB_BINARY}" ] ; then
 		concat_spl_dtb
 	fi
 }
@@ -776,7 +776,7 @@ deploy_helper() {
 		deploy_dtb $type
 	fi
 
-	if [ "${UBOOT_FITIMAGE_ENABLE}" = "1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FITIMAGE_ENABLE'), False)}" = "True" ]; then
 		if [ -n "${type}" ]; then
 			uboot_its_image="u-boot-its-${type}-${PV}-${PR}"
 			uboot_fitimage_image="u-boot-fitImage-${type}-${PV}-${PR}"
@@ -794,7 +794,7 @@ deploy_helper() {
 		fi
 	fi
 
-	if [ "${SPL_SIGN_ENABLE}" = "1" ] && [ -n "${SPL_DTB_BINARY}" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] && [ -n "${SPL_DTB_BINARY}" ] ; then
 		deploy_spl_dtb $type
 	fi
 }
@@ -827,14 +827,14 @@ do_deploy:prepend() {
 		ln -sf ${UBOOT_NODTB_IMAGE} ${DEPLOYDIR}/${UBOOT_NODTB_BINARY}
 	fi
 
-	if [ "${UBOOT_FITIMAGE_ENABLE}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FITIMAGE_ENABLE'), False)}" = "True" ] ; then
 		ln -sf ${UBOOT_ITS_IMAGE} ${DEPLOYDIR}/${UBOOT_ITS}
 		ln -sf ${UBOOT_ITS_IMAGE} ${DEPLOYDIR}/${UBOOT_ITS_SYMLINK}
 		ln -sf ${UBOOT_FITIMAGE_IMAGE} ${DEPLOYDIR}/${UBOOT_FITIMAGE_BINARY}
 		ln -sf ${UBOOT_FITIMAGE_IMAGE} ${DEPLOYDIR}/${UBOOT_FITIMAGE_SYMLINK}
 	fi
 
-	if [ "${SPL_SIGN_ENABLE}" = "1" ] && [ -n "${SPL_DTB_BINARY}" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] && [ -n "${SPL_DTB_BINARY}" ] ; then
 		ln -sf ${SPL_DTB_IMAGE} ${DEPLOYDIR}/${SPL_DTB_SYMLINK}
 		ln -sf ${SPL_DTB_IMAGE} ${DEPLOYDIR}/${SPL_DTB_BINARY}
 		ln -sf ${SPL_NODTB_IMAGE} ${DEPLOYDIR}/${SPL_NODTB_SYMLINK}
@@ -845,7 +845,7 @@ do_deploy:prepend() {
 do_deploy:append() {
 	# If we're creating a u-boot fitImage, point u-boot.bin
 	# symlink since it might get used by image recipes
-	if [ "${UBOOT_FITIMAGE_ENABLE}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FITIMAGE_ENABLE'), False)}" = "True" ] ; then
 		ln -sf ${UBOOT_FITIMAGE_IMAGE} ${DEPLOYDIR}/${UBOOT_BINARY}
 		ln -sf ${UBOOT_FITIMAGE_IMAGE} ${DEPLOYDIR}/${UBOOT_SYMLINK}
 	fi
diff --git a/meta/classes-recipe/update-rc.d.bbclass b/meta/classes-recipe/update-rc.d.bbclass
index a19e7047411..3ece36f826a 100644
--- a/meta/classes-recipe/update-rc.d.bbclass
+++ b/meta/classes-recipe/update-rc.d.bbclass
@@ -117,7 +117,7 @@ python populate_packages_updatercd () {
 
     # Check that this class isn't being inhibited (generally, by
     # systemd.bbclass) before doing any work.
-    if not d.getVar("INHIBIT_UPDATERCD_BBCLASS"):
+    if not bb.utils.to_boolean(d.getVar("INHIBIT_UPDATERCD_BBCLASS"), False):
         pkgs = d.getVar('INITSCRIPT_PACKAGES')
         if pkgs == None:
             pkgs = d.getVar('UPDATERCPN')
diff --git a/meta/classes/buildhistory.bbclass b/meta/classes/buildhistory.bbclass
index ce6ef8971a9..805895ab137 100644
--- a/meta/classes/buildhistory.bbclass
+++ b/meta/classes/buildhistory.bbclass
@@ -842,7 +842,7 @@ END
 python buildhistory_eventhandler() {
     if (e.data.getVar('BUILDHISTORY_FEATURES') or "").strip():
         if isinstance(e, bb.event.BuildCompleted):
-            if e.data.getVar("BUILDHISTORY_COMMIT") == "1":
+            if bb.utils.to_boolean(e.data.getVar("BUILDHISTORY_COMMIT"), False):
                 bb.note("Writing buildhistory")
                 bb.build.exec_func("buildhistory_write_sigs", d)
                 import time
diff --git a/meta/lib/oe/package.py b/meta/lib/oe/package.py
index 25e7e64aa22..7fa2deee962 100644
--- a/meta/lib/oe/package.py
+++ b/meta/lib/oe/package.py
@@ -1382,7 +1382,7 @@ def populate_packages(d):
     bb.utils.mkdirhier(outdir)
     os.chdir(dvar)
 
-    autodebug = not (d.getVar("NOAUTOPACKAGEDEBUG") or False)
+    autodebug = not bb.utils.to_boolean(d.getVar("NOAUTOPACKAGEDEBUG"), False)
 
     split_source_package = (d.getVar('PACKAGE_DEBUG_SPLIT_STYLE') == 'debug-with-srcpkg')
 
diff --git a/meta/lib/oe/package_manager/ipk/rootfs.py b/meta/lib/oe/package_manager/ipk/rootfs.py
index 3509413d87b..408a2a032d7 100644
--- a/meta/lib/oe/package_manager/ipk/rootfs.py
+++ b/meta/lib/oe/package_manager/ipk/rootfs.py
@@ -132,7 +132,7 @@ class PkgRootfs(DpkgOpkgRootfs):
         self.opkg_conf = self.d.getVar("IPKGCONF_TARGET")
         self.pkg_archs = self.d.getVar("ALL_MULTILIB_PACKAGE_ARCHS")
 
-        self.inc_opkg_image_gen = self.d.getVar('INC_IPK_IMAGE_GEN') or ""
+        self.inc_opkg_image_gen = bb.utils.to_boolean(self.d.getVar('INC_IPK_IMAGE_GEN'), False)
         if self._remove_old_rootfs():
             bb.utils.remove(self.image_rootfs, True)
             self.pm = OpkgPM(d,
@@ -225,7 +225,7 @@ class PkgRootfs(DpkgOpkgRootfs):
     image and the new full manifest in the current image.
     '''
     def _remove_extra_packages(self, pkgs_initial_install):
-        if self.inc_opkg_image_gen == "1":
+        if self.inc_opkg_image_gen:
             # Parse full manifest in previous existing image creation session
             old_full_manifest = self.manifest.parse_full_manifest()
 
@@ -252,7 +252,7 @@ class PkgRootfs(DpkgOpkgRootfs):
     and BAD_RECOMMENDATIONS' has been changed.
     '''
     def _remove_old_rootfs(self):
-        if self.inc_opkg_image_gen != "1":
+        if not self.inc_opkg_image_gen:
             return True
 
         vars_list_file = self.d.expand('${T}/vars_list')
@@ -292,7 +292,7 @@ class PkgRootfs(DpkgOpkgRootfs):
         if self.progress_reporter:
             self.progress_reporter.next_stage()
 
-        if self.inc_opkg_image_gen == "1":
+        if self.inc_opkg_image_gen:
             self._remove_extra_packages(pkgs_to_install)
 
         if self.progress_reporter:
@@ -323,7 +323,7 @@ class PkgRootfs(DpkgOpkgRootfs):
 
         execute_pre_post_process(self.d, opkg_post_process_cmds)
 
-        if self.inc_opkg_image_gen == "1":
+        if self.inc_opkg_image_gen:
             self.pm.backup_packaging_data()
 
         if self.progress_reporter:
diff --git a/meta/lib/oe/package_manager/rpm/rootfs.py b/meta/lib/oe/package_manager/rpm/rootfs.py
index 19ec2e47906..48d669e9da6 100644
--- a/meta/lib/oe/package_manager/rpm/rootfs.py
+++ b/meta/lib/oe/package_manager/rpm/rootfs.py
@@ -27,8 +27,8 @@ class PkgRootfs(Rootfs):
                         self.d.getVar('TARGET_VENDOR')
                         )
 
-        self.inc_rpm_image_gen = self.d.getVar('INC_RPM_IMAGE_GEN')
-        if self.inc_rpm_image_gen != "1":
+        self.inc_rpm_image_gen = bb.utils.to_boolean(self.d.getVar('INC_RPM_IMAGE_GEN'), False)
+        if not self.inc_rpm_image_gen:
             bb.utils.remove(self.image_rootfs, True)
         else:
             self.pm.recovery_packaging_data()
@@ -42,7 +42,7 @@ class PkgRootfs(Rootfs):
     old installed manifest.
     '''
     def _create_incremental(self, pkgs_initial_install):
-        if self.inc_rpm_image_gen == "1":
+        if self.inc_rpm_image_gen:
 
             pkgs_to_install = list()
             for pkg_type in pkgs_initial_install:
@@ -79,7 +79,7 @@ class PkgRootfs(Rootfs):
         if self.progress_reporter:
             self.progress_reporter.next_stage()
 
-        if self.inc_rpm_image_gen == "1":
+        if self.inc_rpm_image_gen:
             self._create_incremental(pkgs_to_install)
 
         if self.progress_reporter:
@@ -117,7 +117,7 @@ class PkgRootfs(Rootfs):
 
         execute_pre_post_process(self.d, rpm_post_process_cmds)
 
-        if self.inc_rpm_image_gen == "1":
+        if self.inc_rpm_image_gen:
             self.pm.backup_packaging_data()
 
         if self.progress_reporter:
diff --git a/meta/lib/oe/sanity.py b/meta/lib/oe/sanity.py
index bf838699262..244914e1424 100644
--- a/meta/lib/oe/sanity.py
+++ b/meta/lib/oe/sanity.py
@@ -648,7 +648,7 @@ def check_sanity_version_change(status, d):
     if netcheck:
         status.network_error = True
 
-    nolibs = d.getVar('NO32LIBS')
+    nolibs = bb.utils.to_boolean(d.getVar('NO32LIBS') or None)
     if not nolibs:
         lib32path = '/lib'
         if os.path.exists('/lib64') and ( os.path.islink('/lib64') or os.path.islink('/lib') ):
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index 2fca11e91d2..310a59e5a06 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -346,11 +346,11 @@ class FitImageTestCase(OESelftestTestCase):
         This is needed for testing the presence of the corresponding nodes in the its file and the FIT image.
         For arm64 this is more or less a hard dependency because the BL31 binary is needed for the build to succeed.
         """
-        if bb_vars.get('UBOOT_FIT_ARM_TRUSTED_FIRMWARE') == "1":
+        if bb.utils.to_boolean(bb_vars.get('UBOOT_FIT_ARM_TRUSTED_FIRMWARE'), False):
             dummy_atf = os.path.join(self.builddir, bb_vars['UBOOT_FIT_ARM_TRUSTED_FIRMWARE_IMAGE'])
             FitImageTestCase._gen_elf64_dummy(dummy_atf)
 
-        if bb_vars.get('UBOOT_FIT_TEE') == "1":
+        if bb.utils.to_boolean(bb_vars.get('UBOOT_FIT_TEE'), False):
             dummy_tee = os.path.join(self.builddir, bb_vars['UBOOT_FIT_TEE_IMAGE'])
             FitImageTestCase._gen_elf64_dummy(dummy_tee)
 
@@ -2081,9 +2081,9 @@ class UBootFitImageTests(FitImageTestCase):
     def _get_req_its_paths(self, bb_vars):
         # image nodes
         images = [ 'uboot', 'fdt',  ]
-        if bb_vars['UBOOT_FIT_TEE'] == "1":
+        if bb.utils.to_boolean(bb_vars['UBOOT_FIT_TEE'], False):
             images.append('tee')
-        if bb_vars['UBOOT_FIT_ARM_TRUSTED_FIRMWARE'] == "1":
+        if bb.utils.to_boolean(bb_vars['UBOOT_FIT_ARM_TRUSTED_FIRMWARE'], False):
             images.append('atf')
         images += UBootFitImageTests._get_uboot_loadables(bb_vars)
         # if bb_vars['UBOOT_FIT_USER_SETTINGS']:
@@ -2091,9 +2091,9 @@ class UBootFitImageTests(FitImageTestCase):
         # configuration nodes
         configurations = UBootFitImageTests._get_uboot_configurations(bb_vars)
 
-        spl_sign_enable = bb_vars['SPL_SIGN_ENABLE'] == "1"
-        spl_sign_individual = spl_sign_enable and bb_vars['SPL_SIGN_INDIVIDUAL'] == "1"
-        spl_sign_conf = spl_sign_enable and bb_vars['SPL_SIGN_CONF'] == "1"
+        spl_sign_enable = bb.utils.to_boolean(bb_vars['SPL_SIGN_ENABLE'], False)
+        spl_sign_individual = spl_sign_enable and bb.utils.to_boolean(bb_vars['SPL_SIGN_INDIVIDUAL'], False)
+        spl_sign_conf = spl_sign_enable and bb.utils.to_boolean(bb_vars['SPL_SIGN_CONF'], False)
 
         # Create a list of paths for all image and configuration nodes
         req_its_paths = []
@@ -2134,7 +2134,7 @@ class UBootFitImageTests(FitImageTestCase):
             'arch = "%s";' % bb_vars['UBOOT_ARCH'],
             'compression = "none";',
         ]
-        if bb_vars['UBOOT_FIT_TEE'] == "1":
+        if bb.utils.to_boolean(bb_vars['UBOOT_FIT_TEE'], False):
             its_field_check += [
                 'description = "Trusted Execution Environment";',
                 'data = /incbin/("%s");' % bb_vars['UBOOT_FIT_TEE_IMAGE'],
@@ -2146,7 +2146,7 @@ class UBootFitImageTests(FitImageTestCase):
                 'compression = "none";',
             ]
             loadables.append("tee")
-        if bb_vars['UBOOT_FIT_ARM_TRUSTED_FIRMWARE'] == "1":
+        if bb.utils.to_boolean(bb_vars['UBOOT_FIT_ARM_TRUSTED_FIRMWARE'], False):
             its_field_check += [
                 'description = "ARM Trusted Firmware";',
                 'data = /incbin/("%s");' % bb_vars['UBOOT_FIT_ARM_TRUSTED_FIRMWARE_IMAGE'],
@@ -2180,7 +2180,7 @@ class UBootFitImageTests(FitImageTestCase):
             'loadables = "%s";' % '", "'.join(loadables),
             'fdt = "fdt";',
         ]
-        if bb_vars['SPL_SIGN_ENABLE'] == "1" and bb_vars['SPL_SIGN_CONF'] == "1":
+        if bb.utils.to_boolean(bb_vars['SPL_SIGN_ENABLE'], False) and bb.utils.to_boolean(bb_vars['SPL_SIGN_CONF'], False):
             sign_images = []
             if bb_vars.get('UBOOT_FIT_CONF_FIRMWARE'):
                 sign_images.append("firmware")
@@ -2198,7 +2198,7 @@ class UBootFitImageTests(FitImageTestCase):
                 sign_images.append("firmware")
             its_field_check.append('loadables = "%s";' % '", "'.join(settings['loadables']))
             sign_images.append("loadables")
-            if bb_vars['SPL_SIGN_ENABLE'] == "1" and bb_vars['SPL_SIGN_CONF'] == "1":
+            if bb.utils.to_boolean(bb_vars['SPL_SIGN_ENABLE'], False) and bb.utils.to_boolean(bb_vars['SPL_SIGN_CONF'], False):
                 its_field_check.append('sign-images = "%s";' % '", "'.join(sign_images))
         return its_field_check
 
@@ -2208,7 +2208,7 @@ class UBootFitImageTests(FitImageTestCase):
         return {}
 
     def _get_req_sigvalues_image(self, bb_vars):
-        if bb_vars['SPL_SIGN_ENABLE'] != "1":
+        if not bb.utils.to_boolean(bb_vars['SPL_SIGN_ENABLE'], False):
             return {}
         req_sigvalues_image = {
             'algo': '"%s,%s"' % (bb_vars['UBOOT_FIT_HASH_ALG'], bb_vars['UBOOT_FIT_SIGN_ALG']),
@@ -2233,14 +2233,14 @@ class UBootFitImageTests(FitImageTestCase):
                 "Type": "Flat Device Tree",
             }
         }
-        if bb_vars['UBOOT_FIT_TEE'] == "1":
+        if bb.utils.to_boolean(bb_vars['UBOOT_FIT_TEE'], False):
             loadables.append("tee")
             req_sections['tee'] = {
                 "Type": "Trusted Execution Environment Image",
                 # "Load Address": bb_vars['UBOOT_FIT_TEE_LOADADDRESS'], not printed by mkimage?
                 # "Entry Point": bb_vars['UBOOT_FIT_TEE_ENTRYPOINT'], not printed by mkimage?
             }
-        if bb_vars['UBOOT_FIT_ARM_TRUSTED_FIRMWARE'] == "1":
+        if bb.utils.to_boolean(bb_vars['UBOOT_FIT_ARM_TRUSTED_FIRMWARE'], False):
             loadables.insert(0, "atf")
             req_sections['atf'] = {
                 "Type": "Firmware",
@@ -2278,29 +2278,29 @@ class UBootFitImageTests(FitImageTestCase):
         # Add signing related properties if needed
         uboot_fit_hash_alg = bb_vars['UBOOT_FIT_HASH_ALG']
         uboot_fit_sign_alg = bb_vars['UBOOT_FIT_SIGN_ALG']
-        spl_sign_enable = bb_vars['SPL_SIGN_ENABLE']
+        spl_sign_enable = bb.utils.to_boolean(bb_vars['SPL_SIGN_ENABLE'], False)
         spl_sign_keyname = bb_vars['SPL_SIGN_KEYNAME']
-        spl_sign_conf = bb_vars['SPL_SIGN_CONF']
-        spl_sign_individual = bb_vars['SPL_SIGN_INDIVIDUAL']
+        spl_sign_conf = bb.utils.to_boolean(bb_vars['SPL_SIGN_CONF'], False)
+        spl_sign_individual = bb.utils.to_boolean(bb_vars['SPL_SIGN_INDIVIDUAL'], False)
         num_signatures = 0
-        if spl_sign_enable == "1":
+        if spl_sign_enable:
             for section in req_sections:
                 if section in configurations:
-                    if spl_sign_conf == "1":
+                    if spl_sign_conf:
                         req_sections[section]['Sign algo'] = "%s,%s:%s" % \
                             (uboot_fit_hash_alg, uboot_fit_sign_alg, spl_sign_keyname)
                         num_signatures += 1
                 else:
-                    if spl_sign_conf == "1":
+                    if spl_sign_conf:
                         req_sections[section]['Hash algo'] = uboot_fit_hash_alg
-                    elif spl_sign_individual == "1":
+                    elif spl_sign_individual:
                         req_sections[section]['Sign algo'] = "%s,%s:%s" % \
                             (uboot_fit_hash_alg, uboot_fit_sign_alg, spl_sign_keyname)
                         num_signatures += 1
         return (req_sections, num_signatures)
 
     def  _check_signing(self, bb_vars, sections, req_sections, num_signatures, uboot_tools_bindir, fitimage_path):
-        if bb_vars['UBOOT_FITIMAGE_ENABLE'] == '1' and bb_vars['SPL_SIGN_ENABLE'] == "1":
+        if bb.utils.to_boolean(bb_vars['UBOOT_FITIMAGE_ENABLE'], False) and bb.utils.to_boolean(bb_vars['SPL_SIGN_ENABLE'], False):
             self.logger.debug("Verifying signatures in the FIT image")
         else:
             self.logger.debug("FIT image is not signed. Signature verification is not needed.")
@@ -2326,14 +2326,14 @@ class UBootFitImageTests(FitImageTestCase):
             dtc_bindir = FitImageTestCase._setup_native('dtc-native')
             spl_dtb_path = os.path.join(bb_vars['DEPLOY_DIR_IMAGE'], bb_vars['SPL_DTB_IMAGE'])
             key_dtb_path = "/signature/key-" + spl_sign_keyname
-            req_required = "conf" if bb_vars['SPL_SIGN_CONF'] == "1" else "image"
+            req_required = "conf" if bb.utils.to_boolean(bb_vars['SPL_SIGN_CONF'], False) else "image"
             self._verify_dtb_property(dtc_bindir, spl_dtb_path, key_dtb_path, "required", req_required)
             self._verify_dtb_property(dtc_bindir, spl_dtb_path, key_dtb_path, "algo",
                                       "%s,%s" % (uboot_fit_hash_alg, uboot_fit_sign_alg))
             self._verify_dtb_property(dtc_bindir, spl_dtb_path, key_dtb_path, "key-name-hint", spl_sign_keyname)
 
             # Check the signature of each configuration with the key in the SPL DTB
-            if bb_vars['SPL_SIGN_CONF'] == "1":
+            if bb.utils.to_boolean(bb_vars['SPL_SIGN_CONF'], False):
                 for configuration in UBootFitImageTests._get_uboot_configurations(bb_vars):
                     self._verify_fit_image_signature(uboot_tools_bindir, fitimage_path, spl_dtb_path, configuration)
 
diff --git a/meta/recipes-core/busybox/busybox.inc b/meta/recipes-core/busybox/busybox.inc
index 2c25e0734b5..894e7430fff 100644
--- a/meta/recipes-core/busybox/busybox.inc
+++ b/meta/recipes-core/busybox/busybox.inc
@@ -160,7 +160,7 @@ do_compile() {
 	cp .config.orig .config
 	cp include/autoconf.h.orig include/autoconf.h
 
-	if [ "${BUSYBOX_SPLIT_SUID}" = "1" -a x`grep "CONFIG_FEATURE_INDIVIDUAL=y" .config` = x ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('BUSYBOX_SPLIT_SUID'), False)}" = "True" -a x`grep "CONFIG_FEATURE_INDIVIDUAL=y" .config` = x ]; then
 		# Guard againt interrupted do_compile: clean temporary files.
 		rm -f .config.app.suid .config.app.nosuid .config.disable.apps .config.nonapps
 
@@ -244,7 +244,7 @@ do_install () {
 		# Install ${base_bindir}/busybox, and the ${base_bindir}/sh link so the postinst script
 		# can run. Let update-alternatives handle the rest.
 		install -d ${D}${base_bindir}
-		if [ "${BUSYBOX_SPLIT_SUID}" = "1" ]; then
+		if [ "${@bb.utils.to_boolean(d.getVar('BUSYBOX_SPLIT_SUID'), False)}" = "True" ]; then
 			if [ -e ${B}/busybox.suid ]; then
 				install -m 4755 ${B}/busybox.suid ${D}${base_bindir}
 			fi
diff --git a/meta/recipes-core/glibc/glibc-package.inc b/meta/recipes-core/glibc/glibc-package.inc
index 7538e022bbd..82943fd8f4b 100644
--- a/meta/recipes-core/glibc/glibc-package.inc
+++ b/meta/recipes-core/glibc/glibc-package.inc
@@ -271,7 +271,7 @@ stash_locale_package_cleanup() {
 }
 
 python populate_packages:prepend () {
-    if d.getVar('DEBIAN_NAMES'):
+    if bb.utils.to_boolean(d.getVar('DEBIAN_NAMES'), False):
         pkgs = d.getVar('PACKAGES').split()
         bpn = d.getVar('BPN')
         prefix = d.getVar('MLPREFIX') or ""
diff --git a/meta/recipes-core/libxml/libxml2_2.15.4.bb b/meta/recipes-core/libxml/libxml2_2.15.4.bb
index 84731a3135b..753c521d091 100644
--- a/meta/recipes-core/libxml/libxml2_2.15.4.bb
+++ b/meta/recipes-core/libxml/libxml2_2.15.4.bb
@@ -50,7 +50,7 @@ EXTRA_OECONF:class-nativesdk = "--without-legacy --with-c14n --with-zlib"
 
 python populate_packages:prepend () {
     # autonamer would call this libxml2-2, but we don't want that
-    if d.getVar('DEBIAN_NAMES'):
+    if bb.utils.to_boolean(d.getVar('DEBIAN_NAMES'), False):
         d.setVar('PKG:libxml2', '${MLPREFIX}libxml2')
 }
 
diff --git a/meta/recipes-devtools/pseudo/pseudo.inc b/meta/recipes-devtools/pseudo/pseudo.inc
index d150c8779db..1bf95117c63 100644
--- a/meta/recipes-devtools/pseudo/pseudo.inc
+++ b/meta/recipes-devtools/pseudo/pseudo.inc
@@ -49,10 +49,10 @@ maybe_make32() {
 	# We probably don't need to build 32-bit binaries.
 	make32=false
 	if [ "${SITEINFO_BITS}" = "64" ]; then
-		case "${NO32LIBS}" in
-		0)	make32=true
+		case "${@bb.utils.to_boolean(d.getVar('NO32LIBS') or None)}" in
+		False)	make32=true
 			;;
-		1)	make32=false
+		True)	make32=false
 			;;
 		*)	# If unset, build 32-bit if we think we can.
 			if [ -e "/usr/include/gnu/stubs-32.h" ]; then
diff --git a/meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb b/meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb
index 767610e0534..8aa76ea1b0c 100644
--- a/meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb
+++ b/meta/recipes-gnome/gtk+/gtk+3_3.24.52.bb
@@ -164,6 +164,6 @@ python populate_packages:prepend () {
 
     do_split_packages(d, printmodules_root, r'^libprintbackend-(.*)\.so$', 'gtk3-printbackend-%s', 'GTK printbackend module for %s')
 
-    if (d.getVar('DEBIAN_NAMES')):
+    if bb.utils.to_boolean(d.getVar('DEBIAN_NAMES'), False):
         d.setVar(d.expand('PKG:${PN}'), '${MLPREFIX}libgtk-3.0')
 }
diff --git a/meta/recipes-gnome/gtk+/gtk4_4.24.2.bb b/meta/recipes-gnome/gtk+/gtk4_4.24.2.bb
index 5964f791197..8aac387197a 100644
--- a/meta/recipes-gnome/gtk+/gtk4_4.24.2.bb
+++ b/meta/recipes-gnome/gtk+/gtk4_4.24.2.bb
@@ -128,6 +128,6 @@ RDEPENDS:${PN}-dev += "${@bb.utils.contains("PACKAGECONFIG", "wayland", "wayland
 python populate_packages:prepend () {
     import os.path
 
-    if (d.getVar('DEBIAN_NAMES')):
+    if bb.utils.to_boolean(d.getVar('DEBIAN_NAMES'), False):
         d.setVar(d.expand('PKG:${PN}'), '${MLPREFIX}libgtk-4.0')
 }
diff --git a/meta/recipes-graphics/x11-common/xserver-nodm-init_3.0.bb b/meta/recipes-graphics/x11-common/xserver-nodm-init_3.0.bb
index 169269eefb3..024986c6c17 100644
--- a/meta/recipes-graphics/x11-common/xserver-nodm-init_3.0.bb
+++ b/meta/recipes-graphics/x11-common/xserver-nodm-init_3.0.bb
@@ -19,7 +19,7 @@ PACKAGE_ARCH = "${MACHINE_ARCH}"
 
 inherit update-rc.d systemd features_check
 
-REQUIRED_DISTRO_FEATURES = "x11 ${@oe.utils.conditional('ROOTLESS_X', '1', 'pam', '', d)}"
+REQUIRED_DISTRO_FEATURES = "x11 ${@'pam' if bb.utils.to_boolean(d.getVar('ROOTLESS_X'), False) else ''}"
 
 PACKAGECONFIG ??= "blank"
 # dpms and screen saver will be on only if 'blank' is in PACKAGECONFIG
@@ -37,7 +37,7 @@ do_install() {
 
     BLANK_ARGS="${@bb.utils.contains('PACKAGECONFIG', 'blank', '', '-s 0 -dpms', d)}"
     NO_CURSOR_ARG="${@bb.utils.contains('PACKAGECONFIG', 'nocursor', '-nocursor', '', d)}"
-    if [ "${ROOTLESS_X}" = "1" ] ; then
+    if [ "${@bb.utils.to_boolean(d.getVar('ROOTLESS_X'), False)}" = "True" ] ; then
         XUSER_HOME="/home/xuser"
         XUSER="xuser"
         install -D capability.conf ${D}${sysconfdir}/security/capability.conf
@@ -62,7 +62,7 @@ do_install() {
     fi
 }
 
-RDEPENDS:${PN} = "xinit ${@oe.utils.conditional('ROOTLESS_X', '1', 'xuser-account libcap libcap-bin', '', d)}"
+RDEPENDS:${PN} = "xinit ${@'xuser-account libcap libcap-bin' if bb.utils.to_boolean(d.getVar('ROOTLESS_X'), False) else ''}"
 
 INITSCRIPT_NAME = "xserver-nodm"
 INITSCRIPT_PARAMS = "start 9 5 . stop 20 0 1 2 3 6 ."
diff --git a/meta/recipes-graphics/xorg-driver/xf86-video-intel_git.bb b/meta/recipes-graphics/xorg-driver/xf86-video-intel_git.bb
index fd8324409ea..b8abf80a8f7 100644
--- a/meta/recipes-graphics/xorg-driver/xf86-video-intel_git.bb
+++ b/meta/recipes-graphics/xorg-driver/xf86-video-intel_git.bb
@@ -29,7 +29,7 @@ PACKAGECONFIG[xvmc] = "--enable-xvmc,--disable-xvmc,libxvmc xcb-util"
 PACKAGECONFIG[tools] = "--enable-tools,--disable-tools,libxinerama libxcursor libxtst libxscrnsaver libxshmfence"
 
 # --enable-kms-only option is required by ROOTLESS_X
-EXTRA_OECONF += '${@oe.utils.conditional( "ROOTLESS_X", "1", " --enable-kms-only", "", d )}'
+EXTRA_OECONF += '${@' --enable-kms-only' if bb.utils.to_boolean(d.getVar('ROOTLESS_X'), False) else ''}'
 
 COMPATIBLE_HOST = '(i.86|x86_64).*-linux'
 
diff --git a/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb b/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb
index ebc53bcf56b..fb5d25b29e1 100644
--- a/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb
+++ b/meta/recipes-graphics/xorg-lib/libxft_2.3.9.bb
@@ -29,6 +29,6 @@ XORG_PN = "libXft"
 BBCLASSEXTEND = "native nativesdk"
 
 python populate_packages:prepend () {
-    if d.getVar('DEBIAN_NAMES'):
+    if bb.utils.to_boolean(d.getVar('DEBIAN_NAMES'), False):
         d.setVar('PKG:${PN}', '${MLPREFIX}libxft2')
 }
