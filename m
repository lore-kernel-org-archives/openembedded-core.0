Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9344.1797423930636942892
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:25:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Sty/Mytx;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so16159265e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 04:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797423929; x=1798028729; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3fU+ljK1JAHVsPBHTKo91pFwV+AJ/vaRF5c0Xt6UFsM=;
        b=Sty/MytxjsaYGCXrP5my40S7shQJx5PcRy/rlj7U4fRDImuvS/kQRVIPlmCW2pDPOI
         9bd5Fyhb5Z5IqlaxsJ72RCqe1wfaA2w7ixFCElUpNi+4t8n6Tcyax61Csch3EAVwbWLj
         dViCyhlTiRH+Gl4YeV8Iz3KKynmUmmLjjh/Tw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423929; x=1798028729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3fU+ljK1JAHVsPBHTKo91pFwV+AJ/vaRF5c0Xt6UFsM=;
        b=zensY2u9gRH74dlfhkGJ5PICergCv84kNYKZObppTnsh9wX9TXPrgONSVRCXJLTCdh
         vLbauaSQdKUSucxYCrJaWS022dZIBXOjGzsONcztyQrHo2QUMDTVXc20BquKRx1FY/JR
         UPx2j3nekfPkjxjR6bh1GEVsIer9a/HGDHFUAI8x3VogaW1Fkn6QgMX5Y9zARYiJfWaS
         +VlhBw71V/8YAGveMTaLzkGmxGa5Ztq58l37K/H8eahwxM+fvkJV4W0aldEBm2rrjBB1
         pdzwSdruMeQzOBWPjR8uT1JHL4fBcueAOnGtUtrMlKAnWOwgBYG16uTZWMTNmo/F/oUH
         6A8Q==
X-Gm-Message-State: AB4q+uFAFojsK6T7cmsG06NZeuylMYptfBQ2jklmv0WxmndXT+7bObty
	EVNxtAwtnioUsh4I0/JL1/76W/cp2aO+06EgPr8CsSoqggMB3gmoqs2EVMfTJbIJqYiMxRqK2vy
	psEjarwI=
X-Gm-Gg: AZFdTZcxbTuHw86b9Lqmf0i4slPp3OaAXpM8pMaipc7o5ZproQgU8rdZE+QqT/OqKJr
	YlFVOpqdHSgXKnrBQUUibv82Ji7zvsTyUWu5qc0W4JC7mdBelJAnj3rrojmK2LdGR5eIllJieQL
	DWP6HQouJBLsa7yaKr2ceMgZjazpu30QIlEkNwkuv+1b4nJnLqRl7K7FgJ2SV8nzVn+caFZLiv6
	/xHrbDKVbVDMTdq70ygk7+a/wyta7WIKIJ2WCXdyBagx7FTTfzjXPcDiIczkD9+QmU0E8ea1UUb
	u18JzJOeH4W3szbNAuaaDYQYlDhB0OjzptMo0Jfz3NCdEPKoOEL2NxIodB+FBRoVaj5cEraU4wl
	K1qHI0aC0ayQlPHwi0XwAMyEeTBB/Hc3WkMKUq0dqqO5ECoAOflsjKWO3DD0mcta544DzeJMLeM
	mlEGF1hb6d3/OUHE57Hg/KpxB9cko7EA/HAXZpTVwNIYR38CL94DsJue7PxYXpjQtrRtwtQWxHk
	aL97InL3nO6XxMZmamWYqGdqWgnqU60IfAMZkPMqD4xmDrf7qAc18gvWiW8RTgpyBkBehtfrICY
	lar/ghIwopX63lEkDcmcL1aeCrMOiZix4V615FAGyw8aFxLT1gucNXbymaqFPCudB9kpc6iooY+
	ONfL4
X-Received: by 2002:a05:600c:34c4:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bd936c70f6mr45077085e9.16.1797423928377;
        Wed, 16 Dec 2026 04:25:28 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm112321535e9.4.2026.12.16.04.25.27
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:27 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/4] classes/recipes: Use booleans for more variables
Date: Wed, 16 Dec 2026 12:25:22 +0000
Message-ID: <20261216122523.1137437-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216122523.1137437-1-richard.purdie@linuxfoundation.org>
References: <20261216122523.1137437-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:25:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253096
Content-Type: text/plain; charset="utf-8"

These variables are now read with bb.utils.to_boolean(), so set them to
True or False rather than "1" or "0" and update the [doc] strings,
messages, sample configuration, scripts and selftests to match.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/sanity.bbclass             |  4 ++--
 meta/classes-global/sstate.bbclass             |  2 +-
 meta/classes-recipe/cargo_common.bbclass       |  2 +-
 meta/classes-recipe/image.bbclass              |  4 ++--
 .../kernel-artifact-names.bbclass              |  2 +-
 meta/classes-recipe/kernel-devicetree.bbclass  |  2 +-
 meta/classes-recipe/populate_sdk_base.bbclass  |  2 +-
 meta/classes-recipe/populate_sdk_ext.bbclass   | 12 ++++++------
 meta/classes-recipe/testexport.bbclass         |  2 +-
 meta/classes/create-spdx-3.0.bbclass           | 18 +++++++++---------
 meta/classes/prexport.bbclass                  |  4 ++--
 meta/classes/remove-libtool.bbclass            |  2 +-
 meta/conf/documentation.conf                   |  4 ++--
 .../yocto-autobuilder/autobuilder.conf         |  2 +-
 meta/conf/image-fitimage.conf                  |  2 +-
 .../default/local.conf.sample.extended         |  2 +-
 meta/lib/oe/sanity.py                          |  2 +-
 meta/lib/oeqa/selftest/cases/clang.py          |  4 ++--
 meta/lib/oeqa/selftest/cases/fitimage.py       |  6 +++---
 meta/lib/oeqa/selftest/cases/gdbserver.py      |  2 +-
 meta/lib/oeqa/selftest/cases/imagefeatures.py  |  2 +-
 meta/lib/oeqa/selftest/cases/runtime_test.py   |  4 ++--
 meta/lib/oeqa/selftest/cases/spdx.py           |  6 +++---
 meta/recipes-connectivity/bind/bind_9.20.31.bb |  2 +-
 meta/recipes-core/ovmf/ovmf_git.bb             |  2 +-
 meta/recipes-devtools/clang/clang_git.bb       |  2 +-
 meta/recipes-devtools/clang/lld_git.bb         |  2 +-
 meta/recipes-devtools/clang/llvm_git.bb        |  2 +-
 meta/recipes-devtools/python/python3_3.15.3.bb |  4 ++--
 meta/recipes-devtools/rust/rust_1.100.1.bb     |  2 +-
 .../fontconfig/fontconfig_2.18.4.bb            |  2 +-
 meta/recipes-graphics/mesa/mesa.inc            |  6 +++---
 .../kernel-signing-keys-native.bb              |  2 +-
 meta/recipes-kernel/linux/linux-dummy.bb       |  2 +-
 meta/recipes-support/libsoup/libsoup_3.8.1.bb  |  2 +-
 scripts/crosstap                               |  6 +++---
 scripts/lib/devtool/ide_sdk.py                 |  2 +-
 37 files changed, 65 insertions(+), 65 deletions(-)

diff --git a/meta/classes-global/sanity.bbclass b/meta/classes-global/sanity.bbclass
index 05906d0db26..07f49650e1f 100644
--- a/meta/classes-global/sanity.bbclass
+++ b/meta/classes-global/sanity.bbclass
@@ -168,12 +168,12 @@ python check_sanity_eventhandler() {
         sanity_data = bb.data.createCopy(e.data)
         oe.sanity.check_sanity(sanity_data)
         if e.generateevents:
-            sanity_data.setVar("SANITY_USE_EVENTS", "1")
+            sanity_data.setVar("SANITY_USE_EVENTS", True)
         bb.event.fire(bb.event.SanityCheckPassed(), e.data)
     elif bb.event.getName(e) == "NetworkTest":
         sanity_data = bb.data.createCopy(e.data)
         if e.generateevents:
-            sanity_data.setVar("SANITY_USE_EVENTS", "1")
+            sanity_data.setVar("SANITY_USE_EVENTS", True)
         bb.event.fire(bb.event.NetworkTestFailed() if oe.sanity.check_connectivity(sanity_data) else bb.event.NetworkTestPassed(), e.data)
 
     return
diff --git a/meta/classes-global/sstate.bbclass b/meta/classes-global/sstate.bbclass
index 0035b9b623a..4ca3479996f 100644
--- a/meta/classes-global/sstate.bbclass
+++ b/meta/classes-global/sstate.bbclass
@@ -124,7 +124,7 @@ SSTATE_HASHEQUIV_METHOD[doc] = "The fully-qualified function used to calculate \
     the output hash for a task, which in turn is used to determine equivalency. \
     "
 
-SSTATE_HASHEQUIV_REPORT_TASKDATA ?= "0"
+SSTATE_HASHEQUIV_REPORT_TASKDATA ?= False
 SSTATE_HASHEQUIV_REPORT_TASKDATA[doc] = "Report additional useful data to the \
     hash equivalency server, such as PN, PV, taskname, etc. This information \
     is very useful for developers looking at task data, but may leak sensitive \
diff --git a/meta/classes-recipe/cargo_common.bbclass b/meta/classes-recipe/cargo_common.bbclass
index 2f607addd83..c24f302960a 100644
--- a/meta/classes-recipe/cargo_common.bbclass
+++ b/meta/classes-recipe/cargo_common.bbclass
@@ -59,7 +59,7 @@ DEBUG_PREFIX_MAP += "-ffile-prefix-map=${CARGO_HOME}=${TARGET_DBGSRC_DIR}"
 # Don't instruct cargo to use crates downloaded by bitbake. Some rust packages,
 # for example the rust compiler itself, come with their own vendored sources.
 # Specifying two [source.crates-io] will not work.
-CARGO_DISABLE_BITBAKE_VENDORING ??= "0"
+CARGO_DISABLE_BITBAKE_VENDORING ??= False
 
 # Used by libstd-rs to point to the vendor dir included in rustc src
 CARGO_VENDORING_DIRECTORY ??= "${CARGO_HOME}/bitbake"
diff --git a/meta/classes-recipe/image.bbclass b/meta/classes-recipe/image.bbclass
index 7e68fe2603a..36706ab5b2d 100644
--- a/meta/classes-recipe/image.bbclass
+++ b/meta/classes-recipe/image.bbclass
@@ -43,7 +43,7 @@ IMAGE_FEATURES[type] = "list"
 IMAGE_FEATURES[validitems] += "read-only-rootfs read-only-rootfs-delayed-postinsts stateless-rootfs empty-root-password allow-empty-password allow-root-login serial-autologin-root post-install-logging overlayfs-etc"
 
 # Generate companion debugfs?
-IMAGE_GEN_DEBUGFS ?= "0"
+IMAGE_GEN_DEBUGFS ?= False
 
 # These packages will be installed as additional into debug rootfs
 IMAGE_INSTALL_DEBUGFS ?= ""
@@ -97,7 +97,7 @@ IMAGE_OUTPUT_MANIFEST = "${IMAGE_OUTPUT_MANIFEST_DIR}/manifest.json"
 EXCLUDE_FROM_WORLD = True
 
 USE_DEVFS ?= "1"
-USE_DEPMOD ?= "1"
+USE_DEPMOD ?= True
 
 PID = "${@os.getpid()}"
 
diff --git a/meta/classes-recipe/kernel-artifact-names.bbclass b/meta/classes-recipe/kernel-artifact-names.bbclass
index 6d974663321..5dba7786f19 100644
--- a/meta/classes-recipe/kernel-artifact-names.bbclass
+++ b/meta/classes-recipe/kernel-artifact-names.bbclass
@@ -31,7 +31,7 @@ KERNEL_FIT_BIN_EXT ?= "${KERNEL_ARTIFACT_BIN_EXT}"
 
 MODULE_TARBALL_NAME ?= "${KERNEL_ARTIFACT_NAME}"
 MODULE_TARBALL_LINK_NAME ?= "${KERNEL_ARTIFACT_LINK_NAME}"
-MODULE_TARBALL_DEPLOY ?= "0"
+MODULE_TARBALL_DEPLOY ?= False
 
 INITRAMFS_NAME ?= "initramfs-${KERNEL_ARTIFACT_NAME}"
 INITRAMFS_LINK_NAME ?= "initramfs-${KERNEL_ARTIFACT_LINK_NAME}"
diff --git a/meta/classes-recipe/kernel-devicetree.bbclass b/meta/classes-recipe/kernel-devicetree.bbclass
index d56c8a98c72..abf2a5065c5 100644
--- a/meta/classes-recipe/kernel-devicetree.bbclass
+++ b/meta/classes-recipe/kernel-devicetree.bbclass
@@ -21,7 +21,7 @@ FILES:${KERNEL_PACKAGE_NAME}-devicetree = " \
 FILES:${KERNEL_PACKAGE_NAME}-image-zimage-bundle = "/${KERNEL_IMAGEDEST}/zImage-*.dtb.bin"
 
 # Generate kernel+devicetree bundle
-KERNEL_DEVICETREE_BUNDLE ?= "0"
+KERNEL_DEVICETREE_BUNDLE ?= False
 
 # dtc flags passed via DTC_FLAGS env variable
 KERNEL_DTC_FLAGS ?= ""
diff --git a/meta/classes-recipe/populate_sdk_base.bbclass b/meta/classes-recipe/populate_sdk_base.bbclass
index e1379fb41d9..eac1f3797f6 100644
--- a/meta/classes-recipe/populate_sdk_base.bbclass
+++ b/meta/classes-recipe/populate_sdk_base.bbclass
@@ -129,7 +129,7 @@ EXCLUDE_FROM_WORLD = True
 SDK_PACKAGING_FUNC ?= "create_shar"
 SDK_PRE_INSTALL_COMMAND ?= ""
 SDK_POST_INSTALL_COMMAND ?= ""
-SDK_RELOCATE_AFTER_INSTALL ?= "1"
+SDK_RELOCATE_AFTER_INSTALL ?= True
 
 SDKEXTPATH ??= "~/${@d.getVar('DISTRO')}_sdk"
 SDK_TITLE ??= "${@d.getVar('DISTRO_NAME') or d.getVar('DISTRO')} SDK"
diff --git a/meta/classes-recipe/populate_sdk_ext.bbclass b/meta/classes-recipe/populate_sdk_ext.bbclass
index b604d14d1ca..37facde7706 100644
--- a/meta/classes-recipe/populate_sdk_ext.bbclass
+++ b/meta/classes-recipe/populate_sdk_ext.bbclass
@@ -13,20 +13,20 @@ TOOLCHAIN_HOST_TASK_ESDK = " \
     meta-environment-extsdk-${MACHINE} \
     "
 
-SDK_RELOCATE_AFTER_INSTALL:task-populate-sdk-ext = "0"
+SDK_RELOCATE_AFTER_INSTALL:task-populate-sdk-ext = False
 
 SDK_EXT = ""
 SDK_EXT:task-populate-sdk-ext = "-ext"
 
 # Options are full or minimal
 SDK_EXT_TYPE ?= "full"
-SDK_INCLUDE_PKGDATA ?= "0"
-SDK_INCLUDE_TOOLCHAIN ?= "${@'1' if d.getVar('SDK_EXT_TYPE') == 'full' else '0'}"
-SDK_INCLUDE_NATIVESDK ?= "0"
+SDK_INCLUDE_PKGDATA ?= False
+SDK_INCLUDE_TOOLCHAIN ?= "${@'True' if d.getVar('SDK_EXT_TYPE') == 'full' else 'False'}"
+SDK_INCLUDE_NATIVESDK ?= False
 SDK_INCLUDE_BUILDTOOLS ?= '1'
 
 SDK_RECRDEP_TASKS ?= ""
-SDK_CUSTOM_TEMPLATECONF ?= "0"
+SDK_CUSTOM_TEMPLATECONF ?= False
 
 ESDK_LOCALCONF_ALLOW ?= ""
 ESDK_LOCALCONF_REMOVE ?= "CONF_VERSION \
@@ -419,7 +419,7 @@ def write_local_conf(d, baseoutpath, derivative, core_meta_subdir, uninative_che
         import oe.prservice
         #dump meta info of tables
         localdata = d.createCopy()
-        localdata.setVar('PRSERV_DUMPOPT_COL', "1")
+        localdata.setVar('PRSERV_DUMPOPT_COL', True)
         localdata.setVar('PRSERV_DUMPDIR', os.path.join(baseoutpath, 'conf'))
         localdata.setVar('PRSERV_DUMPFILE', '${PRSERV_DUMPDIR}/prserv.inc')
 
diff --git a/meta/classes-recipe/testexport.bbclass b/meta/classes-recipe/testexport.bbclass
index e0cad624414..fd6b429bba6 100644
--- a/meta/classes-recipe/testexport.bbclass
+++ b/meta/classes-recipe/testexport.bbclass
@@ -26,7 +26,7 @@ TEST_SERVER_IP ?= ""
 
 require conf/testexport.conf
 
-TEST_EXPORT_SDK_ENABLED ?= "0"
+TEST_EXPORT_SDK_ENABLED ?= False
 
 TEST_EXPORT_DEPENDS = ""
 TEST_EXPORT_DEPENDS += "${@'testexport-tarball:do_populate_sdk' if bb.utils.to_boolean(d.getVar('TEST_EXPORT_SDK_ENABLED'), False) else ''}"
diff --git a/meta/classes/create-spdx-3.0.bbclass b/meta/classes/create-spdx-3.0.bbclass
index 058de417bf8..8437870063d 100644
--- a/meta/classes/create-spdx-3.0.bbclass
+++ b/meta/classes/create-spdx-3.0.bbclass
@@ -45,19 +45,19 @@ SPDX_INCLUDE_VEX[doc] = "Controls what VEX information is in the output. Set to
     including those already fixed upstream (warning: This can be large and \
     slow)."
 
-SPDX_INCLUDE_TIMESTAMPS ?= "0"
+SPDX_INCLUDE_TIMESTAMPS ?= False
 SPDX_INCLUDE_TIMESTAMPS[doc] = "Include time stamps in SPDX output. This is \
     useful if you want to know when artifacts were produced and when builds \
     occurred, but will result in non-reproducible SPDX output"
 
-SPDX_INCLUDE_KERNEL_CONFIG ??= "0"
-SPDX_INCLUDE_KERNEL_CONFIG[doc] = "If set to '1', the .config file for the kernel will be parsed \
+SPDX_INCLUDE_KERNEL_CONFIG ??= False
+SPDX_INCLUDE_KERNEL_CONFIG[doc] = "If set to True, the .config file for the kernel will be parsed \
 and each CONFIG_* value will be included in the Build.build_parameter list as DictionaryEntry \
-items. Set to '0' to disable exporting kernel configuration to improve performance or reduce \
+items. Set to False to disable exporting kernel configuration to improve performance or reduce \
 SPDX document size."
 
-SPDX_INCLUDE_PACKAGECONFIG ??= "0"
-SPDX_INCLUDE_PACKAGECONFIG[doc] = "If set to '1', each PACKAGECONFIG feature is recorded in the \
+SPDX_INCLUDE_PACKAGECONFIG ??= False
+SPDX_INCLUDE_PACKAGECONFIG[doc] = "If set to True, each PACKAGECONFIG feature is recorded in the \
 build_Build object's build_parameter list as a DictionaryEntry with key \
 'PACKAGECONFIG:<feature>' and value 'enabled' or 'disabled'"
 
@@ -206,11 +206,11 @@ SPDX_DEPLOY_ARTIFACTS_DIR[doc] = "The directory recipe specific directory \
     this is DEPLOY_DIR). A :task- override *must* be used to set this value so \
     that it is scoped to a specific task."
 
-SPDX_DEPLOY_ALLOW_EMPTY = "0"
-SPDX_DEPLOY_ALLOW_EMPTY[doc] = "If set to '1', SPDX deploy task is allowed to \
+SPDX_DEPLOY_ALLOW_EMPTY = False
+SPDX_DEPLOY_ALLOW_EMPTY[doc] = "If set to True, SPDX deploy task is allowed to \
     have no output artifacts. A SPDX document will still be produced, but it \
     will have no output files. This must always be set with a task override, \
-    e.g.: SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = '1'"
+    e.g.: SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = True"
 
 IMAGE_CLASSES:append = " create-spdx-image-3.0"
 SDK_CLASSES += "create-spdx-sdk-3.0"
diff --git a/meta/classes/prexport.bbclass b/meta/classes/prexport.bbclass
index cb478674228..0b4b94dd584 100644
--- a/meta/classes/prexport.bbclass
+++ b/meta/classes/prexport.bbclass
@@ -7,7 +7,7 @@
 PRSERV_DUMPOPT_VERSION = "${PRAUTOINX}"
 PRSERV_DUMPOPT_PKGARCH  = ""
 PRSERV_DUMPOPT_CHECKSUM = ""
-PRSERV_DUMPOPT_COL = "0"
+PRSERV_DUMPOPT_COL = False
 
 PRSERV_DUMPDIR ??= "${LOG_DIR}/db"
 PRSERV_DUMPFILE ??= "${PRSERV_DUMPDIR}/prserv.inc"
@@ -51,7 +51,7 @@ python prexport_handler () {
         import oe.prservice
         #dump meta info of tables
         d = e.data.createCopy()
-        d.setVar('PRSERV_DUMPOPT_COL', "1")
+        d.setVar('PRSERV_DUMPOPT_COL', True)
         retval = oe.prservice.prserv_dump_db(d)
         if not retval:
             bb.error("prexport_handler: export failed!")
diff --git a/meta/classes/remove-libtool.bbclass b/meta/classes/remove-libtool.bbclass
index 2b33413b48d..1e9b2de0dcc 100644
--- a/meta/classes/remove-libtool.bbclass
+++ b/meta/classes/remove-libtool.bbclass
@@ -6,7 +6,7 @@
 
 # This class removes libtool .la files after do_install
 
-REMOVE_LIBTOOL_LA ?= "1"
+REMOVE_LIBTOOL_LA ?= True
 
 remove_libtool_la() {
 	if [ "${@bb.utils.to_boolean(d.getVar('REMOVE_LIBTOOL_LA'), True)}" = "True" ]; then
diff --git a/meta/conf/documentation.conf b/meta/conf/documentation.conf
index 08455ece320..b7a892a9ee0 100644
--- a/meta/conf/documentation.conf
+++ b/meta/conf/documentation.conf
@@ -198,7 +198,7 @@ IMAGE_CLASSES[doc] = "A list of classes that all images should inherit."
 IMAGE_FEATURES[doc] = "The primary list of features to include in an image. Configure this variable in an image recipe."
 IMAGE_FSTYPES[doc] = "Formats of root filesystem images that you want to have created."
 IMAGE_FSTYPES_DEBUGFS[doc] = "Formats of the debug root filesystem images that you want to have created."
-IMAGE_GEN_DEBUGFS[doc] = "When set to '1', generate a companion debug object/source filesystem image."
+IMAGE_GEN_DEBUGFS[doc] = "When set to True, generate a companion debug object/source filesystem image."
 IMAGE_INSTALL[doc] = "Specifies the packages to install into an image. Image recipes set IMAGE_INSTALL to specify the packages to install into an image through image.bbclass."
 IMAGE_LINGUAS[doc] = "Specifies the list of locales to install into the image during the root filesystem construction process."
 IMAGE_NAME[doc] = "The name of the output image files minus the extension."
@@ -281,7 +281,7 @@ MACHINEOVERRIDES[doc] = "Lists overrides specific to the current machine. By def
 MAINTAINER[doc] = "The email address of the distribution maintainer."
 MIRRORS[doc] = "Specifies additional paths from which the OpenEmbedded build system gets source code."
 MLPREFIX[doc] = "Specifies a prefix has been added to PN to create a special version of a recipe or package, such as a Multilib version."
-MODULE_TARBALL_DEPLOY[doc] = "Controls creation of the modules-*.tgz file. Set this variable to "0" to disable creation of this file, which contains all of the kernel modules resulting from a kernel build."
+MODULE_TARBALL_DEPLOY[doc] = "Controls creation of the modules-*.tgz file. Set this variable to False to disable creation of this file, which contains all of the kernel modules resulting from a kernel build."
 MULTIMACH_TARGET_SYS[doc] = "Separates files for different machines such that you can build for multiple target machines using the same output directories."
 
 #N
diff --git a/meta/conf/fragments/yocto-autobuilder/autobuilder.conf b/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
index aa8b9b4c38b..14b1ed17c89 100644
--- a/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
+++ b/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
@@ -7,7 +7,7 @@ PREMIRRORS = ''
 BB_GENERATE_MIRROR_TARBALLS = True
 IMAGE_CLASSES += 'testimage'
 SDK_EXT_TYPE = 'minimal'
-SDK_INCLUDE_TOOLCHAIN = '1'
+SDK_INCLUDE_TOOLCHAIN = True
 ESDK_LOCALCONF_REMOVE:append = 'BB_HASHSERVE'
 SDK_FEATURES += 'go rust'
 PTEST_EXPECT_FAILURE = True
diff --git a/meta/conf/image-fitimage.conf b/meta/conf/image-fitimage.conf
index 640f72718f8..1f0e48eea2a 100644
--- a/meta/conf/image-fitimage.conf
+++ b/meta/conf/image-fitimage.conf
@@ -14,7 +14,7 @@ FIT_SIGN_ALG ?= "rsa3072"
 FIT_PAD_ALG ?= "pkcs-1.5"
 
 # Generate keys for signing Kernel fitImage
-FIT_GENERATE_KEYS ?= "0"
+FIT_GENERATE_KEYS ?= False
 
 # Size of private keys in number of bits
 FIT_SIGN_NUMBITS ?= "3072"
diff --git a/meta/conf/templates/default/local.conf.sample.extended b/meta/conf/templates/default/local.conf.sample.extended
index 7b439507765..f3ae0096bfc 100644
--- a/meta/conf/templates/default/local.conf.sample.extended
+++ b/meta/conf/templates/default/local.conf.sample.extended
@@ -158,7 +158,7 @@
 # debug a remote 'production' system without having to add the debug symbols
 # and sources to remote system.  If IMAGE_FSTYPES_DEBUGFS is not defined, it
 # defaults to IMAGE_FSTYPES.
-#IMAGE_GEN_DEBUGFS = "1"
+#IMAGE_GEN_DEBUGFS = True
 #IMAGE_FSTYPES_DEBUGFS = "tar.gz"
 
 # Incremental rpm image generation, the rootfs would be totally removed
diff --git a/meta/lib/oe/sanity.py b/meta/lib/oe/sanity.py
index f94b3ca6492..358a6335219 100644
--- a/meta/lib/oe/sanity.py
+++ b/meta/lib/oe/sanity.py
@@ -216,7 +216,7 @@ def check_connectivity(d):
                 msg += "    If your ISP or network is blocking the above URL,\n"
                 msg += "    try with another domain name, for example by setting:\n"
                 msg += "    CONNECTIVITY_CHECK_URIS = \"https://www.example.com/\""
-                msg += "    You could also set BB_NO_NETWORK = \"1\" to disable network\n"
+                msg += "    You could also set BB_NO_NETWORK = True to disable network\n"
                 msg += "    access if all required sources are on local disk.\n"
             else:
                 msg = "%s.\n%s" % (err, msg)
diff --git a/meta/lib/oeqa/selftest/cases/clang.py b/meta/lib/oeqa/selftest/cases/clang.py
index e636846e39d..f186b34562f 100644
--- a/meta/lib/oeqa/selftest/cases/clang.py
+++ b/meta/lib/oeqa/selftest/cases/clang.py
@@ -37,7 +37,7 @@ class ClangFamilyBase(OESelftestTestCase):
 
     def setUp(self):
         super().setUp()
-        self.write_config('CLANG_ENABLE_TESTSUITE = "1"')
+        self.write_config('CLANG_ENABLE_TESTSUITE = True')
         self.target_arch = get_bb_var("TARGET_ARCH")
         self.tmpdir = get_bb_var("TMPDIR")
         arches = [a for a in self.ALL_ARCHS if a != self.target_arch]
@@ -45,7 +45,7 @@ class ClangFamilyBase(OESelftestTestCase):
 
     def build_core_image(self):
         features = [
-            'CLANG_ENABLE_TESTSUITE = "1"',
+            'CLANG_ENABLE_TESTSUITE = True',
             'IMAGE_FEATURES += "ssh-server-openssh"',
             'CORE_IMAGE_EXTRA_INSTALL += "{}"'.format(" ".join(self.DEFAULT_PACKAGES))
         ]
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index 49450707187..2fca11e91d2 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -1498,7 +1498,7 @@ UBOOT_MKIMAGE_SIGN_ARGS = "-c 'a smart comment'"
                      3) Dumping the FIT image indicates signature values
                         are present (including for images as enabled via
                         FIT_SIGN_INDIVIDUAL)
-                        This also implies that FIT_GENERATE_KEYS = "1" works.
+                        This also implies that FIT_GENERATE_KEYS = True works.
                      4) Verify the FIT image contains the comments passed via
                         UBOOT_MKIMAGE_SIGN_ARGS once per image and per
                         configuration node.
@@ -1515,7 +1515,7 @@ UBOOT_MKIMAGE_SIGN_ARGS = "-c 'a smart comment'"
         config = """
 # Enable creation of fitImage
 UBOOT_SIGN_ENABLE = True
-FIT_GENERATE_KEYS = "1"
+FIT_GENERATE_KEYS = True
 UBOOT_SIGN_KEYDIR = "${TOPDIR}/signing-keys"
 UBOOT_SIGN_IMG_KEYNAME = "img-oe-selftest"
 UBOOT_SIGN_KEYNAME = "cfg-oe-selftest"
@@ -1528,7 +1528,7 @@ UBOOT_MKIMAGE_SIGN_ARGS = "-c 'a smart comment'"
         self.write_config(config)
         bb_vars = self._fit_get_bb_vars()
 
-        # Ensure new keys are generated and FIT_GENERATE_KEYS = "1" is tested
+        # Ensure new keys are generated and FIT_GENERATE_KEYS = True is tested
         bitbake("kernel-signing-keys-native -c compile -f")
 
         self._gen_atf_tee_dummy_images(bb_vars)
diff --git a/meta/lib/oeqa/selftest/cases/gdbserver.py b/meta/lib/oeqa/selftest/cases/gdbserver.py
index fe1fa6dac1f..240747a34dc 100644
--- a/meta/lib/oeqa/selftest/cases/gdbserver.py
+++ b/meta/lib/oeqa/selftest/cases/gdbserver.py
@@ -19,7 +19,7 @@ class GdbServerTest(OESelftestTestCase):
         target_sys = self.td["TARGET_SYS"]
 
         features = """
-IMAGE_GEN_DEBUGFS = "1"
+IMAGE_GEN_DEBUGFS = True
 IMAGE_FSTYPES += "tar.bz2"
 IMAGE_FSTYPES_DEBUGFS = "tar.bz2"
 CORE_IMAGE_EXTRA_INSTALL = "gdbserver"
diff --git a/meta/lib/oeqa/selftest/cases/imagefeatures.py b/meta/lib/oeqa/selftest/cases/imagefeatures.py
index 87c3da228aa..829784141d6 100644
--- a/meta/lib/oeqa/selftest/cases/imagefeatures.py
+++ b/meta/lib/oeqa/selftest/cases/imagefeatures.py
@@ -278,7 +278,7 @@ SKIP_RECIPE[busybox] = "Don't build this"
       
         image = 'core-image-minimal'
         config = """
-IMAGE_GEN_DEBUGFS = "1"
+IMAGE_GEN_DEBUGFS = True
 IMAGE_FSTYPES_DEBUGFS = "tar.bz2 tar.bz2.sha256sum"
 """
         self.write_config(config)
diff --git a/meta/lib/oeqa/selftest/cases/runtime_test.py b/meta/lib/oeqa/selftest/cases/runtime_test.py
index f431f58c66e..4545bc2c244 100644
--- a/meta/lib/oeqa/selftest/cases/runtime_test.py
+++ b/meta/lib/oeqa/selftest/cases/runtime_test.py
@@ -70,7 +70,7 @@ class TestExport(OESelftestTestCase):
         features += 'TEST_SERVER_IP = "192.168.7.1"\n'
         features += 'TEST_TARGET_IP = "192.168.7.1"\n'
         features += 'TEST_SUITES = "ping"\n'
-        features += 'TEST_EXPORT_SDK_ENABLED = "1"\n'
+        features += 'TEST_EXPORT_SDK_ENABLED = True\n'
         features += 'TEST_EXPORT_SDK_PACKAGES = "nativesdk-tar"\n'
         self.write_config(features)
 
@@ -160,7 +160,7 @@ TEST_RUNQEMUPARAMS += " slirp"
 
         features = '''
 IMAGE_CLASSES:append = " testimage image-combined-dbg"
-IMAGE_GEN_DEBUGFS = "1"
+IMAGE_GEN_DEBUGFS = True
 IMAGE_FSTYPES_DEBUGFS:append = " tar.zst"
 DISTRO_FEATURES:append = " ptest"
 IMAGE_INSTALL:append = " ptest-runner cmake-example-ptest"
diff --git a/meta/lib/oeqa/selftest/cases/spdx.py b/meta/lib/oeqa/selftest/cases/spdx.py
index 41cba2ff9f0..3cb2ad74d36 100644
--- a/meta/lib/oeqa/selftest/cases/spdx.py
+++ b/meta/lib/oeqa/selftest/cases/spdx.py
@@ -180,7 +180,7 @@ class SPDX30Check(SPDX3CheckBase, OESelftestTestCase):
 
             SPDX_INCLUDE_BUILD_VARIABLES = True
             SPDX_INCLUDE_BITBAKE_PARENT_BUILD = True
-            SPDX_INCLUDE_TIMESTAMPS = "1"
+            SPDX_INCLUDE_TIMESTAMPS = True
 
             SPDX_PRETTY = True
             """
@@ -326,7 +326,7 @@ class SPDX30Check(SPDX3CheckBase, OESelftestTestCase):
             task="do_create_spdx",
             extraconf="""\
                 INHERIT += "create-spdx"
-                SPDX_INCLUDE_KERNEL_CONFIG = "1"
+                SPDX_INCLUDE_KERNEL_CONFIG = True
                 """,
         )
 
@@ -348,7 +348,7 @@ class SPDX30Check(SPDX3CheckBase, OESelftestTestCase):
             "tar",
             "{DEPLOY_DIR_SPDX}/{SSTATE_PKGARCH}/builds/build-tar.spdx.json",
             extraconf="""\
-                SPDX_INCLUDE_PACKAGECONFIG = "1"
+                SPDX_INCLUDE_PACKAGECONFIG = True
                 """,
         )
 
diff --git a/meta/recipes-connectivity/bind/bind_9.20.31.bb b/meta/recipes-connectivity/bind/bind_9.20.31.bb
index d982b1f6fc8..f4fe3555e78 100644
--- a/meta/recipes-connectivity/bind/bind_9.20.31.bb
+++ b/meta/recipes-connectivity/bind/bind_9.20.31.bb
@@ -44,7 +44,7 @@ EXTRA_OECONF = " --disable-auto-validation \
 LDFLAGS += "-lz"
 
 # dhcp needs .la so keep them
-REMOVE_LIBTOOL_LA = "0"
+REMOVE_LIBTOOL_LA = False
 
 USERADD_PACKAGES = "${PN}"
 USERADD_PARAM:${PN} = "--system --home ${localstatedir}/cache/bind --no-create-home \
diff --git a/meta/recipes-core/ovmf/ovmf_git.bb b/meta/recipes-core/ovmf/ovmf_git.bb
index e978b5c3c16..e4ceefc3efa 100644
--- a/meta/recipes-core/ovmf/ovmf_git.bb
+++ b/meta/recipes-core/ovmf/ovmf_git.bb
@@ -248,6 +248,6 @@ do_deploy:class-target() {
     fi
 }
 addtask do_deploy after do_compile before do_build
-SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = "1"
+SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = True
 
 BBCLASSEXTEND = "native"
diff --git a/meta/recipes-devtools/clang/clang_git.bb b/meta/recipes-devtools/clang/clang_git.bb
index b11be93ad4a..f394a8f4096 100644
--- a/meta/recipes-devtools/clang/clang_git.bb
+++ b/meta/recipes-devtools/clang/clang_git.bb
@@ -80,7 +80,7 @@ EXTRA_OECMAKE += "-DLLVM_ENABLE_ASSERTIONS=OFF \
 # ("operand out of range" from gas); use the heuristic ranking instead.
 EXTRA_OECMAKE:append:powerpc = " -DCLANGD_DECISION_FOREST=OFF"
 
-CLANG_ENABLE_TESTSUITE ??= "0"
+CLANG_ENABLE_TESTSUITE ??= False
 CLANG_TESTSUITE_FLAGS = "\
                   -DCLANG_INCLUDE_TESTS=ON \
                   -DLLVM_INCLUDE_TESTS=ON \
diff --git a/meta/recipes-devtools/clang/lld_git.bb b/meta/recipes-devtools/clang/lld_git.bb
index 5096b447aff..e1ffd120d95 100644
--- a/meta/recipes-devtools/clang/lld_git.bb
+++ b/meta/recipes-devtools/clang/lld_git.bb
@@ -19,7 +19,7 @@ OECMAKE_SOURCEPATH = "${S}/lld"
 EXTRA_OECMAKE += "-DLLVM_INCLUDE_TESTS=OFF -DLLVM_USE_SYMLINKS=ON \
                   -DLLVM_TABLEGEN_EXE=${STAGING_BINDIR_NATIVE}/llvm-tblgen"
 
-CLANG_ENABLE_TESTSUITE ??= "0"
+CLANG_ENABLE_TESTSUITE ??= False
 LLD_TESTSUITE_FLAGS = "-DLLVM_INCLUDE_TESTS=ON"
 
 EXTRA_OECMAKE:append:class-target = " ${@d.getVar('LLD_TESTSUITE_FLAGS') if bb.utils.to_boolean(d.getVar('CLANG_ENABLE_TESTSUITE'), False) else ''}"
diff --git a/meta/recipes-devtools/clang/llvm_git.bb b/meta/recipes-devtools/clang/llvm_git.bb
index 33b0e50c2ce..943d8d1e0bc 100644
--- a/meta/recipes-devtools/clang/llvm_git.bb
+++ b/meta/recipes-devtools/clang/llvm_git.bb
@@ -80,7 +80,7 @@ PACKAGECONFIG[opt-viewer] = "-DLLVM_TOOL_OPT_VIEWER_BUILD=ON,-DLLVM_TOOL_OPT_VIE
 PACKAGECONFIG[lto] = "-DLLVM_ENABLE_LTO=Full -DLLVM_BINUTILS_INCDIR=${STAGING_INCDIR},,binutils,"
 PACKAGECONFIG[thin-lto] = "-DLLVM_ENABLE_LTO=Thin -DLLVM_BINUTILS_INCDIR=${STAGING_INCDIR},,binutils,"
 
-CLANG_ENABLE_TESTSUITE ??= "0"
+CLANG_ENABLE_TESTSUITE ??= False
 LLVM_TESTSUITE_FLAGS = "\
                   -DLLVM_BUILD_TESTS=ON \
                   -DLLVM_INSTALL_GTEST=ON \
diff --git a/meta/recipes-devtools/python/python3_3.15.3.bb b/meta/recipes-devtools/python/python3_3.15.3.bb
index 86d63f3d409..5589e0b2174 100644
--- a/meta/recipes-devtools/python/python3_3.15.3.bb
+++ b/meta/recipes-devtools/python/python3_3.15.3.bb
@@ -378,8 +378,8 @@ PACKAGESPLITFUNCS += "py_compile_py"
 
 # We want bytecode precompiled .py files (.pyc's) by default
 # but the user may set it on their own conf
-INCLUDE_PYCS ?= "1"
-INCLUDE_PYCS:class-native = "0"
+INCLUDE_PYCS ?= True
+INCLUDE_PYCS:class-native = False
 
 python(){
     import json
diff --git a/meta/recipes-devtools/rust/rust_1.100.1.bb b/meta/recipes-devtools/rust/rust_1.100.1.bb
index 4f0d054a369..33b28d2274b 100644
--- a/meta/recipes-devtools/rust/rust_1.100.1.bb
+++ b/meta/recipes-devtools/rust/rust_1.100.1.bb
@@ -43,7 +43,7 @@ RUST_ALTERNATE_EXE_PATH_NATIVE = "${STAGING_BINDIR_NATIVE}/llvm-config"
 
 # We don't want to use bitbakes vendoring because the rust sources do their
 # own vendoring.
-CARGO_DISABLE_BITBAKE_VENDORING = "1"
+CARGO_DISABLE_BITBAKE_VENDORING = True
 
 # Explicit CARGO_HOME avoids cargo caching in the shared source tree
 CARGO_HOME = "${WORKDIR}/cargo_home"
diff --git a/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb b/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb
index df61a233f50..01b89678352 100644
--- a/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb
+++ b/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb
@@ -47,7 +47,7 @@ FILES:fontconfig-utils = "${bindir}/* ${libexecdir}/*"
 RPROVIDES:fontconfig-utils = "libfontconfig-utils"
 RREPLACES:fontconfig-utils = "libfontconfig-utils"
 RCONFLICTS:fontconfig-utils = "libfontconfig-utils"
-DEBIAN_NOAUTONAME:fontconfig-utils = "1"
+DEBIAN_NOAUTONAME:fontconfig-utils = True
 
 inherit meson pkgconfig gettext
 
diff --git a/meta/recipes-graphics/mesa/mesa.inc b/meta/recipes-graphics/mesa/mesa.inc
index 4e68ddd0f97..ebdfd0470db 100644
--- a/meta/recipes-graphics/mesa/mesa.inc
+++ b/meta/recipes-graphics/mesa/mesa.inc
@@ -284,7 +284,7 @@ python __anonymous() {
         fullp = mlprefix + p + "-mesa" + suffix
         d.appendVar("RRECOMMENDS:" + fullp, " ${MLPREFIX}mesa-megadriver" + suffix)
 
-    d.setVar("DEBIAN_NOAUTONAME:%slibopencl-mesa%s" % (mlprefix, suffix), "1")
+    d.setVar("DEBIAN_NOAUTONAME:%slibopencl-mesa%s" % (mlprefix, suffix), True)
 
     if 'glvnd' in pkgconfig:
         for p in ("libegl", "libglx"):
@@ -299,7 +299,7 @@ python __anonymous() {
                 continue
             fullp = mlprefix + p[1] + "-mesa" + suffix
             pkgs = " " + " ".join(mlprefix + x + suffix for x in p[1:])
-            d.setVar("DEBIAN_NOAUTONAME:" + fullp, "1")
+            d.setVar("DEBIAN_NOAUTONAME:" + fullp, True)
             d.appendVar("RREPLACES:" + fullp, pkgs)
             d.appendVar("RPROVIDES:" + fullp, pkgs)
             d.appendVar("RCONFLICTS:" + fullp, pkgs)
@@ -307,7 +307,7 @@ python __anonymous() {
             # For -dev, the first element is both the Debian and original name
             fullp = mlprefix + p[1] + "-mesa-dev" + suffix
             pkgs = " " + mlprefix + p[1] + "-dev" + suffix
-            d.setVar("DEBIAN_NOAUTONAME:" + fullp, "1")
+            d.setVar("DEBIAN_NOAUTONAME:" + fullp, True)
             d.appendVar("RREPLACES:" + fullp, pkgs)
             d.appendVar("RPROVIDES:" + fullp, pkgs)
             d.appendVar("RCONFLICTS:" + fullp, pkgs)
diff --git a/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb b/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
index b72507c96fe..f0ff82bc596 100644
--- a/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
+++ b/meta/recipes-kernel/kernel-signing-keys/kernel-signing-keys-native.bb
@@ -30,7 +30,7 @@ do_install[noexec] = True
 
 do_compile() {
 	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "False" ] && [ "${@bb.utils.to_boolean(d.getVar('FIT_GENERATE_KEYS'), False)}" = "True" ]; then
-		bbwarn "FIT_GENERATE_KEYS is set to 1 even though UBOOT_SIGN_ENABLE is set to False. The keys will not be generated as they won't be used."
+		bbwarn "FIT_GENERATE_KEYS is set to True even though UBOOT_SIGN_ENABLE is set to False. The keys will not be generated as they won't be used."
 	fi
 
 	if [ "${@d.getBool('UBOOT_SIGN_ENABLE')}" = "True" ] && [ "${@bb.utils.to_boolean(d.getVar('FIT_GENERATE_KEYS'), False)}" = "True" ]; then
diff --git a/meta/recipes-kernel/linux/linux-dummy.bb b/meta/recipes-kernel/linux/linux-dummy.bb
index 39716ec7b16..e1b6a4a830f 100644
--- a/meta/recipes-kernel/linux/linux-dummy.bb
+++ b/meta/recipes-kernel/linux/linux-dummy.bb
@@ -23,7 +23,7 @@ FILES:kernel-vmlinux = ""
 ALLOW_EMPTY:kernel-vmlinux = True
 DESCRIPTION:kernel-vmlinux = "Kernel vmlinux meta package"
 
-SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = "1"
+SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = True
 
 INHIBIT_DEFAULT_DEPS = True
 
diff --git a/meta/recipes-support/libsoup/libsoup_3.8.1.bb b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
index 4a03d9feccf..0fa3995b759 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
@@ -74,7 +74,7 @@ do_install_ptest:append() {
 # and will therefore become subject to renaming by debian.bbclass. Prevent
 # renaming in order to keep the package name consistent regardless of whether
 # gnome support is enabled or disabled.
-DEBIAN_NOAUTONAME:${PN} = "1"
+DEBIAN_NOAUTONAME:${PN} = True
 
 # glib-networking is needed for SSL, proxies, etc.
 RRECOMMENDS:${PN} = "glib-networking"
diff --git a/scripts/crosstap b/scripts/crosstap
index 5aa72f14d44..744fc4558c2 100755
--- a/scripts/crosstap
+++ b/scripts/crosstap
@@ -178,7 +178,7 @@ adding 'dbg-pkgs' to EXTRA_IMAGE_FEATURES or adding "image-combined-dbg" to
 USER_CLASSES. I.e add this line 'USER_CLASSES += "image-combined-dbg"' to
 local.conf file.
 
-Or you may use IMAGE_GEN_DEBUGFS="1" option, and then after build you need
+Or you may use IMAGE_GEN_DEBUGFS = True option, and then after build you need
 recombine/unpack image and image-dbg tarballs and pass resulting dir location
 with --sysroot option.
 """
@@ -360,7 +360,7 @@ To enable most out of systemtap the following site.conf or local.conf
 configuration is recommended:
 
 # enables symbol + target binaries rootfs-dbg in workspace
-IMAGE_GEN_DEBUGFS = "1"
+IMAGE_GEN_DEBUGFS = True
 IMAGE_FSTYPES_DEBUGFS = "tar.bz2"
 USER_CLASSES += "image-combined-dbg"
 
@@ -392,7 +392,7 @@ IMAGE_INSTALL:append = " systemtap"
 
     option_parser.add_option("-y", "--sysroot", dest="sysroot",
                              help="explicitely specify image sysroot location. May need to use it in case "
-                             "when IMAGE_GEN_DEBUGFS=\"1\" option is used and recombined with symbols "
+                             "when IMAGE_GEN_DEBUGFS = True option is used and recombined with symbols "
                              "in different location",
                              metavar="DIR")
 
diff --git a/scripts/lib/devtool/ide_sdk.py b/scripts/lib/devtool/ide_sdk.py
index 48254cff223..ba498a2f1a8 100644
--- a/scripts/lib/devtool/ide_sdk.py
+++ b/scripts/lib/devtool/ide_sdk.py
@@ -416,7 +416,7 @@ class RecipeImage:
         # already provide, to avoid duplicate/conflicting settings.
         lines = []
         if not self.base_image_gen_debugfs:
-            lines.append('IMAGE_GEN_DEBUGFS = "1"')
+            lines.append('IMAGE_GEN_DEBUGFS = True')
         if nfs == 'rootfs':
             if 'tar' not in self.base_image_fstypes:
                 lines.append('IMAGE_FSTYPES:append = " tar"')
