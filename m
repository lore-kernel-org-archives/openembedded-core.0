Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98963.1797337930587108537
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:32:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=K5zow4oe;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so539595f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337929; x=1797942729; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyaRVDsKMlx5eqPLBwODUTN+Yjfp8STWSYPwLrpEX4I=;
        b=K5zow4oeh0YOz4PvC/o/0MLUJlkRB9MEfI1T7tuZ3YKfEWfIoH5VOm8AdGCW9yq4zB
         bA5IQnIAvg/66z24ZCPJzwo4exO0wRwiL/5h+Pzw63U/CguatQKHawm42OuVVZRfMzp8
         vnbTPpPlJNTpqU53nRRUMcJHHz5s1iMxfqkVg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337929; x=1797942729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YyaRVDsKMlx5eqPLBwODUTN+Yjfp8STWSYPwLrpEX4I=;
        b=lUt0OcpK2GHCh1JB4XRugNaz3V+8lHZqihSajoTRPjBeAdQXexeKF+RHeRTq1/zLkd
         pWecfiUbNTUloHChdNj6zJd+xFbI/YaADxUDbAZO6HJLUa6fc0wT8rDoS8Fwr+QmcsSK
         ac1GWxzyeuSaWo9dONknx0bLMlCyqIDBzzgMkK2G/Nvgz7oMi29hT5mysfI3GCT7/wFk
         e5qfXdrFzmiXIvZ0BZpF84pzTEBVTgQWI5AWF2YOTB+ZzEZnmwKe16o6psTonqIMFKD8
         SThjq+AuLnA5LGvEGEhOPzDxCEMdqW56CsgL4vWa8nWlwNnINWVXfpNyBUG/WG6viOqk
         BB6g==
X-Gm-Message-State: AB4q+uFJZdRs1DjZOjQkg/dNg6CVxrn6XexKfK/XC2quwbWJChSzo/Lg
	drw6z0cmlQwX4tA5JeRTukbcWxRSeSjhOhrMS1AqXAWFNT1mS9affGWwSWeieXj9BYKfA5liG5a
	UATBQbXE=
X-Gm-Gg: AZFdTZf8aeLvbtmYczl9o3gDLGsgUW+f1CbBEte0jJQL59XDKNyC/IzwW251Siz/tDS
	+uw+Ha5pjdgLQ4tf57diguXqK641Q07N3X6daLGBJLLq+4RFzNQsyXSSpgcLKl0yh8iFVlDubnJ
	6EnFNh3WaQWkbJgxoP7ZJteM8jyelJlB/ovG9EBamd+hr6wYZykKlRoIZ3Me8h79FiaU4RKhB6h
	TR6s6B4Nk6QurNQIxA0+Ds8shAP/fkE+e7i6nFrE6ClWvCzw/RlIltzmkRkYmOXqXS/CcDFkGT0
	g/VRP4Fo5P5sveuICR+faqsPmYiY8+LAn9QA/h1bkyHZo4AT68C43w++ois1/a03cQAwhjG+o2F
	votjNUqsyfHuhh8COgHT/uW3Qm5IFeFGAIrwZgGxab0Zv29bcxb6ZZ2nFHSWPwWM0KtODuna1fH
	Pg4kyT47lqU90APu1OW35eAP1TG5E6dqYOZSmy2WKz4cDP/itHS4LMj2d45WqHQ6oROMsdcjocX
	MyhD6K4dXuXPvEbeMm3kmEktafoUknouI5x9PQCcdL8Wd+lad25tiE2H0FudPBH0vkIpclKSsj0
	XH84CQXoKdz9s0mtcbUQ8+LqczGHRGLXLN+RSirh/wCxbJ3yWbTPEOXz
X-Received: by 2002:a05:6000:2882:b0:4e0:f861:2ac0 with SMTP id ffacd0b85a97d-4e924c4fd6fmr3803088f8f.41.1797337928229;
        Tue, 15 Dec 2026 04:32:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm3364849f8f.13.2026.12.15.04.32.07
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:07 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/7] recipes: Use a boolean for EXCLUDE_FROM_WORLD
Date: Tue, 15 Dec 2026 12:32:00 +0000
Message-ID: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:32:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252887
Content-Type: text/plain; charset="utf-8"

BitBake is converting to make this a boolean, update all the usages to match.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb    | 2 +-
 meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb       | 2 +-
 meta-selftest/recipes-extended/sysdig/sysdig-selftest_0.28.0.bb | 2 +-
 meta-selftest/recipes-test/aspell/aspell_0.0.0.1.bb             | 2 +-
 meta-selftest/recipes-test/bbclasses/systemd-and-sysvinit.bb    | 2 +-
 meta-selftest/recipes-test/bbclasses/systemd-only.bb            | 2 +-
 meta-selftest/recipes-test/delay/delay.bb                       | 2 +-
 meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb   | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-ignored.bb      | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb   | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-localonly.bb    | 2 +-
 .../recipes-test/devtool/devtool-test-long-filename.bb          | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb     | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb   | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-subdir.bb       | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb         | 2 +-
 meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb         | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb         | 2 +-
 meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb | 2 +-
 meta-selftest/recipes-test/emptytest/emptytest.bb               | 2 +-
 meta-selftest/recipes-test/error/error.bb                       | 2 +-
 meta-selftest/recipes-test/govendor/go-vendor-src-uri_1.0.bb    | 2 +-
 meta-selftest/recipes-test/govendor/govendor-real-test_1.0.bb   | 2 +-
 .../recipes-test/license/incompatible-license-alias.bb          | 2 +-
 meta-selftest/recipes-test/license/incompatible-license.bb      | 2 +-
 meta-selftest/recipes-test/license/incompatible-licenses.bb     | 2 +-
 .../recipes-test/license/incompatible-nonspdx-license.bb        | 2 +-
 meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb     | 2 +-
 .../recipes-test/packagenameconflict/packagenameconflict.bb     | 2 +-
 meta-selftest/recipes-test/poison/poison.bb                     | 2 +-
 .../recipes-test/recipetool/selftest-recipetool-appendfile.bb   | 2 +-
 meta-selftest/recipes-test/selftest-users/acreategroup.bb       | 2 +-
 meta-selftest/recipes-test/selftest-users/bcreategroup.bb       | 2 +-
 meta-selftest/recipes-test/selftest-users/ccreategroup.bb       | 2 +-
 meta-selftest/recipes-test/selftest-users/dcreategroup.bb       | 2 +-
 meta-selftest/recipes-test/selftest-users/usegroup-deponly.bb   | 2 +-
 meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb  | 2 +-
 meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb  | 2 +-
 .../recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb       | 2 +-
 .../recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb         | 2 +-
 .../recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb         | 2 +-
 meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb     | 2 +-
 .../recipes-test/wrapper/cmdline-shebang-wrapper-test.bb        | 2 +-
 meta-skeleton/recipes-skeleton/useradd/useradd-example.bb       | 2 +-
 meta/classes-recipe/cross-canadian.bbclass                      | 2 +-
 meta/classes-recipe/cross.bbclass                               | 2 +-
 meta/classes-recipe/image.bbclass                               | 2 +-
 meta/classes-recipe/kernel-fit-image.bbclass                    | 2 +-
 meta/classes-recipe/native.bbclass                              | 2 +-
 meta/classes-recipe/nativesdk.bbclass                           | 2 +-
 meta/classes-recipe/populate_sdk_base.bbclass                   | 2 +-
 meta/recipes-core/glibc/glibc-tests.inc                         | 2 +-
 meta/recipes-core/images/core-image-ptest-all.bb                | 2 +-
 meta/recipes-core/libxcrypt/libxcrypt-compat_4.5.2.bb           | 2 +-
 meta/recipes-core/meta/build-sysroots.bb                        | 2 +-
 meta/recipes-core/meta/buildtools-tarball.bb                    | 2 +-
 meta/recipes-core/meta/meta-environment.bb                      | 2 +-
 meta/recipes-core/meta/meta-world-recipe-sbom.bb                | 2 +-
 meta/recipes-core/meta/package-index.bb                         | 2 +-
 meta/recipes-core/meta/signing-keys.bb                          | 2 +-
 meta/recipes-core/meta/testexport-tarball.bb                    | 2 +-
 meta/recipes-core/meta/uninative-tarball.bb                     | 2 +-
 meta/recipes-devtools/clang/llvm-project-source.bb              | 2 +-
 meta/recipes-devtools/gcc/gcc-source_16.2.bb                    | 2 +-
 meta/recipes-devtools/rust/rust-source_1.100.1.bb               | 2 +-
 .../sbom-cve-check/sbom-cve-check-update-db.inc                 | 2 +-
 67 files changed, 67 insertions(+), 67 deletions(-)

diff --git a/meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb b/meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb
index 82019e22247..84db285e705 100644
--- a/meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb
+++ b/meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb
@@ -72,4 +72,4 @@ BBCLASSEXTEND = "native nativesdk"
 # git/.compr.c.dep:47: *** missing separator.  Stop.
 PARALLEL_MAKE = ""
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb b/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
index f6555a31dd2..2bb47071918 100644
--- a/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
+++ b/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
@@ -17,6 +17,6 @@ S = "${UNPACKDIR}/rust"
 inherit cargo cargo-update-recipe-crates ptest-cargo
 
 # Remove this when the recipe is reproducible
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 require ${BPN}-crates.inc
diff --git a/meta-selftest/recipes-extended/sysdig/sysdig-selftest_0.28.0.bb b/meta-selftest/recipes-extended/sysdig/sysdig-selftest_0.28.0.bb
index d30668826ef..f83d5d191f7 100644
--- a/meta-selftest/recipes-extended/sysdig/sysdig-selftest_0.28.0.bb
+++ b/meta-selftest/recipes-extended/sysdig/sysdig-selftest_0.28.0.bb
@@ -61,4 +61,4 @@ COMPATIBLE_HOST:riscv32 = "null"
 COMPATIBLE_HOST:powerpc = "null"
 COMPATIBLE_HOST:powerpc64le = "null"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/aspell/aspell_0.0.0.1.bb b/meta-selftest/recipes-test/aspell/aspell_0.0.0.1.bb
index 9b7e10f6bdb..54ead365717 100644
--- a/meta-selftest/recipes-test/aspell/aspell_0.0.0.1.bb
+++ b/meta-selftest/recipes-test/aspell/aspell_0.0.0.1.bb
@@ -13,7 +13,7 @@ SRC_URI = "${GNU_MIRROR}/aspell/aspell-${PV}.tar.gz"
 SRC_URI[md5sum] = "e66a9c9af6a60dc46134fdacf6ce97d7"
 SRC_URI[sha256sum] = "f52583a83a63633701c5f71db3dc40aab87b7f76b29723aeb27941eff42df6e1"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 PACKAGECONFIG ??= ""
 PACKAGECONFIG[curses] = "--enable-curses,--disable-curses,ncurses"
diff --git a/meta-selftest/recipes-test/bbclasses/systemd-and-sysvinit.bb b/meta-selftest/recipes-test/bbclasses/systemd-and-sysvinit.bb
index 94f9a7a7701..4f03580014d 100644
--- a/meta-selftest/recipes-test/bbclasses/systemd-and-sysvinit.bb
+++ b/meta-selftest/recipes-test/bbclasses/systemd-and-sysvinit.bb
@@ -14,4 +14,4 @@ INITSCRIPT_NAME = "${BPN}"
 
 SYSTEMD_SERVICE:${PN} = "${BPN}.service"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/bbclasses/systemd-only.bb b/meta-selftest/recipes-test/bbclasses/systemd-only.bb
index 6968247b08f..86a3f209369 100644
--- a/meta-selftest/recipes-test/bbclasses/systemd-only.bb
+++ b/meta-selftest/recipes-test/bbclasses/systemd-only.bb
@@ -9,4 +9,4 @@ do_install() {
 
 SYSTEMD_SERVICE:${PN} = "${BPN}.service"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/delay/delay.bb b/meta-selftest/recipes-test/delay/delay.bb
index 3164303df11..e649fdd0fed 100644
--- a/meta-selftest/recipes-test/delay/delay.bb
+++ b/meta-selftest/recipes-test/delay/delay.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "Contains a delay task to be used to for testing."
 LICENSE = "MIT"
 
 INHIBIT_DEFAULT_DEPS = "1"
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 do_delay() {
 	sleep 5
diff --git a/meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb b/meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb
index 467df669dfc..ed3d2227e33 100644
--- a/meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-patch-overrides.bb
@@ -2,7 +2,7 @@ SUMMARY = "devtool test for overrides and patches"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 INHIBIT_DEFAULT_DEPS = "1"
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 SRC_URI = "file://source;subdir=${BP}"
 SRC_URI:append:qemuarm = " file://arm.patch;striplevel=0"
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-ignored.bb b/meta-selftest/recipes-test/devtool/devtool-test-ignored.bb
index 6ea4fa71fb6..18d533d4f3e 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-ignored.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-ignored.bb
@@ -7,4 +7,4 @@ SRC_URI = "file://${BPN}.tar.gz \
 
 S = "${UNPACKDIR}/${BPN}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb b/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
index 6fdd2a4c78a..d8b983d093f 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
@@ -14,5 +14,5 @@ SRC_URI[sha256sum] = "26d3986d2bea109d5dc0e4f8c4822a459276cf021125e8c9f23c3cca5d
 
 S = "${UNPACKDIR}/syslinux-${PV}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 BBCLASSEXTEND = "native"
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-localonly.bb b/meta-selftest/recipes-test/devtool/devtool-test-localonly.bb
index aad3a62f1f2..4769d9af08d 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-localonly.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-localonly.bb
@@ -9,5 +9,5 @@ SRC_URI:append:class-native = " file://file3"
 
 S = "${UNPACKDIR}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 BBCLASSEXTEND = "native"
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-long-filename.bb b/meta-selftest/recipes-test/devtool/devtool-test-long-filename.bb
index ce0a4684039..ffb7429b0d0 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-long-filename.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-long-filename.bb
@@ -7,4 +7,4 @@ SRC_URI = "file://${BPN}.tar.gz \
 
 S = "${UNPACKDIR}/${BPN}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb b/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
index 27af67e509f..cc06ed2c1ff 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
@@ -15,4 +15,4 @@ SRC_URI[sha256sum] = "67c2fc94a7ecedbaae0d1837e82e93d1d98f4a6d759828860e552119af
 
 inherit autotools pkgconfig
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb b/meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb
index fbfb456bf99..39893bcb2aa 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-reset-re++.bb
@@ -6,4 +6,4 @@ SRC_URI = "file://file1"
 
 S = "${UNPACKDIR}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-subdir.bb b/meta-selftest/recipes-test/devtool/devtool-test-subdir.bb
index 0351a1e3bbb..503af1ccde9 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-subdir.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-subdir.bb
@@ -7,4 +7,4 @@ SRC_URI = "file://devtool-test-subdir.tar.gz \
 
 S = "${UNPACKDIR}/${BPN}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb
index 3cef4d4143e..cd2d7b4a162 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb
@@ -16,7 +16,7 @@ PR = "r5"
 
 S = "${UNPACKDIR}/pv-${PV}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit autotools
 
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb
index fdc85243787..75faf8049aa 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb
@@ -15,6 +15,6 @@ SRC_URI = "git://git.yoctoproject.org/dbus-wait;branch=master;protocol=https"
 UPSTREAM_CHECK_COMMITS = "1"
 RECIPE_NO_UPDATE_REASON = "This recipe is used to test devtool upgrade feature"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit autotools pkgconfig
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb
index 33fa7b89b3b..4cca72b5c95 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb
@@ -10,7 +10,7 @@ SRC_URI[md5sum] = "9365d86bd884222b4bf1039b5a9ed1bd"
 
 S = "${UNPACKDIR}/pv-${PV}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit autotools
 
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb
index 9e90f1f87e1..513c8e58eaa 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb
@@ -16,7 +16,7 @@ PR = "r5"
 
 S = "${UNPACKDIR}/pv-${PV}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit autotools
 
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
index f2a1358c8aa..fad29c3f9d1 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
@@ -14,7 +14,7 @@ SRC_URI = "gitsm://git.yoctoproject.org/git-submodule-test;branch=master;protoco
 UPSTREAM_CHECK_COMMITS = "1"
 RECIPE_NO_UPDATE_REASON = "This recipe is used to test devtool upgrade feature"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 do_test_git_as_user() {
     cd ${S}
diff --git a/meta-selftest/recipes-test/emptytest/emptytest.bb b/meta-selftest/recipes-test/emptytest/emptytest.bb
index 905c6694f31..c16413944c4 100644
--- a/meta-selftest/recipes-test/emptytest/emptytest.bb
+++ b/meta-selftest/recipes-test/emptytest/emptytest.bb
@@ -4,4 +4,4 @@ include test_recipe.inc
 # is successful since test_recipe.inc has not yet been modified.
 LICENSE = ""
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/error/error.bb b/meta-selftest/recipes-test/error/error.bb
index 65d00a46d99..5cb40d55583 100644
--- a/meta-selftest/recipes-test/error/error.bb
+++ b/meta-selftest/recipes-test/error/error.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "This generates a compile time error to be used to for testing."
 LICENSE = "MIT"
 
 INHIBIT_DEFAULT_DEPS = "1"
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 do_compile() {
         bbfatal "Failing as expected.";
diff --git a/meta-selftest/recipes-test/govendor/go-vendor-src-uri_1.0.bb b/meta-selftest/recipes-test/govendor/go-vendor-src-uri_1.0.bb
index 481aca71ea1..e8411bae20d 100644
--- a/meta-selftest/recipes-test/govendor/go-vendor-src-uri_1.0.bb
+++ b/meta-selftest/recipes-test/govendor/go-vendor-src-uri_1.0.bb
@@ -4,7 +4,7 @@ LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda
 
 # Parsed via tinfoil for its GO_SRC_URI_* variables only; never actually built
 # (it has no real SRC_URI, so do_go_vendor would fail).
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit go-vendor
 
diff --git a/meta-selftest/recipes-test/govendor/govendor-real-test_1.0.bb b/meta-selftest/recipes-test/govendor/govendor-real-test_1.0.bb
index 8086922e10b..290b8b61ce3 100644
--- a/meta-selftest/recipes-test/govendor/govendor-real-test_1.0.bb
+++ b/meta-selftest/recipes-test/govendor/govendor-real-test_1.0.bb
@@ -4,7 +4,7 @@ LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=4e3933dd47afbf115e484d11
 
 # Only meant to be built directly by GoVendorTaskTests (bitbake('%s -c go_vendor')),
 # not as part of a general world build.
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 # Native variant lets GoVendorTaskTests.test_do_compile_succeeds exercise the
 # real go toolchain without requiring a full target Go cross-toolchain.
diff --git a/meta-selftest/recipes-test/license/incompatible-license-alias.bb b/meta-selftest/recipes-test/license/incompatible-license-alias.bb
index 45ebbb7407a..ea605d41586 100644
--- a/meta-selftest/recipes-test/license/incompatible-license-alias.bb
+++ b/meta-selftest/recipes-test/license/incompatible-license-alias.bb
@@ -2,4 +2,4 @@ SUMMARY = "Recipe with an alias of an SPDX license"
 DESCRIPTION = "Is licensed with an alias of an SPDX license to be used for testing"
 LICENSE = "GPL-3.0-only"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/license/incompatible-license.bb b/meta-selftest/recipes-test/license/incompatible-license.bb
index 6fdc58fd300..255ef2edc08 100644
--- a/meta-selftest/recipes-test/license/incompatible-license.bb
+++ b/meta-selftest/recipes-test/license/incompatible-license.bb
@@ -2,4 +2,4 @@ SUMMARY = "Recipe with an SPDX license"
 DESCRIPTION = "Is licensed with an SPDX license to be used for testing"
 LICENSE = "GPL-3.0-only"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/license/incompatible-licenses.bb b/meta-selftest/recipes-test/license/incompatible-licenses.bb
index 2e73ac64074..fdd7fdf6741 100644
--- a/meta-selftest/recipes-test/license/incompatible-licenses.bb
+++ b/meta-selftest/recipes-test/license/incompatible-licenses.bb
@@ -2,4 +2,4 @@ SUMMARY = "Recipe with multiple SPDX licenses"
 DESCRIPTION = "Is licensed with multiple SPDX licenses to be used for testing"
 LICENSE = "GPL-2.0-only AND GPL-3.0-only AND LGPL-3.0-only"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/license/incompatible-nonspdx-license.bb b/meta-selftest/recipes-test/license/incompatible-nonspdx-license.bb
index 4c9c3bb3082..1a2af2d73ea 100644
--- a/meta-selftest/recipes-test/license/incompatible-nonspdx-license.bb
+++ b/meta-selftest/recipes-test/license/incompatible-nonspdx-license.bb
@@ -3,4 +3,4 @@ DESCRIPTION = "Is licensed with a non-SPDX license to be used for testing"
 LICENSE = "LicenseRef-FooLicense"
 NO_GENERIC_LICENSE[FooLicense] = "LICENSE"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb b/meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb
index 3b59e376197..07e01901b67 100644
--- a/meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb
+++ b/meta-selftest/recipes-test/overlayfs-user/overlayfs-user.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "Contains an overlayfs configuration"
 LICENSE = "MIT"
 
 INHIBIT_DEFAULT_DEPS = "1"
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit_defer ${@bb.utils.contains("DISTRO_FEATURES", "overlayfs", "overlayfs", "", d)}
 include test_recipe.inc
diff --git a/meta-selftest/recipes-test/packagenameconflict/packagenameconflict.bb b/meta-selftest/recipes-test/packagenameconflict/packagenameconflict.bb
index 5d19a4dd257..f2ff16dd3ae 100644
--- a/meta-selftest/recipes-test/packagenameconflict/packagenameconflict.bb
+++ b/meta-selftest/recipes-test/packagenameconflict/packagenameconflict.bb
@@ -7,4 +7,4 @@ PACKAGES += "${PN}-renametest"
 # ... and try to rename the ${PN}-dev to the new ${PN}-renametest (conflict)
 PKG:${PN}-dev = "${PN}-renametest"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/poison/poison.bb b/meta-selftest/recipes-test/poison/poison.bb
index 771113acf32..35b6fb7bc36 100644
--- a/meta-selftest/recipes-test/poison/poison.bb
+++ b/meta-selftest/recipes-test/poison/poison.bb
@@ -29,4 +29,4 @@ python do_compile() {
             bb.error(f"{name} is not poisoned. Exit status {proc.returncode}, output: {proc.stdout} {proc.stderr}")
 }
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/recipetool/selftest-recipetool-appendfile.bb b/meta-selftest/recipes-test/recipetool/selftest-recipetool-appendfile.bb
index 7698413d4d9..b752970cbf4 100644
--- a/meta-selftest/recipes-test/recipetool/selftest-recipetool-appendfile.bb
+++ b/meta-selftest/recipes-test/recipetool/selftest-recipetool-appendfile.bb
@@ -14,7 +14,7 @@ SRC_URI = "file://installscript.sh \
            file://selftest-replaceme-inst-todir-globfile \
            file://selftest-replaceme-inst-func"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 install_extrafunc() {
 	install -m 0644 ${UNPACKDIR}/selftest-replaceme-inst-func ${D}${datadir}/selftest-replaceme-inst-func
diff --git a/meta-selftest/recipes-test/selftest-users/acreategroup.bb b/meta-selftest/recipes-test/selftest-users/acreategroup.bb
index 07771ecf409..26f4dcceb05 100644
--- a/meta-selftest/recipes-test/selftest-users/acreategroup.bb
+++ b/meta-selftest/recipes-test/selftest-users/acreategroup.bb
@@ -5,7 +5,7 @@ LICENSE = "MIT"
 
 S = "${UNPACKDIR}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit useradd allarch
 
diff --git a/meta-selftest/recipes-test/selftest-users/bcreategroup.bb b/meta-selftest/recipes-test/selftest-users/bcreategroup.bb
index 0071fcc331c..ee5d1de591c 100644
--- a/meta-selftest/recipes-test/selftest-users/bcreategroup.bb
+++ b/meta-selftest/recipes-test/selftest-users/bcreategroup.bb
@@ -9,7 +9,7 @@ USERADD_DEPENDS = "acreategroup ccreategroup"
 
 S = "${UNPACKDIR}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit useradd allarch
 
diff --git a/meta-selftest/recipes-test/selftest-users/ccreategroup.bb b/meta-selftest/recipes-test/selftest-users/ccreategroup.bb
index 16859166302..67aff2705f2 100644
--- a/meta-selftest/recipes-test/selftest-users/ccreategroup.bb
+++ b/meta-selftest/recipes-test/selftest-users/ccreategroup.bb
@@ -7,7 +7,7 @@ USERADD_DEPENDS = "acreategroup"
 
 S = "${UNPACKDIR}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit useradd allarch
 
diff --git a/meta-selftest/recipes-test/selftest-users/dcreategroup.bb b/meta-selftest/recipes-test/selftest-users/dcreategroup.bb
index eba91fe63dc..4b01ee076dd 100644
--- a/meta-selftest/recipes-test/selftest-users/dcreategroup.bb
+++ b/meta-selftest/recipes-test/selftest-users/dcreategroup.bb
@@ -7,7 +7,7 @@ USERADD_DEPENDS = "bcreategroup"
 
 S = "${UNPACKDIR}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit useradd allarch
 
diff --git a/meta-selftest/recipes-test/selftest-users/usegroup-deponly.bb b/meta-selftest/recipes-test/selftest-users/usegroup-deponly.bb
index 22288abb616..e6ee19839e8 100644
--- a/meta-selftest/recipes-test/selftest-users/usegroup-deponly.bb
+++ b/meta-selftest/recipes-test/selftest-users/usegroup-deponly.bb
@@ -7,7 +7,7 @@ LICENSE = "MIT"
 # but does NOT create users or groups itself.
 USERADD_DEPENDS = "creategroup1"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit useradd allarch
 
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
index 76ea0e895de..e6a8c7e3dbf 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 INHIBIT_DEFAULT_DEPS = "1"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 # remove-libtool.bbclass is inherited by default and removes all
 # .la files which for this test we specifically do not want.
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb
index ee1c99a97e6..c1c35ab683e 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-pc-test_1.0.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 INHIBIT_DEFAULT_DEPS = "1"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 do_install() {
     install -d ${D}${libdir}/test/
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb
index 3926bd9bf2d..07c7bafd7a9 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-shebang-test_1.0.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 INHIBIT_DEFAULT_DEPS = "1"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 do_install() {
     install -d ${D}${bindir}
     echo '#!4Shfcy9Ej8gPKDGNkyhmtxrwPinmpZQ1pCS3snbdqlNx7YfmTpHkeJakCMaDnQXx4c4TmtyJpGBn5F7IO1FShYG9EwtALDOsRKEDOJKRj2L7hW92wZTzlqx4mMqREqNa7Hrwql4DYVv8vmEMhIwvtHO3UaVpgvLY9Y3HhfopUVUMZJi5Xs9KKkRisrM0HBePG67tbeWL9ZstNuPKH1ikyeNB7PprwLrsjZ6EngCrhFTfYzRSuXhdrQQBBsLZBRDsy5QE' > ${D}${bindir}/max-shebang
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb
index 9e5c72e5b14..94800e58a05 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch1_1.0.bb
@@ -12,4 +12,4 @@ do_install() {
 	echo "# test ${TESTSTRING}" > ${D}${includedir}/sysroot-test.h
 }
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb
index d84b8c6282e..79804cc191e 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-test-arch2_1.0.bb
@@ -12,4 +12,4 @@ do_install() {
 	echo "# test ${TESTSTRING}" > ${D}${includedir}/sysroot-test.h
 }
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb
index dc265dbe359..890b80c065f 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-test_1.0.bb
@@ -4,4 +4,4 @@ LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda
 INHIBIT_DEFAULT_DEPS = "1"
 DEPENDS = "virtual/sysroot-test"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/wrapper/cmdline-shebang-wrapper-test.bb b/meta-selftest/recipes-test/wrapper/cmdline-shebang-wrapper-test.bb
index c91d00c8d93..0998b011e13 100644
--- a/meta-selftest/recipes-test/wrapper/cmdline-shebang-wrapper-test.bb
+++ b/meta-selftest/recipes-test/wrapper/cmdline-shebang-wrapper-test.bb
@@ -5,7 +5,7 @@ INHIBIT_DEFAULT_DEPS = "1"
 
 SRC_URI += "file://test.awk"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 do_install() {
     install -d ${D}${bindir}
     # was not able to make ownership preservation check
diff --git a/meta-skeleton/recipes-skeleton/useradd/useradd-example.bb b/meta-skeleton/recipes-skeleton/useradd/useradd-example.bb
index 5783d9e2452..bddfcf6f716 100644
--- a/meta-skeleton/recipes-skeleton/useradd/useradd-example.bb
+++ b/meta-skeleton/recipes-skeleton/useradd/useradd-example.bb
@@ -13,7 +13,7 @@ S = "${UNPACKDIR}"
 
 PACKAGES =+ "${PN}-user3"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit useradd
 
diff --git a/meta/classes-recipe/cross-canadian.bbclass b/meta/classes-recipe/cross-canadian.bbclass
index 4d0b1785b78..30b790067c1 100644
--- a/meta/classes-recipe/cross-canadian.bbclass
+++ b/meta/classes-recipe/cross-canadian.bbclass
@@ -11,7 +11,7 @@
 
 # SDK packages are built either explicitly by the user,
 # or indirectly via dependency.  No need to be in 'world'.
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 NATIVESDKLIBC ?= "libc-glibc"
 LIBCOVERRIDE = ":${NATIVESDKLIBC}"
 CLASSOVERRIDE = "class-cross-canadian"
diff --git a/meta/classes-recipe/cross.bbclass b/meta/classes-recipe/cross.bbclass
index 6e8f517e610..1cd6053fafd 100644
--- a/meta/classes-recipe/cross.bbclass
+++ b/meta/classes-recipe/cross.bbclass
@@ -8,7 +8,7 @@ inherit relocatable
 
 # Cross packages are built indirectly via dependency,
 # no need for them to be a direct target of 'world'
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 CLASSOVERRIDE = "class-cross"
 PACKAGES = ""
diff --git a/meta/classes-recipe/image.bbclass b/meta/classes-recipe/image.bbclass
index 3834b61e381..bfd5787a44c 100644
--- a/meta/classes-recipe/image.bbclass
+++ b/meta/classes-recipe/image.bbclass
@@ -94,7 +94,7 @@ IMAGE_OUTPUT_MANIFEST_DIR = "${WORKDIR}/deploy-image-output-manifest"
 IMAGE_OUTPUT_MANIFEST = "${IMAGE_OUTPUT_MANIFEST_DIR}/manifest.json"
 
 # Images are generally built explicitly, do not need to be part of world.
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 USE_DEVFS ?= "1"
 USE_DEPMOD ?= "1"
diff --git a/meta/classes-recipe/kernel-fit-image.bbclass b/meta/classes-recipe/kernel-fit-image.bbclass
index df43d6d0646..365d2af42eb 100644
--- a/meta/classes-recipe/kernel-fit-image.bbclass
+++ b/meta/classes-recipe/kernel-fit-image.bbclass
@@ -8,7 +8,7 @@ S = "${UNPACKDIR}"
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
 # This bbclass requires KERNEL_CLASSES += "kernel-fit-extra-artifacts"
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 DEPENDS += "\
     u-boot-tools-native dtc-native \
diff --git a/meta/classes-recipe/native.bbclass b/meta/classes-recipe/native.bbclass
index b37ca15b711..38d303ed2e2 100644
--- a/meta/classes-recipe/native.bbclass
+++ b/meta/classes-recipe/native.bbclass
@@ -9,7 +9,7 @@ inherit relocatable
 
 # Native packages are built indirectly via dependency,
 # no need for them to be a direct target of 'world'
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 PACKAGE_ARCH = "${BUILD_ARCH}"
 
diff --git a/meta/classes-recipe/nativesdk.bbclass b/meta/classes-recipe/nativesdk.bbclass
index 68c492f8cbc..30bb7c00524 100644
--- a/meta/classes-recipe/nativesdk.bbclass
+++ b/meta/classes-recipe/nativesdk.bbclass
@@ -6,7 +6,7 @@
 
 # SDK packages are built either explicitly by the user,
 # or indirectly via dependency.  No need to be in 'world'.
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 STAGING_BINDIR_TOOLCHAIN = "${STAGING_DIR_NATIVE}${bindir_native}/${SDK_ARCH}${SDK_VENDOR}-${SDK_OS}"
 
diff --git a/meta/classes-recipe/populate_sdk_base.bbclass b/meta/classes-recipe/populate_sdk_base.bbclass
index 29e5054cab2..e645fec424d 100644
--- a/meta/classes-recipe/populate_sdk_base.bbclass
+++ b/meta/classes-recipe/populate_sdk_base.bbclass
@@ -124,7 +124,7 @@ REAL_MULTIMACH_TARGET_SYS = "${TUNE_PKGARCH}${TARGET_VENDOR}-${TARGET_OS}"
 
 PID = "${@os.getpid()}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 SDK_PACKAGING_FUNC ?= "create_shar"
 SDK_PRE_INSTALL_COMMAND ?= ""
diff --git a/meta/recipes-core/glibc/glibc-tests.inc b/meta/recipes-core/glibc/glibc-tests.inc
index a8fe160a541..a12b5fbe763 100644
--- a/meta/recipes-core/glibc/glibc-tests.inc
+++ b/meta/recipes-core/glibc/glibc-tests.inc
@@ -1,4 +1,4 @@
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 # handle PN differences
 FILESEXTRAPATHS:prepend := "${THISDIR}/glibc:"
diff --git a/meta/recipes-core/images/core-image-ptest-all.bb b/meta/recipes-core/images/core-image-ptest-all.bb
index 2c14c19d2ec..06de8668a76 100644
--- a/meta/recipes-core/images/core-image-ptest-all.bb
+++ b/meta/recipes-core/images/core-image-ptest-all.bb
@@ -17,7 +17,7 @@ do_testimage[depends] = "${@' '.join(['core-image-ptest-'+x+':do_testimage' for
 do_build[depends] = "${@' '.join(['core-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS').split()])}"
 
 # normally image.bbclass would do this
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 python () {
     if bb.utils.contains('IMAGE_CLASSES', 'testimage', True, False, d):
diff --git a/meta/recipes-core/libxcrypt/libxcrypt-compat_4.5.2.bb b/meta/recipes-core/libxcrypt/libxcrypt-compat_4.5.2.bb
index bb4e2032dd6..3aace336a90 100644
--- a/meta/recipes-core/libxcrypt/libxcrypt-compat_4.5.2.bb
+++ b/meta/recipes-core/libxcrypt/libxcrypt-compat_4.5.2.bb
@@ -6,7 +6,7 @@ require libxcrypt.inc
 
 PROVIDES = ""
 AUTO_LIBNAME_PKGS = ""
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 API = "--enable-obsolete-api"
 
diff --git a/meta/recipes-core/meta/build-sysroots.bb b/meta/recipes-core/meta/build-sysroots.bb
index da65f0a2750..21b508dc64e 100644
--- a/meta/recipes-core/meta/build-sysroots.bb
+++ b/meta/recipes-core/meta/build-sysroots.bb
@@ -5,7 +5,7 @@ INHIBIT_DEFAULT_DEPS = "1"
 STANDALONE_SYSROOT = "${STAGING_DIR}/${MACHINE}"
 STANDALONE_SYSROOT_NATIVE = "${STAGING_DIR}/${BUILD_ARCH}"
 PACKAGE_ARCH = "${MACHINE_ARCH}"
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit nopackages nospdx
 deltask fetch
diff --git a/meta/recipes-core/meta/buildtools-tarball.bb b/meta/recipes-core/meta/buildtools-tarball.bb
index 1fc00981807..a02f3d72ad1 100644
--- a/meta/recipes-core/meta/buildtools-tarball.bb
+++ b/meta/recipes-core/meta/buildtools-tarball.bb
@@ -50,7 +50,7 @@ SDK_TITLE = "Build tools"
 
 RDEPENDS = "${TOOLCHAIN_HOST_TASK}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit populate_sdk
 inherit toolchain-scripts-base
diff --git a/meta/recipes-core/meta/meta-environment.bb b/meta/recipes-core/meta/meta-environment.bb
index 8162b702942..242a7e6fd26 100644
--- a/meta/recipes-core/meta/meta-environment.bb
+++ b/meta/recipes-core/meta/meta-environment.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Package of environment files for SDK"
 LICENSE = "MIT"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 MODIFYTOS = "0"
 
diff --git a/meta/recipes-core/meta/meta-world-recipe-sbom.bb b/meta/recipes-core/meta/meta-world-recipe-sbom.bb
index 841fb8ea167..3e3799c69d8 100644
--- a/meta/recipes-core/meta/meta-world-recipe-sbom.bb
+++ b/meta/recipes-core/meta/meta-world-recipe-sbom.bb
@@ -17,7 +17,7 @@ do_prepare_recipe_sysroot[deptask] = ""
 
 WORLD_SBOM_EXCLUDE ?= ""
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 SPDX_RECIPE_SBOM_NAME = "world-recipe-sbom"
 
 python calculate_extra_depends() {
diff --git a/meta/recipes-core/meta/package-index.bb b/meta/recipes-core/meta/package-index.bb
index 916316f7018..66bb4111e2b 100644
--- a/meta/recipes-core/meta/package-index.bb
+++ b/meta/recipes-core/meta/package-index.bb
@@ -23,4 +23,4 @@ python do_package_index() {
     generate_index_files(d)
 }
 addtask do_package_index before do_build
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta/recipes-core/meta/signing-keys.bb b/meta/recipes-core/meta/signing-keys.bb
index 94f40329111..7e71c536154 100644
--- a/meta/recipes-core/meta/signing-keys.bb
+++ b/meta/recipes-core/meta/signing-keys.bb
@@ -6,7 +6,7 @@ LICENSE = "MIT"
 
 inherit allarch deploy
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 INHIBIT_DEFAULT_DEPS = "1"
 
 SYSROOT_DIRS += "${sysconfdir}/pki"
diff --git a/meta/recipes-core/meta/testexport-tarball.bb b/meta/recipes-core/meta/testexport-tarball.bb
index 79de91126cc..0d8c53a24bd 100644
--- a/meta/recipes-core/meta/testexport-tarball.bb
+++ b/meta/recipes-core/meta/testexport-tarball.bb
@@ -24,7 +24,7 @@ SDK_TITLE = "Testexport tools"
 
 RDEPENDS = "${TOOLCHAIN_HOST_TASK}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit populate_sdk
 inherit toolchain-scripts-base
diff --git a/meta/recipes-core/meta/uninative-tarball.bb b/meta/recipes-core/meta/uninative-tarball.bb
index 4d0eb881e4f..cbb850db669 100644
--- a/meta/recipes-core/meta/uninative-tarball.bb
+++ b/meta/recipes-core/meta/uninative-tarball.bb
@@ -27,7 +27,7 @@ TOOLCHAIN_OUTPUTNAME ?= "${SDK_ARCH}-nativesdk-libc"
 
 RDEPENDS = "${TOOLCHAIN_HOST_TASK}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 inherit populate_sdk
 inherit nopackages
diff --git a/meta/recipes-devtools/clang/llvm-project-source.bb b/meta/recipes-devtools/clang/llvm-project-source.bb
index ba945fb591c..e54f5a1a036 100644
--- a/meta/recipes-devtools/clang/llvm-project-source.bb
+++ b/meta/recipes-devtools/clang/llvm-project-source.bb
@@ -9,4 +9,4 @@ require common-clang.inc
 
 BPN = "llvm-project-source"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta/recipes-devtools/gcc/gcc-source_16.2.bb b/meta/recipes-devtools/gcc/gcc-source_16.2.bb
index be11fa2fcc8..39e93279e70 100644
--- a/meta/recipes-devtools/gcc/gcc-source_16.2.bb
+++ b/meta/recipes-devtools/gcc/gcc-source_16.2.bb
@@ -2,4 +2,4 @@ require recipes-devtools/gcc/gcc-${PV}.inc
 require recipes-devtools/gcc/gcc-source.inc
 
 BPN = "gcc-source"
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta/recipes-devtools/rust/rust-source_1.100.1.bb b/meta/recipes-devtools/rust/rust-source_1.100.1.bb
index 9fa599ce9c1..9e22a87630d 100644
--- a/meta/recipes-devtools/rust/rust-source_1.100.1.bb
+++ b/meta/recipes-devtools/rust/rust-source_1.100.1.bb
@@ -53,7 +53,7 @@ B = "${WORKDIR}/build"
 # snapshot URL resolution in rust-snapshot.inc.
 RUST_BUILD_ARCH = "${@{'ppc': 'powerpc', 'ppc64': 'powerpc64', 'ppc64le': 'powerpc64le', 'riscv64': 'riscv64gc'}.get(d.getVar('BUILD_ARCH'), d.getVar('BUILD_ARCH'))}"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 addtask do_update_snapshot after do_patch
 do_update_snapshot[nostamp] = True
diff --git a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-db.inc b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-db.inc
index 2efc080b932..27b44f083fc 100644
--- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-db.inc
+++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-db.inc
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: MIT
 
 INHIBIT_DEFAULT_DEPS = "1"
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 RM_WORK_EXCLUDE += "${PN}"
 
 inherit native
