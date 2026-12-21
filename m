Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.53607.1797871533367696533
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:45:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=DzZhOZc9;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so486949f8f.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 08:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871532; x=1798476332; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iejly947CUgwYz0oaXeaFaI+FCztCMjfqQy7WGvLn/I=;
        b=DzZhOZc9hNna9LF+zHMmhPjFWqOuHSURV1YLfL2JWFEHT89mewyNcAT+mOIROdG+Hx
         O81IYZ1Xl1OAqGHeV44jGjQ30gDY1fTFarcwYp592n5wG6hsCXCoXBr3tFV5hPtIsFI9
         4y/cSFFHwMOuGPyZf01FKspaEqQfTyA8jQmLo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871532; x=1798476332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iejly947CUgwYz0oaXeaFaI+FCztCMjfqQy7WGvLn/I=;
        b=UHG8k0S3K37Aq7UL5Bt9HUIgVBDFYYT1Z9agmehXKw6v2TrBDqRqLhSu5WR8wUbpCn
         MD7j4ICVpv3cbQtZtEqh4J2hnkblPj7IdpgfCmHA2qV6rZ9YGrae3a1Wpyg73A0mt1BP
         /tZybcwcbcm9nPQ89R/A6ngJqCz7xUNiuUTB7RciOo9t+y54PiLtD+S7yubksZ+7PN1N
         lgWK4YqgFJn/HvwqOGPGUcdaAe7WFPRgsuev+Oh3S8MGImZC6N9rxL+ZmcQ4m9P8TkwL
         ZYqi54DWogwhSADz+mFrGQKCRIRXbGNh2OfJR08v8ggqYaT7dudBIYVpne20e/VBhgez
         tGpw==
X-Gm-Message-State: AB4q+uEOmFEb01LSCl13U1n/GAi4ZWq4noWBi15p9z16PsnO2iOtyMpU
	vHckWXeMFZ79fiHyFsPoNIouFL+2KF3t8EIWofQJ3ShebI7DRIn5F21ZA+8H8le8gJABd4WQ7UY
	yqkhjobc=
X-Gm-Gg: AZFdTZeg9Tn4QdgtamMklkOEUOP/r84c573u00Oe+6hfbtYJ8itbmfOzo0FZ2peGThy
	awfMzsMXAhFe5f62EdqmnS0Do2Uc+yCokTIqTbMGy7LMlCvSDTTcigRnofHLOT20w9lVg9Vr8mB
	qM7j3ZMHWP+fgIksB9jUAdBB846asC7bRHw9Cm5XuoSYSRIj6naZFr2mvbtv3HyvQWcwXdKRmi8
	lncWJ3hAsdqAEhkflRFg1SDsbbQARgJ2B7apN0+sDsoghjEJ5QboA1Unh0C+Ym2s3KLmmkhfwfp
	MZpg3GdekFQCvFVFOfOh2oayeTuMK2wv50iimxUU3wWu61RAFDmU1nk/j+AAyJAnaXsS0X/Ddrs
	n/wmtqNC+8Kpelcw3r18HQTsqO9RY2jPByHLnQlJULuIRgioZ2jx4iXnaf8WDKzdBYwLom67nmw
	VN8yZv4Y95SO577PrsLmQX2PtngaOyf+kwgisnThRzVbCMmVRhizTN5NQrDCbbq1SpPKd2879Qi
	359LWZHIvF4IAqlDDkuHtDrCEc3NDzyKK5etkoU/xCXZ4mwxjTYRuUkOIvZ1D3GGiFpSNh4ZLlI
	RQ2nhM+FDVI+MicuwGKV1plzJZE+EkTnbY/eJSYgTlWMlZmZq6v/sjHtsh/KMHhVnm9ghYa3O14
	lKA==
X-Received: by 2002:a05:6000:310d:b0:4eb:65e7:b4c6 with SMTP id ffacd0b85a97d-4eee37bcbdamr12450292f8f.25.1797871531717;
        Mon, 21 Dec 2026 08:45:31 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm17470712f8f.49.2026.12.21.08.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:45:31 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Cc: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 1/2] scripts/contrib/convert-boolean-variables: Add further variables/flags
Date: Mon, 21 Dec 2026 16:45:29 +0000
Message-ID: <20261221164530.1260325-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:45:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253489
Content-Type: text/plain; charset="utf-8"

There were more variables which have been converted or can be converted. Add
the others from my previous patches.

CC: Antonin Godard <antonin.godard@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 scripts/contrib/convert-boolean-variables | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/scripts/contrib/convert-boolean-variables b/scripts/contrib/convert-boolean-variables
index 0c21765fe41..3f98946d757 100755
--- a/scripts/contrib/convert-boolean-variables
+++ b/scripts/contrib/convert-boolean-variables
@@ -16,16 +16,24 @@ VARIABLES = (
     "ALLOW_EMPTY",
     "BB_GENERATE_MIRROR_TARBALLS",
     "BB_GENERATE_SHALLOW_TARBALLS",
+    "BB_GIT_SHALLOW",
     "BB_LOG_HOST_STAT_ON_FAILURE",
     "BB_LOG_HOST_STAT_ON_INTERVAL",
     "BB_NO_NETWORK",
+    "BUILDHISTORY_COMMIT",
     "BUILD_IMAGES_FROM_FEEDS",
+    "BUSYBOX_SPLIT_SUID",
     "CARGO_DISABLE_BITBAKE_VENDORING",
+    "CARGO_INSTALL_LIBRARIES",
     "CCACHE_DISABLE",
     "CLANG_ENABLE_TESTSUITE",
     "CLEANBROKEN",
+    "COPY_LIC_DIRS",
+    "COPY_LIC_MANIFEST",
+    "DEBIAN_NAMES",
     "DEBIAN_NOAUTONAME",
     "DEBUG_BUILD",
+    "ENABLE_BINARY_LOCALE_GENERATION",
     "ENABLE_WIDEC",
     "EXCLUDE_FROM_SHLIBS",
     "EXCLUDE_FROM_WORLD",
@@ -35,32 +43,47 @@ VARIABLES = (
     "FIT_SIGN_INDIVIDUAL",
     "GIDOCGEN_ENABLED",
     "GI_DATA_ENABLED",
+    "GLIBC_SPLIT_LC_PACKAGES",
     "GTKDOC_ENABLED",
+    "IMAGE_CONTAINER_NO_DUMMY",
     "IMAGE_GEN_DEBUGFS",
     "INCLUDE_PYCS",
+    "INC_IPK_IMAGE_GEN",
+    "INC_RPM_IMAGE_GEN",
+    "INHIBIT_AUTOTOOLS_DEPS",
     "INHIBIT_DEFAULT_DEPS",
     "INHIBIT_PACKAGE_DEBUG_SPLIT",
     "INHIBIT_PACKAGE_STRIP",
     "INHIBIT_SYSROOT_STRIP",
+    "INHIBIT_UPDATERCD_BBCLASS",
     "INITRAMFS_IMAGE_BUNDLE",
+    "IPK_HIERARCHICAL_FEED",
     "KCONFIG_CONFIG_ENABLE_MENUCONFIG",
     "KERNELDEV_VERSIONED_PACKAGE",
     "KERNEL_DEBUG",
+    "KERNEL_DEBUG_TIMESTAMPS",
     "KERNEL_DEVICETREE_BUNDLE",
     "KERNEL_DTBVENDORED",
+    "KERNEL_IMAGETYPE_SYMLINK",
     "KERNEL_VERSION_SANITY_SKIP",
     "LICENSE_CREATE_PACKAGE",
+    "LOCALE_GENERATION_WITH_CROSS-LOCALEDEF",
     "MODULE_TARBALL_DEPLOY",
+    "NO32LIBS",
+    "NOAUTOPACKAGEDEBUG",
     "NPM_INSTALL_DEV",
     "OVERLAYFS_ETC_CREATE_MOUNT_DIRS",
     "OVERLAYFS_ETC_EXPOSE_LOWER",
     "OVERLAYFS_ETC_USE_ORIG_INIT_NAME",
+    "PACKAGEGROUP_DISABLE_COMPLEMENTARY",
     "PACKAGE_DEBUG_STATIC_SPLIT",
     "PACKAGE_STRIP_STATIC",
     "PRSERV_DUMPOPT_COL",
+    "PTEST_ENABLED",
     "PTEST_EXPECT_FAILURE",
     "QEMU_USE_KVM",
     "REMOVE_LIBTOOL_LA",
+    "ROOTLESS_X",
     "RPM_EXTRA_PKGDATA",
     "SANITY_USE_EVENTS",
     "SBOM_CVE_CHECK_SHOW_WARNINGS",
@@ -79,11 +102,18 @@ VARIABLES = (
     "SPDX_INCLUDE_SOURCES",
     "SPDX_INCLUDE_TIMESTAMPS",
     "SPDX_PRETTY",
+    "SPL_SIGN_CONF",
+    "SPL_SIGN_ENABLE",
+    "SPL_SIGN_INDIVIDUAL",
     "SSTATE_HASHEQUIV_REPORT_TASKDATA",
     "SSTATE_SKIP_CREATION",
     "SSTATE_VERIFY_SIG",
     "TESTIMAGE_AUTO",
     "TEST_EXPORT_SDK_ENABLED",
+    "UBOOT_FITIMAGE_ENABLE",
+    "UBOOT_FIT_ARM_TRUSTED_FIRMWARE",
+    "UBOOT_FIT_GENERATE_KEYS",
+    "UBOOT_FIT_TEE",
     "UBOOT_INITIAL_ENV_BINARY",
     "UBOOT_INITIAL_ENV_BINARY_REDUND",
     "UBOOT_SIGN_ENABLE",
@@ -104,12 +134,14 @@ FLAGS_GENERIC = (
     "[export]",
     "[fakeroot]",
     "[func]",
+    "[manualfakeroot]",
     "[network]",
     "[nodeprrecs]",
     "[noexec]",
     "[nostamp]",
     "[python]",
     "[quieterrors]",
+    "[selfstamp]",
     "[task]",
     "[unexport]",
 )
