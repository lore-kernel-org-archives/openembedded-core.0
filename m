Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103428.1797350484189001235
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:01:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=DJv+JGRV;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.218.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55410acdb0so139924766b.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797350483; x=1797955283; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gSbsMp6BUCCNNlTmF8wBYFOrZsY/DFsh9TKQC+plZj4=;
        b=DJv+JGRVwkA3WtzO9bUIu0L/w55qvExfwp+760vCWsOG8j4xLOevFr/dMHKrrIkfcu
         d2Joi/gpjUc1h31moL3EqlkH7DR02660oxuRLdmnOskUYwGoSgngiy3dLgI7UEbh0jJ6
         kMT+RCPMxXUIrna1+9LzILw/OhGdu0yhJtdZg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350483; x=1797955283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gSbsMp6BUCCNNlTmF8wBYFOrZsY/DFsh9TKQC+plZj4=;
        b=BjGYsmUjna1bpsD2j+8qrnz69fJAePAARRJ+bL4A7U/848D3brGulYXLVLtkPT1ijl
         VzrBj9fa5an2SA5TUNJePogojY797xl+3PIELfUWFDJftEJy/xAiZNboHQrpb3yVOBHV
         /78xZ6wx/PWP4y8OK6kMIqNf43TGPy+mIdhRob38xvA9ZUmU6Bhe4xKrYAwVNWhqv8gw
         ep5RgKjxGVWn7cdDQwiomAd4+z2yw+YkaexpcWHV6S51fudv0boNDD98cs3e/iVooqwg
         WmQWCA8H4UE9jAmtecxQZQ7bHB/ZWy5FeXIqPSA3wRXbgsLKCRWfAbtvKRBv4s0Yh/vU
         +5Lg==
X-Gm-Message-State: AB4q+uFmoRrJgA5RjId7pq1fNU7WyIVSfSIui1pkPjX+OvWZLIkzEkhp
	zIRRNt2dpuaFZ3iN5nVUe5SMQ0tHvnbWMKKlDKuyQt4jXPOLMM4xSuakgvobVVmJmiCCQWMD970
	5xsoB3a8=
X-Gm-Gg: AZFdTZdtM/7Nqf66+xXQDsVSTiZvqVDpQck7+81r0Hccx1xK4/YLEisiB0ScFGBZE2m
	wwYhErB9rfcGhHnd54EnWYH4WslhGm1q+xBRA+BQqitwoziwSER99+E+aupZIPXv4Uk0NqGPQW1
	FZB+h2JEwul7IyvfajIry//LnJHWIDsC0iqK3a7OxIP25dKXV8h6nvTiTtl/grPu8hwo7bS0ith
	u8oduxEyu4hIPG4SE7UXNKvpRBs35OnQ2hyU9e0LPaMHyb1CGmzJNyRU6EJfqBGbOMW4h2TP6PL
	vmzPddwbJn2NBggCXccTOKENPDJpI8s0XyxEzA7KwLs3uCwTuk51VV9e6e4cNgCaw8nfFGjBeY3
	RenKouTMCMtXeHaIqqjhLrAlx6sshCr091UO9nTfeX/OiPnVXa60yhJVGHYD9cx5+vjfgc/U8XZ
	ShpoJn0hz14eiLv9M9Bl5U5YMHwcy1ZGtmIkUbZ2bA8+M/YWH3sd9gG7BY3xCWVb0kEggvnzUsH
	uRaHX4fNJPbneJxAEOo1x/pitONqRJyuDkwJsMvyNpXhuD7VWT7zrOBWeFSTsVVYDcnw3wUDwDb
	6l/CsT1MiusFoSoe1+GSjJH6caQ2/wusUMG7blVn2yF2AFd7kTXMDqdJ
X-Received: by 2002:a17:906:794a:b0:c52:1547:76ae with SMTP id a640c23a62f3a-c55f3b63958mr829220466b.33.1797350481448;
        Tue, 15 Dec 2026 08:01:21 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4419846f8f.16.2026.12.15.08.01.20
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:01:20 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/6] classes/recipes: Use booleans for ALLOW_EMPTY
Date: Tue, 15 Dec 2026 16:01:10 +0000
Message-ID: <20261215160111.477877-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
References: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:01:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252917
Content-Type: text/plain; charset="utf-8"

ALLOW_EMPTY now supports booleans so switch to use them.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-test/postinst/postinst_1.0.bb     |  8 ++---
 meta/classes-recipe/kernel.bbclass            | 10 +++----
 meta/classes-recipe/libc-package.bbclass      |  4 +--
 meta/classes-recipe/linux-dummy.bbclass       |  4 +--
 meta/classes-recipe/module.bbclass            |  2 +-
 meta/classes-recipe/packagegroup.bbclass      |  2 +-
 meta/classes-recipe/ptest.bbclass             |  2 +-
 meta/conf/bitbake.conf                        |  4 +--
 meta/lib/oe/package_manager/__init__.py       |  2 +-
 meta/recipes-bsp/grub/grub_2.16.bb            |  2 +-
 meta/recipes-bsp/keymaps/keymaps_1.0.bb       |  2 +-
 meta/recipes-bsp/u-boot/u-boot-tools.inc      |  2 +-
 meta/recipes-bsp/u-boot/u-boot.inc            |  2 +-
 .../openssh/openssh_10.6p2.bb                 |  2 +-
 .../wpa-supplicant/wpa-supplicant_2.12.2.bb   |  2 +-
 .../base-passwd/base-passwd_3.6.8.bb          |  2 +-
 meta/recipes-core/glibc/glibc-locale.inc      |  8 ++---
 .../initscripts/init-system-helpers_1.69.bb   |  2 +-
 meta/recipes-core/meta/dummy-sdk-package.inc  |  2 +-
 .../systemd/systemd-machine-units_1.0.bb      |  2 +-
 .../systemd/systemd-serialgetty.bb            |  2 +-
 .../util-linux/util-linux_2.42.4.bb           |  4 +--
 .../clang/compiler-rt-sanitizers_git.bb       |  4 +--
 meta/recipes-devtools/clang/libcxx_git.bb     |  2 +-
 meta/recipes-devtools/dnf/dnf_5.4.9.0.bb      |  4 +--
 meta/recipes-devtools/gcc/gcc-sanitizers.inc  |  2 +-
 meta/recipes-devtools/gcc/gcc-target.inc      |  2 +-
 meta/recipes-devtools/go/go-runtime.inc       |  2 +-
 .../libtoml11/libtoml11_4.4.0.bb              |  2 +-
 meta/recipes-devtools/perl/perl_5.44.0.bb     |  2 +-
 .../recipes-devtools/python/python3_3.15.3.bb |  2 +-
 meta/recipes-devtools/qemu/qemu.inc           |  2 +-
 meta/recipes-devtools/rust/rust_1.100.1.bb    |  2 +-
 .../iptables/iptables_1.8.13.bb               |  2 +-
 .../iputils/iputils_20250605.bb               |  2 +-
 meta/recipes-extended/psmisc/psmisc_23.7.bb   |  2 +-
 meta/recipes-extended/timezone/tzdata.bb      |  2 +-
 meta/recipes-graphics/drm/libdrm_2.4.134.bb   |  2 +-
 meta/recipes-graphics/mesa/mesa.inc           |  2 +-
 .../xorg-xserver/xserver-xf86-config_0.1.bb   |  2 +-
 .../cryptodev/cryptodev-linux_1.14.bb         |  2 +-
 .../kexec/kexec-tools_2.0.32.bb               |  2 +-
 .../linux-firmware/linux-firmware_20261124.bb | 30 +++++++++----------
 meta/recipes-kernel/linux/linux-dummy.bb      |  4 +--
 .../alsa/alsa-plugins_1.2.12.bb               |  2 +-
 .../alsa/alsa-utils_1.2.16.bb                 |  2 +-
 .../gstreamer/gstreamer1.0-meta-base.bb       | 10 +++----
 .../gstreamer1.0-plugins-packaging.inc        |  8 ++---
 .../pipewire/pipewire_1.6.12.bb               |  4 +--
 .../wireplumber/wireplumber_0.5.20.bb         |  2 +-
 meta/recipes-support/boost/boost.inc          |  2 +-
 .../libatomic-ops/libatomic-ops_7.10.0.bb     |  2 +-
 .../user-creation/xuser-account_0.1.bb        |  2 +-
 53 files changed, 92 insertions(+), 92 deletions(-)

diff --git a/meta-selftest/recipes-test/postinst/postinst_1.0.bb b/meta-selftest/recipes-test/postinst/postinst_1.0.bb
index 27ed201365e..e657afdb1d1 100644
--- a/meta-selftest/recipes-test/postinst/postinst_1.0.bb
+++ b/meta-selftest/recipes-test/postinst/postinst_1.0.bb
@@ -5,10 +5,10 @@ inherit allarch
 
 PACKAGES = "${PN}-rootfs ${PN}-delayed-a ${PN}-delayed-b ${PN}-rootfs-failing"
 
-ALLOW_EMPTY:${PN}-rootfs = "1"
-ALLOW_EMPTY:${PN}-delayed-a = "1"
-ALLOW_EMPTY:${PN}-delayed-b = "1"
-ALLOW_EMPTY:${PN}-rootfs-failing = "1"
+ALLOW_EMPTY:${PN}-rootfs = True
+ALLOW_EMPTY:${PN}-delayed-a = True
+ALLOW_EMPTY:${PN}-delayed-b = True
+ALLOW_EMPTY:${PN}-rootfs-failing = True
 
 RDEPENDS:${PN}-delayed-a = "${PN}-rootfs"
 RDEPENDS:${PN}-delayed-b = "${PN}-delayed-a"
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 1510fd2261b..15c5c51b08e 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -129,7 +129,7 @@ python __anonymous () {
             d.appendVar('RPROVIDES:%s-modules' % kname, ' %s-modules-${KERNEL_VERSION_PKG_NAME}' % kname)
 
         d.setVar('PKG:%s-image-%s' % (kname,typelower), '%s-image-%s-${KERNEL_VERSION_PKG_NAME}' % (kname, typelower))
-        d.setVar('ALLOW_EMPTY:%s-image-%s' % (kname, typelower), '1')
+        d.setVar('ALLOW_EMPTY:%s-image-%s' % (kname, typelower), True)
 
         if d.getVar('KERNEL_IMAGETYPE_SYMLINK') == '1':
             d.prependVar('pkg_postinst:%s-image-%s' % (kname,typelower), """set +e
@@ -695,10 +695,10 @@ RPROVIDES:${KERNEL_PACKAGE_NAME}-image += "${KERNEL_PACKAGE_NAME}-image"
 RDEPENDS:${KERNEL_PACKAGE_NAME}-image += "${@oe.utils.conditional('KERNEL_IMAGETYPE', 'vmlinux', '${KERNEL_PACKAGE_NAME}-vmlinux (= ${EXTENDPKGV})', '', d)}"
 PKG:${KERNEL_PACKAGE_NAME}-base = "${KERNEL_PACKAGE_NAME}-${@legitimize_package_name(d.getVar('KERNEL_VERSION'))}"
 RPROVIDES:${KERNEL_PACKAGE_NAME}-base += "${KERNEL_PACKAGE_NAME}-${KERNEL_VERSION} ${KERNEL_PACKAGE_NAME}-base"
-ALLOW_EMPTY:${KERNEL_PACKAGE_NAME} = "1"
-ALLOW_EMPTY:${KERNEL_PACKAGE_NAME}-base = "1"
-ALLOW_EMPTY:${KERNEL_PACKAGE_NAME}-image = "1"
-ALLOW_EMPTY:${KERNEL_PACKAGE_NAME}-modules = "1"
+ALLOW_EMPTY:${KERNEL_PACKAGE_NAME} = True
+ALLOW_EMPTY:${KERNEL_PACKAGE_NAME}-base = True
+ALLOW_EMPTY:${KERNEL_PACKAGE_NAME}-image = True
+ALLOW_EMPTY:${KERNEL_PACKAGE_NAME}-modules = True
 DESCRIPTION:${KERNEL_PACKAGE_NAME}-modules = "Kernel modules meta package"
 
 pkg_postinst:${KERNEL_PACKAGE_NAME}-base () {
diff --git a/meta/classes-recipe/libc-package.bbclass b/meta/classes-recipe/libc-package.bbclass
index 560e9350697..095f7436205 100644
--- a/meta/classes-recipe/libc-package.bbclass
+++ b/meta/classes-recipe/libc-package.bbclass
@@ -229,7 +229,7 @@ python package_do_split_gconvs () {
         lcsplit = d.getVar('GLIBC_SPLIT_LC_PACKAGES')
         if lcsplit and int(lcsplit):
             d.appendVar('PACKAGES', ' ' + dep)
-            d.setVar('ALLOW_EMPTY:%s' % dep, '1')
+            d.setVar('ALLOW_EMPTY:%s' % dep, True)
         d.setVar('RDEPENDS:%s' % pkgname, mlprefix + dep)
 
     commands = {}
@@ -301,7 +301,7 @@ python package_do_split_gconvs () {
 
     def output_locale(name, locale, encoding):
         pkgname = d.getVar('MLPREFIX', False) + 'locale-base-' + legitimize_package_name(name)
-        d.setVar('ALLOW_EMPTY:%s' % pkgname, '1')
+        d.setVar('ALLOW_EMPTY:%s' % pkgname, True)
         d.setVar('PACKAGES', '%s %s' % (pkgname, d.getVar('PACKAGES')))
         rprovides = ' %svirtual-locale-%s' % (mlprefix, legitimize_package_name(name))
         m = re.match(r"(.*)_(.*)", name)
diff --git a/meta/classes-recipe/linux-dummy.bbclass b/meta/classes-recipe/linux-dummy.bbclass
index 9291533cf9f..7b17f730c26 100644
--- a/meta/classes-recipe/linux-dummy.bbclass
+++ b/meta/classes-recipe/linux-dummy.bbclass
@@ -11,7 +11,7 @@ python __anonymous () {
 
         # set an empty package of kernel-devicetree
         d.appendVar('PACKAGES', ' %s-devicetree' % kname)
-        d.setVar('ALLOW_EMPTY:%s-devicetree' % kname, '1')
+        d.setVar('ALLOW_EMPTY:%s-devicetree' % kname, True)
 
         # Merge KERNEL_IMAGETYPE and KERNEL_ALT_IMAGETYPE into KERNEL_IMAGETYPES
         type = d.getVar('KERNEL_IMAGETYPE') or ""
@@ -26,6 +26,6 @@ python __anonymous () {
         for type in types.split():
             typelower = type.lower()
             d.appendVar('PACKAGES', ' %s-image-%s' % (kname, typelower))
-            d.setVar('ALLOW_EMPTY:%s-image-%s' % (kname, typelower), '1')
+            d.setVar('ALLOW_EMPTY:%s-image-%s' % (kname, typelower), True)
 }
 
diff --git a/meta/classes-recipe/module.bbclass b/meta/classes-recipe/module.bbclass
index 33448c5b771..2c8eace8875 100644
--- a/meta/classes-recipe/module.bbclass
+++ b/meta/classes-recipe/module.bbclass
@@ -71,4 +71,4 @@ EXPORT_FUNCTIONS do_compile do_install
 # add all splitted modules to PN RDEPENDS, PN can be empty now
 KERNEL_MODULES_META_PACKAGE = "${PN}"
 FILES:${PN} = ""
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta/classes-recipe/packagegroup.bbclass b/meta/classes-recipe/packagegroup.bbclass
index c3d08585361..460163a1e90 100644
--- a/meta/classes-recipe/packagegroup.bbclass
+++ b/meta/classes-recipe/packagegroup.bbclass
@@ -38,7 +38,7 @@ python () {
                     for suffix in types]
         d.setVar('PACKAGES', ' '.join(packages))
     for pkg in packages:
-        d.setVar('ALLOW_EMPTY:%s' % pkg, '1')
+        d.setVar('ALLOW_EMPTY:%s' % pkg, True)
 }
 
 # We don't want to look at shared library dependencies for the
diff --git a/meta/classes-recipe/ptest.bbclass b/meta/classes-recipe/ptest.bbclass
index 6a716d684e2..255228f20a8 100644
--- a/meta/classes-recipe/ptest.bbclass
+++ b/meta/classes-recipe/ptest.bbclass
@@ -18,7 +18,7 @@ EXTRA_OEMAKE:prepend:task-install-ptest-base = "${PTEST_PARALLEL_MAKEINST} "
 
 FILES:${PN}-ptest += "${PTEST_PATH}"
 SECTION:${PN}-ptest = "devel"
-ALLOW_EMPTY:${PN}-ptest = "1"
+ALLOW_EMPTY:${PN}-ptest = True
 PTEST_ENABLED = "${@bb.utils.contains('DISTRO_FEATURES', 'ptest', '1', '0', d)}"
 PTEST_ENABLED:class-native = ""
 PTEST_ENABLED:class-nativesdk = ""
diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 71555125479..2c3f111b1c1 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -365,7 +365,7 @@ FILES:${PN}-dev = "${includedir} ${FILES_SOLIBSDEV} ${libdir}/*.la \
                 ${libdir}/${BPN}/*.la ${base_libdir}/*.la \
                 ${libdir}/cmake ${datadir}/cmake"
 SECTION:${PN}-dev = "devel"
-ALLOW_EMPTY:${PN}-dev = "1"
+ALLOW_EMPTY:${PN}-dev = True
 DEV_PKG_DEPENDENCY = "${PN} (= ${EXTENDPKGV})"
 RRECOMMENDS:${PN}-dev = "${DEV_PKG_DEPENDENCY}"
 
@@ -375,7 +375,7 @@ RDEPENDS:${PN}-staticdev = "${PN}-dev (= ${EXTENDPKGV})"
 
 FILES:${PN}-dbg = "/usr/lib/debug /usr/lib/debug-static /usr/src/debug"
 SECTION:${PN}-dbg = "devel"
-ALLOW_EMPTY:${PN}-dbg = "1"
+ALLOW_EMPTY:${PN}-dbg = True
 
 # The files list for source packages are dynamically set based on
 # PACKAGE_DEBUG_SPLIT_STYLE
diff --git a/meta/lib/oe/package_manager/__init__.py b/meta/lib/oe/package_manager/__init__.py
index 76289c911b0..605ca6fead7 100644
--- a/meta/lib/oe/package_manager/__init__.py
+++ b/meta/lib/oe/package_manager/__init__.py
@@ -467,7 +467,7 @@ class PackageManager(object, metaclass=ABCMeta):
                     if oe.packagedata.packaged(subpkg, self.d):
                         packaged_pkgs.append(subpkg)
                 reason = "%s is a recipe. Its generated packages are: %s\n" % (pkg, packaged_pkgs)
-                reason += "Either specify a generated package or set ALLOW_EMPTY:${PN} = \"1\" in %s recipe\n" % pkg
+                reason += "Either specify a generated package or set ALLOW_EMPTY:${PN} = True in %s recipe\n" % pkg
             else:
                 reason = "%s is neither a recipe nor a generated package.\n" % pkg
         else:
diff --git a/meta/recipes-bsp/grub/grub_2.16.bb b/meta/recipes-bsp/grub/grub_2.16.bb
index 05d462785c1..fb78dc68f9c 100644
--- a/meta/recipes-bsp/grub/grub_2.16.bb
+++ b/meta/recipes-bsp/grub/grub_2.16.bb
@@ -16,7 +16,7 @@ FILES:${PN}-common = " \
     ${sbindir} \
     ${datadir}/grub \
 "
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 do_install:append () {
     # Avoid conflicts with the EFI package for systems such as arm64 where we
diff --git a/meta/recipes-bsp/keymaps/keymaps_1.0.bb b/meta/recipes-bsp/keymaps/keymaps_1.0.bb
index 6921821437d..ce5f2eecfa1 100644
--- a/meta/recipes-bsp/keymaps/keymaps_1.0.bb
+++ b/meta/recipes-bsp/keymaps/keymaps_1.0.bb
@@ -29,4 +29,4 @@ do_install () {
     fi
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta/recipes-bsp/u-boot/u-boot-tools.inc b/meta/recipes-bsp/u-boot/u-boot-tools.inc
index b94a3607841..dc41e3c7104 100644
--- a/meta/recipes-bsp/u-boot/u-boot-tools.inc
+++ b/meta/recipes-bsp/u-boot/u-boot-tools.inc
@@ -65,7 +65,7 @@ do_install () {
 	ln -sf uboot-mkeficapsule ${D}${bindir}/mkeficapsule
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 FILES:${PN} = ""
 FILES:${PN}-mkimage = "${bindir}/uboot-mkimage ${bindir}/mkimage ${bindir}/uboot-dumpimage ${bindir}/dumpimage ${bindir}/uboot-fit_check_sign ${bindir}/fit_check_sign ${bindir}/uboot-fdt_add_pubkey ${bindir}/fdt_add_pubkey"
 FILES:${PN}-mkenvimage = "${bindir}/uboot-mkenvimage ${bindir}/mkenvimage"
diff --git a/meta/recipes-bsp/u-boot/u-boot.inc b/meta/recipes-bsp/u-boot/u-boot.inc
index 4e495c2e836..5ee6b75b668 100644
--- a/meta/recipes-bsp/u-boot/u-boot.inc
+++ b/meta/recipes-bsp/u-boot/u-boot.inc
@@ -316,7 +316,7 @@ uboot_install_spl () {
 PACKAGE_BEFORE_PN += "${PN}-env ${PN}-extlinux"
 
 RPROVIDES:${PN}-env += "u-boot-default-env"
-ALLOW_EMPTY:${PN}-env = "1"
+ALLOW_EMPTY:${PN}-env = True
 FILES:${PN}-env = " \
     ${@ '${sysconfdir}/${UBOOT_INITIAL_ENV}*' if d.getVar('UBOOT_INITIAL_ENV') else ''} \
     ${sysconfdir}/fw_env.config \
diff --git a/meta/recipes-connectivity/openssh/openssh_10.6p2.bb b/meta/recipes-connectivity/openssh/openssh_10.6p2.bb
index 99b1a5a7c2a..5cfd788a468 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.6p2.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.6p2.bb
@@ -204,7 +204,7 @@ do_install_ptest () {
 	cp config.h ${D}${PTEST_PATH}
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 PACKAGES =+ "${PN}-keygen ${PN}-scp ${PN}-ssh ${PN}-sshd ${PN}-sftp ${PN}-misc ${PN}-sftp-server"
 FILES:${PN}-scp = "${bindir}/scp.${BPN}"
diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
index 38120487e51..c5954028f6b 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
@@ -125,7 +125,7 @@ pkg_postinst:${PN} () {
 PACKAGE_BEFORE_PN += "${PN}-passphrase ${PN}-cli"
 PACKAGES =+ "${PN}-lib"
 PACKAGES += "${PN}-plugins"
-ALLOW_EMPTY:${PN}-plugins = "1"
+ALLOW_EMPTY:${PN}-plugins = True
 
 PACKAGES_DYNAMIC += "^${PN}-plugin-.*$"
 
diff --git a/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb b/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb
index dddc326bc57..44c9dbdec5f 100644
--- a/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb
+++ b/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb
@@ -128,7 +128,7 @@ fi
 
 addtask do_package after do_populate_sysroot
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 PACKAGES =+ "${PN}-update"
 FILES:${PN}-update = "${sbindir}/* ${datadir}/${PN}"
diff --git a/meta/recipes-core/glibc/glibc-locale.inc b/meta/recipes-core/glibc/glibc-locale.inc
index 9066f044530..cd4571b98bb 100644
--- a/meta/recipes-core/glibc/glibc-locale.inc
+++ b/meta/recipes-core/glibc/glibc-locale.inc
@@ -35,22 +35,22 @@ PACKAGES_DYNAMIC = "^locale-base-.* \
                     ^${MLPREFIX}glibc-gconv$"
 
 # Create a glibc-binaries package
-ALLOW_EMPTY:${BPN}-binaries = "1"
+ALLOW_EMPTY:${BPN}-binaries = True
 PACKAGES += "${BPN}-binaries"
 RRECOMMENDS:${BPN}-binaries =  "${@" ".join([p for p in d.getVar('PACKAGES').split() if p.find("glibc-binary-") != -1])}"
 
 # Create a glibc-charmaps package
-ALLOW_EMPTY:${BPN}-charmaps = "1"
+ALLOW_EMPTY:${BPN}-charmaps = True
 PACKAGES += "${BPN}-charmaps"
 RRECOMMENDS:${BPN}-charmaps =  "${@" ".join([p for p in d.getVar('PACKAGES').split() if p.find("glibc-charmap-") != -1])}"
 
 # Create a glibc-gconvs package
-ALLOW_EMPTY:${BPN}-gconvs = "1"
+ALLOW_EMPTY:${BPN}-gconvs = True
 PACKAGES += "${BPN}-gconvs"
 RRECOMMENDS:${BPN}-gconvs =  "${@" ".join([p for p in d.getVar('PACKAGES').split() if p.find("glibc-gconv-") != -1])}"
 
 # Create a glibc-localedatas package
-ALLOW_EMPTY:${BPN}-localedatas = "1"
+ALLOW_EMPTY:${BPN}-localedatas = True
 PACKAGES += "${BPN}-localedatas"
 RRECOMMENDS:${BPN}-localedatas =  "${@" ".join([p for p in d.getVar('PACKAGES').split() if p.find("glibc-localedata-") != -1])}"
 
diff --git a/meta/recipes-core/initscripts/init-system-helpers_1.69.bb b/meta/recipes-core/initscripts/init-system-helpers_1.69.bb
index d5eb6bcd9ab..10dc5d25119 100644
--- a/meta/recipes-core/initscripts/init-system-helpers_1.69.bb
+++ b/meta/recipes-core/initscripts/init-system-helpers_1.69.bb
@@ -35,6 +35,6 @@ FILES:${PN} = ""
 FILES:${PN}-invoke-rc.d = "${sbindir}/invoke-rc.d"
 FILES:${PN}-service = "${sbindir}/service"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 RRECOMMENDS:${PN} += "${PN}-invoke-rc.d ${PN}-service"
diff --git a/meta/recipes-core/meta/dummy-sdk-package.inc b/meta/recipes-core/meta/dummy-sdk-package.inc
index c8c4e2aef0c..01ff27457b6 100644
--- a/meta/recipes-core/meta/dummy-sdk-package.inc
+++ b/meta/recipes-core/meta/dummy-sdk-package.inc
@@ -18,7 +18,7 @@ python() {
     d.setVar("PACKAGE_ARCH", "${DUMMYARCH}")
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 PR[vardeps] += "DUMMYPROVIDES"
 PR[vardeps] += "DUMMYPROVIDES_PACKAGES"
diff --git a/meta/recipes-core/systemd/systemd-machine-units_1.0.bb b/meta/recipes-core/systemd/systemd-machine-units_1.0.bb
index a366f199ee1..9a0ef19e8a2 100644
--- a/meta/recipes-core/systemd/systemd-machine-units_1.0.bb
+++ b/meta/recipes-core/systemd/systemd-machine-units_1.0.bb
@@ -9,4 +9,4 @@ inherit systemd features_check
 REQUIRED_DISTRO_FEATURES += "usrmerge"
 SYSTEMD_SERVICE:${PN} = ""
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta/recipes-core/systemd/systemd-serialgetty.bb b/meta/recipes-core/systemd/systemd-serialgetty.bb
index 807dd8bb9ff..da9fb92a4b6 100644
--- a/meta/recipes-core/systemd/systemd-serialgetty.bb
+++ b/meta/recipes-core/systemd/systemd-serialgetty.bb
@@ -32,4 +32,4 @@ do_install() {
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 FILES:${PN} = "${sysconfdir}"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta/recipes-core/util-linux/util-linux_2.42.4.bb b/meta/recipes-core/util-linux/util-linux_2.42.4.bb
index 3f44e5e6d96..99281f9d1bc 100644
--- a/meta/recipes-core/util-linux/util-linux_2.42.4.bb
+++ b/meta/recipes-core/util-linux/util-linux_2.42.4.bb
@@ -176,7 +176,7 @@ PACKAGECONFIG[libmount-mountfd-support] = "--enable-libmount-mountfd-support,--d
 
 EXTRA_OEMAKE = "ARCH=${TARGET_ARCH} CPU= CPUOPT= 'OPT=${CFLAGS}'"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 FILES:${PN} = ""
 FILES:${PN}-doc += "${datadir}/getopt/getopt-*.*"
 FILES:${PN}-dev += "${PYTHON_SITEPACKAGES_DIR}/libmount/pylibmount.la"
@@ -209,7 +209,7 @@ RDEPENDS:${PN}-bash-completion += "${PN}-lsblk ${PN}-findmnt"
 RDEPENDS:${PN}-ptest += "bash bc btrfs-tools coreutils e2fsprogs findutils grep iproute2 kmod procps sed socat xz diffutils"
 RRECOMMENDS:${PN}-ptest += "kernel-module-scsi-debug kernel-module-sd-mod kernel-module-loop kernel-module-algif-hash"
 RDEPENDS:${PN}-swaponoff = "${PN}-swapon ${PN}-swapoff"
-ALLOW_EMPTY:${PN}-swaponoff = "1"
+ALLOW_EMPTY:${PN}-swaponoff = True
 
 #SYSTEMD_PACKAGES = "${PN}-uuidd ${PN}-fstrim"
 SYSTEMD_SERVICE:${PN}-uuidd = "uuidd.socket uuidd.service"
diff --git a/meta/recipes-devtools/clang/compiler-rt-sanitizers_git.bb b/meta/recipes-devtools/clang/compiler-rt-sanitizers_git.bb
index 53d0d63169c..76ce321bcd1 100644
--- a/meta/recipes-devtools/clang/compiler-rt-sanitizers_git.bb
+++ b/meta/recipes-devtools/clang/compiler-rt-sanitizers_git.bb
@@ -125,7 +125,7 @@ RDEPENDS:${PN}-dev += "${PN}-staticdev"
 
 BBCLASSEXTEND = "native nativesdk"
 
-ALLOW_EMPTY:${PN} = "1"
-ALLOW_EMPTY:${PN}-dev = "1"
+ALLOW_EMPTY:${PN} = True
+ALLOW_EMPTY:${PN}-dev = True
 
 SYSROOT_DIRS:append:class-target = " ${nonarch_libdir}"
diff --git a/meta/recipes-devtools/clang/libcxx_git.bb b/meta/recipes-devtools/clang/libcxx_git.bb
index b66baae63de..770a32829ce 100644
--- a/meta/recipes-devtools/clang/libcxx_git.bb
+++ b/meta/recipes-devtools/clang/libcxx_git.bb
@@ -99,7 +99,7 @@ EXTRA_OECMAKE:append:libc-musl = " -DLIBCXX_HAS_MUSL_LIBC=ON "
 
 CXXFLAGS:append:armv5 = " -mfpu=vfp2"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 # Package library module manifest path
 FILES:${PN}-dev += "${datadir}/libc++/v1/ ${libdir}/libc++.modules.json"
diff --git a/meta/recipes-devtools/dnf/dnf_5.4.9.0.bb b/meta/recipes-devtools/dnf/dnf_5.4.9.0.bb
index 38dac1a59f8..14a502fd114 100644
--- a/meta/recipes-devtools/dnf/dnf_5.4.9.0.bb
+++ b/meta/recipes-devtools/dnf/dnf_5.4.9.0.bb
@@ -172,8 +172,8 @@ SYSTEMD_AUTO_ENABLE ?= "disable"
 
 RRECOMMENDS:${PN}:append:class-target = " bash-completion gnupg"
 RRECOMMENDS:${PN}-test-main = "${PN}-test-dep"
-ALLOW_EMPTY:${PN}-test-main = "1"
-ALLOW_EMPTY:${PN}-test-dep = "1"
+ALLOW_EMPTY:${PN}-test-main = True
+ALLOW_EMPTY:${PN}-test-dep = True
 
 SKIP_RECIPE[dnf] ?= "${@bb.utils.contains('PACKAGE_CLASSES', 'package_rpm', '', 'does not build without package_rpm in PACKAGE_CLASSES due to disabled rpm support in libsolv', d)}"
 
diff --git a/meta/recipes-devtools/gcc/gcc-sanitizers.inc b/meta/recipes-devtools/gcc/gcc-sanitizers.inc
index 54e61b540fb..778e11a4e68 100644
--- a/meta/recipes-devtools/gcc/gcc-sanitizers.inc
+++ b/meta/recipes-devtools/gcc/gcc-sanitizers.inc
@@ -51,7 +51,7 @@ do_install () {
 }
 
 INHIBIT_DEFAULT_DEPS = True
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 DEPENDS = "virtual/crypt gcc-runtime virtual/cross-cc"
 
 # used to fix ../../../../../../../../../work-shared/gcc-8.3.0-r0/gcc-8.3.0/libsanitizer/libbacktrace/../../libbacktrace/elf.c:772:21: error: 'st.st_mode' may be used uninitialized in this function [-Werror=maybe-uninitialized]
diff --git a/meta/recipes-devtools/gcc/gcc-target.inc b/meta/recipes-devtools/gcc/gcc-target.inc
index 40e026f59e6..061f4ecb4dc 100644
--- a/meta/recipes-devtools/gcc/gcc-target.inc
+++ b/meta/recipes-devtools/gcc/gcc-target.inc
@@ -76,7 +76,7 @@ FILES:${PN}-symlinks = "\
 FILES:${PN}-plugins = "\
     ${gcclibdir}/${TARGET_SYS}/${BINV}/plugin \
 "
-ALLOW_EMPTY:${PN}-plugins = "1"
+ALLOW_EMPTY:${PN}-plugins = True
 
 INSANE_SKIP:${MLPREFIX}gfortran += "dev-deps"
 FILES:gfortran = "\
diff --git a/meta/recipes-devtools/go/go-runtime.inc b/meta/recipes-devtools/go/go-runtime.inc
index eb51331efaa..dedf6b4548f 100644
--- a/meta/recipes-devtools/go/go-runtime.inc
+++ b/meta/recipes-devtools/go/go-runtime.inc
@@ -62,7 +62,7 @@ do_install() {
 
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 FILES:${PN} = "${libdir}/go/pkg/${TARGET_GOTUPLE}_dynlink/*${SOLIBSDEV}"
 FILES:${PN}-dev = "${libdir}/go/src ${libdir}/go/pkg/include \
                    ${libdir}/go/pkg/${TARGET_GOTUPLE}_dynlink/*.shlibname \
diff --git a/meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb b/meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb
index d9f0fa82f0a..2de738662ba 100644
--- a/meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb
+++ b/meta/recipes-devtools/libtoml11/libtoml11_4.4.0.bb
@@ -30,7 +30,7 @@ EXTRA_OECMAKE += "-DTOML11_PRECOMPILE=ON \
                   -DTOML11_BUILD_TESTS=${@bb.utils.contains("PTEST_ENABLED", "1", "ON", "OFF", d)} \
 "
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 do_install_ptest () {
     install -d ${D}${PTEST_PATH}/tests
diff --git a/meta/recipes-devtools/perl/perl_5.44.0.bb b/meta/recipes-devtools/perl/perl_5.44.0.bb
index 5f2560cee82..a00a4cb85dd 100644
--- a/meta/recipes-devtools/perl/perl_5.44.0.bb
+++ b/meta/recipes-devtools/perl/perl_5.44.0.bb
@@ -330,7 +330,7 @@ ALTERNATIVE_LINK_NAME[Thread.3] = "${mandir}/man3/Thread.3"
 
 # Create a perl-modules package that represents the collection of all the
 # other perl packages (actually the non modules packages and not created too).
-ALLOW_EMPTY:${PN}-modules = "1"
+ALLOW_EMPTY:${PN}-modules = True
 PACKAGES += "${PN}-modules "
 
 PACKAGESPLITFUNCS =+ "split_perl_packages"
diff --git a/meta/recipes-devtools/python/python3_3.15.3.bb b/meta/recipes-devtools/python/python3_3.15.3.bb
index 44ee2937afc..c33f916c76f 100644
--- a/meta/recipes-devtools/python/python3_3.15.3.bb
+++ b/meta/recipes-devtools/python/python3_3.15.3.bb
@@ -449,7 +449,7 @@ python(){
 
     packages = newpackages + packages
     d.setVar('PACKAGES', ' '.join(packages))
-    d.setVar('ALLOW_EMPTY:${PN}-modules', '1')
+    d.setVar('ALLOW_EMPTY:${PN}-modules', True)
 
     if "pgo" in d.getVar("PACKAGECONFIG").split() and not bb.utils.contains('MACHINE_FEATURES', 'qemu-usermode', True, False, d):
         bb.fatal("pgo cannot be enabled as there is no qemu-usermode support for this architecture/machine")
diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 5c682a8676d..552b0d2d015 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -248,7 +248,7 @@ FILES:${PN} += "${datadir}/icons"
 PACKAGES =+ "${PN}-common"
 RDEPENDS:${PN} += "${PN}-common"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 FILES:${PN} = ""
 
 FILES:${PN}-common = "${bindir}/* ${includedir}/* ${libexecdir}/* ${datadir}/* ${localstatedir}"
diff --git a/meta/recipes-devtools/rust/rust_1.100.1.bb b/meta/recipes-devtools/rust/rust_1.100.1.bb
index d0943b19414..4f0d054a369 100644
--- a/meta/recipes-devtools/rust/rust_1.100.1.bb
+++ b/meta/recipes-devtools/rust/rust_1.100.1.bb
@@ -259,7 +259,7 @@ do_test_compile () {
     rust_runx build ${S}/src/tools/remote-test-server --target "${RUST_TARGET_SYS}"
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 PACKAGES =+ "${PN}-rustdoc ${PN}-tools-clippy ${PN}-tools-rustfmt ${PN}-src-lib"
 PACKAGES:prepend:class-nativesdk = "${@bb.utils.contains('PACKAGECONFIG', 'rust-analyzer', '${PN}-tools-analyzer ', '', d)}"
diff --git a/meta/recipes-extended/iptables/iptables_1.8.13.bb b/meta/recipes-extended/iptables/iptables_1.8.13.bb
index 38d2e0b9c15..41ae2cecb6f 100644
--- a/meta/recipes-extended/iptables/iptables_1.8.13.bb
+++ b/meta/recipes-extended/iptables/iptables_1.8.13.bb
@@ -117,7 +117,7 @@ FILES:${PN}-module-xt-conntrack += "${libdir}/xtables/libxt_state.so"
 FILES:${PN}-module-xt-ct += "${libdir}/xtables/libxt_NOTRACK.so ${libdir}/xtables/libxt_REDIRECT.so"
 FILES:${PN}-module-xt-nat += "${libdir}/xtables/libxt_SNAT.so ${libdir}/xtables/libxt_DNAT.so ${libdir}/xtables/libxt_MASQUERADE.so"
 
-ALLOW_EMPTY:${PN}-modules = "1"
+ALLOW_EMPTY:${PN}-modules = True
 
 INSANE_SKIP:${PN}-module-xt-conntrack = "dev-so"
 INSANE_SKIP:${PN}-module-xt-ct = "dev-so"
diff --git a/meta/recipes-extended/iputils/iputils_20250605.bb b/meta/recipes-extended/iputils/iputils_20250605.bb
index 4b09fd20837..93b0a29cf19 100644
--- a/meta/recipes-extended/iputils/iputils_20250605.bb
+++ b/meta/recipes-extended/iputils/iputils_20250605.bb
@@ -40,7 +40,7 @@ SPLITPKGS = "${PN}-ping ${PN}-arping ${PN}-tracepath ${PN}-clockdiff \
              ${@bb.utils.contains('DISTRO_FEATURES', 'ipv6', '${PN}-ping6', '', d)}"
 PACKAGES += "${SPLITPKGS}"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RDEPENDS:${PN} += "${SPLITPKGS}"
 
 FILES:${PN} = ""
diff --git a/meta/recipes-extended/psmisc/psmisc_23.7.bb b/meta/recipes-extended/psmisc/psmisc_23.7.bb
index 4984f86cede..b49cfffcaa4 100644
--- a/meta/recipes-extended/psmisc/psmisc_23.7.bb
+++ b/meta/recipes-extended/psmisc/psmisc_23.7.bb
@@ -84,7 +84,7 @@ PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'ipv6', d)}"
 PACKAGECONFIG[ipv6] = "--enable-ipv6,--disable-ipv6,"
 PACKAGECONFIG[selinux] = "--enable-selinux,--disable-selinux,libselinux"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 PACKAGES =+ "fuser fuser-doc killall killall-doc pstree pstree-doc"
 PACKAGES += "psmisc-extras"
diff --git a/meta/recipes-extended/timezone/tzdata.bb b/meta/recipes-extended/timezone/tzdata.bb
index 2099b05db8e..152a95d3a88 100644
--- a/meta/recipes-extended/timezone/tzdata.bb
+++ b/meta/recipes-extended/timezone/tzdata.bb
@@ -202,6 +202,6 @@ FILES:tzdata-core += " \
 
 CONFFILES:tzdata-core = "${sysconfdir}/localtime ${sysconfdir}/timezone"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 RDEPENDS:${PN} = "${TZ_PACKAGES}"
diff --git a/meta/recipes-graphics/drm/libdrm_2.4.134.bb b/meta/recipes-graphics/drm/libdrm_2.4.134.bb
index dc4c3d3b7de..55b180c9766 100644
--- a/meta/recipes-graphics/drm/libdrm_2.4.134.bb
+++ b/meta/recipes-graphics/drm/libdrm_2.4.134.bb
@@ -37,7 +37,7 @@ PACKAGECONFIG[tests] = "-Dtests=true,-Dtests=false"
 PACKAGECONFIG[udev] = "-Dudev=true,-Dudev=false,udev"
 PACKAGECONFIG[manpages] = "-Dman-pages=enabled,-Dman-pages=disabled,libxslt-native xmlto-native python3-docutils-native"
 
-ALLOW_EMPTY:${PN}-drivers = "1"
+ALLOW_EMPTY:${PN}-drivers = True
 PACKAGES =+ "${PN}-tests ${PN}-drivers ${PN}-radeon ${PN}-nouveau ${PN}-omap \
              ${PN}-intel ${PN}-exynos ${PN}-freedreno ${PN}-amdgpu \
              ${PN}-etnaviv"
diff --git a/meta/recipes-graphics/mesa/mesa.inc b/meta/recipes-graphics/mesa/mesa.inc
index ee12f66eb83..4e68ddd0f97 100644
--- a/meta/recipes-graphics/mesa/mesa.inc
+++ b/meta/recipes-graphics/mesa/mesa.inc
@@ -361,7 +361,7 @@ FILES:libgles2-mesa-dev = "${libdir}/libGLESv2.* ${includedir}/GLES2 ${includedi
 FILES:libteflon = "${libdir}/libteflon.so"
 # catch all to get all the tools and data
 FILES:${PN}-tools = "${bindir} ${datadir}"
-ALLOW_EMPTY:${PN}-tools = "1"
+ALLOW_EMPTY:${PN}-tools = True
 
 # All DRI drivers are symlinks to libdril_dri.so
 INSANE_SKIP:${MLPREFIX}mesa-megadriver += "dev-so"
diff --git a/meta/recipes-graphics/xorg-xserver/xserver-xf86-config_0.1.bb b/meta/recipes-graphics/xorg-xserver/xserver-xf86-config_0.1.bb
index 8f3b9217a03..fa1ff4d0844 100644
--- a/meta/recipes-graphics/xorg-xserver/xserver-xf86-config_0.1.bb
+++ b/meta/recipes-graphics/xorg-xserver/xserver-xf86-config_0.1.bb
@@ -12,7 +12,7 @@ S = "${UNPACKDIR}"
 CONFFILES:${PN} = "${sysconfdir}/X11/xorg.conf"
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 do_install () {
 	if test -s ${S}/xorg.conf; then
diff --git a/meta/recipes-kernel/cryptodev/cryptodev-linux_1.14.bb b/meta/recipes-kernel/cryptodev/cryptodev-linux_1.14.bb
index 1167122d192..b25a36cbb7b 100644
--- a/meta/recipes-kernel/cryptodev/cryptodev-linux_1.14.bb
+++ b/meta/recipes-kernel/cryptodev/cryptodev-linux_1.14.bb
@@ -8,5 +8,5 @@ do_install() {
 	oe_runmake headers_install DESTDIR="${D}"
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta/recipes-kernel/kexec/kexec-tools_2.0.32.bb b/meta/recipes-kernel/kexec/kexec-tools_2.0.32.bb
index e052cc5b1bb..78e27aca7bc 100644
--- a/meta/recipes-kernel/kexec/kexec-tools_2.0.32.bb
+++ b/meta/recipes-kernel/kexec/kexec-tools_2.0.32.bb
@@ -62,7 +62,7 @@ do_install:append () {
 
 PACKAGES =+ "kexec kdump vmcore-dmesg"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RRECOMMENDS:${PN} = "kexec kdump vmcore-dmesg"
 
 FILES:kexec = "${sbindir}/kexec"
diff --git a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
index 5ab37b5cb06..3840af482f6 100644
--- a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
+++ b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
@@ -993,7 +993,7 @@ FILES:${PN}-ath10k-qca9984 = "${firmwaredir}/ath10k/QCA9984"
 FILES:${PN}-ath10k-qca99x0 = "${firmwaredir}/ath10k/QCA99X0"
 FILES:${PN}-ath10k-wcn3990 = "${firmwaredir}/ath10k/WCN3990"
 # -ath10k is a virtual package that depends upon all ath10k packages.
-ALLOW_EMPTY:${PN}-ath10k = "1"
+ALLOW_EMPTY:${PN}-ath10k = True
 
 FILES:${PN}-ath11k-ipq5018 = "${firmwaredir}/ath11k/IPQ5018"
 FILES:${PN}-ath11k-ipq6018 = "${firmwaredir}/ath11k/IPQ6018"
@@ -1005,14 +1005,14 @@ FILES:${PN}-ath11k-qcn9074 = "${firmwaredir}/ath11k/QCN9074"
 FILES:${PN}-ath11k-wcn6750 = "${firmwaredir}/ath11k/WCN6750"
 FILES:${PN}-ath11k-wcn6855 = "${firmwaredir}/ath11k/WCN6855"
 # -ath11k is a virtual package that depends upon all ath11k packages.
-ALLOW_EMPTY:${PN}-ath11k = "1"
+ALLOW_EMPTY:${PN}-ath11k = True
 
 FILES:${PN}-ath12k-ipq5424 = "${firmwaredir}/ath12k/IPQ5424"
 FILES:${PN}-ath12k-qcc2072 = "${firmwaredir}/ath12k/QCC2072"
 FILES:${PN}-ath12k-qcn9274 = "${firmwaredir}/ath12k/QCN9274"
 FILES:${PN}-ath12k-wcn7850 = "${firmwaredir}/ath12k/WCN7850"
 # -ath12k is a virtual package that depends upon all ath12k packages.
-ALLOW_EMPTY:${PN}-ath12k = "1"
+ALLOW_EMPTY:${PN}-ath12k = True
 
 FILES:${PN}-aic-license = "${firmwaredir}/LICENSE.aic"
 FILES:${PN}-aic-aic8800d80 = "${firmwaredir}/aic/aic8800d80/*"
@@ -1131,7 +1131,7 @@ FILES:${PN}-qca-wcn7850 = " \
   ${firmwaredir}/qca/hmtnv20.b202* \
   ${firmwaredir}/qca/hmtnv20.bin* \
 "
-ALLOW_EMPTY:${PN}-qca = "1"
+ALLOW_EMPTY:${PN}-qca = True
 
 RDEPENDS:${PN}-ar3k += "${PN}-ar3k-license ${PN}-atheros-license"
 RDEPENDS:${PN}-ath10k += "${PN}-ath10k-license"
@@ -1344,10 +1344,10 @@ FILES:${PN}-amdgpu-vega10 = "${firmwaredir}/amdgpu/vega10_*.bin*"
 FILES:${PN}-amdgpu-vega12 = "${firmwaredir}/amdgpu/vega12_*.bin*"
 FILES:${PN}-amdgpu-misc = "${firmwaredir}/amdgpu/*"
 # -amdgpu is a virtual package that depends upon all amdgpu packages.
-ALLOW_EMPTY:${PN}-amdgpu = "1"
+ALLOW_EMPTY:${PN}-amdgpu = True
 # -amdgpu-misc is a catch all package that includes all the amdgpu
 # firmwares that are not already included in other -amdgpu- packages.
-ALLOW_EMPTY:${PN}-amdgpu-misc = "1"
+ALLOW_EMPTY:${PN}-amdgpu-misc = True
 
 RDEPENDS:${PN}-amdgpu += "${PN}-amdgpu-license"
 RDEPENDS:${PN}-amdgpu-aldebaran += "${PN}-amdgpu-license"
@@ -1584,11 +1584,11 @@ FILES:${PN}-nxp8997-common = " \
     ${firmwaredir}/nxp/uartuart8997_bt_v4.bin* \
     ${firmwaredir}/nxp/helper_uart_3000000.bin* \
 "
-ALLOW_EMPTY:${PN}-nxp8997-pcie = "1"
-ALLOW_EMPTY:${PN}-nxp8997-sdio = "1"
+ALLOW_EMPTY:${PN}-nxp8997-pcie = True
+ALLOW_EMPTY:${PN}-nxp8997-sdio = True
 FILES:${PN}-nxp9098-common = "${firmwaredir}/nxp/uartuart9098_bt_v1.bin*"
-ALLOW_EMPTY:${PN}-nxp9098-pcie = "1"
-ALLOW_EMPTY:${PN}-nxp9098-sdio = "1"
+ALLOW_EMPTY:${PN}-nxp9098-pcie = True
+ALLOW_EMPTY:${PN}-nxp9098-sdio = True
 FILES:${PN}-nxpiw416-sdio = "${firmwaredir}/nxp/*iw416*"
 FILES:${PN}-nxpiw610-sdio = "${firmwaredir}/nxp/sd_iw610.bin.se*"
 FILES:${PN}-nxpiw612-sdio = "${firmwaredir}/nxp/uartspi_n61x_v1.bin.se*"
@@ -2326,8 +2326,8 @@ RDEPENDS:${PN}-iwlwifi-misc      = "${PN}-iwlwifi-license"
 # -iwlwifi is a virtual package that depends upon all iwlwifi packages.
 # These are distinct in order to allow the -misc firmwares to be installed
 # without pulling in every other iwlwifi package.
-ALLOW_EMPTY:${PN}-iwlwifi = "1"
-ALLOW_EMPTY:${PN}-iwlwifi-misc = "1"
+ALLOW_EMPTY:${PN}-iwlwifi = True
+ALLOW_EMPTY:${PN}-iwlwifi-misc = True
 
 # Handle package updating for the newly merged iwlwifi groupings
 RPROVIDES:${PN}-iwlwifi-7265 = "${PN}-iwlwifi-7265-8 ${PN}-iwlwifi-7265-9"
@@ -2368,8 +2368,8 @@ RDEPENDS:${PN}-ibt-18      = "${PN}-ibt-license"
 RDEPENDS:${PN}-ibt-20 = "${PN}-ibt-license"
 RDEPENDS:${PN}-ibt-misc    = "${PN}-ibt-license"
 
-ALLOW_EMPTY:${PN}-ibt = "1"
-ALLOW_EMPTY:${PN}-ibt-misc = "1"
+ALLOW_EMPTY:${PN}-ibt = True
+ALLOW_EMPTY:${PN}-ibt-misc = True
 
 LICENSE:${PN}-i915       = "LicenseRef-Firmware-i915"
 LICENSE:${PN}-i915-license = "LicenseRef-Firmware-i915"
@@ -3928,7 +3928,7 @@ LICENSE:${PN} = "\
 # them all in.  To that end, we do want any files to be part of the
 # linux-firmware package.  So set it to "".  Do not change this.
 FILES:${PN} = ""
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 FILES:${PN}-license += "${firmwaredir}/LICEN*"
 RDEPENDS:${PN} += "${PN}-license"
diff --git a/meta/recipes-kernel/linux/linux-dummy.bb b/meta/recipes-kernel/linux/linux-dummy.bb
index 025deafab18..39716ec7b16 100644
--- a/meta/recipes-kernel/linux/linux-dummy.bb
+++ b/meta/recipes-kernel/linux/linux-dummy.bb
@@ -17,10 +17,10 @@ PACKAGES_DYNAMIC += "^kernel-firmware-.*"
 
 PACKAGES += "kernel-modules kernel-vmlinux"
 FILES:kernel-modules = ""
-ALLOW_EMPTY:kernel-modules = "1"
+ALLOW_EMPTY:kernel-modules = True
 DESCRIPTION:kernel-modules = "Kernel modules meta package"
 FILES:kernel-vmlinux = ""
-ALLOW_EMPTY:kernel-vmlinux = "1"
+ALLOW_EMPTY:kernel-vmlinux = True
 DESCRIPTION:kernel-vmlinux = "Kernel vmlinux meta package"
 
 SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = "1"
diff --git a/meta/recipes-multimedia/alsa/alsa-plugins_1.2.12.bb b/meta/recipes-multimedia/alsa/alsa-plugins_1.2.12.bb
index 793f6a7eba5..31fd21f1e4f 100644
--- a/meta/recipes-multimedia/alsa/alsa-plugins_1.2.12.bb
+++ b/meta/recipes-multimedia/alsa/alsa-plugins_1.2.12.bb
@@ -51,7 +51,7 @@ PACKAGES_DYNAMIC = "^libasound-module-.*"
 # The alsa-plugins package doesn't itself contain anything, it just depends on
 # all built plugins.
 FILES:${PN} = ""
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 do_install:append() {
 	rm -f ${D}${libdir}/alsa-lib/*.la
diff --git a/meta/recipes-multimedia/alsa/alsa-utils_1.2.16.bb b/meta/recipes-multimedia/alsa/alsa-utils_1.2.16.bb
index 0357b7121f4..5aae26e73da 100644
--- a/meta/recipes-multimedia/alsa/alsa-utils_1.2.16.bb
+++ b/meta/recipes-multimedia/alsa/alsa-utils_1.2.16.bb
@@ -29,7 +29,7 @@ PACKAGECONFIG[manpages] = "--enable-rst2man --enable-xmlto, --disable-rst2man --
 
 # alsa-utils is an empty meta-package
 FILES:${PN} = ""
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 FILES:${PN}-alsabat      = "${sbindir}/alsabat-test.sh"
 FILES:${PN}-alsactl      = "*/udev/rules.d/90-alsa-restore.rules */*/udev/rules.d/90-alsa-restore.rules ${systemd_unitdir} ${localstatedir}/lib/alsa ${datadir}/alsa/init/"
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-meta-base.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-meta-base.bb
index dcb5c0e6b5a..c32a4c43f32 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-meta-base.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-meta-base.bb
@@ -18,11 +18,11 @@ PACKAGES = "\
     gstreamer1.0-meta-debug \
     gstreamer1.0-meta-video"
 
-ALLOW_EMPTY:gstreamer1.0-meta-base = "1"
-ALLOW_EMPTY:gstreamer1.0-meta-x11-base = "1"
-ALLOW_EMPTY:gstreamer1.0-meta-audio = "1"
-ALLOW_EMPTY:gstreamer1.0-meta-debug = "1"
-ALLOW_EMPTY:gstreamer1.0-meta-video = "1"
+ALLOW_EMPTY:gstreamer1.0-meta-base = True
+ALLOW_EMPTY:gstreamer1.0-meta-x11-base = True
+ALLOW_EMPTY:gstreamer1.0-meta-audio = True
+ALLOW_EMPTY:gstreamer1.0-meta-debug = True
+ALLOW_EMPTY:gstreamer1.0-meta-video = True
 
 RDEPENDS:gstreamer1.0-meta-base = "\
     ${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'gstreamer1.0-meta-x11-base', '', d)} \
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-packaging.inc b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-packaging.inc
index c14ad971b89..3eb1bbfbaec 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-packaging.inc
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-packaging.inc
@@ -31,10 +31,10 @@ python split_gstreamer10_packages () {
 
 # each plugin-dev depends on PN-dev, plugin-staticdev on PN-staticdev
 # so we need them even when empty (like in gst-plugins-good case)
-ALLOW_EMPTY:${PN} = "1"
-ALLOW_EMPTY:${PN}-dev = "1"
-ALLOW_EMPTY:${PN}-staticdev = "1"
-ALLOW_EMPTY:${PN}-meta = "1"
+ALLOW_EMPTY:${PN} = True
+ALLOW_EMPTY:${PN}-dev = True
+ALLOW_EMPTY:${PN}-staticdev = True
+ALLOW_EMPTY:${PN}-meta = True
 
 PACKAGES += "${PN}-apps ${PN}-meta ${PN}-glib"
 
diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
index 040df519e63..b85c6d03823 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -304,7 +304,7 @@ FILES:${PN}-jack = "\
 # Dynamic SPA plugin meta-package
 DESCRIPTION:${PN}-spa-plugins = "Pipewire SPA plugin meta-package"
 FILES:${PN}-spa-plugins = ""
-ALLOW_EMPTY:${PN}-spa-plugins = "1"
+ALLOW_EMPTY:${PN}-spa-plugins = True
 
 FILES:${PN}-spa-plugins-bluez5 += " \
     ${datadir}/${SPA_SUBDIR}/bluez5/* \
@@ -317,7 +317,7 @@ FILES:${PN}-spa-tools = " \
 # Dynamic PipeWire module meta-package
 DESCRIPTION:${PN}-modules = "Pipewire modules meta-package"
 FILES:${PN}-modules = ""
-ALLOW_EMPTY:${PN}-modules = "1"
+ALLOW_EMPTY:${PN}-modules = True
 
 CONFFILES:${PN}-modules-rt = "${datadir}/pipewire/client-rt.conf"
 FILES:${PN}-modules-rt += " \
diff --git a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
index e96391e7c0f..f82f5cdf8e0 100644
--- a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
+++ b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
@@ -107,7 +107,7 @@ python set_dynamic_metapkg_rdepends () {
     wp_module_pn = base_pn + '-modules'
     wp_module_metapkg =  wp_module_pn + '-meta'
 
-    d.setVar('ALLOW_EMPTY:' + wp_module_metapkg, "1")
+    d.setVar('ALLOW_EMPTY:' + wp_module_metapkg, True)
     d.setVar('FILES:' + wp_module_metapkg, "")
 
     blacklist = [ wp_module_pn, wp_module_metapkg ]
diff --git a/meta/recipes-support/boost/boost.inc b/meta/recipes-support/boost/boost.inc
index c34b9c3e3e5..2591b0d8bd5 100644
--- a/meta/recipes-support/boost/boost.inc
+++ b/meta/recipes-support/boost/boost.inc
@@ -99,7 +99,7 @@ FILES:${PN}-staticdev = "${libdir}/libboost_*.a"
 # "boost" is a metapackage which pulls in all boost librabries
 PACKAGES += "${PN}"
 FILES:${PN} = ""
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RRECOMMENDS:${PN} += "${BOOST_PACKAGES}"
 RRECOMMENDS:${PN}:class-native = ""
 
diff --git a/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb b/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb
index 6bb25fcec58..48523da248a 100644
--- a/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb
+++ b/meta/recipes-support/libatomic-ops/libatomic-ops_7.10.0.bb
@@ -19,7 +19,7 @@ CVE_PRODUCT = "libatomic_ops"
 
 S = "${UNPACKDIR}/libatomic_ops-${PV}"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 inherit autotools pkgconfig github-releases ptest
 
diff --git a/meta/recipes-support/user-creation/xuser-account_0.1.bb b/meta/recipes-support/user-creation/xuser-account_0.1.bb
index 04f506e7a39..a51b780bb2b 100644
--- a/meta/recipes-support/user-creation/xuser-account_0.1.bb
+++ b/meta/recipes-support/user-creation/xuser-account_0.1.bb
@@ -27,4 +27,4 @@ USERADD_PARAM:${PN} = "--create-home \
                        --groups video,tty,audio,input,shutdown,disk \
                        --user-group xuser"
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
