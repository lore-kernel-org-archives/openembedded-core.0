Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9217.1797423929139150910
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:25:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=LUy79CzC;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so14063415e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 04:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797423928; x=1798028728; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sZi+B8p1e52MaFgnVQBwFfbzD9wMeVtmZsK6vs1X0iY=;
        b=LUy79CzCIiNHyokRKUbAhzHm3oubrElfYXL1TJO7fRbQHI7eQNma1+SqkeVcr7WYrc
         lBIZbk4IymQiAwEUmeKbcsft3A1VUBNWYNNJupi3EcAQCm2l2kYtrN68D0Cb+fT+bW6p
         geoXvkBDUaHKI/GzgwuW2h73y6CUEM7gVXn5E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423928; x=1798028728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sZi+B8p1e52MaFgnVQBwFfbzD9wMeVtmZsK6vs1X0iY=;
        b=sZZSr3u4xpITudcBg24+rcYXPThT54v7oPLIh+qfJpQz8LR5HjU4I3swUFQgBeoNPM
         3Ny3eKpIWgvRJBJayDrgPJbkngg38j2XHIUNOx7kYMrZ/8QAwkXAlBkPFv2Zxyhd8Iwx
         LnxcYSn9jS5Du47/jWJQa7DOd/rsR0mwdfYIt0VcdcgSwtcdUiPLe9zMDLPq+/ikpWCH
         oGs0TBWMkIkWYnJiXtV81KomSPSh/vsUhhu8quofb/JGTq4ybGNJ7apon9tjC1E6c86s
         lFliGtgjew3hdUwe1DWvBZgV2ASW0i/3vZbi3nGClSMkqxE5K2VbPla3y19Z9L/fwIgb
         zD1A==
X-Gm-Message-State: AB4q+uG6qUeBby4O0JJ+sfcYNUb8XQcWzVlgFdXhio242YMHvCANIdnD
	SUx7d6Ui2oJy+2zUrjaI+XMd56Xs6H6AcsgVDA4irNcRI0TiF2nVEh48ajqlijGI7C4bO6YQBJI
	RJ5t2qpg=
X-Gm-Gg: AZFdTZeGnTM0zZCVxQnCBpoDmGqYRYBpgne/0koSkeUh3NAsvB+m9YXAJS6rxwXJkVm
	WEkkjAkpe/CvjQ0b2XOrV4QtCCx2UJKjr1j68LKQ6l9Z8s/twqLwoNomo3i1ceLWt1AqAs7XIlW
	wuW+z8mvMyg+vuqyw9fyX3m2OTrLyb6FbPCTtkHiKYP5RlNzF7yc21mUVZtea74vnQ6dVDm1P/S
	pv9r4ktTHB515q6mcFmKPDnQe/ClcwDzrdpg4gEbtjAoeCFm/FWCQS3/Wg+7MQunoSz0Mz5VZli
	LHl+o5T1VzUGM4yaIuFEPXWTcIKDmZXA6D8neD5CFZwUkKl8pUHdX82BtdE1FrPc/2AqwK3VRgo
	2/dfyhGCwbSGibtRJArWVCOYk79+NqBU3o+nljWuLluIBUMTfTkWoJXEHDIPyAsLD/tcNDOdbRh
	D5p+rvViZOYmHg/hZQtdki3jdRCpb5iRa1ev0Uvc5Zd/kjWy7uasBUeZ03TaIc5/6uCBPGR7wPb
	khYIVq1b0sbYR2fLsphyIusUBPMHzoh8lgJFiBNhgm0X8Y0rNm/HeInN0cUZ1fsp7WBbDMDVFB6
	C4WwStYpiWydlZ+5NWOem1fCN+ez8k4PgigDFwVsurirQhUxhr+BpWlT4H51zVTdgGZO1faACfY
	zP/Y=
X-Received: by 2002:a05:600c:310e:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd936be367mr40709175e9.7.1797423927156;
        Wed, 16 Dec 2026 04:25:27 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm112321535e9.4.2026.12.16.04.25.26
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:26 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/4] classes/lib/recipes: Use bb.utils.to_boolean() for more variables
Date: Wed, 16 Dec 2026 12:25:21 +0000
Message-ID: <20261216122523.1137437-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216122523.1137437-1-richard.purdie@linuxfoundation.org>
References: <20261216122523.1137437-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:25:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253095
Content-Type: text/plain; charset="utf-8"

Read the following variables with bb.utils.to_boolean(), allowing
true boolean value use and conversion over time:

  BUILD_IMAGES_FROM_FEEDS, CARGO_DISABLE_BITBAKE_VENDORING,
  CLANG_ENABLE_TESTSUITE, DEBIAN_NOAUTONAME, FIT_GENERATE_KEYS,
  IMAGE_GEN_DEBUGFS, INCLUDE_PYCS, KERNEL_DEVICETREE_BUNDLE,
  MODULE_TARBALL_DEPLOY, PRSERV_DUMPOPT_COL, REMOVE_LIBTOOL_LA,
  RPM_EXTRA_PKGDATA, SANITY_USE_EVENTS, SDK_CUSTOM_TEMPLATECONF,
  SDK_INCLUDE_NATIVESDK, SDK_INCLUDE_PKGDATA, SDK_INCLUDE_TOOLCHAIN,
  SDK_RELOCATE_AFTER_INSTALL, SPDX_DEPLOY_ALLOW_EMPTY,
  SPDX_INCLUDE_KERNEL_CONFIG, SPDX_INCLUDE_PACKAGECONFIG,
  SPDX_INCLUDE_TIMESTAMPS, TEST_EXPORT_SDK_ENABLED and USE_DEPMOD

Variables that were treated as enabled unless set to "0" (INCLUDE_PYCS,
REMOVE_LIBTOOL_LA, SPDX_INCLUDE_PACKAGECONFIG and USE_DEPMOD) default
to True when unset, the others default to False.

BUILD_IMAGES_FROM_FEEDS and DEBIAN_NOAUTONAME were previously treated
as set if they held any value, so "0" now disables them.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/debian.bbclass            |  2 +-
 meta/classes-global/package_rpm.bbclass       |  2 +-
 meta/classes-recipe/cargo_common.bbclass      |  2 +-
 .../classes-recipe/image-combined-dbg.bbclass |  2 +-
 meta/classes-recipe/image.bbclass             |  2 +-
 meta/classes-recipe/kernel-devicetree.bbclass |  6 +++---
 meta/classes-recipe/kernel-fit-image.bbclass  |  2 +-
 meta/classes-recipe/kernel.bbclass            |  4 ++--
 meta/classes-recipe/license_image.bbclass     |  8 ++++----
 meta/classes-recipe/populate_sdk_base.bbclass |  2 +-
 meta/classes-recipe/populate_sdk_ext.bbclass  | 20 +++++++++----------
 meta/classes-recipe/rootfs_ipk.bbclass        |  2 +-
 meta/classes-recipe/rootfs_rpm.bbclass        |  2 +-
 meta/classes-recipe/testexport.bbclass        |  4 ++--
 meta/classes-recipe/uboot-sign.bbclass        |  2 +-
 meta/classes/remove-libtool.bbclass           |  2 +-
 meta/lib/oe/package_manager/ipk/__init__.py   |  2 +-
 meta/lib/oe/package_manager/ipk/sdk.py        |  2 +-
 meta/lib/oe/prservice.py                      |  2 +-
 meta/lib/oe/rootfs.py                         |  5 ++---
 meta/lib/oe/sanity.py                         |  2 +-
 meta/lib/oe/spdx30_tasks.py                   | 10 +++++-----
 meta/lib/oeqa/sdk/cases/manifest.py           |  2 +-
 meta/recipes-devtools/clang/clang_git.bb      |  4 ++--
 meta/recipes-devtools/clang/lld_git.bb        |  2 +-
 meta/recipes-devtools/clang/llvm_git.bb       |  6 +++---
 .../recipes-devtools/python/python3_3.15.3.bb |  4 ++--
 .../kernel-signing-keys-native.bb             |  4 ++--
 scripts/lib/devtool/ide_sdk.py                |  4 ++--
 29 files changed, 56 insertions(+), 57 deletions(-)

diff --git a/meta/classes-global/debian.bbclass b/meta/classes-global/debian.bbclass
index aa866f523d2..72aecb05b11 100644
--- a/meta/classes-global/debian.bbclass
+++ b/meta/classes-global/debian.bbclass
@@ -105,7 +105,7 @@ python debian_package_name_hook () {
             if soname_result:
                 (pkgname, devname) = soname_result
                 for pkg in packages.split():
-                    if (d.getVar('PKG:' + pkg, False) or d.getVar('DEBIAN_NOAUTONAME:' + pkg, False)):
+                    if (d.getVar('PKG:' + pkg, False) or bb.utils.to_boolean(d.getVar('DEBIAN_NOAUTONAME:' + pkg, False), False)):
                         add_rprovides(pkg, d)
                         continue
                     debian_pn = d.getVar('DEBIANNAME:' + pkg, False)
diff --git a/meta/classes-global/package_rpm.bbclass b/meta/classes-global/package_rpm.bbclass
index fbb628a0cc8..ba91a9d6398 100644
--- a/meta/classes-global/package_rpm.bbclass
+++ b/meta/classes-global/package_rpm.bbclass
@@ -246,7 +246,7 @@ python write_specfile () {
     spec_files_top = []
     spec_files_bottom = []
 
-    extra_pkgdata = (d.getVar("RPM_EXTRA_PKGDATA") or "0") == "1"
+    extra_pkgdata = bb.utils.to_boolean(d.getVar("RPM_EXTRA_PKGDATA"), False)
 
     for pkg in packages.split():
         localdata = bb.data.createCopy(d)
diff --git a/meta/classes-recipe/cargo_common.bbclass b/meta/classes-recipe/cargo_common.bbclass
index 3dcb9c377ed..2f607addd83 100644
--- a/meta/classes-recipe/cargo_common.bbclass
+++ b/meta/classes-recipe/cargo_common.bbclass
@@ -92,7 +92,7 @@ cargo_common_do_configure () {
 	directory = "${CARGO_VENDORING_DIRECTORY}"
 	EOF
 
-	if [ ${CARGO_DISABLE_BITBAKE_VENDORING} = "0" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('CARGO_DISABLE_BITBAKE_VENDORING'), False)}" = "False" ]; then
 		cat <<- EOF >> ${CARGO_HOME}/config.toml
 
 		[source.crates-io]
diff --git a/meta/classes-recipe/image-combined-dbg.bbclass b/meta/classes-recipe/image-combined-dbg.bbclass
index 729313739c1..d77ee77ba2b 100644
--- a/meta/classes-recipe/image-combined-dbg.bbclass
+++ b/meta/classes-recipe/image-combined-dbg.bbclass
@@ -7,7 +7,7 @@
 IMAGE_PREPROCESS_COMMAND:append = " combine_dbg_image"
 
 combine_dbg_image () {
-        if [ "${IMAGE_GEN_DEBUGFS}" = "1" -a -e ${IMAGE_ROOTFS}-dbg ]; then
+        if [ "${@bb.utils.to_boolean(d.getVar('IMAGE_GEN_DEBUGFS'), False)}" = "True" -a -e ${IMAGE_ROOTFS}-dbg ]; then
                 # copy target files into -dbg rootfs, so it can be used for
                 # debug purposes directly
                 tar -C ${IMAGE_ROOTFS} -cf - . | tar -C ${IMAGE_ROOTFS}-dbg -xf -
diff --git a/meta/classes-recipe/image.bbclass b/meta/classes-recipe/image.bbclass
index ebdd30324d3..7e68fe2603a 100644
--- a/meta/classes-recipe/image.bbclass
+++ b/meta/classes-recipe/image.bbclass
@@ -399,7 +399,7 @@ python () {
     alltypes = d.getVar('IMAGE_FSTYPES').split()
     typedeps = {}
 
-    if d.getVar('IMAGE_GEN_DEBUGFS') == "1":
+    if bb.utils.to_boolean(d.getVar('IMAGE_GEN_DEBUGFS'), False):
         debugfs_fstypes = d.getVar('IMAGE_FSTYPES_DEBUGFS').split()
         for t in debugfs_fstypes:
             alltypes.append("debugfs_" + t)
diff --git a/meta/classes-recipe/kernel-devicetree.bbclass b/meta/classes-recipe/kernel-devicetree.bbclass
index 028f237898f..d56c8a98c72 100644
--- a/meta/classes-recipe/kernel-devicetree.bbclass
+++ b/meta/classes-recipe/kernel-devicetree.bbclass
@@ -8,7 +8,7 @@
 python () {
     if not bb.data.inherits_class('nopackages', d):
         d.appendVar("PACKAGES", " ${KERNEL_PACKAGE_NAME}-devicetree")
-        if d.getVar('KERNEL_DEVICETREE_BUNDLE') == '1':
+        if bb.utils.to_boolean(d.getVar('KERNEL_DEVICETREE_BUNDLE'), False):
             d.appendVar("PACKAGES", " ${KERNEL_PACKAGE_NAME}-image-zimage-bundle")
 }
 
@@ -45,7 +45,7 @@ get_real_dtb_path_in_kernel () {
 }
 
 kernel_do_configure:append() {
-	if [ "${KERNEL_DEVICETREE_BUNDLE}" = "1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('KERNEL_DEVICETREE_BUNDLE'), False)}" = "True" ]; then
 		if echo ${KERNEL_IMAGETYPE_FOR_MAKE} | grep -q 'zImage'; then
 			case "${ARCH}" in
 				"arm")
@@ -108,7 +108,7 @@ kernel_do_deploy:append() {
 			ln -sf $dtb_base_name.$dtb_ext $deployDir/$dtb_base_name-${KERNEL_DTB_LINK_NAME}.$dtb_ext
 		fi
 		for type in ${KERNEL_IMAGETYPE_FOR_MAKE}; do
-			if [ "$type" = "zImage" ] && [ "${KERNEL_DEVICETREE_BUNDLE}" = "1" ]; then
+			if [ "$type" = "zImage" ] && [ "${@bb.utils.to_boolean(d.getVar('KERNEL_DEVICETREE_BUNDLE'), False)}" = "True" ]; then
 				cat ${D}/${KERNEL_IMAGEDEST}/$type \
 					$deployDir/$dtb_base_name.$dtb_ext \
 					> $deployDir/$type-$dtb_base_name.$dtb_ext${KERNEL_DTB_BIN_EXT}
diff --git a/meta/classes-recipe/kernel-fit-image.bbclass b/meta/classes-recipe/kernel-fit-image.bbclass
index 365d2af42eb..b96b8f339a7 100644
--- a/meta/classes-recipe/kernel-fit-image.bbclass
+++ b/meta/classes-recipe/kernel-fit-image.bbclass
@@ -12,7 +12,7 @@ EXCLUDE_FROM_WORLD = True
 
 DEPENDS += "\
     u-boot-tools-native dtc-native \
-    ${@'kernel-signing-keys-native' if d.getVar('FIT_GENERATE_KEYS') == '1' else ''} \
+    ${@'kernel-signing-keys-native' if bb.utils.to_boolean(d.getVar('FIT_GENERATE_KEYS'), False) else ''} \
 "
 
 python () {
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 7199d7a622f..af5d1c68a86 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -809,7 +809,7 @@ kernel_do_deploy() {
 		fi
 	done
 
-	if [ ${MODULE_TARBALL_DEPLOY} = "1" ] && (grep -q -i -e '^CONFIG_MODULES=y$' .config); then
+	if [ "${@bb.utils.to_boolean(d.getVar('MODULE_TARBALL_DEPLOY'), False)}" = "True" ] && (grep -q -i -e '^CONFIG_MODULES=y$' .config); then
 		mkdir -p ${D}${root_prefix}/lib
 		if [ -n "${SOURCE_DATE_EPOCH}" ]; then
 			TAR_ARGS="--sort=name --clamp-mtime --mtime=@${SOURCE_DATE_EPOCH}"
@@ -847,7 +847,7 @@ do_create_spdx:append() {
     def create_kernel_config_spdx(d):
         if not bb.data.inherits_class("create-spdx-3.0", d):
             return
-        if d.getVar("SPDX_INCLUDE_KERNEL_CONFIG", True) != "1":
+        if not bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_KERNEL_CONFIG"), False):
             return
 
         import oe.spdx30
diff --git a/meta/classes-recipe/license_image.bbclass b/meta/classes-recipe/license_image.bbclass
index 0e64901a556..f34c397a860 100644
--- a/meta/classes-recipe/license_image.bbclass
+++ b/meta/classes-recipe/license_image.bbclass
@@ -64,8 +64,8 @@ def license_create_sdk_manifest(d, sysroot, pkgdata_dir, rootfs):
     import oe.packagedata
     from oe.sdk import sdk_list_installed_packages
 
-    build_images_from_feeds = d.getVar('BUILD_IMAGES_FROM_FEEDS')
-    if build_images_from_feeds == "1":
+    build_images_from_feeds = bb.utils.to_boolean(d.getVar('BUILD_IMAGES_FROM_FEEDS'), False)
+    if build_images_from_feeds:
         return 0
 
     pkg_dic = {}
@@ -87,8 +87,8 @@ python license_create_manifest() {
     import oe.packagedata
     from oe.rootfs import image_list_installed_packages
 
-    build_images_from_feeds = d.getVar('BUILD_IMAGES_FROM_FEEDS')
-    if build_images_from_feeds == "1":
+    build_images_from_feeds = bb.utils.to_boolean(d.getVar('BUILD_IMAGES_FROM_FEEDS'), False)
+    if build_images_from_feeds:
         return 0
 
     pkg_dic = {}
diff --git a/meta/classes-recipe/populate_sdk_base.bbclass b/meta/classes-recipe/populate_sdk_base.bbclass
index 3f3dfb5c571..e1379fb41d9 100644
--- a/meta/classes-recipe/populate_sdk_base.bbclass
+++ b/meta/classes-recipe/populate_sdk_base.bbclass
@@ -351,7 +351,7 @@ fakeroot create_shar() {
 
 	rm -f ${T}/pre_install_command ${T}/post_install_command
 
-	if [ "${SDK_RELOCATE_AFTER_INSTALL}" = "1" ] ; then
+	if [ "${@bb.utils.to_boolean(d.getVar('SDK_RELOCATE_AFTER_INSTALL'), False)}" = "True" ] ; then
 		cp ${TOOLCHAIN_SHAR_REL_TMPL} ${T}/post_install_command
 	fi
 	cat << "EOF" >> ${T}/pre_install_command
diff --git a/meta/classes-recipe/populate_sdk_ext.bbclass b/meta/classes-recipe/populate_sdk_ext.bbclass
index 0102aecaec9..b604d14d1ca 100644
--- a/meta/classes-recipe/populate_sdk_ext.bbclass
+++ b/meta/classes-recipe/populate_sdk_ext.bbclass
@@ -60,9 +60,9 @@ def get_sdk_install_targets(d, images_only=False):
                     sdk_install_targets += ' {}'.format(v[0])
 
     if not images_only:
-        if d.getVar('SDK_INCLUDE_PKGDATA') == '1':
+        if bb.utils.to_boolean(d.getVar('SDK_INCLUDE_PKGDATA'), False):
             sdk_install_targets += ' meta-world-pkgdata:do_allpackagedata'
-        if d.getVar('SDK_INCLUDE_TOOLCHAIN') == '1':
+        if bb.utils.to_boolean(d.getVar('SDK_INCLUDE_TOOLCHAIN'), False):
             sdk_install_targets += ' meta-extsdk-toolchain:do_populate_sysroot'
 
     return sdk_install_targets
@@ -292,7 +292,7 @@ def write_local_conf(d, baseoutpath, derivative, core_meta_subdir, uninative_che
     import shutil
 
     #check if custome templateconf path is set
-    use_custom_templateconf = d.getVar('SDK_CUSTOM_TEMPLATECONF')
+    use_custom_templateconf = bb.utils.to_boolean(d.getVar('SDK_CUSTOM_TEMPLATECONF'), False)
 
     env_passthrough = (d.getVar('BB_ENV_PASSTHROUGH_ADDITIONS') or '').split()
     env_passthrough_values = {}
@@ -433,7 +433,7 @@ def write_local_conf(d, baseoutpath, derivative, core_meta_subdir, uninative_che
         oe.prservice.prserv_export_tofile(localdata, metainfo, datainfo, True)
 
     # Use templateconf.cfg file from builddir if exists
-    if os.path.exists(builddir + '/conf/templateconf.cfg') and use_custom_templateconf == '1':
+    if os.path.exists(builddir + '/conf/templateconf.cfg') and use_custom_templateconf:
         shutil.copyfile(builddir + '/conf/templateconf.cfg', baseoutpath + '/conf/templateconf.cfg')
     else:
         # Write a templateconf.cfg
@@ -464,7 +464,7 @@ def prepare_locked_cache(d, baseoutpath, derivative, conf_initpath):
     sigfile = d.getVar('WORKDIR') + '/locked-sigs.inc'
     lockedsigs_pruned = baseoutpath + '/conf/locked-sigs.inc'
     #nativesdk-only sigfile to merge into locked-sigs.inc
-    sdk_include_nativesdk = (d.getVar("SDK_INCLUDE_NATIVESDK") == '1')
+    sdk_include_nativesdk = bb.utils.to_boolean(d.getVar("SDK_INCLUDE_NATIVESDK"), False)
     nativesigfile = d.getVar('WORKDIR') + '/locked-sigs_nativesdk.inc'
     nativesigfile_pruned = d.getVar('WORKDIR') + '/locked-sigs_nativesdk_pruned.inc'
 
@@ -492,7 +492,7 @@ def prepare_locked_cache(d, baseoutpath, derivative, conf_initpath):
     # uninative.bbclass sets NATIVELSBSTRING to 'universal'
     fixedlsbstring = "universal" if bb.data.inherits_class('uninative', d) else ""
 
-    sdk_include_toolchain = (d.getVar('SDK_INCLUDE_TOOLCHAIN') == '1')
+    sdk_include_toolchain = bb.utils.to_boolean(d.getVar('SDK_INCLUDE_TOOLCHAIN'), False)
     sdk_ext_type = d.getVar('SDK_EXT_TYPE')
     if (sdk_ext_type != 'minimal' or sdk_include_toolchain or derivative) and not sdk_include_nativesdk:
         # Create the filtered task list used to generate the sstate cache shipped with the SDK
@@ -502,7 +502,7 @@ def prepare_locked_cache(d, baseoutpath, derivative, conf_initpath):
         tasklistfn = None
 
     # Add packagedata if enabled
-    if d.getVar('SDK_INCLUDE_PKGDATA') == '1':
+    if bb.utils.to_boolean(d.getVar('SDK_INCLUDE_PKGDATA'), False):
         lockedsigs_base = d.getVar('WORKDIR') + '/locked-sigs-base.inc'
         lockedsigs_copy = d.getVar('WORKDIR') + '/locked-sigs-copy.inc'
         shutil.move(lockedsigs_pruned, lockedsigs_base)
@@ -783,7 +783,7 @@ fakeroot python do_populate_sdk_ext() {
     d.setVar('SDKDEPLOYDIR', '${SDKEXTDEPLOYDIR}')
     # ESDKs have a libc from the buildtools so ensure we don't ship linguas twice
     d.delVar('SDKIMAGE_LINGUAS')
-    if d.getVar("SDK_INCLUDE_NATIVESDK") == '1':
+    if bb.utils.to_boolean(d.getVar("SDK_INCLUDE_NATIVESDK"), False):
         generate_nativesdk_lockedsigs(d)
     populate_sdk_common(d)
 }
@@ -824,8 +824,8 @@ do_populate_sdk_ext[dirs] = "${@d.getVarFlag('do_populate_sdk', 'dirs', False)}"
 
 do_populate_sdk_ext[depends] = "${@d.getVarFlag('do_populate_sdk', 'depends', False)} \
                                 ${@'buildtools-tarball:do_populate_sdk' if d.getVar('SDK_INCLUDE_BUILDTOOLS') == '1' else ''} \
-                                ${@'meta-world-pkgdata:do_collect_packagedata' if d.getVar('SDK_INCLUDE_PKGDATA') == '1' else ''} \
-                                ${@'meta-extsdk-toolchain:do_locked_sigs' if d.getVar('SDK_INCLUDE_TOOLCHAIN') == '1' else ''}"
+                                ${@'meta-world-pkgdata:do_collect_packagedata' if bb.utils.to_boolean(d.getVar('SDK_INCLUDE_PKGDATA'), False) else ''} \
+                                ${@'meta-extsdk-toolchain:do_locked_sigs' if bb.utils.to_boolean(d.getVar('SDK_INCLUDE_TOOLCHAIN'), False) else ''}"
 
 # We must avoid depending on do_build here if rm_work.bbclass is active,
 # because otherwise do_rm_work may run before do_populate_sdk_ext itself.
diff --git a/meta/classes-recipe/rootfs_ipk.bbclass b/meta/classes-recipe/rootfs_ipk.bbclass
index 87fff53a588..a253a3662c3 100644
--- a/meta/classes-recipe/rootfs_ipk.bbclass
+++ b/meta/classes-recipe/rootfs_ipk.bbclass
@@ -33,7 +33,7 @@ MULTILIBRE_ALLOW_REP += "${OPKGLIBDIR}/opkg /usr/lib/opkg"
 
 python () {
 
-    if d.getVar('BUILD_IMAGES_FROM_FEEDS'):
+    if bb.utils.to_boolean(d.getVar('BUILD_IMAGES_FROM_FEEDS'), False):
         flags = d.getVarFlag('do_rootfs', 'recrdeptask')
         flags = flags.replace("do_package_write_ipk", "")
         flags = flags.replace("do_deploy", "")
diff --git a/meta/classes-recipe/rootfs_rpm.bbclass b/meta/classes-recipe/rootfs_rpm.bbclass
index 58d77ffe1f3..690197e59ea 100644
--- a/meta/classes-recipe/rootfs_rpm.bbclass
+++ b/meta/classes-recipe/rootfs_rpm.bbclass
@@ -28,7 +28,7 @@ do_rootfs[recrdeptask] += "do_package_write_rpm do_package_qa"
 do_rootfs[vardeps] += "PACKAGE_FEED_URIS PACKAGE_FEED_BASE_PATHS PACKAGE_FEED_ARCHS"
 
 python () {
-    if d.getVar('BUILD_IMAGES_FROM_FEEDS'):
+    if bb.utils.to_boolean(d.getVar('BUILD_IMAGES_FROM_FEEDS'), False):
         flags = d.getVarFlag('do_rootfs', 'recrdeptask')
         flags = flags.replace("do_package_write_rpm", "")
         flags = flags.replace("do_deploy", "")
diff --git a/meta/classes-recipe/testexport.bbclass b/meta/classes-recipe/testexport.bbclass
index b351b18a9bd..e0cad624414 100644
--- a/meta/classes-recipe/testexport.bbclass
+++ b/meta/classes-recipe/testexport.bbclass
@@ -29,7 +29,7 @@ require conf/testexport.conf
 TEST_EXPORT_SDK_ENABLED ?= "0"
 
 TEST_EXPORT_DEPENDS = ""
-TEST_EXPORT_DEPENDS += "${@bb.utils.contains('TEST_EXPORT_SDK_ENABLED', '1', 'testexport-tarball:do_populate_sdk', '', d)}"
+TEST_EXPORT_DEPENDS += "${@'testexport-tarball:do_populate_sdk' if bb.utils.to_boolean(d.getVar('TEST_EXPORT_SDK_ENABLED'), False) else ''}"
 TEST_EXPORT_LOCK = "${TMPDIR}/testimage.lock"
 
 addtask testexport
@@ -164,7 +164,7 @@ def copy_needed_files(d, tc):
         testexport_create_tarball(d, "testexport_packages_%s.tar.gz" % d.getVar("MACHINE"), export_pkg_dir)
 
     # Copy SDK
-    if d.getVar("TEST_EXPORT_SDK_ENABLED") == "1":
+    if bb.utils.to_boolean(d.getVar("TEST_EXPORT_SDK_ENABLED"), False):
         sdk_deploy = d.getVar("SDK_DEPLOY")
         tarball_name = "%s.sh" % d.getVar("TEST_EXPORT_SDK_NAME")
         tarball_path = os.path.join(sdk_deploy, tarball_name)
diff --git a/meta/classes-recipe/uboot-sign.bbclass b/meta/classes-recipe/uboot-sign.bbclass
index 0d88394b6e7..1fe59135f20 100644
--- a/meta/classes-recipe/uboot-sign.bbclass
+++ b/meta/classes-recipe/uboot-sign.bbclass
@@ -174,7 +174,7 @@ UBOOT_FIT_UBOOT_LOADADDRESS ?= "${UBOOT_LOADADDRESS}"
 UBOOT_FIT_UBOOT_ENTRYPOINT ?= "${UBOOT_ENTRYPOINT}"
 
 
-DEPENDS:append = " ${@'kernel-signing-keys-native' if d.getVar('FIT_GENERATE_KEYS') == '1' else ''}"
+DEPENDS:append = " ${@'kernel-signing-keys-native' if bb.utils.to_boolean(d.getVar('FIT_GENERATE_KEYS'), False) else ''}"
 
 python() {
     # We need u-boot-tools-native if we're creating a U-Boot fitImage
diff --git a/meta/classes/remove-libtool.bbclass b/meta/classes/remove-libtool.bbclass
index 8e987388c80..2b33413b48d 100644
--- a/meta/classes/remove-libtool.bbclass
+++ b/meta/classes/remove-libtool.bbclass
@@ -9,7 +9,7 @@
 REMOVE_LIBTOOL_LA ?= "1"
 
 remove_libtool_la() {
-	if [ "${REMOVE_LIBTOOL_LA}" != "0" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('REMOVE_LIBTOOL_LA'), True)}" = "True" ]; then
 		find "${D}" -ignore_readdir_race -name "*.la" -delete
 	fi
 }
diff --git a/meta/lib/oe/package_manager/ipk/__init__.py b/meta/lib/oe/package_manager/ipk/__init__.py
index 489fe4d3796..b8b204d0c76 100644
--- a/meta/lib/oe/package_manager/ipk/__init__.py
+++ b/meta/lib/oe/package_manager/ipk/__init__.py
@@ -104,7 +104,7 @@ class OpkgPM(OpkgDpkgPM):
         self.deploy_dir = oe.path.join(self.d.getVar('WORKDIR'), ipk_repo_workdir)
         self.deploy_lock_file = os.path.join(self.deploy_dir, "deploy.lock")
         self.opkg_cmd = bb.utils.which(os.getenv('PATH'), "opkg")
-        self.from_feeds = (self.d.getVar('BUILD_IMAGES_FROM_FEEDS') or "") == "1"
+        self.from_feeds = bb.utils.to_boolean(self.d.getVar('BUILD_IMAGES_FROM_FEEDS'), False)
         self._skip_checksums = self.d.getVar('PACKAGE_FEED_SIGN') != '1' and not self.from_feeds
         self.opkg_args = ['--volatile-cache', '-f', config_file, '-t', self.d.expand('${T}/ipktemp/'), '-o', target_rootfs]
         self.opkg_args.extend(shlex.split(self.d.getVar("OPKG_ARGS")))
diff --git a/meta/lib/oe/package_manager/ipk/sdk.py b/meta/lib/oe/package_manager/ipk/sdk.py
index 3c916ccead5..d7953044bd4 100644
--- a/meta/lib/oe/package_manager/ipk/sdk.py
+++ b/meta/lib/oe/package_manager/ipk/sdk.py
@@ -45,7 +45,7 @@ class PkgSdk(Sdk):
     def _populate_sysroot(self, pm, manifest):
         pkgs_to_install = manifest.parse_initial_manifest()
 
-        if (self.d.getVar('BUILD_IMAGES_FROM_FEEDS') or "") != "1":
+        if not bb.utils.to_boolean(self.d.getVar('BUILD_IMAGES_FROM_FEEDS'), False):
             pm.write_index()
 
         pm.update()
diff --git a/meta/lib/oe/prservice.py b/meta/lib/oe/prservice.py
index c41242c878d..9c1c5198478 100644
--- a/meta/lib/oe/prservice.py
+++ b/meta/lib/oe/prservice.py
@@ -32,7 +32,7 @@ def prserv_dump_db(d):
     opt_version = d.getVar('PRSERV_DUMPOPT_VERSION')
     opt_pkgarch = d.getVar('PRSERV_DUMPOPT_PKGARCH')
     opt_checksum = d.getVar('PRSERV_DUMPOPT_CHECKSUM')
-    opt_col = ("1" == d.getVar('PRSERV_DUMPOPT_COL'))
+    opt_col = bb.utils.to_boolean(d.getVar('PRSERV_DUMPOPT_COL'), False)
     d = conn.export(opt_version, opt_pkgarch, opt_checksum, opt_col)
     conn.close()
     return d
diff --git a/meta/lib/oe/rootfs.py b/meta/lib/oe/rootfs.py
index e0365da2856..8266b258ae3 100644
--- a/meta/lib/oe/rootfs.py
+++ b/meta/lib/oe/rootfs.py
@@ -106,8 +106,7 @@ class Rootfs(object, metaclass=ABCMeta):
         pass
 
     def _setup_dbg_rootfs(self, package_paths):
-        gen_debugfs = self.d.getVar('IMAGE_GEN_DEBUGFS') or '0'
-        if gen_debugfs != '1':
+        if not bb.utils.to_boolean(self.d.getVar('IMAGE_GEN_DEBUGFS'), False):
            return
 
         bb.note("  Renaming the original rootfs...")
@@ -250,7 +249,7 @@ class Rootfs(object, metaclass=ABCMeta):
 
         self._run_ldconfig()
 
-        if self.d.getVar('USE_DEPMOD') != "0":
+        if bb.utils.to_boolean(self.d.getVar('USE_DEPMOD'), True):
             self._generate_kernel_module_deps()
 
         self._cleanup()
diff --git a/meta/lib/oe/sanity.py b/meta/lib/oe/sanity.py
index 139a2ef3147..f94b3ca6492 100644
--- a/meta/lib/oe/sanity.py
+++ b/meta/lib/oe/sanity.py
@@ -28,7 +28,7 @@ def sanity_conf_update(fn, lines, version_var_name, new_version):
         f.write(''.join(lines))
 
 def raise_sanity_error(msg, d, network_error=False):
-    if d.getVar("SANITY_USE_EVENTS") == "1":
+    if bb.utils.to_boolean(d.getVar("SANITY_USE_EVENTS"), False):
         try:
             bb.event.fire(bb.event.SanityCheckFailed(msg, network_error), d)
         except TypeError:
diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index 448910eb26d..a8ae117e23c 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -29,7 +29,7 @@ def walk_error(err):
 
 
 def set_timestamp_now(d, o, prop):
-    if d.getVar("SPDX_INCLUDE_TIMESTAMPS") == "1":
+    if bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_TIMESTAMPS"), False):
         setattr(o, prop, datetime.now(timezone.utc))
     else:
         # Doing this helps to validated that the property actually exists, and
@@ -1256,7 +1256,7 @@ def create_spdx(d):
             sorted(build_inputs) + debug_source_ids,
         )
 
-    if d.getVar("SPDX_INCLUDE_PACKAGECONFIG", True) != "0":
+    if bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_PACKAGECONFIG"), True):
         packageconfig = (d.getVar("PACKAGECONFIG") or "").split()
         all_features = set((d.getVarFlags("PACKAGECONFIG") or {}).keys())
         blacklisted_features = {"doc"}
@@ -1905,9 +1905,9 @@ def create_deploy_spdx(d, spdxdeploydir, artifactsdir, artifacts):
         files.add(f)
 
     if not files:
-        if (
-            d.getVar("SPDX_DEPLOY_ALLOW_EMPTY:task-" + d.getVar("BB_CURRENTTASK")) or ""
-        ) != "1":
+        if not bb.utils.to_boolean(
+            d.getVar("SPDX_DEPLOY_ALLOW_EMPTY:task-" + d.getVar("BB_CURRENTTASK")), False
+        ):
             bb.fatal(f"No deployed artifacts found in {artifactsdir}")
             return
 
diff --git a/meta/lib/oeqa/sdk/cases/manifest.py b/meta/lib/oeqa/sdk/cases/manifest.py
index ee59a5f3386..1c98c920dbe 100644
--- a/meta/lib/oeqa/sdk/cases/manifest.py
+++ b/meta/lib/oeqa/sdk/cases/manifest.py
@@ -17,7 +17,7 @@ class ManifestTest(OESDKTestCase):
         if (
             isinstance(self.tc, OESDKExtTestContext)
             and self.td.get("SDK_EXT_TYPE") == "minimal"
-            and self.td.get("SDK_INCLUDE_TOOLCHAIN") == "0"
+            and not bb.utils.to_boolean(self.td.get("SDK_INCLUDE_TOOLCHAIN"), False)
         ):
             self.assertEqual(self.tc.target_pkg_manifest, {})
             self.assertEqual(self.tc.host_pkg_manifest, {})
diff --git a/meta/recipes-devtools/clang/clang_git.bb b/meta/recipes-devtools/clang/clang_git.bb
index 6c149945fd9..b11be93ad4a 100644
--- a/meta/recipes-devtools/clang/clang_git.bb
+++ b/meta/recipes-devtools/clang/clang_git.bb
@@ -86,7 +86,7 @@ CLANG_TESTSUITE_FLAGS = "\
                   -DLLVM_INCLUDE_TESTS=ON \
 "
 
-EXTRA_OECMAKE:append:class-target = " ${@bb.utils.contains('CLANG_ENABLE_TESTSUITE', '1', d.getVar('CLANG_TESTSUITE_FLAGS'), '', d)}"
+EXTRA_OECMAKE:append:class-target = " ${@d.getVar('CLANG_TESTSUITE_FLAGS') if bb.utils.to_boolean(d.getVar('CLANG_ENABLE_TESTSUITE'), False) else ''}"
 
 DEPENDS = "llvm-tblgen-native llvm-native llvm binutils zlib zstd libffi libxml2 libxml2-native"
 DEPENDS:append:class-target = " ${@bb.utils.contains('TC_CXX_RUNTIME', 'llvm', 'compiler-rt libcxx', '', d)}"
@@ -107,7 +107,7 @@ clang_lit_target_python() {
 }
 
 do_configure:append:class-target() {
-    if [ "${CLANG_ENABLE_TESTSUITE}" = "1" ]; then
+    if [ "${@bb.utils.to_boolean(d.getVar('CLANG_ENABLE_TESTSUITE'), False)}" = "True" ]; then
         clang_lit_target_python
     fi
 }
diff --git a/meta/recipes-devtools/clang/lld_git.bb b/meta/recipes-devtools/clang/lld_git.bb
index 8960cac2d3b..5096b447aff 100644
--- a/meta/recipes-devtools/clang/lld_git.bb
+++ b/meta/recipes-devtools/clang/lld_git.bb
@@ -22,6 +22,6 @@ EXTRA_OECMAKE += "-DLLVM_INCLUDE_TESTS=OFF -DLLVM_USE_SYMLINKS=ON \
 CLANG_ENABLE_TESTSUITE ??= "0"
 LLD_TESTSUITE_FLAGS = "-DLLVM_INCLUDE_TESTS=ON"
 
-EXTRA_OECMAKE:append:class-target = " ${@bb.utils.contains('CLANG_ENABLE_TESTSUITE', '1', d.getVar('LLD_TESTSUITE_FLAGS'), '', d)}"
+EXTRA_OECMAKE:append:class-target = " ${@d.getVar('LLD_TESTSUITE_FLAGS') if bb.utils.to_boolean(d.getVar('CLANG_ENABLE_TESTSUITE'), False) else ''}"
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta/recipes-devtools/clang/llvm_git.bb b/meta/recipes-devtools/clang/llvm_git.bb
index a61ddcb7ef1..33b0e50c2ce 100644
--- a/meta/recipes-devtools/clang/llvm_git.bb
+++ b/meta/recipes-devtools/clang/llvm_git.bb
@@ -90,7 +90,7 @@ LLVM_TESTSUITE_FLAGS = "\
                   -DLLVM_TOOL_YAML2OBJ_BUILD=ON \
                  "
 
-EXTRA_OECMAKE:append:class-target = " ${@bb.utils.contains('CLANG_ENABLE_TESTSUITE', '1', d.getVar('LLVM_TESTSUITE_FLAGS'), '', d) } "
+EXTRA_OECMAKE:append:class-target = " ${@d.getVar('LLVM_TESTSUITE_FLAGS') if bb.utils.to_boolean(d.getVar('CLANG_ENABLE_TESTSUITE'), False) else ''} "
 
 # LLVM debug symbols are very large (several gigabytes), reduce the debug level
 # so they're just hundreds of megabytes.
@@ -113,7 +113,7 @@ llvm_lit_target_python() {
 
 do_configure:append:class-target() {
     reproducible_build_variables
-    if [ "${CLANG_ENABLE_TESTSUITE}" = "1" ]; then
+    if [ "${@bb.utils.to_boolean(d.getVar('CLANG_ENABLE_TESTSUITE'), False)}" = "True" ]; then
         llvm_lit_target_python
     fi
 }
@@ -139,7 +139,7 @@ do_install:append:class-native() {
     rm ${D}${bindir}/*-tblgen
 }
 
-SYSROOT_PREPROCESS_FUNCS:append:class-target = " llvm_sysroot_preprocess ${@bb.utils.contains('CLANG_ENABLE_TESTSUITE', '1', 'llvm_sysroot_preprocess_testsuite', '', d) }"
+SYSROOT_PREPROCESS_FUNCS:append:class-target = " llvm_sysroot_preprocess ${@'llvm_sysroot_preprocess_testsuite' if bb.utils.to_boolean(d.getVar('CLANG_ENABLE_TESTSUITE'), False) else ''}"
 SYSROOT_PREPROCESS_FUNCS:append:class-nativesdk = " llvm_sysroot_preprocess"
 
 llvm_sysroot_preprocess() {
diff --git a/meta/recipes-devtools/python/python3_3.15.3.bb b/meta/recipes-devtools/python/python3_3.15.3.bb
index c33f916c76f..86d63f3d409 100644
--- a/meta/recipes-devtools/python/python3_3.15.3.bb
+++ b/meta/recipes-devtools/python/python3_3.15.3.bb
@@ -356,7 +356,7 @@ py_package_preprocess () {
 # Compile the .py files in PKGDEST to .pyc. This is done during do_package so the .pyc files
 # are always packaged with the .py.
 py_compile_py() {
-        if [ "${INCLUDE_PYCS}" != "0" ]; then
+        if [ "${@bb.utils.to_boolean(d.getVar('INCLUDE_PYCS'), True)}" = "True" ]; then
             bbnote Compiling python bytecode...
             # Need to do each package individually so we can strip the correct path prefix
             for dir in $(find ${PKGDEST} -type d -maxdepth 1); do
@@ -413,7 +413,7 @@ python(){
     d.setVar('RPROVIDES:class-native', ' '.join(rprovides))
 
     # Then work on the target
-    include_pycs = d.getVar('INCLUDE_PYCS')
+    include_pycs = bb.utils.to_boolean(d.getVar('INCLUDE_PYCS'), True)
 
     packages = d.getVar('PACKAGES').split()
     pn = d.getVar('PN')
diff --git a/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb b/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
index d32ba316bac..b72507c96fe 100644
--- a/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
+++ b/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
@@ -29,11 +29,11 @@ do_configure[noexec] = True
 do_install[noexec] = True
 
 do_compile() {
-	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "False" ] && [ "${FIT_GENERATE_KEYS}" = "1" ]; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "False" ] && [ "${@bb.utils.to_boolean(d.getVar('FIT_GENERATE_KEYS'), False)}" = "True" ]; then
 		bbwarn "FIT_GENERATE_KEYS is set to 1 even though UBOOT_SIGN_ENABLE is set to False. The keys will not be generated as they won't be used."
 	fi
 
-	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "True" ] && [ "${FIT_GENERATE_KEYS}" = "1" ]; then
+	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "True" ] && [ "${@bb.utils.to_boolean(d.getVar('FIT_GENERATE_KEYS'), False)}" = "True" ]; then
 
 		# Generate keys to sign configuration nodes, only if they don't already exist
 		if [ ! -f "${UBOOT_SIGN_KEYDIR}/${UBOOT_SIGN_KEYNAME}".key ] || \
diff --git a/scripts/lib/devtool/ide_sdk.py b/scripts/lib/devtool/ide_sdk.py
index ff511c8fda2..48254cff223 100644
--- a/scripts/lib/devtool/ide_sdk.py
+++ b/scripts/lib/devtool/ide_sdk.py
@@ -272,8 +272,8 @@ class RecipeImage:
                 "Parsing image recipe %s failed" % self.name)
 
         self.pn = image_d.getVar('PN')
-        self.base_image_gen_debugfs = image_d.getVar(
-            'IMAGE_GEN_DEBUGFS') == '1'
+        self.base_image_gen_debugfs = bb.utils.to_boolean(image_d.getVar(
+            'IMAGE_GEN_DEBUGFS'), False)
         self.base_image_fstypes = set(
             (image_d.getVar('IMAGE_FSTYPES') or '').split())
         self.base_image_fstypes_debugfs = image_d.getVar(
