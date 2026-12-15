Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98804.1797337935649407257
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:32:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Y9+afFbZ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.208.47, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso712160a12.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337934; x=1797942734; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hnl5o8HVJepZ1dAApmBSsKgoUf+HPZpyO5x1HADI3pA=;
        b=Y9+afFbZ1Vl4jfxWXvA4MdjD0zl3coe17pbFaG/l/CrPGcknRMiIpwF907L/CTJJX6
         3EUt3QBhS5G+BqNgjnBQfktz62jZzr9expdpqHUbydBoHHJLi5+4JIqeMnKgyE2FAq2G
         QjgOGYh9kdxIIr2mxjo+4w7YBGRTpgXAbv01Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337934; x=1797942734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hnl5o8HVJepZ1dAApmBSsKgoUf+HPZpyO5x1HADI3pA=;
        b=oz3onJHTruy0Eo8qNy38ensjP9/a9sgglf+J8WXyZx5wyZkmHv25E5uab3EE4rJT3d
         PrEN2vVp++6ei6kSjiWQuGKVS6qDM7EW+RPOiAKMCnSTj7/28xsTRZtz52ZjjNXcqSnK
         76V4l8tT/QTRhC/HNF8iyuCQ+VnZ6O5NnGm7bFjc+Xipn+wuxboepr+VknkW1YlOwxfA
         o5pZJOuWuXAx8Vi+H1qk4bHhc5m+M4esSMnURR/vXUs91bFYe3ffS4+yxki4Amfl9pe6
         JwABQxVzszLewAN1WFDV0cOH1g/mwKE9aXcoaG/hHKlrylA1ITXhER2M4YlVxpN2vzRc
         /YCw==
X-Gm-Message-State: AB4q+uG65ImuLlVn1ddLGZcpCKcKmp7Iy2QIz/RuU61ePfdWtq/zkVob
	axHAiQ2v6ambbAAqNsc/gZe+iDTg/+t9eRuBNFpDqYT8W10xp7nQwfYO8dIjpKozdzoBKXGI152
	no20+Sy8=
X-Gm-Gg: AZFdTZeoeEgldV2+jtlm0iSBlT9babP/aebyzfLhLKa/ivmIUmxwXsohEO5xJlu4/1c
	GSpFqpGfEFY78pXuZsTwq2+rSVTaBpWr4usxhfJ+m0HVz7T6oAK/PK/pH9PBSMf23Q7b5DizQZG
	/8RomXqrAOqbrbsukwQF3U86Y4blwLAj/MluZ7LTT0759+08n1oYbxYYzOG9gVAzdG0X5CHFXoi
	GGsm0JXL71LbUbK1zfCPl1FQ2qszsFm3UMXsZkJ+DKvUgjIonYKGxZwIsJh/CCwq3YIuv1WR+R4
	vtJ065jpnqmfFduflRHZ1Yb1vWjp1+FoVEY5mE9mwbzkbg3nPO+UP5S/iP8RTCpcT7lkDrkpWkJ
	5q+D2sflnUwyp30QEkIGkFm4emgSzlwAsr8pYivaHecMNztjlm77/PO0ogdPBTWjbSt4svXddjx
	aDPXZx8dSmU5e5V3Etg2RKez9s7Qil2COh1Vej6s5oYNtdxLnRrsYbfg4caue4zSZ5g5wdzbGxT
	EwySmJeG8LI5xvhQuNfuq8dhh4e38qJBmOwMEMJJ/sZpJhDJdz63jPWmOotDjCt9YbtXNFGMc1Y
	ICtFc3xQOlCpWpnZbnjVKs8+fnNkerW/mRfKIAiVd9JZEf5vJYId8cht
X-Received: by 2002:a17:906:99c1:b0:c52:6623:b565 with SMTP id a640c23a62f3a-c55f39b108cmr624224266b.49.1797337933999;
        Tue, 15 Dec 2026 04:32:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm3364849f8f.13.2026.12.15.04.32.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:12 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 6/7] classes/recipes: Use a boolean for UPSTREAM_CHECK_COMMITS
Date: Tue, 15 Dec 2026 12:32:05 +0000
Message-ID: <20261215123206.255801-6-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
References: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:32:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252892
Content-Type: text/plain; charset="utf-8"

Covert to a boolean type and access with getBool()

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb | 2 +-
 meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb | 2 +-
 .../rust-out-of-tree-module/rust-out-of-tree-module_git.bb      | 2 +-
 meta/lib/oe/recipeutils.py                                      | 2 +-
 meta/recipes-core/dbus-wait/dbus-wait_git.bb                    | 2 +-
 meta/recipes-core/musl/gcompat_git.bb                           | 2 +-
 meta/recipes-core/musl/libc-test_git.bb                         | 2 +-
 meta/recipes-core/musl/musl-locales_git.bb                      | 2 +-
 meta/recipes-core/musl/musl-obstack.bb                          | 2 +-
 meta/recipes-core/musl/musl-utils.bb                            | 2 +-
 meta/recipes-core/musl/musl_git.bb                              | 2 +-
 meta/recipes-core/psplash/psplash_git.bb                        | 2 +-
 meta/recipes-core/update-rc.d/update-rc.d_0.8.bb                | 2 +-
 meta/recipes-devtools/gn/gn_git.bb                              | 2 +-
 meta/recipes-devtools/gnu-config/gnu-config_git.bb              | 2 +-
 .../rpm-sequoia/rpm-sequoia-crypto-policy_git.bb                | 2 +-
 .../baremetal-example/baremetal-helloworld_git.bb               | 2 +-
 meta/recipes-extended/go-examples/go-helloworld_0.1.bb          | 2 +-
 meta/recipes-graphics/kmscube/kmscube_git.bb                    | 2 +-
 meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb                  | 2 +-
 meta/recipes-graphics/piglit/piglit_git.bb                      | 2 +-
 meta/recipes-graphics/vulkan/vulkan-samples_git.bb              | 2 +-
 .../xcursor-transparent-theme/xcursor-transparent-theme_git.bb  | 2 +-
 meta/recipes-multimedia/x264/x264_git.bb                        | 2 +-
 meta/recipes-sato/puzzles/puzzles_git.bb                        | 2 +-
 meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb        | 2 +-
 26 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb
index 75faf8049aa..1391c895056 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test2_git.bb
@@ -12,7 +12,7 @@ PV = "0.1+git"
 PR = "r2"
 
 SRC_URI = "git://git.yoctoproject.org/dbus-wait;branch=master;protocol=https"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 RECIPE_NO_UPDATE_REASON = "This recipe is used to test devtool upgrade feature"
 
 EXCLUDE_FROM_WORLD = True
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
index c7a9b3f80a8..47417c48da4 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test5_git.bb
@@ -11,7 +11,7 @@ PV = "0.1+git"
 PR = "r2"
 
 SRC_URI = "gitsm://git.yoctoproject.org/git-submodule-test;branch=master;protocol=https"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 RECIPE_NO_UPDATE_REASON = "This recipe is used to test devtool upgrade feature"
 
 EXCLUDE_FROM_WORLD = True
diff --git a/meta-skeleton/recipes-kernel/rust-out-of-tree-module/rust-out-of-tree-module_git.bb b/meta-skeleton/recipes-kernel/rust-out-of-tree-module/rust-out-of-tree-module_git.bb
index 077780a1924..47b005fde12 100644
--- a/meta-skeleton/recipes-kernel/rust-out-of-tree-module/rust-out-of-tree-module_git.bb
+++ b/meta-skeleton/recipes-kernel/rust-out-of-tree-module/rust-out-of-tree-module_git.bb
@@ -8,7 +8,7 @@ inherit module-rust
 
 SRC_URI = "git://github.com/Rust-for-Linux/rust-out-of-tree-module.git;protocol=https;branch=main"
 SRCREV = "00b5a8ee2bf53532d115004d7636b61a54f49802"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 EXTRA_OEMAKE = "KDIR=${STAGING_KERNEL_DIR}"
 
diff --git a/meta/lib/oe/recipeutils.py b/meta/lib/oe/recipeutils.py
index 635998d021b..43890fd17a4 100644
--- a/meta/lib/oe/recipeutils.py
+++ b/meta/lib/oe/recipeutils.py
@@ -1047,7 +1047,7 @@ def get_recipe_upstream_version(rd, stable_upgrade=False):
         ru['datetime'] = datetime.now()
     else:
         ud = bb.fetch.FetchData(src_uri, rd)
-        if rd.getVar("UPSTREAM_CHECK_COMMITS") == "1":
+        if rd.getBool("UPSTREAM_CHECK_COMMITS"):
             if stable_upgrade:
                 # UPSTREAM_CHECK_COMMITS recipes only track git HEAD, not a
                 # version number, so there's no way to filter for a "stable"
diff --git a/meta/recipes-core/dbus-wait/dbus-wait_git.bb b/meta/recipes-core/dbus-wait/dbus-wait_git.bb
index c6a9abde63d..352eb360e5e 100644
--- a/meta/recipes-core/dbus-wait/dbus-wait_git.bb
+++ b/meta/recipes-core/dbus-wait/dbus-wait_git.bb
@@ -11,6 +11,6 @@ SRCREV = "64bc7c8fae61ded0c4e555aa775911f84c56e438"
 PV = "0.1+git"
 
 SRC_URI = "git://git.yoctoproject.org/${BPN};branch=master;protocol=https"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools pkgconfig
diff --git a/meta/recipes-core/musl/gcompat_git.bb b/meta/recipes-core/musl/gcompat_git.bb
index 656790298c8..fa16144f916 100644
--- a/meta/recipes-core/musl/gcompat_git.bb
+++ b/meta/recipes-core/musl/gcompat_git.bb
@@ -55,4 +55,4 @@ RPROVIDES:${PN} += "musl-glibc-compat"
 #
 COMPATIBLE_HOST = ".*-musl.*"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
diff --git a/meta/recipes-core/musl/libc-test_git.bb b/meta/recipes-core/musl/libc-test_git.bb
index 060f5e339b6..29bfb5270ae 100644
--- a/meta/recipes-core/musl/libc-test_git.bb
+++ b/meta/recipes-core/musl/libc-test_git.bb
@@ -20,7 +20,7 @@ SRC_URI = " \
 
 PV = "0+git"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 # libc-test 'make' or 'make run' command is designed to build and run tests. It
 # reports both build and test failures. The commands should be run on target.
diff --git a/meta/recipes-core/musl/musl-locales_git.bb b/meta/recipes-core/musl/musl-locales_git.bb
index 3485b0781e7..7e957581fbe 100644
--- a/meta/recipes-core/musl/musl-locales_git.bb
+++ b/meta/recipes-core/musl/musl-locales_git.bb
@@ -99,4 +99,4 @@ RRECOMMENDS:locale-base-ru-ru += "${PN}"
 RRECOMMENDS:locale-base-sr-rs += "${PN}"
 RRECOMMENDS:locale-base-sv-se += "${PN}"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
diff --git a/meta/recipes-core/musl/musl-obstack.bb b/meta/recipes-core/musl/musl-obstack.bb
index 36f7c0fede0..ce4a8c9da4e 100644
--- a/meta/recipes-core/musl/musl-obstack.bb
+++ b/meta/recipes-core/musl/musl-obstack.bb
@@ -12,7 +12,7 @@ PV = "1.2.3"
 SRCREV = "f4385255be1615688c6a5f042277304d7ab288b1"
 SRC_URI = "git://github.com/void-linux/musl-obstack;branch=master;protocol=https;tag=v${PV}"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools pkgconfig
 
diff --git a/meta/recipes-core/musl/musl-utils.bb b/meta/recipes-core/musl/musl-utils.bb
index 9a49820a3c4..40e7a66da88 100644
--- a/meta/recipes-core/musl/musl-utils.bb
+++ b/meta/recipes-core/musl/musl-utils.bb
@@ -13,7 +13,7 @@ PV = "20170421"
 SRCREV = "fb5630138ccabbbc14a19d372096a04e42573c7d"
 SRC_URI = "git://github.com/boltlinux/musl-utils;branch=master;protocol=https"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools
 
diff --git a/meta/recipes-core/musl/musl_git.bb b/meta/recipes-core/musl/musl_git.bb
index b04593fcbc2..62bc3ea3dae 100644
--- a/meta/recipes-core/musl/musl_git.bb
+++ b/meta/recipes-core/musl/musl_git.bb
@@ -107,4 +107,4 @@ INSANE_SKIP:${PN} = "libdir"
 SKIP_LDCONFIG_POSTINST_FRAGMENT:${PN} = True
 do_package[vardeps] += "SKIP_LDCONFIG_POSTINST_FRAGMENT:${PN}"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
diff --git a/meta/recipes-core/psplash/psplash_git.bb b/meta/recipes-core/psplash/psplash_git.bb
index 48a6be6e134..aef0d915b20 100644
--- a/meta/recipes-core/psplash/psplash_git.bb
+++ b/meta/recipes-core/psplash/psplash_git.bb
@@ -15,7 +15,7 @@ SRC_URI = "git://git.yoctoproject.org/${BPN};branch=master;protocol=https \
            file://psplash-systemd.service \
            file://fb.rules \
            ${SPLASH_IMAGES}"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 SPLASH_IMAGES = "file://psplash-poky-img.png;outsuffix=default"
 
diff --git a/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb b/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb
index 29a223195f1..41ef36d4a91 100644
--- a/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb
+++ b/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb
@@ -10,7 +10,7 @@ SRC_URI = "git://git.yoctoproject.org/update-rc.d;branch=master;protocol=https"
 SRCREV = "b8f950105010270a768aa12245d6abf166346015"
 PV .= "+git"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit allarch
 
diff --git a/meta/recipes-devtools/gn/gn_git.bb b/meta/recipes-devtools/gn/gn_git.bb
index f87ee8b06bc..1af366de892 100644
--- a/meta/recipes-devtools/gn/gn_git.bb
+++ b/meta/recipes-devtools/gn/gn_git.bb
@@ -4,7 +4,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=0fca02217a5d49a14dfe2d11837bb34d"
 
 DEPENDS += "ninja-native"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 SRC_URI = "git://gn.googlesource.com/gn;protocol=https;branch=main \
 "
diff --git a/meta/recipes-devtools/gnu-config/gnu-config_git.bb b/meta/recipes-devtools/gnu-config/gnu-config_git.bb
index 6b7ec0b7eac..b000002e6ec 100644
--- a/meta/recipes-devtools/gnu-config/gnu-config_git.bb
+++ b/meta/recipes-devtools/gnu-config/gnu-config_git.bb
@@ -14,7 +14,7 @@ PV = "20260629+git"
 
 SRC_URI = "git://git.savannah.gnu.org/git/config.git;protocol=https;branch=master \
            file://gnu-configize.in"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 CLEANBROKEN = True
 
diff --git a/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb b/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
index 35f849f05c1..1b0760010a8 100644
--- a/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
+++ b/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
@@ -11,7 +11,7 @@ inherit allarch python3native
 SRC_URI = "git://gitlab.com/redhat-crypto/fedora-crypto-policies.git;protocol=https;branch=master"
 
 SRCREV = "e8bf08b2eb8b9ad6dddd2090e2aad54fdb6d2103"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 do_compile () {
 	# Remove most policy variants, leave DEFAULT.pol
diff --git a/meta/recipes-extended/baremetal-example/baremetal-helloworld_git.bb b/meta/recipes-extended/baremetal-example/baremetal-helloworld_git.bb
index 5af09d4a8f5..3c121497970 100644
--- a/meta/recipes-extended/baremetal-example/baremetal-helloworld_git.bb
+++ b/meta/recipes-extended/baremetal-example/baremetal-helloworld_git.bb
@@ -8,7 +8,7 @@ SRCREV = "db2bf750eaef7fc0832e13ada8291343bbcc3afe"
 PV = "0.1+git"
 
 SRC_URI = "git://github.com/ahcbb6/baremetal-helloqemu.git;protocol=https;branch=master"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 # The following variables should be set to accomodate each application
 BAREMETAL_BINNAME ?= "hello_baremetal_${MACHINE}"
diff --git a/meta/recipes-extended/go-examples/go-helloworld_0.1.bb b/meta/recipes-extended/go-examples/go-helloworld_0.1.bb
index b0b0bd84526..5db07b81187 100644
--- a/meta/recipes-extended/go-examples/go-helloworld_0.1.bb
+++ b/meta/recipes-extended/go-examples/go-helloworld_0.1.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=7998cb338f82d15c0eff93b7
 
 SRC_URI = "git://go.googlesource.com/example;branch=master;protocol=https;destsuffix=${GO_SRCURI_DESTSUFFIX}"
 SRCREV = "7f05d217867b2af52b0a28c6d1c91df97e1b5b39"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 PV .= "+git"
 
 GO_IMPORT = "golang.org/x/example"
diff --git a/meta/recipes-graphics/kmscube/kmscube_git.bb b/meta/recipes-graphics/kmscube/kmscube_git.bb
index 59bf1c8b40f..0eede138226 100644
--- a/meta/recipes-graphics/kmscube/kmscube_git.bb
+++ b/meta/recipes-graphics/kmscube/kmscube_git.bb
@@ -14,7 +14,7 @@ SRCREV = "f60e50e887d3c49e91ac9b06d8199b36152632fa"
 SRC_URI = "git://gitlab.freedesktop.org/mesa/kmscube;branch=master;protocol=https \
            "
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 BASEPV = "0.0.1"
 PV = "${BASEPV}+git"
diff --git a/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb b/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
index c1b0f9d28b4..aab9a0b72d0 100644
--- a/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
+++ b/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb
@@ -15,7 +15,7 @@ SRCREV = "0f757c7b016a5df22fb163d7f21a73ea7db47d5b"
 
 # This recipe doesn't plan to make more releases, so track upstream git commits
 PV .= "+git"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit meson pkgconfig features_check
 # depends on virtual/egl, virtual/libgl ...
diff --git a/meta/recipes-graphics/piglit/piglit_git.bb b/meta/recipes-graphics/piglit/piglit_git.bb
index 5c15df9d9da..b82ee615eb7 100644
--- a/meta/recipes-graphics/piglit/piglit_git.bb
+++ b/meta/recipes-graphics/piglit/piglit_git.bb
@@ -13,7 +13,7 @@ SRC_URI = "git://gitlab.freedesktop.org/mesa/piglit.git;protocol=https;branch=ma
            file://0001-tests-no_error.py-modify-_command-and-not-command.patch \
            file://0001-tests-serializer-reproducible_mtime-should-be-an-int.patch \
            "
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 SRCREV = "21277332cb4f49e21764e3ca661377b16a49bbd5"
 # (when PV goes above 1.0 remove the trailing r)
diff --git a/meta/recipes-graphics/vulkan/vulkan-samples_git.bb b/meta/recipes-graphics/vulkan/vulkan-samples_git.bb
index 3d965ff22ec..b60cc88c1c2 100644
--- a/meta/recipes-graphics/vulkan/vulkan-samples_git.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-samples_git.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=48aa35cefb768436223a6e7f18dc2a2a"
 SRC_URI = "gitsm://github.com/KhronosGroup/Vulkan-Samples.git;branch=main;protocol=https;lfs=0 \
            "
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 SRCREV = "383471195757abdd43339c464db60449619d4f84"
 
 UPSTREAM_CHECK_GITTAGREGEX = "These are not the releases you're looking for"
diff --git a/meta/recipes-graphics/xcursor-transparent-theme/xcursor-transparent-theme_git.bb b/meta/recipes-graphics/xcursor-transparent-theme/xcursor-transparent-theme_git.bb
index e5a0f903f10..a05bcb3c81b 100644
--- a/meta/recipes-graphics/xcursor-transparent-theme/xcursor-transparent-theme_git.bb
+++ b/meta/recipes-graphics/xcursor-transparent-theme/xcursor-transparent-theme_git.bb
@@ -11,7 +11,7 @@ SRCREV = "23c8af5ba4a1b7efbaf0bbca59a65ff7e10a1a06"
 PV = "0.1.1+git"
 
 SRC_URI = "git://git.yoctoproject.org/${BPN};branch=master;protocol=https"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools allarch
 
diff --git a/meta/recipes-multimedia/x264/x264_git.bb b/meta/recipes-multimedia/x264/x264_git.bb
index fde8ce50299..612163d5086 100644
--- a/meta/recipes-multimedia/x264/x264_git.bb
+++ b/meta/recipes-multimedia/x264/x264_git.bb
@@ -10,7 +10,7 @@ DEPENDS = "nasm-native"
 
 SRC_URI = "git://code.videolan.org/videolan/x264.git;branch=master;protocol=https \
            "
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 SRCREV = "0480cb05fa188d37ae87e8f4fd8f1aea3711f7ee"
 
diff --git a/meta/recipes-sato/puzzles/puzzles_git.bb b/meta/recipes-sato/puzzles/puzzles_git.bb
index 34d7a3e34b3..a1e97bb02c0 100644
--- a/meta/recipes-sato/puzzles/puzzles_git.bb
+++ b/meta/recipes-sato/puzzles/puzzles_git.bb
@@ -9,7 +9,7 @@ REQUIRED_DISTRO_FEATURES = "x11"
 
 SRC_URI = "git://git.tartarus.org/simon/puzzles.git;branch=main;protocol=https"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 SRCREV = "8291b0109dbc5d67042dea5b280dbb9905466bc1"
 PE = "2"
 PV = "0.0+git"
diff --git a/meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb b/meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb
index 83de53c26e7..5c4d742f481 100644
--- a/meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb
+++ b/meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb
@@ -10,7 +10,7 @@ DEPENDS = "icon-naming-utils-native libxml-simple-perl-native"
 
 SRC_URI = "git://git.yoctoproject.org/sato-icon-theme.git;protocol=https;branch=master"
 SRCREV = "d23f04ecb0328f655bf195df8eb04c1b734d53a9"
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools pkgconfig allarch gtk-icon-cache perlnative
 
