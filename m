Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30245.1797765248147202228
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 03:14:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=WWuRswfD;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso54938f8f.3
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 03:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797765246; x=1798370046; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DjJEb4jYJ9ffZ+Yh0oOsV5IgR7Aib1KrsGNecUUrYxg=;
        b=WWuRswfDyo2L35OPyiPS219bKxp7Y+QgICUAUFnQWe7vR9iDFDt3PGTz7/E/S8gxdx
         Ofcu5jsz6piMGPd4V8DxrhGsEJ29Xhi71qTelbyjqZ8AmoeqCBT6slEBTmmAP8NY30Km
         0a6PQYj/jQsIHQ2EY6Z/wZbFvOjFcONddjtOs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765246; x=1798370046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DjJEb4jYJ9ffZ+Yh0oOsV5IgR7Aib1KrsGNecUUrYxg=;
        b=Vdb/MgdO/5bsWL8LTDv/xt+EMlZ71hZfJAjetyo6OrwJEcIIZiRB15N7nWhp36slWN
         ZREujR/1H7UB+DYLX2escNPC8fHqzMtG6bVFWYZ1a7V1nzTU6ranRQ7R7tRdoTdYR7Ro
         s2qdgGQM6CK5e44ya7iWrSG+Mpn1tmRXRZzCcr1c5+RDkUXK2nyanohqLipT7lzCiPAM
         cJe4HCn0A8xrhvLQX6kTDc+5BQ9tDJHgIfgM7Zf5mA02cWVc419DVF3N4jIhdF2sJgtF
         hsvM3lKqKA1zfuWjx9xNA4qxFVj4ubUq07cwyZlQGWlyb5b1a1avK0Fqojx2H7zIkcxd
         K5ow==
X-Gm-Message-State: AB4q+uF8qCiDbkbIEepTbCtz1QINmWqCBdj80tHj9KSiQhF5MjEfw6fd
	jXCFNWyP4emFM+T9HUnx8RMCI7TEAx36OO2gucu+33k1PkVzcYsc+dbULbdFn1rOGpIGxjtuPII
	7PqkIQcw=
X-Gm-Gg: AZFdTZfjOk7pfQW8S4FvkMceVG/M5Nov2l6RMDwHL/nJFUDyELhDakzOMuiZ2hHhAuQ
	rSyjNFY9Dq/aCy7ZeK6mvlQWBznFzMAggtk2lwQWc0Xbzr7ybifY2lZcA1ANvDhjGKBfKjo9pTJ
	uvVWU1tLKqn9jaLaEyLySz9l2YTtFCHTtmk6/Y3OuRaeeBFWyjDA27y9IEkiaSS/gMU4fZScrge
	9skuhOMCov4pcPjdbFC+P4kEGTfG89Pt+TGQpH48TD+h0PPTVlm+L8aAVvyo8ewP6IYmvK0SHb1
	9uVT3MHi+kcnsO+5xbEyPSnI7G1di91m55cUDRtY15HLgmYFuPXPaNt9W9jInnEjztHmLs/pzE+
	N/iiIzkPKE4B+5Ne791fukLfPVb6RyuM6jLLeXgswiQ2gICzcmbcXu8q31tzYE+yIYL0rL/Dr6a
	0opruPath4e/h5ZV0BStDYUFBZ0AMIbdIVc+j436HX8qJ6RKYBg6a+dfGsjvso4Bt2WvAyWNrqc
	nVJ63jpIkF9naoUOgHYK1ooE2JrsLjsn8g/SM1+G0FJJ/4L1EVbIfOKjEFiFMZ+vkR1SUY6PbZz
	QaeAebx7M+LNe4095KXOcEsoDX0Ddw7b2Jauh+zH9V+w2qxP2DFBIKXeE7AerxnKg9wuRkQ6wxI
	xeQ==
X-Received: by 2002:a05:6000:24c3:b0:4ee:88d2:a572 with SMTP id ffacd0b85a97d-4eef7b3cb82mr7257203f8f.44.1797765245964;
        Sun, 20 Dec 2026 03:14:05 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:6e80:533:64f1:d497])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm9534437f8f.17.2026.12.20.03.14.05
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:14:05 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/3] classes/recipes: Use booleans for more variables
Date: Sun, 20 Dec 2026 11:14:02 +0000
Message-ID: <20261220111402.336008-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220111402.336008-1-richard.purdie@linuxfoundation.org>
References: <20261220111402.336008-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 11:14:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253417
Content-Type: text/plain; charset="utf-8"

These variables are now read with bb.utils.to_boolean(), so we can convert to
use boolean values.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/debian.bbclass            |  2 +-
 meta/classes-global/mirrors.bbclass           | 26 +++----
 meta/classes-recipe/image-container.bbclass   |  2 +-
 .../kernel-artifact-names.bbclass             |  2 +-
 meta/classes-recipe/kernel.bbclass            |  2 +-
 meta/classes-recipe/libc-package.bbclass      |  2 +-
 meta/classes-recipe/systemd.bbclass           |  2 +-
 meta/classes-recipe/uboot-sign.bbclass        | 22 +++---
 meta/classes/buildhistory.bbclass             |  4 +-
 .../distro/include/default-distrovars.inc     |  4 +-
 meta/conf/licenses.conf                       |  4 +-
 .../default/local.conf.sample.extended        | 14 ++--
 meta/lib/oeqa/selftest/cases/archiver.py      |  4 +-
 meta/lib/oeqa/selftest/cases/buildoptions.py  |  2 +-
 meta/lib/oeqa/selftest/cases/fitimage.py      | 72 +++++++++----------
 meta/lib/oeqa/selftest/cases/locales.py       |  4 +-
 meta/recipes-bsp/alsa-state/alsa-state.bb     |  2 +-
 .../inetutils/inetutils_2.8.bb                |  2 +-
 meta/recipes-core/busybox/busybox.inc         |  2 +-
 .../gettext/gettext-minimal-native_1.0.bb     |  2 +-
 meta/recipes-core/glibc/glibc-locale.inc      |  6 +-
 .../nativesdk-packagegroup-sdk-host.bb        |  2 +-
 .../packagegroup-cross-canadian.bb            |  2 +-
 .../packagegroup-go-cross-canadian.bb         |  2 +-
 .../packagegroup-rust-cross-canadian.bb       |  2 +-
 meta/recipes-core/seatd/seatd_0.9.3.bb        |  2 +-
 meta/recipes-core/systemd/systemd_262.2.bb    |  2 +-
 .../binutils/binutils-cross.inc               |  2 +-
 meta/recipes-devtools/gn/gn_git.bb            |  2 +-
 meta/recipes-devtools/m4/m4-native_1.4.21.bb  |  2 +-
 meta/recipes-devtools/pseudo/pseudo.inc       |  6 +-
 meta/recipes-devtools/quilt/quilt.inc         |  2 +-
 .../rpm-sequoia/rpm-sequoia_1.10.3.bb         |  2 +-
 .../sysklogd/sysklogd_2.8.0.bb                |  2 +-
 meta/recipes-graphics/wayland/weston-init.bb  |  2 +-
 35 files changed, 107 insertions(+), 107 deletions(-)

diff --git a/meta/classes-global/debian.bbclass b/meta/classes-global/debian.bbclass
index 72aecb05b11..01f32a14762 100644
--- a/meta/classes-global/debian.bbclass
+++ b/meta/classes-global/debian.bbclass
@@ -138,4 +138,4 @@ python debian_package_name_hook () {
 
 EXPORT_FUNCTIONS package_name_hook
 
-DEBIAN_NAMES = "1"
+DEBIAN_NAMES = True
diff --git a/meta/classes-global/mirrors.bbclass b/meta/classes-global/mirrors.bbclass
index 04b7a25106e..aa30baed274 100644
--- a/meta/classes-global/mirrors.bbclass
+++ b/meta/classes-global/mirrors.bbclass
@@ -59,20 +59,20 @@ git://.*/.*                   git://HOST/git/PATH;protocol=https \
 
 # Switch llvm, glibc and binutils recipes to use shallow clones as they're large and this
 # improves user experience whilst allowing the flexibility of git urls in the recipes
-BB_GIT_SHALLOW:pn-binutils = "1"
-BB_GIT_SHALLOW:pn-binutils-cross-${TARGET_ARCH} = "1"
-BB_GIT_SHALLOW:pn-binutils-cross-canadian-${TRANSLATED_TARGET_ARCH} = "1"
-BB_GIT_SHALLOW:pn-binutils-testsuite = "1"
-BB_GIT_SHALLOW:pn-binutils-crosssdk-${SDK_SYS} = "1"
-BB_GIT_SHALLOW:pn-binutils-native = "1"
-BB_GIT_SHALLOW:pn-nativesdk-binutils = "1"
+BB_GIT_SHALLOW:pn-binutils = True
+BB_GIT_SHALLOW:pn-binutils-cross-${TARGET_ARCH} = True
+BB_GIT_SHALLOW:pn-binutils-cross-canadian-${TRANSLATED_TARGET_ARCH} = True
+BB_GIT_SHALLOW:pn-binutils-testsuite = True
+BB_GIT_SHALLOW:pn-binutils-crosssdk-${SDK_SYS} = True
+BB_GIT_SHALLOW:pn-binutils-native = True
+BB_GIT_SHALLOW:pn-nativesdk-binutils = True
 
-BB_GIT_SHALLOW:pn-cross-localedef-native = "1"
-BB_GIT_SHALLOW:pn-glibc = "1"
-BB_GIT_SHALLOW:pn-glibc-tests = "1"
+BB_GIT_SHALLOW:pn-cross-localedef-native = True
+BB_GIT_SHALLOW:pn-glibc = True
+BB_GIT_SHALLOW:pn-glibc-tests = True
 PREMIRRORS += "git://sourceware.org/git/glibc.git https://downloads.yoctoproject.org/mirror/sources/ \
               git://sourceware.org/git/binutils-gdb.git https://downloads.yoctoproject.org/mirror/sources/"
 
-BB_GIT_SHALLOW:pn-llvm = "1"
-BB_GIT_SHALLOW:pn-llvm-native = "1"
-BB_GIT_SHALLOW:pn-nativesdk-llvm = "1"
+BB_GIT_SHALLOW:pn-llvm = True
+BB_GIT_SHALLOW:pn-llvm-native = True
+BB_GIT_SHALLOW:pn-nativesdk-llvm = True
diff --git a/meta/classes-recipe/image-container.bbclass b/meta/classes-recipe/image-container.bbclass
index 36e1913ff9c..76c42aa27e0 100644
--- a/meta/classes-recipe/image-container.bbclass
+++ b/meta/classes-recipe/image-container.bbclass
@@ -17,7 +17,7 @@ python __anonymous() {
               'Unless a particular kernel is needed, using linux-dummy will ' \
               'prevent a kernel from being built, which can reduce ' \
               'build times. If you don\'t want to use "linux-dummy", set ' \
-              '"IMAGE_CONTAINER_NO_DUMMY" to "1".'
+              '"IMAGE_CONTAINER_NO_DUMMY" to True.'
 
         # Raising skip recipe was Paul's clever idea. It causes the error to
         # only be shown for the recipes actually requested to build, rather
diff --git a/meta/classes-recipe/kernel-artifact-names.bbclass b/meta/classes-recipe/kernel-artifact-names.bbclass
index 5dba7786f19..9890562a477 100644
--- a/meta/classes-recipe/kernel-artifact-names.bbclass
+++ b/meta/classes-recipe/kernel-artifact-names.bbclass
@@ -19,7 +19,7 @@ KERNEL_ARTIFACT_BIN_EXT ?= ".bin"
 KERNEL_IMAGE_NAME ?= "${KERNEL_ARTIFACT_NAME}"
 KERNEL_IMAGE_LINK_NAME ?= "${KERNEL_ARTIFACT_LINK_NAME}"
 KERNEL_IMAGE_BIN_EXT ?= "${KERNEL_ARTIFACT_BIN_EXT}"
-KERNEL_IMAGETYPE_SYMLINK ?= "1"
+KERNEL_IMAGETYPE_SYMLINK ?= True
 
 KERNEL_DTB_NAME ?= "${KERNEL_ARTIFACT_NAME}"
 KERNEL_DTB_LINK_NAME ?= "${KERNEL_ARTIFACT_LINK_NAME}"
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index e31354aca7e..e79efced7c4 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -359,7 +359,7 @@ python do_devshell:prepend () {
     os.environ["LDFLAGS"] = ''
 }
 
-KERNEL_DEBUG_TIMESTAMPS ??= "0"
+KERNEL_DEBUG_TIMESTAMPS ??= False
 
 kernel_do_compile() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS MACHINE
diff --git a/meta/classes-recipe/libc-package.bbclass b/meta/classes-recipe/libc-package.bbclass
index 021f005062e..39001c9245e 100644
--- a/meta/classes-recipe/libc-package.bbclass
+++ b/meta/classes-recipe/libc-package.bbclass
@@ -15,7 +15,7 @@
 
 GLIBC_INTERNAL_USE_BINARY_LOCALE ?= "ondevice"
 
-GLIBC_SPLIT_LC_PACKAGES ?= "0"
+GLIBC_SPLIT_LC_PACKAGES ?= False
 
 python __anonymous () {
     enabled = bb.utils.to_boolean(d.getVar("ENABLE_BINARY_LOCALE_GENERATION"), False)
diff --git a/meta/classes-recipe/systemd.bbclass b/meta/classes-recipe/systemd.bbclass
index df464badddf..0b3e992290c 100644
--- a/meta/classes-recipe/systemd.bbclass
+++ b/meta/classes-recipe/systemd.bbclass
@@ -21,7 +21,7 @@ python __anonymous() {
     # Inhibit update-rcd from doing any work so that systemd images don't have
     # redundant init files.
     if bb.utils.contains('DISTRO_FEATURES', 'systemd', True, False, d):
-        d.setVar("INHIBIT_UPDATERCD_BBCLASS", "1")
+        d.setVar("INHIBIT_UPDATERCD_BBCLASS", True)
 }
 
 systemd_postinst() {
diff --git a/meta/classes-recipe/uboot-sign.bbclass b/meta/classes-recipe/uboot-sign.bbclass
index 83587101655..2a428d65847 100644
--- a/meta/classes-recipe/uboot-sign.bbclass
+++ b/meta/classes-recipe/uboot-sign.bbclass
@@ -27,20 +27,20 @@ inherit uboot-config
 require conf/image-fitimage.conf
 
 # Enable use of a U-Boot fitImage
-UBOOT_FITIMAGE_ENABLE ?= "0"
+UBOOT_FITIMAGE_ENABLE ?= False
 
-# Signature activation - this requires UBOOT_FITIMAGE_ENABLE = "1"
-SPL_SIGN_ENABLE ?= "0"
+# Signature activation - this requires UBOOT_FITIMAGE_ENABLE = True
+SPL_SIGN_ENABLE ?= False
 
 # Sign the FIT configuration in the SPL signing flow. Configuration
 # signatures bind the selected images and boot metadata together.
-SPL_SIGN_CONF ?= "1"
+SPL_SIGN_CONF ?= True
 
 # Legacy compatibility knob for per-image signatures in the SPL FIT path.
 # Individual image signatures do not protect the configuration metadata
 # which selects and parameterizes the boot images.
 # INSECURE, use at your own risk
-SPL_SIGN_INDIVIDUAL ?= "0"
+SPL_SIGN_INDIVIDUAL ?= False
 
 # Default value for deployment filenames.
 UBOOT_DTB_IMAGE ?= "u-boot-${MACHINE}-${PV}-${PR}.dtb"
@@ -86,7 +86,7 @@ UBOOT_FIT_HASH_ALG ?= "sha256"
 UBOOT_FIT_SIGN_ALG ?= "rsa3072"
 
 # Generate keys for signing U-Boot fitImage
-UBOOT_FIT_GENERATE_KEYS ?= "0"
+UBOOT_FIT_GENERATE_KEYS ?= False
 
 # Size of private keys in number of bits
 UBOOT_FIT_SIGN_NUMBITS ?= "3072"
@@ -108,13 +108,13 @@ UBOOT_FIT_ADDRESS_CELLS ?= "1"
 # ARM Trusted Firmware(ATF) is a reference implementation of secure world
 # software for Arm A-Profile architectures, (Armv8-A and Armv7-A), including
 # an Exception Level 3 (EL3) Secure Monitor.
-UBOOT_FIT_ARM_TRUSTED_FIRMWARE ?= "0"
+UBOOT_FIT_ARM_TRUSTED_FIRMWARE ?= False
 UBOOT_FIT_ARM_TRUSTED_FIRMWARE_IMAGE ?= "bl31.bin"
 
 # A Trusted Execution Environment(TEE) is an environment for executing code,
 # in which those executing the code can have high levels of trust in the asset
 # management of that surrounding environment.
-UBOOT_FIT_TEE ?= "0"
+UBOOT_FIT_TEE ?= False
 UBOOT_FIT_TEE_IMAGE ?= "tee-raw.bin"
 
 # User specific settings
@@ -328,7 +328,7 @@ deploy_spl_dtb() {
 
 do_uboot_generate_rsa_keys() {
 	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "False" ] && [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FIT_GENERATE_KEYS'), False)}" = "True" ]; then
-		bbwarn "UBOOT_FIT_GENERATE_KEYS is set to 1 eventhough SPL_SIGN_ENABLE is set to 0. The keys will not be generated as they won't be used."
+		bbwarn "UBOOT_FIT_GENERATE_KEYS is set to True eventhough SPL_SIGN_ENABLE is set to False. The keys will not be generated as they won't be used."
 	fi
 
 	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] && [ "${@bb.utils.to_boolean(d.getVar('UBOOT_FIT_GENERATE_KEYS'), False)}" = "True" ]; then
@@ -670,7 +670,7 @@ EOF
 
 	if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_ENABLE'), False)}" = "True" ] ; then
 		if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_CONF'), False)}" != "True" ] && [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_INDIVIDUAL'), False)}" != "True" ] ; then
-			bbfatal "SPL_SIGN_ENABLE=1 requires SPL_SIGN_CONF=1 or SPL_SIGN_INDIVIDUAL=1"
+			bbfatal "SPL_SIGN_ENABLE = True requires SPL_SIGN_CONF = True or SPL_SIGN_INDIVIDUAL = True"
 		fi
 
 		if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_CONF'), False)}" != "True" ] ; then
@@ -678,7 +678,7 @@ EOF
 		fi
 
 		if [ "${@bb.utils.to_boolean(d.getVar('SPL_SIGN_INDIVIDUAL'), False)}" = "True" ] ; then
-			bbwarn "SPL_SIGN_INDIVIDUAL=1 is enabled for compatibility only. It is INSECURE. Individual image signatures do not replace configuration signing."
+			bbwarn "SPL_SIGN_INDIVIDUAL = True is enabled for compatibility only. It is INSECURE. Individual image signatures do not replace configuration signing."
 		fi
 
 		if [ -n "${SPL_DTB_BINARY}" ] ; then
diff --git a/meta/classes/buildhistory.bbclass b/meta/classes/buildhistory.bbclass
index 805895ab137..b6dd7038a32 100644
--- a/meta/classes/buildhistory.bbclass
+++ b/meta/classes/buildhistory.bbclass
@@ -19,7 +19,7 @@ BUILDHISTORY_DIR_PACKAGE = "${BUILDHISTORY_DIR}/packages/${MULTIMACH_TARGET_SYS}
 BUILDHISTORY_DIR_SDK = "${BUILDHISTORY_DIR}/sdk/${SDK_NAME}${SDK_EXT}/${IMAGE_BASENAME}"
 BUILDHISTORY_IMAGE_FILES ?= "/etc/passwd /etc/group"
 BUILDHISTORY_SDK_FILES ?= "conf/local.conf conf/bblayers.conf conf/auto.conf conf/locked-sigs.inc conf/devtool.conf"
-BUILDHISTORY_COMMIT ?= "1"
+BUILDHISTORY_COMMIT ?= True
 BUILDHISTORY_COMMIT_AUTHOR ?= "buildhistory <buildhistory@${DISTRO}>"
 BUILDHISTORY_PUSH_REPO ?= ""
 BUILDHISTORY_TAG ?= "build"
@@ -855,7 +855,7 @@ python buildhistory_eventhandler() {
                 stop=time.time()
                 bb.note("Writing buildhistory took: %s seconds" % round(stop-start))
             else:
-                bb.note("No commit since BUILDHISTORY_COMMIT != '1'")
+                bb.note("No commit since BUILDHISTORY_COMMIT is not True")
 }
 
 addhandler buildhistory_eventhandler
diff --git a/meta/conf/distro/include/default-distrovars.inc b/meta/conf/distro/include/default-distrovars.inc
index 76b24a857fc..e77d9251e73 100644
--- a/meta/conf/distro/include/default-distrovars.inc
+++ b/meta/conf/distro/include/default-distrovars.inc
@@ -9,7 +9,7 @@ DEFAULT_IMAGE_LINGUAS = "en-us en-gb"
 DEFAULT_IMAGE_LINGUAS:libc-glibc = "c en-us en-gb"
 IMAGE_LINGUAS ?= "${DEFAULT_IMAGE_LINGUAS}"
 
-ENABLE_BINARY_LOCALE_GENERATION ?= "1"
+ENABLE_BINARY_LOCALE_GENERATION ?= True
 LOCALE_UTF8_IS_DEFAULT ?= "1"
 LOCALE_UTF8_IS_DEFAULT:class-nativesdk = "0"
 
@@ -42,7 +42,7 @@ LICENSE_PATH ??= ""
 
 BB_GENERATE_MIRROR_TARBALLS ??= False
 
-NO32LIBS ??= "1"
+NO32LIBS ??= True
 
 # Default to emitting logfiles if a build fails.
 BBINCLUDELOGS ??= "yes"
diff --git a/meta/conf/licenses.conf b/meta/conf/licenses.conf
index c639477b72d..77c9699cca7 100644
--- a/meta/conf/licenses.conf
+++ b/meta/conf/licenses.conf
@@ -122,11 +122,11 @@ SPDXLICENSEMAP[GPL-2.0-with-Linux-syscall-note] = "GPL-2.0-only WITH Linux-sysca
 # LICENSE_PATH += "${COREBASE}/custom-licenses"
 
 # Set if you want the license.manifest copied to the image
-#COPY_LIC_MANIFEST = "1"
+#COPY_LIC_MANIFEST = True
 
 # If you want the pkg licenses copied over as well you must set
 # both COPY_LIC_MANIFEST and COPY_LIC_DIRS
-#COPY_LIC_DIRS = "1"
+#COPY_LIC_DIRS = True
 
 ## SPDX temporary directory
 SPDX_TEMP_DIR = "${WORKDIR}/spdx_temp"
diff --git a/meta/conf/templates/default/local.conf.sample.extended b/meta/conf/templates/default/local.conf.sample.extended
index a25503be75f..b8f3a664b8d 100644
--- a/meta/conf/templates/default/local.conf.sample.extended
+++ b/meta/conf/templates/default/local.conf.sample.extended
@@ -35,14 +35,14 @@
 # packages at build time using qemu-native. Disabling it (by setting it to 0)
 # will save some build time at the expense of breaking i18n on devices with
 # less than 128MB RAM.
-#ENABLE_BINARY_LOCALE_GENERATION = "1"
+#ENABLE_BINARY_LOCALE_GENERATION = True
 
 # If GLIBC_SPLIT_LC_PACKAGES is set to a non-zero value, convert
 # glibc-binary-localedata-XX-YY to be a meta package depending on
 # glibc-binary-localedata-XX-YY-lc-address and so on. This enables
 # saving quite some space if someone doesn't need LC_COLLATE for
 # example.
-#GLIBC_SPLIT_LC_PACKAGES = "1"
+#GLIBC_SPLIT_LC_PACKAGES = True
 
 # Set GLIBC_GENERATE_LOCALES to the locales you wish to generate should you not
 # wish to perform the time-consuming step of generating all LIBC locales.
@@ -125,7 +125,7 @@
 #
 # Default is to not build 32 bit libs on 64 bit systems, uncomment this
 # if you need the 32 bits libs
-#NO32LIBS = "0"
+#NO32LIBS = False
 
 # Uncomment the following lines to enable multilib builds
 #require conf/multilib.conf
@@ -163,10 +163,10 @@
 
 # Incremental rpm image generation, the rootfs would be totally removed
 # and re-created in the second generation by default, but with
-# INC_RPM_IMAGE_GEN = "1", the rpm based rootfs would be kept, and will
+# INC_RPM_IMAGE_GEN = True, the rpm based rootfs would be kept, and will
 # do update(remove/add some pkgs) on it.  NOTE: This is not suggested
 # when you want to create a productive rootfs
-#INC_RPM_IMAGE_GEN = "1"
+#INC_RPM_IMAGE_GEN = True
 
 # This is a list of packages that require a commercial license to ship
 # product. If shipped as part of an image these packages may have
@@ -334,7 +334,7 @@
 # shared webhosting service or transferred to a Windows machine which may have
 # problems with directories containing multiple thousands of files.
 #
-# If the IPK_HIERARCHICAL_FEED variable is set to "1", packages will be split
+# If the IPK_HIERARCHICAL_FEED variable is set to True, packages will be split
 # between subdirectories in a similar way to how Debian package feeds are
 # organised. In the hierarchical feed, package files are written to
 # <outdir>/<arch>/<pkg_prefix>/<pkg_subdir>, where pkg_prefix is the first
@@ -348,7 +348,7 @@
 # If IPK_HIERARCHICAL_FEED is unset or set to any other value, the traditional
 # feed layout is used where package files are placed in <outdir>/<arch>/.
 #
-#IPK_HIERARCHICAL_FEED = "1"
+#IPK_HIERARCHICAL_FEED = True
 #
 
 #
diff --git a/meta/lib/oeqa/selftest/cases/archiver.py b/meta/lib/oeqa/selftest/cases/archiver.py
index 347b73eae86..3495fbb7c23 100644
--- a/meta/lib/oeqa/selftest/cases/archiver.py
+++ b/meta/lib/oeqa/selftest/cases/archiver.py
@@ -190,7 +190,7 @@ class Archiver(OESelftestTestCase):
 
         features = 'INHERIT += "archiver"\n'
         features += 'ARCHIVER_MODE[src] = "original"\n'
-        features += 'BB_GIT_SHALLOW = "1"\n'
+        features += 'BB_GIT_SHALLOW = True\n'
         features += 'BB_GENERATE_SHALLOW_TARBALLS = True\n'
         features += 'DL_DIR = "${TOPDIR}/downloads-shallow"\n'
         self.write_config(features)
@@ -354,7 +354,7 @@ class Archiver(OESelftestTestCase):
         features += 'ARCHIVER_MODE[mirror] = "combined"\n'
         features += 'BB_GENERATE_MIRROR_TARBALLS = True\n'
         features += 'COPYLEFT_LICENSE_INCLUDE = "*"\n'
-        features += 'BB_GIT_SHALLOW = "1"\n'
+        features += 'BB_GIT_SHALLOW = True\n'
         features += 'BB_GENERATE_SHALLOW_TARBALLS = True\n'
         features += 'DL_DIR = "${TOPDIR}/downloads-shallow"\n'
         self.write_config(features)
diff --git a/meta/lib/oeqa/selftest/cases/buildoptions.py b/meta/lib/oeqa/selftest/cases/buildoptions.py
index 264fe09b959..5cae7786d3d 100644
--- a/meta/lib/oeqa/selftest/cases/buildoptions.py
+++ b/meta/lib/oeqa/selftest/cases/buildoptions.py
@@ -22,7 +22,7 @@ class ImageOptionsTests(OESelftestTestCase):
         if image_pkgtype != 'rpm':
             self.skipTest('Not using RPM as main package format')
         bitbake("-c clean core-image-minimal")
-        self.write_config('INC_RPM_IMAGE_GEN = "1"')
+        self.write_config('INC_RPM_IMAGE_GEN = True')
         self.append_config('IMAGE_FEATURES += "ssh-server-openssh"')
         bitbake("core-image-minimal")
         log_data_file = os.path.join(get_bb_var("WORKDIR", "core-image-minimal"), "temp/log.do_rootfs")
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index 310a59e5a06..586eb5eff3b 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -136,11 +136,11 @@ class FitImageTestCase(OESelftestTestCase):
             },
             # Capability: ATF + TEE nodes in the U-Boot FIT image
             "_cap_atf_tee": {
-                "UBOOT_FIT_TEE": "1",
+                "UBOOT_FIT_TEE": "True",
                 "UBOOT_FIT_TEE_IMAGE": "${TOPDIR}/tee-dummy.bin",
                 "UBOOT_FIT_TEE_LOADADDRESS": "0x80180000",
                 "UBOOT_FIT_TEE_ENTRYPOINT": "0x80180000",
-                "UBOOT_FIT_ARM_TRUSTED_FIRMWARE": "1",
+                "UBOOT_FIT_ARM_TRUSTED_FIRMWARE": "True",
                 "UBOOT_FIT_ARM_TRUSTED_FIRMWARE_IMAGE": "${TOPDIR}/atf-dummy.bin",
                 "UBOOT_FIT_ARM_TRUSTED_FIRMWARE_LOADADDRESS": "0x80280000",
                 "UBOOT_FIT_ARM_TRUSTED_FIRMWARE_ENTRYPOINT": "0x80280000",
@@ -2413,7 +2413,7 @@ class UBootFitImageTests(FitImageTestCase):
 # We need at least CONFIG_SPL_LOAD_FIT and CONFIG_SPL_OF_CONTROL set
 
 # Enable creation of the U-Boot fitImage
-UBOOT_FITIMAGE_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
 
 # (U-boot) fitImage properties
 UBOOT_LOADADDRESS = "0x80080000"
@@ -2451,8 +2451,8 @@ UBOOT_FIT_CONF_DESC = "Boot board XYZ config"
 # There's no U-boot defconfig with CONFIG_FIT_SIGNATURE yet, so we need at
 # least CONFIG_SPL_LOAD_FIT and CONFIG_SPL_OF_CONTROL set
 # Enable creation and signing of the U-Boot fitImage
-UBOOT_FITIMAGE_ENABLE = "1"
-SPL_SIGN_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
+SPL_SIGN_ENABLE = True
 SPL_SIGN_KEYNAME = "spl-oe-selftest"
 SPL_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -2461,7 +2461,7 @@ UBOOT_DTB_LOADADDRESS = "0x82000000"
 SPL_MKIMAGE_DTCOPTS = "-I dts -O dtb -p 2000"
 SPL_MKIMAGE_SIGN_ARGS = "-c 'a smart U-Boot comment'"
 UBOOT_EXTLINUX = "0"
-UBOOT_FIT_GENERATE_KEYS = "1"
+UBOOT_FIT_GENERATE_KEYS = True
 UBOOT_FIT_HASH_ALG = "sha256"
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["UBOOT_MACHINE", "SPL_BINARY", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
@@ -2475,8 +2475,8 @@ UBOOT_FIT_HASH_ALG = "sha256"
         """
         Summary:     Check if U-Boot FIT image and Image Tree Source (its) are
                      created and signed correctly when the individual images
-                     are signed (SPL_SIGN_INDIVIDUAL = "1") instead of the FIT
-                     configuration (SPL_SIGN_CONF = "0").
+                     are signed (SPL_SIGN_INDIVIDUAL = True) instead of the FIT
+                     configuration (SPL_SIGN_CONF = False).
         Expected:    1) U-Boot its and FIT image are built successfully
                      2) The its file has a signature node in each image node,
                         no image hash nodes and no configuration signature node
@@ -2491,10 +2491,10 @@ UBOOT_FIT_HASH_ALG = "sha256"
 # There's no U-boot defconfig with CONFIG_FIT_SIGNATURE yet, so we need at
 # least CONFIG_SPL_LOAD_FIT and CONFIG_SPL_OF_CONTROL set
 # Enable creation and signing of the individual U-Boot fitImage images
-UBOOT_FITIMAGE_ENABLE = "1"
-SPL_SIGN_ENABLE = "1"
-SPL_SIGN_CONF = "0"
-SPL_SIGN_INDIVIDUAL = "1"
+UBOOT_FITIMAGE_ENABLE = True
+SPL_SIGN_ENABLE = True
+SPL_SIGN_CONF = False
+SPL_SIGN_INDIVIDUAL = True
 SPL_SIGN_KEYNAME = "spl-individual-oe-selftest"
 SPL_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -2503,7 +2503,7 @@ UBOOT_DTB_LOADADDRESS = "0x82000000"
 SPL_MKIMAGE_DTCOPTS = "-I dts -O dtb -p 2000"
 SPL_MKIMAGE_SIGN_ARGS = "-c 'a smart U-Boot individual comment'"
 UBOOT_EXTLINUX = "0"
-UBOOT_FIT_GENERATE_KEYS = "1"
+UBOOT_FIT_GENERATE_KEYS = True
 UBOOT_FIT_HASH_ALG = "sha256"
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["UBOOT_MACHINE", "SPL_BINARY", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
@@ -2530,8 +2530,8 @@ UBOOT_FIT_HASH_ALG = "sha256"
         machine = self._get_machine_or_skip()
         config = """
 # Enable creation and signing of the U-Boot fitImage, with external data
-UBOOT_FITIMAGE_ENABLE = "1"
-SPL_SIGN_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
+SPL_SIGN_ENABLE = True
 SPL_SIGN_KEYNAME = "spl-oe-selftest"
 SPL_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -2539,7 +2539,7 @@ UBOOT_LOADADDRESS = "0x80000000"
 UBOOT_DTB_LOADADDRESS = "0x82000000"
 SPL_MKIMAGE_DTCOPTS = "-I dts -O dtb -p 2000"
 UBOOT_EXTLINUX = "0"
-UBOOT_FIT_GENERATE_KEYS = "1"
+UBOOT_FIT_GENERATE_KEYS = True
 UBOOT_FIT_HASH_ALG = "sha256"
 UBOOT_FIT_MKIMAGE_EXTRA_OPTS = "-E"
 """
@@ -2604,7 +2604,7 @@ UBOOT_FIT_CONF_LOADABLES = "loadable2"
         machine = self._get_machine_or_skip()
         config = """
 # Enable creation of the U-Boot fitImage
-UBOOT_FITIMAGE_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
 UBOOT_LOADADDRESS = "0x80080000"
 UBOOT_ENTRYPOINT = "0x80080000"
 """ + UBootFitImageTests.UBOOT_FIT_LOADABLES_CONFIG
@@ -2619,7 +2619,7 @@ UBOOT_ENTRYPOINT = "0x80080000"
         """
         Summary:     Check if the images from UBOOT_FIT_LOADABLES are signed
                      like the other images of the U-Boot FIT image when the
-                     individual images are signed (SPL_SIGN_INDIVIDUAL = "1").
+                     individual images are signed (SPL_SIGN_INDIVIDUAL = True).
         Expected:    1) U-Boot its and FIT image are built and signed
                         successfully
                      2) The its file has a signature node in each image node,
@@ -2634,10 +2634,10 @@ UBOOT_ENTRYPOINT = "0x80080000"
         machine = self._get_machine_or_skip()
         config = """
 # Enable creation and signing of the individual U-Boot fitImage images
-UBOOT_FITIMAGE_ENABLE = "1"
-SPL_SIGN_ENABLE = "1"
-SPL_SIGN_CONF = "0"
-SPL_SIGN_INDIVIDUAL = "1"
+UBOOT_FITIMAGE_ENABLE = True
+SPL_SIGN_ENABLE = True
+SPL_SIGN_CONF = False
+SPL_SIGN_INDIVIDUAL = True
 SPL_SIGN_KEYNAME = "spl-loadables-oe-selftest"
 SPL_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -2646,7 +2646,7 @@ UBOOT_DTB_LOADADDRESS = "0x82000000"
 SPL_MKIMAGE_DTCOPTS = "-I dts -O dtb -p 2000"
 SPL_MKIMAGE_SIGN_ARGS = "-c 'a smart U-Boot loadables comment'"
 UBOOT_EXTLINUX = "0"
-UBOOT_FIT_GENERATE_KEYS = "1"
+UBOOT_FIT_GENERATE_KEYS = True
 UBOOT_FIT_HASH_ALG = "sha256"
 """ + UBootFitImageTests.UBOOT_FIT_LOADABLES_CONFIG
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["UBOOT_MACHINE", "SPL_BINARY", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
@@ -2682,8 +2682,8 @@ UBOOT_FIT_HASH_ALG = "sha256"
         machine = self._get_machine_or_skip()
         config = """
 # Enable creation and signing of the U-Boot fitImage
-UBOOT_FITIMAGE_ENABLE = "1"
-SPL_SIGN_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
+SPL_SIGN_ENABLE = True
 SPL_SIGN_KEYNAME = "spl-configurations-oe-selftest"
 SPL_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -2692,7 +2692,7 @@ UBOOT_DTB_LOADADDRESS = "0x82000000"
 SPL_MKIMAGE_DTCOPTS = "-I dts -O dtb -p 2000"
 SPL_MKIMAGE_SIGN_ARGS = "-c 'a smart U-Boot configurations comment'"
 UBOOT_EXTLINUX = "0"
-UBOOT_FIT_GENERATE_KEYS = "1"
+UBOOT_FIT_GENERATE_KEYS = True
 UBOOT_FIT_HASH_ALG = "sha256"
 
 # Two more configurations: pre-ddr boots loadable1 and loads loadable2,
@@ -2744,8 +2744,8 @@ UBOOT_FIT_CONFIGURATION_LOADABLES[minimal] = "uboot"
 # There's no U-boot deconfig with CONFIG_FIT_SIGNATURE yet, so we need at
 # least CONFIG_SPL_LOAD_FIT and CONFIG_SPL_OF_CONTROL set
 # Enable creation and signing of the U-Boot fitImage
-UBOOT_FITIMAGE_ENABLE = "1"
-SPL_SIGN_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
+SPL_SIGN_ENABLE = True
 SPL_SIGN_KEYNAME = "spl-cascaded-oe-selftest"
 SPL_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -2756,7 +2756,7 @@ UBOOT_DTB_LOADADDRESS = "0x82000000"
 SPL_MKIMAGE_DTCOPTS = "-I dts -O dtb -p 2000"
 SPL_MKIMAGE_SIGN_ARGS = "-c 'a smart cascaded U-Boot comment'"
 UBOOT_EXTLINUX = "0"
-UBOOT_FIT_GENERATE_KEYS = "1"
+UBOOT_FIT_GENERATE_KEYS = True
 UBOOT_FIT_HASH_ALG = "sha256"
 UBOOT_SIGN_ENABLE = True
 UBOOT_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
@@ -2791,7 +2791,7 @@ UBOOT_SIGN_KEYNAME = "cfg-oe-selftest"
 # We need at least CONFIG_SPL_LOAD_FIT and CONFIG_SPL_OF_CONTROL set
 
 # Enable creation of the U-Boot fitImage
-UBOOT_FITIMAGE_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
 
 # (U-boot) fitImage properties
 UBOOT_LOADADDRESS = "0x80080000"
@@ -2831,8 +2831,8 @@ UBOOT_FIT_DESC = "A model description"
 # There's no U-boot deconfig with CONFIG_FIT_SIGNATURE yet, so we need at
 # least CONFIG_SPL_LOAD_FIT and CONFIG_SPL_OF_CONTROL set
 # Enable creation and signing of the U-Boot fitImage
-UBOOT_FITIMAGE_ENABLE = "1"
-SPL_SIGN_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
+SPL_SIGN_ENABLE = True
 SPL_SIGN_KEYNAME = "spl-oe-selftest"
 SPL_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_ENTRYPOINT  = "0x80000000"
@@ -2840,7 +2840,7 @@ UBOOT_LOADADDRESS = "0x80000000"
 SPL_MKIMAGE_DTCOPTS = "-I dts -O dtb -p 2000"
 SPL_MKIMAGE_SIGN_ARGS = "-c 'a smart U-Boot ATF TEE comment'"
 UBOOT_EXTLINUX = "0"
-UBOOT_FIT_GENERATE_KEYS = "1"
+UBOOT_FIT_GENERATE_KEYS = True
 UBOOT_FIT_HASH_ALG = "sha256"
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine)
@@ -2934,12 +2934,12 @@ UBOOT_SIGN_KEYDIR = "${TOPDIR}/signing-keys-crt-only"
 # There's no U-boot defconfig with CONFIG_FIT_SIGNATURE yet, so we need at
 # least CONFIG_SPL_LOAD_FIT and CONFIG_SPL_OF_CONTROL set
 # Enable creation and signing of the U-Boot fitImage (no SPL)
-UBOOT_FITIMAGE_ENABLE = "1"
+UBOOT_FITIMAGE_ENABLE = True
 SPL_DTB_BINARY = ""
-SPL_SIGN_ENABLE = "1"
+SPL_SIGN_ENABLE = True
 SPL_SIGN_KEYNAME = "spl-oe-selftest"
 SPL_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
-UBOOT_FIT_GENERATE_KEYS = "1"
+UBOOT_FIT_GENERATE_KEYS = True
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["UBOOT_MACHINE"])
         self.write_config(config)
diff --git a/meta/lib/oeqa/selftest/cases/locales.py b/meta/lib/oeqa/selftest/cases/locales.py
index 9f04db21295..eb0e2c62370 100644
--- a/meta/lib/oeqa/selftest/cases/locales.py
+++ b/meta/lib/oeqa/selftest/cases/locales.py
@@ -18,9 +18,9 @@ class LocalesTest(OESelftestTestCase):
         features.append('IMAGE_LINGUAS:append = " en-us fr-fr"')
         features.append('DISTRO_FEATURES_OPTED_OUT += "ptest"')
         if binary_enabled:
-            features.append('ENABLE_BINARY_LOCALE_GENERATION = "1"')
+            features.append('ENABLE_BINARY_LOCALE_GENERATION = True')
         else:
-            features.append('ENABLE_BINARY_LOCALE_GENERATION = "0"')
+            features.append('ENABLE_BINARY_LOCALE_GENERATION = False')
         self.write_config("\n".join(features))
 
         # Build a core-image-minimal
diff --git a/meta/recipes-bsp/alsa-state/alsa-state.bb b/meta/recipes-bsp/alsa-state/alsa-state.bb
index 8e93c564a60..e1f69b0878d 100644
--- a/meta/recipes-bsp/alsa-state/alsa-state.bb
+++ b/meta/recipes-bsp/alsa-state/alsa-state.bb
@@ -27,7 +27,7 @@ S = "${UNPACKDIR}"
 # manually to avoid unnecessary postinst/preinst generated.
 python __anonymous() {
     if not bb.utils.contains('DISTRO_FEATURES', 'sysvinit', True, False, d):
-        d.setVar("INHIBIT_UPDATERCD_BBCLASS", "1")
+        d.setVar("INHIBIT_UPDATERCD_BBCLASS", True)
 }
 
 inherit update-rc.d
diff --git a/meta/recipes-connectivity/inetutils/inetutils_2.8.bb b/meta/recipes-connectivity/inetutils/inetutils_2.8.bb
index 982940e4958..7d1c668ced6 100644
--- a/meta/recipes-connectivity/inetutils/inetutils_2.8.bb
+++ b/meta/recipes-connectivity/inetutils/inetutils_2.8.bb
@@ -119,7 +119,7 @@ ${PN}-rsh ${PN}-rshd"
 # for them to avoid the confliction between the dbg package
 # of inetutils and netkit.
 PACKAGES =+ "${PN}-tftpd-dbg ${PN}-telnetd-dbg ${PN}-rshd-dbg"
-NOAUTOPACKAGEDEBUG = "1"
+NOAUTOPACKAGEDEBUG = True
 
 ALTERNATIVE_PRIORITY = "79"
 ALTERNATIVE:${PN} = "whois dnsdomainname"
diff --git a/meta/recipes-core/busybox/busybox.inc b/meta/recipes-core/busybox/busybox.inc
index 894e7430fff..2ded1af74fd 100644
--- a/meta/recipes-core/busybox/busybox.inc
+++ b/meta/recipes-core/busybox/busybox.inc
@@ -15,7 +15,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=de10de48642ab74318e893a61105afbb \
 SECTION = "base"
 
 # Whether to split the suid apps into a seperate binary
-BUSYBOX_SPLIT_SUID ?= "1"
+BUSYBOX_SPLIT_SUID ?= True
 
 CFLAGS:append:toolchain-clang = " -DBB_GLOBAL_CONST=''"
 export EXTRA_CFLAGS = "${CFLAGS}"
diff --git a/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb b/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb
index 65ef81922a6..491164f7687 100644
--- a/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb
+++ b/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb
@@ -10,7 +10,7 @@ SRC_URI += " \
 "
 
 INHIBIT_DEFAULT_DEPS = True
-INHIBIT_AUTOTOOLS_DEPS = "1"
+INHIBIT_AUTOTOOLS_DEPS = True
 
 LICENSE = "FSFULLR"
 LIC_FILES_CHKSUM = "file://${UNPACKDIR}/COPYING;md5=4bd090a20bfcd1a18f1f79837b5e3e91"
diff --git a/meta/recipes-core/glibc/glibc-locale.inc b/meta/recipes-core/glibc/glibc-locale.inc
index cd4571b98bb..f77353740a7 100644
--- a/meta/recipes-core/glibc/glibc-locale.inc
+++ b/meta/recipes-core/glibc/glibc-locale.inc
@@ -15,8 +15,8 @@ INHIBIT_DEFAULT_DEPS = False
 # killer which used to effectively break i18n on machines with < 128MB RAM.
 
 # default to disabled
-ENABLE_BINARY_LOCALE_GENERATION ?= "0"
-ENABLE_BINARY_LOCALE_GENERATION:pn-nativesdk-glibc-locale = "1"
+ENABLE_BINARY_LOCALE_GENERATION ?= False
+ENABLE_BINARY_LOCALE_GENERATION:pn-nativesdk-glibc-locale = True
 
 #enable locale generation on these arches
 # BINARY_LOCALE_ARCHES is a space separated list of regular expressions
@@ -24,7 +24,7 @@ BINARY_LOCALE_ARCHES ?= "arc arm.* aarch64 i[3-6]86 x86_64 powerpc mips mips64 r
 
 # set "1" to use cross-localedef for locale generation
 # set "0" for qemu emulation of native localedef for locale generation
-LOCALE_GENERATION_WITH_CROSS-LOCALEDEF = "1"
+LOCALE_GENERATION_WITH_CROSS-LOCALEDEF = True
 
 PROVIDES = "virtual/libc-locale"
 
diff --git a/meta/recipes-core/packagegroups/nativesdk-packagegroup-sdk-host.bb b/meta/recipes-core/packagegroups/nativesdk-packagegroup-sdk-host.bb
index d0dffb58158..e62b6c10063 100644
--- a/meta/recipes-core/packagegroups/nativesdk-packagegroup-sdk-host.bb
+++ b/meta/recipes-core/packagegroups/nativesdk-packagegroup-sdk-host.bb
@@ -7,7 +7,7 @@ SUMMARY = "Host packages for the standalone SDK or external toolchain"
 inherit packagegroup
 inherit_defer nativesdk
 
-PACKAGEGROUP_DISABLE_COMPLEMENTARY = "1"
+PACKAGEGROUP_DISABLE_COMPLEMENTARY = True
 
 # autoconf pulls in nativesdk-perl but perl-module-integer is needed to
 # build some recent linux kernels (5.14+) for arm
diff --git a/meta/recipes-core/packagegroups/packagegroup-cross-canadian.bb b/meta/recipes-core/packagegroups/packagegroup-cross-canadian.bb
index b87721a4bc5..abd4d26a4db 100644
--- a/meta/recipes-core/packagegroups/packagegroup-cross-canadian.bb
+++ b/meta/recipes-core/packagegroups/packagegroup-cross-canadian.bb
@@ -3,7 +3,7 @@ PN = "packagegroup-cross-canadian-${MACHINE}"
 
 inherit cross-canadian packagegroup
 
-PACKAGEGROUP_DISABLE_COMPLEMENTARY = "1"
+PACKAGEGROUP_DISABLE_COMPLEMENTARY = True
 
 # Use indirection to stop these being expanded prematurely
 BINUTILS = "binutils-cross-canadian-${TRANSLATED_TARGET_ARCH}"
diff --git a/meta/recipes-core/packagegroups/packagegroup-go-cross-canadian.bb b/meta/recipes-core/packagegroups/packagegroup-go-cross-canadian.bb
index 56c2a73f467..68ab4013c4b 100644
--- a/meta/recipes-core/packagegroups/packagegroup-go-cross-canadian.bb
+++ b/meta/recipes-core/packagegroups/packagegroup-go-cross-canadian.bb
@@ -3,7 +3,7 @@ PN = "packagegroup-go-cross-canadian-${MACHINE}"
 
 inherit cross-canadian packagegroup
 
-PACKAGEGROUP_DISABLE_COMPLEMENTARY = "1"
+PACKAGEGROUP_DISABLE_COMPLEMENTARY = True
 
 GO = "go-cross-canadian-${TRANSLATED_TARGET_ARCH}"
 
diff --git a/meta/recipes-core/packagegroups/packagegroup-rust-cross-canadian.bb b/meta/recipes-core/packagegroups/packagegroup-rust-cross-canadian.bb
index c73c8d33335..6e2054e3b3f 100644
--- a/meta/recipes-core/packagegroups/packagegroup-rust-cross-canadian.bb
+++ b/meta/recipes-core/packagegroups/packagegroup-rust-cross-canadian.bb
@@ -3,7 +3,7 @@ PN = "packagegroup-rust-cross-canadian-${MACHINE}"
 
 inherit cross-canadian packagegroup
 
-PACKAGEGROUP_DISABLE_COMPLEMENTARY = "1"
+PACKAGEGROUP_DISABLE_COMPLEMENTARY = True
 
 RUST = "rust-cross-canadian-${TRANSLATED_TARGET_ARCH}"
 
diff --git a/meta/recipes-core/seatd/seatd_0.9.3.bb b/meta/recipes-core/seatd/seatd_0.9.3.bb
index 31f6d6fc3cd..2f5a7a073e2 100644
--- a/meta/recipes-core/seatd/seatd_0.9.3.bb
+++ b/meta/recipes-core/seatd/seatd_0.9.3.bb
@@ -44,6 +44,6 @@ GROUPADD_PARAM:${PN} = "-r seat"
 
 INITSCRIPT_NAME = "seatd"
 INITSCRIPT_PARAMS = "start 9 5 2 . stop 20 0 1 6 ."
-INHIBIT_UPDATERCD_BBCLASS = "${@oe.utils.conditional('VIRTUAL-RUNTIME_init_manager', 'systemd', '1', '', d)}"
+INHIBIT_UPDATERCD_BBCLASS = "${@oe.utils.conditional('VIRTUAL-RUNTIME_init_manager', 'systemd', 'True', 'False', d)}"
 
 SYSTEMD_SERVICE:${PN} = "seatd.service"
diff --git a/meta/recipes-core/systemd/systemd_262.2.bb b/meta/recipes-core/systemd/systemd_262.2.bb
index 17f493797b0..1b02e337a16 100644
--- a/meta/recipes-core/systemd/systemd_262.2.bb
+++ b/meta/recipes-core/systemd/systemd_262.2.bb
@@ -865,7 +865,7 @@ INITSCRIPT_PACKAGES = "udev"
 INITSCRIPT_NAME:udev = "systemd-udevd"
 INITSCRIPT_PARAMS:udev = "start 03 S ."
 
-INHIBIT_UPDATERCD_BBCLASS = "1"
+INHIBIT_UPDATERCD_BBCLASS = True
 
 python __anonymous() {
     if bb.utils.contains('DISTRO_FEATURES', 'systemd-resolved', True, False, d) and not bb.utils.contains('PACKAGECONFIG', 'nss-resolve resolved', True, False, d):
diff --git a/meta/recipes-devtools/binutils/binutils-cross.inc b/meta/recipes-devtools/binutils/binutils-cross.inc
index ea98292e6db..87ef602735d 100644
--- a/meta/recipes-devtools/binutils/binutils-cross.inc
+++ b/meta/recipes-devtools/binutils/binutils-cross.inc
@@ -7,7 +7,7 @@ BPN = "binutils"
 TARGET_ARCH[vardepvalue] = "${TARGET_ARCH}"
 
 INHIBIT_DEFAULT_DEPS = True
-INHIBIT_AUTOTOOLS_DEPS = "1"
+INHIBIT_AUTOTOOLS_DEPS = True
 
 TOOLCHAIN = "gcc"
 
diff --git a/meta/recipes-devtools/gn/gn_git.bb b/meta/recipes-devtools/gn/gn_git.bb
index 1af366de892..7a51c20e8d4 100644
--- a/meta/recipes-devtools/gn/gn_git.bb
+++ b/meta/recipes-devtools/gn/gn_git.bb
@@ -11,7 +11,7 @@ SRC_URI = "git://gn.googlesource.com/gn;protocol=https;branch=main \
 SRCREV = "7a47910abe409c182157155f733ce531710787b0"
 PV = "0+git"
 
-BB_GIT_SHALLOW = ""
+BB_GIT_SHALLOW = False
 
 B = "${WORKDIR}/build"
 
diff --git a/meta/recipes-devtools/m4/m4-native_1.4.21.bb b/meta/recipes-devtools/m4/m4-native_1.4.21.bb
index 407ad89330e..88ac4bee576 100644
--- a/meta/recipes-devtools/m4/m4-native_1.4.21.bb
+++ b/meta/recipes-devtools/m4/m4-native_1.4.21.bb
@@ -2,7 +2,7 @@ require m4-${PV}.inc
 
 inherit native
 
-INHIBIT_AUTOTOOLS_DEPS = "1"
+INHIBIT_AUTOTOOLS_DEPS = True
 DEPENDS += "gnu-config-native"
 
 do_configure()  {
diff --git a/meta/recipes-devtools/pseudo/pseudo.inc b/meta/recipes-devtools/pseudo/pseudo.inc
index 1bf95117c63..a44e9bf8f6f 100644
--- a/meta/recipes-devtools/pseudo/pseudo.inc
+++ b/meta/recipes-devtools/pseudo/pseudo.inc
@@ -25,8 +25,8 @@ do_configure () {
 	:
 }
 
-NO32LIBS ??= "1"
-NO32LIBS:class-nativesdk = "1"
+NO32LIBS ??= True
+NO32LIBS:class-nativesdk = True
 
 PSEUDO_EXTRA_OPTS ?= "--enable-force-async --without-passwd-fallback --enable-epoll --enable-xattr"
 
@@ -69,7 +69,7 @@ maybe_make32() {
 		fi
 	else
 		bbnote "Building/installing only 64-bit libpseudo.so for ${PN}."
-		bbnote "If you need to run 32-bit executables, ensure that NO32LIBS is set to 0."
+		bbnote "If you need to run 32-bit executables, ensure that NO32LIBS is set to False."
 	fi
 }
 maybe_make32[vardepsexclude] = "SITEINFO_BITS"
diff --git a/meta/recipes-devtools/quilt/quilt.inc b/meta/recipes-devtools/quilt/quilt.inc
index 7c7d9ab7eaf..7940e423911 100644
--- a/meta/recipes-devtools/quilt/quilt.inc
+++ b/meta/recipes-devtools/quilt/quilt.inc
@@ -20,7 +20,7 @@ SRC_URI[sha256sum] = "555ddffde22da3c86d1caf5a9c1fb8a152ac2b84730437bd39cc08849c
 
 inherit autotools-brokensep ptest
 
-INHIBIT_AUTOTOOLS_DEPS:class-native = "1"
+INHIBIT_AUTOTOOLS_DEPS:class-native = True
 PATCHTOOL:class-native = "patch"
 
 CLEANBROKEN = True
diff --git a/meta/recipes-devtools/rpm-sequoia/rpm-sequoia_1.10.3.bb b/meta/recipes-devtools/rpm-sequoia/rpm-sequoia_1.10.3.bb
index f63a5a04027..176de88ae04 100644
--- a/meta/recipes-devtools/rpm-sequoia/rpm-sequoia_1.10.3.bb
+++ b/meta/recipes-devtools/rpm-sequoia/rpm-sequoia_1.10.3.bb
@@ -28,7 +28,7 @@ require ${BPN}-crates.inc
 RUST_TEST_ARGS = "--skip policy::tests::signature"
 
 CARGO_BUILD_FLAGS += "--no-default-features --features crypto-openssl"
-CARGO_INSTALL_LIBRARIES = "1"
+CARGO_INSTALL_LIBRARIES = True
 
 do_compile:prepend () {
 	# rpm-sequoia.pc is generated in the source directory
diff --git a/meta/recipes-extended/sysklogd/sysklogd_2.8.0.bb b/meta/recipes-extended/sysklogd/sysklogd_2.8.0.bb
index 762bf335042..b33213f3627 100644
--- a/meta/recipes-extended/sysklogd/sysklogd_2.8.0.bb
+++ b/meta/recipes-extended/sysklogd/sysklogd_2.8.0.bb
@@ -57,5 +57,5 @@ pkg_prerm:${PN} () {
 
 python () {
     if not bb.utils.contains('DISTRO_FEATURES', 'sysvinit', True, False, d):
-        d.setVar("INHIBIT_UPDATERCD_BBCLASS", "1")
+        d.setVar("INHIBIT_UPDATERCD_BBCLASS", True)
 }
diff --git a/meta/recipes-graphics/wayland/weston-init.bb b/meta/recipes-graphics/wayland/weston-init.bb
index b7e4e3e535d..1caa8f830cc 100644
--- a/meta/recipes-graphics/wayland/weston-init.bb
+++ b/meta/recipes-graphics/wayland/weston-init.bb
@@ -85,7 +85,7 @@ do_install() {
 	install -dm 755 -o ${WESTON_USER} -g ${WESTON_USER} ${D}/${WESTON_USER_HOME}
 }
 
-INHIBIT_UPDATERCD_BBCLASS = "${@oe.utils.conditional('VIRTUAL-RUNTIME_init_manager', 'systemd', '1', '', d)}"
+INHIBIT_UPDATERCD_BBCLASS = "${@oe.utils.conditional('VIRTUAL-RUNTIME_init_manager', 'systemd', 'True', 'False', d)}"
 
 inherit update-rc.d systemd useradd
 
