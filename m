Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98800.1797337932286918999
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:32:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=HGHDLzi/;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.208.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so622839a12.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337931; x=1797942731; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q5d1PnOssseOPerEwnyMTnbYrVyANOaciyBrvXd/Ees=;
        b=HGHDLzi/hlFfCXVFsGO1WO0TtI55fckOC1c71xwYjev+vAlMWx2VX+2LDIdzYH6XRT
         kkXWaJrfCNfmKq6bx4v8ucD8zsXk4aGr8W9cwTfeG/OZE/sjIyUOjpRrhIIPwJOEEKOb
         aZ4v+rV5Ed0ZJiCut02DTqGIklxP+EtgcpHig=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337931; x=1797942731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q5d1PnOssseOPerEwnyMTnbYrVyANOaciyBrvXd/Ees=;
        b=U4c8Zoz69MmpBLQgbYE5kcrKa+A2xFaEWo00NjLIcb0Ni9g1opl24XKDFLZp5RApGf
         YJwIFsPDOiwWYjCmvjnwTJNMYSLWKC4BpUjLsADynTTptutZ/xg3ffDa7XMYJGKdRZGR
         N6bgPg+ENuo8JwSeqHusvgplv7Nk+6tTFTlQ7+4SJOqbIZZlp9vGoIeouBt5C2Vc1TO9
         3jh6jPYIAkm2ng/8CnheeGtxCnwLLZEfSnVssO0rZIKnUU+Ga8+31ubvZ3b23nzINMFq
         m45UgqyjPlcnG+qq2jm7yeatNg+xQHLfZrbbx4rn3qhLN7FwoGn1TB+Ns/CqtmI8cGxz
         61Zg==
X-Gm-Message-State: AB4q+uGuEEraPec5r/y9fX+drMPAmZ4oVrvs8917kcoTp6t0DaL2W081
	8ysNIxHnzhMFIxT/YBDpwLr0RGANjGLcZNpuo9fhPfQubxz6QsnColZMJzmPWUs9qBvWQRgwX96
	HT/ktGEM=
X-Gm-Gg: AZFdTZdcqpjH192dxzAGYDjk7dVZKp+E7pTuByu96dw2gmwSMnQt/FlCC+i4ZvNLE7M
	pC3RVvFIogNYqMxh9Dw6cwz1djbQr+IXq+Bs6sGI1D3mZf21Q9HAl2+zKyoruSkTeR+7U5vTl+q
	wcy3GX4eNp/+MGdAMAg7tpPKF37CNb2tj9upDotaWMJMVdJgX1p0iE/Y3EX7dXsb+CiC+YOO8HW
	QQo36JnjgxNN9Wss88GGCxm4wt8ZzgVwEE2IUbOl+x0CZcTwIBIlPkgXSoqAwDaRdKMYLNPYV9H
	kHO1tOpzZBUaaR9iwU/kkiMpKivhJkYIjzDo1vPdGyxNErhuLAbby7QjXVPa1tDwMIqXJexLWw6
	M5REsajRcgD/mIx4GR6N2R1L+sJz2h/RkiuoLOZQJzfZe5yjxr+beMPesFttnm/LYqL6FeMA1Qj
	YaPcFdwMtUT6p7p1e9cE/aR6FFThXU+EVZKx27bf38XeFMNAHaIyYQQg8Qms+3MqAd9iaSr25d/
	lSpK6I3MP6iSZNugB+PSQu+x/nw8CndLGzXFZtsycMwDOCSLOsW2uCgJHiav3Dp2N8ULhsC0qFp
	I+0Uz8/LXZ2VTUrJH0XgAOsnP2zu7et3f8xnegS7Wv0CcmcK7jB58Wtxo9p2urc6/xZHdNRNFfW
	wAw==
X-Received: by 2002:a17:906:d54e:b0:c50:521f:13de with SMTP id a640c23a62f3a-c564b84208dmr185609866b.35.1797337929373;
        Tue, 15 Dec 2026 04:32:09 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm3364849f8f.13.2026.12.15.04.32.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:08 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/7] classes/recipes: Use a boolean for INHIBIT_DEFAULT_DEPS
Date: Tue, 15 Dec 2026 12:32:01 +0000
Message-ID: <20261215123206.255801-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
References: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:32:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252889
Content-Type: text/plain; charset="utf-8"

Covert to be a boolean type and access using getBool().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-test/container-image/container-image-testpkg.bb   | 2 +-
 meta-selftest/recipes-test/delay/delay.bb                     | 2 +-
 meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-ignored.bb    | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-localonly.bb  | 2 +-
 .../recipes-test/devtool/devtool-test-long-filename.bb        | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-subdir.bb     | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test5_git.bb         | 2 +-
 meta-selftest/recipes-test/error/error.bb                     | 2 +-
 .../recipes-test/git-submodule-test/git-submodule-test.bb     | 2 +-
 meta-selftest/recipes-test/gitrepotest/gitrepotest.bb         | 2 +-
 .../recipes-test/gitunpackoffline/gitunpackoffline.inc        | 2 +-
 meta-selftest/recipes-test/logging-test/logging-test.bb       | 2 +-
 .../recipes-test/multiconfig/multiconfig-test-parse.bb        | 2 +-
 meta-selftest/recipes-test/nopackages/selftest-nopackages.bb  | 2 +-
 meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb   | 2 +-
 meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb | 2 +-
 .../recipes-test/recipetool/selftest-recipetool-appendfile.bb | 2 +-
 .../recipes-test/sysroot-test/sysroot-la-test_1.0.bb          | 2 +-
 .../recipes-test/sysroot-test/sysroot-pc-test_1.0.bb          | 2 +-
 .../recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb     | 2 +-
 .../recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb       | 2 +-
 .../recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb       | 2 +-
 meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb   | 2 +-
 meta-selftest/recipes-test/testrpm/testrpm_0.0.1.bb           | 2 +-
 .../recipes-test/wrapper/cmdline-shebang-wrapper-test.bb      | 2 +-
 meta/classes-global/base.bbclass                              | 2 +-
 meta/classes-recipe/allarch.bbclass                           | 2 +-
 meta/classes-recipe/autotools.bbclass                         | 2 +-
 meta/classes-recipe/cross-canadian.bbclass                    | 2 +-
 meta/classes-recipe/devicetree.bbclass                        | 2 +-
 meta/classes-recipe/gettext.bbclass                           | 4 ++--
 meta/classes-recipe/image.bbclass                             | 2 +-
 meta/classes-recipe/kernel.bbclass                            | 2 +-
 meta/classes-recipe/module.bbclass                            | 2 +-
 meta/classes-recipe/packagegroup.bbclass                      | 2 +-
 meta/lib/oeqa/selftest/cases/layerappend.py                   | 2 +-
 meta/lib/oeqa/selftest/cases/lic_checksum.py                  | 4 ++--
 meta/recipes-bsp/formfactor/formfactor_0.0.bb                 | 2 +-
 meta/recipes-bsp/keymaps/keymaps_1.0.bb                       | 2 +-
 .../ssh-pregen-hostkeys/ssh-pregen-hostkeys_1.0.bb            | 2 +-
 meta/recipes-core/base-files/base-files_3.0.14.bb             | 2 +-
 meta/recipes-core/busybox/busybox-inittab_1.38.0.bb           | 2 +-
 meta/recipes-core/gettext/gettext-minimal-native_1.0.bb       | 2 +-
 meta/recipes-core/glibc/glibc-common.inc                      | 2 +-
 meta/recipes-core/glibc/glibc-locale.inc                      | 2 +-
 meta/recipes-core/glibc/glibc-tests.inc                       | 2 +-
 .../initrdscripts/initramfs-live-install-efi-testfs_1.0.bb    | 2 +-
 .../initrdscripts/initramfs-live-install-efi_1.0.bb           | 2 +-
 .../initrdscripts/initramfs-live-install-testfs_1.0.bb        | 2 +-
 meta/recipes-core/initrdscripts/initramfs-live-install_1.0.bb | 2 +-
 meta/recipes-core/initscripts/initscripts_1.0.bb              | 2 +-
 meta/recipes-core/meta/build-sysroots.bb                      | 2 +-
 meta/recipes-core/meta/buildtools-tarball.bb                  | 2 +-
 meta/recipes-core/meta/dummy-sdk-package.inc                  | 2 +-
 meta/recipes-core/meta/meta-world-pkgdata.bb                  | 2 +-
 meta/recipes-core/meta/meta-world-recipe-sbom.bb              | 2 +-
 meta/recipes-core/meta/package-index.bb                       | 2 +-
 meta/recipes-core/meta/signing-keys.bb                        | 2 +-
 meta/recipes-core/meta/testexport-tarball.bb                  | 2 +-
 meta/recipes-core/meta/uninative-tarball.bb                   | 2 +-
 meta/recipes-core/meta/wic-tools.bb                           | 2 +-
 meta/recipes-core/musl/bsd-headers.bb                         | 2 +-
 meta/recipes-core/musl/libssp-nonshared.bb                    | 2 +-
 meta/recipes-core/musl/musl-legacy-error.bb                   | 2 +-
 meta/recipes-core/musl/musl.inc                               | 2 +-
 meta/recipes-core/newlib/newlib.inc                           | 2 +-
 meta/recipes-core/os-release/os-release.bb                    | 2 +-
 meta/recipes-core/picolibc/picolibc_git.bb                    | 2 +-
 meta/recipes-core/systemd/systemd-bootconf_1.00.bb            | 2 +-
 meta/recipes-core/sysvinit/sysvinit-inittab_2.88dsf.bb        | 2 +-
 meta/recipes-devtools/binutils/binutils-cross.inc             | 2 +-
 meta/recipes-devtools/clang/compiler-rt_git.bb                | 2 +-
 meta/recipes-devtools/clang/libcxx_git.bb                     | 2 +-
 meta/recipes-devtools/gcc/gcc-cross.inc                       | 2 +-
 meta/recipes-devtools/gcc/gcc-runtime.inc                     | 2 +-
 meta/recipes-devtools/gcc/gcc-sanitizers.inc                  | 2 +-
 meta/recipes-devtools/gcc/libgcc-common.inc                   | 2 +-
 meta/recipes-devtools/gcc/libgfortran.inc                     | 2 +-
 meta/recipes-devtools/gnu-config/gnu-config_git.bb            | 2 +-
 meta/recipes-devtools/qemu/qemuwrapper-cross_1.0.bb           | 2 +-
 .../sbom-cve-check/sbom-cve-check-update-db.inc               | 2 +-
 meta/recipes-extended/shadow/shadow-securetty_4.6.bb          | 2 +-
 meta/recipes-kernel/kmod/depmodwrapper-cross_1.0.bb           | 2 +-
 meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc | 2 +-
 meta/recipes-kernel/linux/linux-dummy.bb                      | 2 +-
 meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb  | 2 +-
 meta/recipes-multimedia/gstreamer/gst-devtools_1.28.9.bb      | 2 +-
 .../gstreamer/gstreamer1.0-plugins-common.inc                 | 2 +-
 meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb      | 2 +-
 scripts/lib/scriptutils.py                                    | 2 +-
 93 files changed, 95 insertions(+), 95 deletions(-)

diff --git a/meta-selftest/recipes-test/container-image/container-image-testpkg.bb b/meta-selftest/recipes-test/container-image/container-image-testpkg.bb
index 929bc297535..56a0fa90a0c 100644
--- a/meta-selftest/recipes-test/container-image/container-image-testpkg.bb
+++ b/meta-selftest/recipes-test/container-image/container-image-testpkg.bb
@@ -1,6 +1,6 @@
 LICENSE = "MIT"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_install:append() {
     install -d ${D}${bindir}
diff --git a/meta-selftest/recipes-test/delay/delay.bb b/meta-selftest/recipes-test/delay/delay.bb
index e649fdd0fed..a1d1fe6b1a2 100644
--- a/meta-selftest/recipes-test/delay/delay.bb
+++ b/meta-selftest/recipes-test/delay/delay.bb
@@ -2,7 +2,7 @@ SUMMARY = "Recipe with a fixed delay task"
 DESCRIPTION = "Contains a delay task to be used to for testing."
 LICENSE = "MIT"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 EXCLUDE_FROM_WORLD = True
 
 do_delay() {
diff --git a/meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb b/meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb
index ed3d2227e33..dfc4dfc4b9b 100644
--- a/meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb
@@ -1,7 +1,7 @@
 SUMMARY = "devtool test for overrides and patches"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 EXCLUDE_FROM_WORLD = True
 
 SRC_URI = "file://source;subdir=${BP}"
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-ignored.bb b/meta-selftest/recipes-test/devtool/devtool-test-ignored.bb
index 18d533d4f3e..51e75bf2892 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-ignored.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-ignored.bb
@@ -1,6 +1,6 @@
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "file://${BPN}.tar.gz \
            file://${BPN}.patch"
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb b/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
index d8b983d093f..c941d44f465 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
@@ -1,7 +1,7 @@
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=0636e73ff0215e8d672dc4c32c317bb3"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "https://downloads.yoctoproject.org/mirror/sources/syslinux-${PV}.tar.xz \
            file://file1 \
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-localonly.bb b/meta-selftest/recipes-test/devtool/devtool-test-localonly.bb
index 4769d9af08d..c665c6d43f5 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-localonly.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-localonly.bb
@@ -1,6 +1,6 @@
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "file://file1 \
            file://file2"
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-long-filename.bb b/meta-selftest/recipes-test/devtool/devtool-test-long-filename.bb
index ffb7429b0d0..46a658b1678 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-long-filename.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-long-filename.bb
@@ -1,6 +1,6 @@
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "file://${BPN}.tar.gz \
            file://0001-I-ll-patch-you-only-if-devtool-lets-me-to-do-it-corr.patch"
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb b/meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb
index 39893bcb2aa..a8e8ad8b09b 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb
@@ -1,6 +1,6 @@
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "file://file1"
 
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-subdir.bb b/meta-selftest/recipes-test/devtool/devtool-test-subdir.bb
index 503af1ccde9..57cfa956c06 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-subdir.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-subdir.bb
@@ -1,6 +1,6 @@
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "file://devtool-test-subdir.tar.gz \
            file://testfile;subdir=${BPN}"
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
index fad29c3f9d1..c7a9b3f80a8 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "http://git.yoctoproject.org/cgit/cgit.cgi/git-submodule-test/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 # Note: this is intentionally not the latest version in the original .bb
 SRCREV = "f280847494763cdcf71197557a81ba7d8a6bce42"
diff --git a/meta-selftest/recipes-test/error/error.bb b/meta-selftest/recipes-test/error/error.bb
index 5cb40d55583..8139cd8c272 100644
--- a/meta-selftest/recipes-test/error/error.bb
+++ b/meta-selftest/recipes-test/error/error.bb
@@ -2,7 +2,7 @@ SUMMARY = "Error Test case that fails on do_compile"
 DESCRIPTION = "This generates a compile time error to be used to for testing."
 LICENSE = "MIT"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 EXCLUDE_FROM_WORLD = True
 
 do_compile() {
diff --git a/meta-selftest/recipes-test/git-submodule-test/git-submodule-test.bb b/meta-selftest/recipes-test/git-submodule-test/git-submodule-test.bb
index 09f6b2e4a7e..fd54c8508bb 100644
--- a/meta-selftest/recipes-test/git-submodule-test/git-submodule-test.bb
+++ b/meta-selftest/recipes-test/git-submodule-test/git-submodule-test.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "http://git.yoctoproject.org/cgit/cgit.cgi/git-submodule-test/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 UPSTREAM_VERSION_UNKNOWN = "1"
 
diff --git a/meta-selftest/recipes-test/gitrepotest/gitrepotest.bb b/meta-selftest/recipes-test/gitrepotest/gitrepotest.bb
index f535554cbbe..6a25bfeeae1 100644
--- a/meta-selftest/recipes-test/gitrepotest/gitrepotest.bb
+++ b/meta-selftest/recipes-test/gitrepotest/gitrepotest.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://git.yoctoproject.org/git/matchbox-panel-2"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 PATCHTOOL = "git"
 
diff --git a/meta-selftest/recipes-test/gitunpackoffline/gitunpackoffline.inc b/meta-selftest/recipes-test/gitunpackoffline/gitunpackoffline.inc
index f828f3bac6b..9554fa9b969 100644
--- a/meta-selftest/recipes-test/gitunpackoffline/gitunpackoffline.inc
+++ b/meta-selftest/recipes-test/gitunpackoffline/gitunpackoffline.inc
@@ -3,7 +3,7 @@ HOMEPAGE = "https://git.yoctoproject.org/matchbox-panel-2"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 TAGVALUE = "2.10"
 
diff --git a/meta-selftest/recipes-test/logging-test/logging-test.bb b/meta-selftest/recipes-test/logging-test/logging-test.bb
index b08678ac58e..fdd114e49f8 100644
--- a/meta-selftest/recipes-test/logging-test/logging-test.bb
+++ b/meta-selftest/recipes-test/logging-test/logging-test.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
 deltask do_patch
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_shelltest() {
         echo "This is shell stdout"
diff --git a/meta-selftest/recipes-test/multiconfig/multiconfig-test-parse.bb b/meta-selftest/recipes-test/multiconfig/multiconfig-test-parse.bb
index 6236697453f..ec48da72208 100644
--- a/meta-selftest/recipes-test/multiconfig/multiconfig-test-parse.bb
+++ b/meta-selftest/recipes-test/multiconfig/multiconfig-test-parse.bb
@@ -2,7 +2,7 @@ SUMMARY = "Test Multiconfig Parsing"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_showvar() {
     bbplain "MCTESTVAR=${MCTESTVAR}"
diff --git a/meta-selftest/recipes-test/nopackages/selftest-nopackages.bb b/meta-selftest/recipes-test/nopackages/selftest-nopackages.bb
index 154df910e43..d5ea1b25494 100644
--- a/meta-selftest/recipes-test/nopackages/selftest-nopackages.bb
+++ b/meta-selftest/recipes-test/nopackages/selftest-nopackages.bb
@@ -2,5 +2,5 @@ SUMMARY = "Test recipe for nopackages bbclass"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 inherit nopackages
diff --git a/meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb b/meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb
index 07e01901b67..8d93596a241 100644
--- a/meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb
+++ b/meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb
@@ -2,7 +2,7 @@ SUMMARY = "Overlayfs class unit test"
 DESCRIPTION = "Contains an overlayfs configuration"
 LICENSE = "MIT"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 EXCLUDE_FROM_WORLD = True
 
 inherit_defer ${@bb.utils.contains("DISTRO_FEATURES", "overlayfs", "overlayfs", "", d)}
diff --git a/meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb b/meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb
index 7020ae9ad61..cc8fdf8f1ae 100644
--- a/meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb
+++ b/meta-selftest/recipes-test/pseudo-pyc-test/pseudo-pyc-test.bb
@@ -2,7 +2,7 @@ SUMMARY = "pseudo env test"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 python do_compile() {
     import pseudo_pyc_test1
diff --git a/meta-selftest/recipes-test/recipetool/selftest-recipetool-appendfile.bb b/meta-selftest/recipes-test/recipetool/selftest-recipetool-appendfile.bb
index b752970cbf4..bc98112cc01 100644
--- a/meta-selftest/recipes-test/recipetool/selftest-recipetool-appendfile.bb
+++ b/meta-selftest/recipes-test/recipetool/selftest-recipetool-appendfile.bb
@@ -2,7 +2,7 @@ SUMMARY = "Test recipe for recipetool appendfile"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "file://installscript.sh \
            file://selftest-replaceme-orig \
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
index e6a8c7e3dbf..1768fad0719 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Produce a broken la file"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 EXCLUDE_FROM_WORLD = True
 
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb
index c1c35ab683e..88242335732 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Produce a broken pc file"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 EXCLUDE_FROM_WORLD = True
 
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb
index 07c7bafd7a9..6ad1033217e 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Check that shebang does not exceed 256 characters"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 EXCLUDE_FROM_WORLD = True
 do_install() {
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb
index 94800e58a05..87c605e7af6 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb
@@ -2,7 +2,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
 PROVIDES = "virtual/sysroot-test"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
 TESTSTRING ?= "1"
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb
index 79804cc191e..0cd1aa70dd5 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb
@@ -2,7 +2,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
 PROVIDES = "virtual/sysroot-test"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
 TESTSTRING ?= "2"
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb
index 890b80c065f..023dccd2805 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Virtual provider sysroot test"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS = "virtual/sysroot-test"
 
 EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/testrpm/testrpm_0.0.1.bb b/meta-selftest/recipes-test/testrpm/testrpm_0.0.1.bb
index 17ab7af0abd..4063910ffe9 100644
--- a/meta-selftest/recipes-test/testrpm/testrpm_0.0.1.bb
+++ b/meta-selftest/recipes-test/testrpm/testrpm_0.0.1.bb
@@ -4,7 +4,7 @@ LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda
 LICENSE = "MIT"
 
 SRC_URI = "file://testfile.txt"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 S = "${UNPACKDIR}"
 
diff --git a/meta-selftest/recipes-test/wrapper/cmdline-shebang-wrapper-test.bb b/meta-selftest/recipes-test/wrapper/cmdline-shebang-wrapper-test.bb
index 0998b011e13..beed261e08e 100644
--- a/meta-selftest/recipes-test/wrapper/cmdline-shebang-wrapper-test.bb
+++ b/meta-selftest/recipes-test/wrapper/cmdline-shebang-wrapper-test.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Check that create_cmdline_shebang works"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI += "file://test.awk"
 
diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index 6b003144f57..f303f9806ee 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -50,7 +50,7 @@ oe_runmake() {
 
 
 def get_base_dep(d):
-    if d.getVar('INHIBIT_DEFAULT_DEPS', False):
+    if d.getBool('INHIBIT_DEFAULT_DEPS'):
         return ""
     return "${BASE_DEFAULT_DEPS}"
 
diff --git a/meta/classes-recipe/allarch.bbclass b/meta/classes-recipe/allarch.bbclass
index aa44e2bc613..4b368cc5dab 100644
--- a/meta/classes-recipe/allarch.bbclass
+++ b/meta/classes-recipe/allarch.bbclass
@@ -9,7 +9,7 @@
 #
 
 # No need for virtual/libc or a cross compiler
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 python allarch_package_arch_handler () {
     if bb.data.inherits_class("native", d) or bb.data.inherits_class("nativesdk", d) \
diff --git a/meta/classes-recipe/autotools.bbclass b/meta/classes-recipe/autotools.bbclass
index bf580086698..4dddae06781 100644
--- a/meta/classes-recipe/autotools.bbclass
+++ b/meta/classes-recipe/autotools.bbclass
@@ -20,7 +20,7 @@ def get_autotools_dep(d):
         if not bb.data.inherits_class('native', d) \
                         and not bb.data.inherits_class('nativesdk', d) \
                         and not bb.data.inherits_class('cross', d) \
-                        and not d.getVar('INHIBIT_DEFAULT_DEPS'):
+                        and not d.getBool('INHIBIT_DEFAULT_DEPS'):
             deps += 'libtool-cross '
 
     return deps
diff --git a/meta/classes-recipe/cross-canadian.bbclass b/meta/classes-recipe/cross-canadian.bbclass
index 30b790067c1..2272be26fb6 100644
--- a/meta/classes-recipe/cross-canadian.bbclass
+++ b/meta/classes-recipe/cross-canadian.bbclass
@@ -104,7 +104,7 @@ python () {
 }
 MULTIMACH_TARGET_SYS = "${PACKAGE_ARCH}${HOST_VENDOR}-${HOST_OS}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 STAGING_DIR_HOST = "${RECIPE_SYSROOT}"
 
diff --git a/meta/classes-recipe/devicetree.bbclass b/meta/classes-recipe/devicetree.bbclass
index 4fe389bed83..26e3c8cdd24 100644
--- a/meta/classes-recipe/devicetree.bbclass
+++ b/meta/classes-recipe/devicetree.bbclass
@@ -26,7 +26,7 @@ SECTION ?= "bsp"
 LICENSE ?= "GPL-2.0-only"
 LIC_FILES_CHKSUM ?= "file://${COMMON_LICENSE_DIR}/GPL-2.0-only;md5=801f80980d171dd6425610833a22dbe6"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS += "dtc-native"
 
 inherit deploy
diff --git a/meta/classes-recipe/gettext.bbclass b/meta/classes-recipe/gettext.bbclass
index c313885d52e..76f99793f1f 100644
--- a/meta/classes-recipe/gettext.bbclass
+++ b/meta/classes-recipe/gettext.bbclass
@@ -5,7 +5,7 @@
 #
 
 def gettext_dependencies(d):
-    if d.getVar('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
+    if d.getBool('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
         return ""
     if d.getVar('USE_NLS') == 'no':
         return "gettext-minimal-native"
@@ -15,7 +15,7 @@ def gettext_oeconf(d):
     if d.getVar('USE_NLS') == 'no':
         return '--disable-nls'
     # Remove the NLS bits if USE_NLS is no or INHIBIT_DEFAULT_DEPS is set
-    if d.getVar('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
+    if d.getBool('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
         return '--disable-nls'
     return "--enable-nls"
 
diff --git a/meta/classes-recipe/image.bbclass b/meta/classes-recipe/image.bbclass
index bfd5787a44c..41d9284327b 100644
--- a/meta/classes-recipe/image.bbclass
+++ b/meta/classes-recipe/image.bbclass
@@ -35,7 +35,7 @@ RDEPENDS += "${PACKAGE_INSTALL} ${LINGUAS_INSTALL} ${IMAGE_INSTALL_DEBUGFS}"
 RRECOMMENDS += "${PACKAGE_INSTALL_ATTEMPTONLY}"
 PATH:prepend = "${@":".join(oe.utils.all_multilib_tune_values(d, 'STAGING_BINDIR_CROSS').split())}:"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 # IMAGE_FEATURES may contain any available package group
 IMAGE_FEATURES ?= ""
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index fcc14db6f1a..4b1a4a6b004 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -40,7 +40,7 @@ KBUILD_OUTPUT = "${B}"
 OE_TERMINAL_EXPORTS += "KBUILD_OUTPUT"
 
 # we include gcc above, we dont need virtual/libc
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 KERNEL_IMAGETYPE ?= "zImage"
 INITRAMFS_IMAGE ?= ""
diff --git a/meta/classes-recipe/module.bbclass b/meta/classes-recipe/module.bbclass
index ec6ff916125..33448c5b771 100644
--- a/meta/classes-recipe/module.bbclass
+++ b/meta/classes-recipe/module.bbclass
@@ -6,7 +6,7 @@
 
 inherit module-base kernel-module-split pkgconfig
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS += "virtual/cross-cc virtual/cross-binutils"
 
 EXTRA_OEMAKE += "KERNEL_SRC=${STAGING_KERNEL_DIR}"
diff --git a/meta/classes-recipe/packagegroup.bbclass b/meta/classes-recipe/packagegroup.bbclass
index cf6fc354a81..c3d08585361 100644
--- a/meta/classes-recipe/packagegroup.bbclass
+++ b/meta/classes-recipe/packagegroup.bbclass
@@ -57,7 +57,7 @@ deltask do_populate_sysroot
 do_create_runtime_spdx[deptask] = "do_create_spdx"
 do_create_runtime_spdx[rdeptask] = ""
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 python () {
     if bb.data.inherits_class('nativesdk', d):
diff --git a/meta/lib/oeqa/selftest/cases/layerappend.py b/meta/lib/oeqa/selftest/cases/layerappend.py
index b915cd98460..2d2d6590c0d 100644
--- a/meta/lib/oeqa/selftest/cases/layerappend.py
+++ b/meta/lib/oeqa/selftest/cases/layerappend.py
@@ -21,7 +21,7 @@ LAYERSERIES_COMPAT = "CORENAMES"
     recipe = """
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 python do_build() {
     bb.plain('Building ...')
diff --git a/meta/lib/oeqa/selftest/cases/lic_checksum.py b/meta/lib/oeqa/selftest/cases/lic_checksum.py
index 2d0b805b90f..b9327ae2dc1 100644
--- a/meta/lib/oeqa/selftest/cases/lic_checksum.py
+++ b/meta/lib/oeqa/selftest/cases/lic_checksum.py
@@ -23,7 +23,7 @@ class LicenseTests(OESelftestTestCase):
         self.write_config("INHERIT:remove = \"report-error\"")
 
         self.write_recipeinc('emptytest', """
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 LIC_FILES_CHKSUM = "file://%s;md5=d41d8cd98f00b204e9800998ecf8427e"
 SRC_URI = "file://%s;md5=d41d8cd98f00b204e9800998ecf8427e"
 """ % (urllib.parse.quote(lic_path), urllib.parse.quote(lic_path)))
@@ -44,7 +44,7 @@ SRC_URI = "file://%s;md5=d41d8cd98f00b204e9800998ecf8427e"
         self.write_config("INHERIT:remove = \"report-error\"")
 
         self.write_recipeinc('emptytest', """
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 LIC_FILES_CHKSUM = "file://%s;md5=d41d8cd98f00b204e9800998ecf8427e"
 SRC_URI = "file://%s;md5=d41d8cd98f00b204e9800998ecf8427e"
 """ % (lic_path, lic_path))
diff --git a/meta/recipes-bsp/formfactor/formfactor_0.0.bb b/meta/recipes-bsp/formfactor/formfactor_0.0.bb
index f8d5613ffac..aa010a4289e 100644
--- a/meta/recipes-bsp/formfactor/formfactor_0.0.bb
+++ b/meta/recipes-bsp/formfactor/formfactor_0.0.bb
@@ -11,7 +11,7 @@ SRC_URI = "file://config file://machconfig"
 S = "${UNPACKDIR}"
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_install() {
 	# Install file only if it has contents
diff --git a/meta/recipes-bsp/keymaps/keymaps_1.0.bb b/meta/recipes-bsp/keymaps/keymaps_1.0.bb
index 546ebba5dcc..6921821437d 100644
--- a/meta/recipes-bsp/keymaps/keymaps_1.0.bb
+++ b/meta/recipes-bsp/keymaps/keymaps_1.0.bb
@@ -9,7 +9,7 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://keymap.sh;beginline=5;endline=5;md5=829e563511c9a1d6d41f17a7a4989d6a"
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 inherit update-rc.d
 
diff --git a/meta/recipes-connectivity/ssh-pregen-hostkeys/ssh-pregen-hostkeys_1.0.bb b/meta/recipes-connectivity/ssh-pregen-hostkeys/ssh-pregen-hostkeys_1.0.bb
index 05c455a4350..16fa9e39ae0 100644
--- a/meta/recipes-connectivity/ssh-pregen-hostkeys/ssh-pregen-hostkeys_1.0.bb
+++ b/meta/recipes-connectivity/ssh-pregen-hostkeys/ssh-pregen-hostkeys_1.0.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda
 
 S = "${UNPACKDIR}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 COMPATIBLE_MACHINE = "^qemu.*$"
 
diff --git a/meta/recipes-core/base-files/base-files_3.0.14.bb b/meta/recipes-core/base-files/base-files_3.0.14.bb
index df7ba4e4bc8..d0b540fd88c 100644
--- a/meta/recipes-core/base-files/base-files_3.0.14.bb
+++ b/meta/recipes-core/base-files/base-files_3.0.14.bb
@@ -27,7 +27,7 @@ SRC_URI = "file://rotation \
 
 S = "${UNPACKDIR}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 docdir:append = "/${P}"
 dirs1777 = "/tmp ${localstatedir}/${@bb.utils.contains('FILESYSTEM_PERMS_TABLES', 'files/fs-perms-volatile-tmp.txt', 'volatile/', '', d)}tmp"
diff --git a/meta/recipes-core/busybox/busybox-inittab_1.38.0.bb b/meta/recipes-core/busybox/busybox-inittab_1.38.0.bb
index 8cc907726fe..1b0906b36b8 100644
--- a/meta/recipes-core/busybox/busybox-inittab_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox-inittab_1.38.0.bb
@@ -6,7 +6,7 @@ SRC_URI = "file://inittab"
 
 S = "${UNPACKDIR}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_compile() {
 	:
diff --git a/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb b/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb
index 2b4af915812..65ef81922a6 100644
--- a/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb
+++ b/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
            file://COPYING \
 "
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 INHIBIT_AUTOTOOLS_DEPS = "1"
 
 LICENSE = "FSFULLR"
diff --git a/meta/recipes-core/glibc/glibc-common.inc b/meta/recipes-core/glibc/glibc-common.inc
index 42756862be8..2e9146dff11 100644
--- a/meta/recipes-core/glibc/glibc-common.inc
+++ b/meta/recipes-core/glibc/glibc-common.inc
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM ?= "file://LICENSES;md5=df6e0948b55669789c30764c5fd9bc41 \
 
 CVE_PRODUCT = "glibc"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 ARM_INSTRUCTION_SET:armv4 = "arm"
 ARM_INSTRUCTION_SET:armv5 = "arm"
diff --git a/meta/recipes-core/glibc/glibc-locale.inc b/meta/recipes-core/glibc/glibc-locale.inc
index 90248bbc0f1..9066f044530 100644
--- a/meta/recipes-core/glibc/glibc-locale.inc
+++ b/meta/recipes-core/glibc/glibc-locale.inc
@@ -7,7 +7,7 @@ LOCALEBASEPN = "${MLPREFIX}glibc"
 
 # Do not inhibit default deps, do_package requires binutils/gcc for
 # objcopy/gcc-nm and glibc-locale depends on virtual/libc directly.
-INHIBIT_DEFAULT_DEPS = ""
+INHIBIT_DEFAULT_DEPS = False
 
 # Binary locales are generated at build time if ENABLE_BINARY_LOCALE_GENERATION
 # is set. The idea is to avoid running localedef on the target (at first boot)
diff --git a/meta/recipes-core/glibc/glibc-tests.inc b/meta/recipes-core/glibc/glibc-tests.inc
index a12b5fbe763..855d197601a 100644
--- a/meta/recipes-core/glibc/glibc-tests.inc
+++ b/meta/recipes-core/glibc/glibc-tests.inc
@@ -4,7 +4,7 @@ EXCLUDE_FROM_WORLD = True
 FILESEXTRAPATHS:prepend := "${THISDIR}/glibc:"
 
 # setup depends
-INHIBIT_DEFAULT_DEPS = ""
+INHIBIT_DEFAULT_DEPS = False
 
 python () {
     libc = d.getVar("PREFERRED_PROVIDER_virtual/libc")
diff --git a/meta/recipes-core/initrdscripts/initramfs-live-install-efi-testfs_1.0.bb b/meta/recipes-core/initrdscripts/initramfs-live-install-efi-testfs_1.0.bb
index e3087273201..c79e8e98fab 100644
--- a/meta/recipes-core/initrdscripts/initramfs-live-install-efi-testfs_1.0.bb
+++ b/meta/recipes-core/initrdscripts/initramfs-live-install-efi-testfs_1.0.bb
@@ -11,6 +11,6 @@ do_install() {
         install -m 0755 ${S}/init-install-efi-testfs.sh ${D}/install-efi.sh
 }
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 FILES:${PN} = " /install-efi.sh "
 COMPATIBLE_HOST = "(i.86|x86_64).*-linux"
diff --git a/meta/recipes-core/initrdscripts/initramfs-live-install-efi_1.0.bb b/meta/recipes-core/initrdscripts/initramfs-live-install-efi_1.0.bb
index 77462f44258..dae2941908d 100644
--- a/meta/recipes-core/initrdscripts/initramfs-live-install-efi_1.0.bb
+++ b/meta/recipes-core/initrdscripts/initramfs-live-install-efi_1.0.bb
@@ -16,7 +16,7 @@ do_install() {
 # simple script, reality is that it is Host specific based
 # on the COMPATIBLE_HOST below, which needs to take precedence
 #inherit allarch
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 FILES:${PN} = " /install-efi.sh "
 
diff --git a/meta/recipes-core/initrdscripts/initramfs-live-install-testfs_1.0.bb b/meta/recipes-core/initrdscripts/initramfs-live-install-testfs_1.0.bb
index 05f92203cd6..e3fa9eddcae 100644
--- a/meta/recipes-core/initrdscripts/initramfs-live-install-testfs_1.0.bb
+++ b/meta/recipes-core/initrdscripts/initramfs-live-install-testfs_1.0.bb
@@ -11,6 +11,6 @@ do_install() {
         install -m 0755 ${S}/init-install-testfs.sh ${D}/install.sh
 }
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 FILES:${PN} = " /install.sh "
 COMPATIBLE_HOST = "(i.86|x86_64).*-linux"
diff --git a/meta/recipes-core/initrdscripts/initramfs-live-install_1.0.bb b/meta/recipes-core/initrdscripts/initramfs-live-install_1.0.bb
index 95136c54ec4..03cedcfe3b8 100644
--- a/meta/recipes-core/initrdscripts/initramfs-live-install_1.0.bb
+++ b/meta/recipes-core/initrdscripts/initramfs-live-install_1.0.bb
@@ -16,7 +16,7 @@ do_install() {
 # simple script, reality is that it is Host specific based
 # on the COMPATIBLE_HOST below, which needs to take precedence
 #inherit allarch
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 FILES:${PN} = " /install.sh "
 
diff --git a/meta/recipes-core/initscripts/initscripts_1.0.bb b/meta/recipes-core/initscripts/initscripts_1.0.bb
index 5e154c0a9b5..26ede0b7081 100644
--- a/meta/recipes-core/initscripts/initscripts_1.0.bb
+++ b/meta/recipes-core/initscripts/initscripts_1.0.bb
@@ -5,7 +5,7 @@ SECTION = "base"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://functions;beginline=7;endline=7;md5=829e563511c9a1d6d41f17a7a4989d6a"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "file://functions \
            file://halt \
diff --git a/meta/recipes-core/meta/build-sysroots.bb b/meta/recipes-core/meta/build-sysroots.bb
index 21b508dc64e..d606a65e6d0 100644
--- a/meta/recipes-core/meta/build-sysroots.bb
+++ b/meta/recipes-core/meta/build-sysroots.bb
@@ -1,6 +1,6 @@
 LICENSE = "MIT"
 SUMMARY = "Build old style sysroot based on everything in the components directory that matches the current MACHINE"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 STANDALONE_SYSROOT = "${STAGING_DIR}/${MACHINE}"
 STANDALONE_SYSROOT_NATIVE = "${STAGING_DIR}/${BUILD_ARCH}"
diff --git a/meta/recipes-core/meta/buildtools-tarball.bb b/meta/recipes-core/meta/buildtools-tarball.bb
index a02f3d72ad1..d1c7434f9b6 100644
--- a/meta/recipes-core/meta/buildtools-tarball.bb
+++ b/meta/recipes-core/meta/buildtools-tarball.bb
@@ -122,7 +122,7 @@ EOF
 TOOLCHAIN_NEED_CONFIGSITE_CACHE = ""
 
 # The recipe doesn't need any default deps
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 inherit testsdk
 
diff --git a/meta/recipes-core/meta/dummy-sdk-package.inc b/meta/recipes-core/meta/dummy-sdk-package.inc
index d2781a64643..c8c4e2aef0c 100644
--- a/meta/recipes-core/meta/dummy-sdk-package.inc
+++ b/meta/recipes-core/meta/dummy-sdk-package.inc
@@ -1,7 +1,7 @@
 SUMMARY = "Dummy packages which handle excluding packages from the sdk, e.g. ensuring perl is excluded from buildtools"
 LICENSE = "MIT"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 python() {
     pkgdata_var = d.getVar("DUMMYSDK_PKGDATA_VARNAME")
diff --git a/meta/recipes-core/meta/meta-world-pkgdata.bb b/meta/recipes-core/meta/meta-world-pkgdata.bb
index f54f7b68a71..f81162a60d4 100644
--- a/meta/recipes-core/meta/meta-world-pkgdata.bb
+++ b/meta/recipes-core/meta/meta-world-pkgdata.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Pulls in pkgdata for world"
 LICENSE = "MIT"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
diff --git a/meta/recipes-core/meta/meta-world-recipe-sbom.bb b/meta/recipes-core/meta/meta-world-recipe-sbom.bb
index 3e3799c69d8..f88593de3d4 100644
--- a/meta/recipes-core/meta/meta-world-recipe-sbom.bb
+++ b/meta/recipes-core/meta/meta-world-recipe-sbom.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Generates a combined SBoM for all world recipes"
 LICENSE = "MIT"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
diff --git a/meta/recipes-core/meta/package-index.bb b/meta/recipes-core/meta/package-index.bb
index 66bb4111e2b..d181d88894e 100644
--- a/meta/recipes-core/meta/package-index.bb
+++ b/meta/recipes-core/meta/package-index.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Rebuilds the package index"
 LICENSE = "MIT"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 PACKAGES = ""
 
 inherit nopackages
diff --git a/meta/recipes-core/meta/signing-keys.bb b/meta/recipes-core/meta/signing-keys.bb
index 7e71c536154..cd593782ad4 100644
--- a/meta/recipes-core/meta/signing-keys.bb
+++ b/meta/recipes-core/meta/signing-keys.bb
@@ -7,7 +7,7 @@ LICENSE = "MIT"
 inherit allarch deploy
 
 EXCLUDE_FROM_WORLD = True
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SYSROOT_DIRS += "${sysconfdir}/pki"
 
diff --git a/meta/recipes-core/meta/testexport-tarball.bb b/meta/recipes-core/meta/testexport-tarball.bb
index 0d8c53a24bd..d22838558f6 100644
--- a/meta/recipes-core/meta/testexport-tarball.bb
+++ b/meta/recipes-core/meta/testexport-tarball.bb
@@ -66,4 +66,4 @@ create_sdk_files:append () {
 TOOLCHAIN_NEED_CONFIGSITE_CACHE = ""
 
 # The recipe doesn't need any default deps
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
diff --git a/meta/recipes-core/meta/uninative-tarball.bb b/meta/recipes-core/meta/uninative-tarball.bb
index cbb850db669..493770ce97f 100644
--- a/meta/recipes-core/meta/uninative-tarball.bb
+++ b/meta/recipes-core/meta/uninative-tarball.bb
@@ -15,7 +15,7 @@ TOOLCHAIN_HOST_TASK = "\
     nativesdk-libgcc \
     "
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 MULTIMACH_TARGET_SYS = "${SDK_ARCH}-nativesdk${SDK_VENDOR}-${SDK_OS}"
 PACKAGE_ARCH = "${SDK_ARCH}-${SDKPKGSUFFIX}"
diff --git a/meta/recipes-core/meta/wic-tools.bb b/meta/recipes-core/meta/wic-tools.bb
index f1f640d71e4..35c03de28c0 100644
--- a/meta/recipes-core/meta/wic-tools.bb
+++ b/meta/recipes-core/meta/wic-tools.bb
@@ -10,7 +10,7 @@ DEPENDS:append:x86 = " syslinux-native"
 DEPENDS:append:x86-64 = " syslinux-native"
 DEPENDS:append:x86-x32 = " syslinux-native"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
diff --git a/meta/recipes-core/musl/bsd-headers.bb b/meta/recipes-core/musl/bsd-headers.bb
index f73577151f1..e9ba854ebe8 100644
--- a/meta/recipes-core/musl/bsd-headers.bb
+++ b/meta/recipes-core/musl/bsd-headers.bb
@@ -13,7 +13,7 @@ SRC_URI = "file://sys-queue.h \
 do_configure[noexec] = True
 do_compile[noexec] = True
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 S = "${UNPACKDIR}"
 
diff --git a/meta/recipes-core/musl/libssp-nonshared.bb b/meta/recipes-core/musl/libssp-nonshared.bb
index d69a5b205f6..c6c3f02d343 100644
--- a/meta/recipes-core/musl/libssp-nonshared.bb
+++ b/meta/recipes-core/musl/libssp-nonshared.bb
@@ -9,7 +9,7 @@ SECTION = "libs"
 # Sourced from https://github.com/intel/linux-sgx/blob/master/sdk/compiler-rt/stack_chk.c
 SRC_URI = "file://stack_chk.c"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 DEPENDS = "virtual/cross-binutils \
            virtual/cross-cc \
diff --git a/meta/recipes-core/musl/musl-legacy-error.bb b/meta/recipes-core/musl/musl-legacy-error.bb
index cd9162f1b34..e08e4f52be2 100644
--- a/meta/recipes-core/musl/musl-legacy-error.bb
+++ b/meta/recipes-core/musl/musl-legacy-error.bb
@@ -11,7 +11,7 @@ SRC_URI = "file://error.h"
 do_configure[noexec] = True
 do_compile[noexec] = True
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 S = "${UNPACKDIR}"
 
diff --git a/meta/recipes-core/musl/musl.inc b/meta/recipes-core/musl/musl.inc
index 4007e6409d1..ee664899c40 100644
--- a/meta/recipes-core/musl/musl.inc
+++ b/meta/recipes-core/musl/musl.inc
@@ -11,7 +11,7 @@ LICENSE = "MIT"
 SECTION = "libs"
 LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=0c2904cdc34777fb4067732bae145506"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 FILES_SOLIBSDEV = ""
 FILES:${PN} += "${libdir}/lib*${SOLIBSDEV}"
diff --git a/meta/recipes-core/newlib/newlib.inc b/meta/recipes-core/newlib/newlib.inc
index a8487029ed1..5d6b9b3aac9 100644
--- a/meta/recipes-core/newlib/newlib.inc
+++ b/meta/recipes-core/newlib/newlib.inc
@@ -20,7 +20,7 @@ SRC_URI = "git://sourceware.org/git/newlib-cygwin.git;protocol=https;branch=main
 SRCREV = "8ba4275b83ec27529f67e0d477611fa6d8d6e6bd"
 UPSTREAM_CHECK_GITTAGREGEX = "^newlib-(?P<pver>\d+([._]\d+)+)$"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS = "virtual/cross-cc"
 
 B = "${WORKDIR}/build"
diff --git a/meta/recipes-core/os-release/os-release.bb b/meta/recipes-core/os-release/os-release.bb
index c4d47387e4b..8192ac45a65 100644
--- a/meta/recipes-core/os-release/os-release.bb
+++ b/meta/recipes-core/os-release/os-release.bb
@@ -4,7 +4,7 @@ SUMMARY = "Operating system identification"
 DESCRIPTION = "The /usr/lib/os-release file contains operating system identification data."
 HOMEPAGE = "https://www.freedesktop.org/software/systemd/man/os-release.html"
 LICENSE = "MIT"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_fetch[noexec] = True
 do_unpack[noexec] = True
diff --git a/meta/recipes-core/picolibc/picolibc_git.bb b/meta/recipes-core/picolibc/picolibc_git.bb
index eaa6c8de1ec..9f0555a4948 100644
--- a/meta/recipes-core/picolibc/picolibc_git.bb
+++ b/meta/recipes-core/picolibc/picolibc_git.bb
@@ -1,6 +1,6 @@
 require picolibc.inc
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS = "virtual/cross-cc"
 
 PROVIDES += "virtual/libc virtual/libiconv virtual/libintl"
diff --git a/meta/recipes-core/systemd/systemd-bootconf_1.00.bb b/meta/recipes-core/systemd/systemd-bootconf_1.00.bb
index 733c1eefb1c..4a99290488e 100644
--- a/meta/recipes-core/systemd/systemd-bootconf_1.00.bb
+++ b/meta/recipes-core/systemd/systemd-bootconf_1.00.bb
@@ -2,7 +2,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
 SUMMARY = "Basic systemd-boot configuration files"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 RPROVIDES:${PN} += "virtual-systemd-bootconf"
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
diff --git a/meta/recipes-core/sysvinit/sysvinit-inittab_2.88dsf.bb b/meta/recipes-core/sysvinit/sysvinit-inittab_2.88dsf.bb
index c77266e71ea..704c73d53ef 100644
--- a/meta/recipes-core/sysvinit/sysvinit-inittab_2.88dsf.bb
+++ b/meta/recipes-core/sysvinit/sysvinit-inittab_2.88dsf.bb
@@ -7,7 +7,7 @@ SRC_URI = "file://inittab \
 
 S = "${UNPACKDIR}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_compile() {
 	:
diff --git a/meta/recipes-devtools/binutils/binutils-cross.inc b/meta/recipes-devtools/binutils/binutils-cross.inc
index c545ea2ad97..ea98292e6db 100644
--- a/meta/recipes-devtools/binutils/binutils-cross.inc
+++ b/meta/recipes-devtools/binutils/binutils-cross.inc
@@ -6,7 +6,7 @@ BPN = "binutils"
 # Ignore how TARGET_ARCH is computed.
 TARGET_ARCH[vardepvalue] = "${TARGET_ARCH}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 INHIBIT_AUTOTOOLS_DEPS = "1"
 
 TOOLCHAIN = "gcc"
diff --git a/meta/recipes-devtools/clang/compiler-rt_git.bb b/meta/recipes-devtools/clang/compiler-rt_git.bb
index a265c2aa938..36e8c5f279e 100644
--- a/meta/recipes-devtools/clang/compiler-rt_git.bb
+++ b/meta/recipes-devtools/clang/compiler-rt_git.bb
@@ -21,7 +21,7 @@ LIC_FILES_CHKSUM = "\
     file://libunwind/LICENSE.TXT;md5=f66970035d12f196030658b11725e1a1 \
 "
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 DEPENDS:append:class-target = " virtual/cross-c++ ${MLPREFIX}clang-cross-${TARGET_ARCH} virtual/${MLPREFIX}libc libcxx-native compiler-rt-native"
 DEPENDS:append:class-nativesdk = " virtual/cross-c++ clang-native clang-crosssdk-${SDK_SYS}"
diff --git a/meta/recipes-devtools/clang/libcxx_git.bb b/meta/recipes-devtools/clang/libcxx_git.bb
index d7af23ddbcf..b66baae63de 100644
--- a/meta/recipes-devtools/clang/libcxx_git.bb
+++ b/meta/recipes-devtools/clang/libcxx_git.bb
@@ -22,7 +22,7 @@ DEPENDS:append:class-nativesdk = " virtual/cross-c++ clang-crosssdk-${SDK_SYS} n
 DEPENDS:append:class-native = " clang-native compiler-rt-native"
 DEPENDS:remove:class-native = "libcxx-native"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 LIC_FILES_CHKSUM = "file://libcxx/LICENSE.TXT;md5=55d89dd7eec8d3b4204b680e27da3953 \
                     file://libcxxabi/LICENSE.TXT;md5=7b9334635b542c56868400a46b272b1e \
diff --git a/meta/recipes-devtools/gcc/gcc-cross.inc b/meta/recipes-devtools/gcc/gcc-cross.inc
index 4692eedcbd7..a5270522fbf 100644
--- a/meta/recipes-devtools/gcc/gcc-cross.inc
+++ b/meta/recipes-devtools/gcc/gcc-cross.inc
@@ -1,6 +1,6 @@
 inherit cross
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 EXTRADEPENDS = ""
 DEPENDS = "virtual/cross-binutils ${EXTRADEPENDS} ${NATIVEDEPS}"
 python () {
diff --git a/meta/recipes-devtools/gcc/gcc-runtime.inc b/meta/recipes-devtools/gcc/gcc-runtime.inc
index 140f7e1a756..1d9bbf1734e 100644
--- a/meta/recipes-devtools/gcc/gcc-runtime.inc
+++ b/meta/recipes-devtools/gcc/gcc-runtime.inc
@@ -171,7 +171,7 @@ do_install:append:class-target () {
 	chown -R root:root ${D}
 }
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS = "virtual/cross-cc virtual/cross-c++ ${MLPREFIX}libgcc virtual/${MLPREFIX}libc"
 DEPENDS:class-nativesdk = "virtual/nativesdk-cross-cc virtual/nativesdk-cross-c++ ${MLPREFIX}libgcc virtual/${MLPREFIX}libc"
 PROVIDES = "virtual/${MLPREFIX}compilerlibs"
diff --git a/meta/recipes-devtools/gcc/gcc-sanitizers.inc b/meta/recipes-devtools/gcc/gcc-sanitizers.inc
index db89a733de0..54e61b540fb 100644
--- a/meta/recipes-devtools/gcc/gcc-sanitizers.inc
+++ b/meta/recipes-devtools/gcc/gcc-sanitizers.inc
@@ -50,7 +50,7 @@ do_install () {
     chown -R root:root ${D}
 }
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 ALLOW_EMPTY:${PN} = "1"
 DEPENDS = "virtual/crypt gcc-runtime virtual/cross-cc"
 
diff --git a/meta/recipes-devtools/gcc/libgcc-common.inc b/meta/recipes-devtools/gcc/libgcc-common.inc
index 65bcd24bc75..a1d9c78d643 100644
--- a/meta/recipes-devtools/gcc/libgcc-common.inc
+++ b/meta/recipes-devtools/gcc/libgcc-common.inc
@@ -2,7 +2,7 @@ BPN = "libgcc"
 
 require gcc-configure-common.inc
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 do_configure () {
 	install -d ${D}${base_libdir} ${D}${libdir}
diff --git a/meta/recipes-devtools/gcc/libgfortran.inc b/meta/recipes-devtools/gcc/libgfortran.inc
index 1726b40c6a4..0d24d2a371c 100644
--- a/meta/recipes-devtools/gcc/libgfortran.inc
+++ b/meta/recipes-devtools/gcc/libgfortran.inc
@@ -48,7 +48,7 @@ do_install () {
 }
 
 # avoid virtual/libc
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS = "virtual/cross-cc virtual/compilerlibs"
 
 BBCLASSEXTEND = "nativesdk"
diff --git a/meta/recipes-devtools/gnu-config/gnu-config_git.bb b/meta/recipes-devtools/gnu-config/gnu-config_git.bb
index 3f6a8695216..3b9027330e5 100644
--- a/meta/recipes-devtools/gnu-config/gnu-config_git.bb
+++ b/meta/recipes-devtools/gnu-config/gnu-config_git.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://config.guess;beginline=9;endline=29;md5=10922f9231863
 
 DEPENDS:class-native = "hostperl-runtime-native"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRCREV = "428664896cf9e92d264976a960c76660938dffce"
 PV = "20260629+git"
diff --git a/meta/recipes-devtools/qemu/qemuwrapper-cross_1.0.bb b/meta/recipes-devtools/qemu/qemuwrapper-cross_1.0.bb
index 752ff3198db..555686b6265 100644
--- a/meta/recipes-devtools/qemu/qemuwrapper-cross_1.0.bb
+++ b/meta/recipes-devtools/qemu/qemuwrapper-cross_1.0.bb
@@ -34,6 +34,6 @@ EOF
 
 SYSROOT_DIRS += "${bindir_crossscripts}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 BBCLASSEXTEND = "nativesdk"
diff --git a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-db.inc b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-db.inc
index 27b44f083fc..d34f95954b4 100644
--- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-db.inc
+++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-db.inc
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: MIT
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 EXCLUDE_FROM_WORLD = True
 RM_WORK_EXCLUDE += "${PN}"
 
diff --git a/meta/recipes-extended/shadow/shadow-securetty_4.6.bb b/meta/recipes-extended/shadow/shadow-securetty_4.6.bb
index e94e1caf220..465e35f8b12 100644
--- a/meta/recipes-extended/shadow/shadow-securetty_4.6.bb
+++ b/meta/recipes-extended/shadow/shadow-securetty_4.6.bb
@@ -3,7 +3,7 @@ SECTION = "base utils"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 SRC_URI = "file://securetty"
 
diff --git a/meta/recipes-kernel/kmod/depmodwrapper-cross_1.0.bb b/meta/recipes-kernel/kmod/depmodwrapper-cross_1.0.bb
index 5e70e01102f..de0b3eaf944 100644
--- a/meta/recipes-kernel/kmod/depmodwrapper-cross_1.0.bb
+++ b/meta/recipes-kernel/kmod/depmodwrapper-cross_1.0.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 
 S = "${UNPACKDIR}"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 # The kernel and the staging dir for it is machine specific
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
diff --git a/meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc b/meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc
index 0b8e7db0555..7c266fc825d 100644
--- a/meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc
+++ b/meta/recipes-kernel/linux-libc-headers/linux-libc-headers.inc
@@ -110,5 +110,5 @@ BBCLASSEXTEND = "nativesdk"
 DEV_PKG_DEPENDENCY = ""
 RRECOMMENDS:${PN}-dbg = "${PN}-dev (= ${EXTENDPKGV})"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS += "unifdef-native bison-native rsync-native"
diff --git a/meta/recipes-kernel/linux/linux-dummy.bb b/meta/recipes-kernel/linux/linux-dummy.bb
index c45352aab23..025deafab18 100644
--- a/meta/recipes-kernel/linux/linux-dummy.bb
+++ b/meta/recipes-kernel/linux/linux-dummy.bb
@@ -25,7 +25,7 @@ DESCRIPTION:kernel-vmlinux = "Kernel vmlinux meta package"
 
 SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = "1"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 COMPATIBLE_HOST = ".*-linux"
 
diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
index 98c72a72c60..d6158af5460 100644
--- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
+++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
@@ -17,7 +17,7 @@ DEV_PKG_DEPENDENCY = ""
 DEPENDS += "bc-native bison-native"
 DEPENDS += "gmp-native"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 DEPENDS += "virtual/cross-cc virtual/cross-binutils"
 
 EXTRA_OEMAKE = ' ARCH="${@oe.kernel.map_kernel_arch(d)}"'
diff --git a/meta/recipes-multimedia/gstreamer/gst-devtools_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gst-devtools_1.28.9.bb
index 515afed6bed..abb499440be 100644
--- a/meta/recipes-multimedia/gstreamer/gst-devtools_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gst-devtools_1.28.9.bb
@@ -26,7 +26,7 @@ def gettext_oemeson(d):
     if d.getVar('USE_NLS') == 'no':
         return '-Dnls=disabled'
     # Remove the NLS bits if USE_NLS is no or INHIBIT_DEFAULT_DEPS is set
-    if d.getVar('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
+    if d.getBool('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
         return '-Dnls=disabled'
     return '-Dnls=enabled'
 
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-common.inc b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-common.inc
index 54dd92873f0..7cd8e531e59 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-common.inc
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-common.inc
@@ -30,7 +30,7 @@ def gettext_oemeson(d):
     if d.getVar('USE_NLS') == 'no':
         return '-Dnls=disabled'
     # Remove the NLS bits if USE_NLS is no or INHIBIT_DEFAULT_DEPS is set
-    if d.getVar('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
+    if d.getBool('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
         return '-Dnls=disabled'
     return '-Dnls=enabled'
 
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
index 0bff1e17ad8..3f66201be35 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0_1.28.9.bb
@@ -45,7 +45,7 @@ def gettext_oemeson(d):
     if d.getVar('USE_NLS') == 'no':
         return '-Dnls=disabled'
     # Remove the NLS bits if USE_NLS is no or INHIBIT_DEFAULT_DEPS is set
-    if d.getVar('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
+    if d.getBool('INHIBIT_DEFAULT_DEPS') and not oe.utils.inherits(d, 'cross-canadian'):
         return '-Dnls=disabled'
     return '-Dnls=enabled'
 
diff --git a/scripts/lib/scriptutils.py b/scripts/lib/scriptutils.py
index dc3ef98f175..c392b70801d 100644
--- a/scripts/lib/scriptutils.py
+++ b/scripts/lib/scriptutils.py
@@ -176,7 +176,7 @@ def fetch_url(tinfoil, srcuri, srcrev, destdir, logger, preserve_tmp=False, mirr
                 # We don't want to have to specify LIC_FILES_CHKSUM
                 f.write('LICENSE = "LicenseRef-RecipetoolTransient"\n')
                 # We don't need the cross-compiler
-                f.write('INHIBIT_DEFAULT_DEPS = "1"\n')
+                f.write('INHIBIT_DEFAULT_DEPS = True\n')
                 # We don't have the checksums yet so we can't require them
                 f.write('BB_STRICT_CHECKSUM = "ignore"\n')
                 f.write('SRC_URI = "%s"\n' % srcuri)
