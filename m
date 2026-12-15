Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.103367.1797350481586657501
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:01:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Nan3biL9;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so93225f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797350480; x=1797955280; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yGQv64Vm2eApXmiK+/3cz5rkTh8A611UToMPSdvi148=;
        b=Nan3biL9GuqryjmVDELTFe6OZFEo+194O/ex2oQaLior8TQsCODWs5OPmaL3MQvLQY
         vWOMi4/1jiFRY3FA1cStqNRx54i3gBqRZm5GCaTAyRai7o4rwaroM6h7JSD3i74VUTEe
         G+ktpOKH9NXM2Hor5XNar+AUJeY/XC+HPOlp4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350480; x=1797955280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yGQv64Vm2eApXmiK+/3cz5rkTh8A611UToMPSdvi148=;
        b=OADyPxjlj9mPa+8PeMbc6sezNgPbsOat/YBK9mLZXy9nCvbWc+rHaltFiY6bT/AWwS
         7+fDIMgSK/S6kK9/AJWV+Z8EAi5Jtb5+KtizPGM6i33srz4B29w3krjBnSnqRS3EM5pv
         OEohHqiCRpgHzgJuC0KcGs47u2tl9vhbxSfb2oRGXGiaY5UOeQOWIzESY5UUR00i47Hf
         rw4o3R5WgxMg9y8xyhrINm9EOoZlbNf0VejAFuqO42Fib0ycHz8Z9S8I6AK/x77U1T6V
         Yn3C+F/fB+eRcKmcMVW/drpD0Hwu5o4CnxHny8UhkbOEsOFCObJGsccHVaNzKSYxyivB
         ONUQ==
X-Gm-Message-State: AB4q+uHWJovBGJ1Snf/k3oT4tMvm1C+O7hM/aKKqy9+pbmmk2m8lP6hO
	/BPvAvs9MJTYxFbbw9NAqv1sCxtui4lvmjaHKSvx7rmBe/gID7s4jSe8+WwzryLr0doPhrcAHab
	IjHTQ528=
X-Gm-Gg: AZFdTZdP6yyhooLdvHVrePE8GABqhgE2jPJ5phs0pNqsXtegZt3Jn3uVD+b6I2kopcV
	2jiwiXAHQmdrIcvgQ+pJONAbYbNjVDkOSwTBrFcuJmMKCm7rimGygls5XGxCOKcGAoS7f7dgIqv
	NRHr1QiajZ2Crn0Xeys8Ou2vFYXYBWt4WQpE8Qkmu0gcXj0yks+rRowUCaq8ZJrK1+ZqzQdOUFk
	LWQN75rSB8FbmBM5mYFUv7W/JM13a4IcpTuahrO+7qW9FwQjv6WPOAtMZLqUGp0jzdHQsS2uoIk
	g/1MJniJsVagz3URVMp+5XKwlzuCCTLVc70F/Az6tsWyLXF1rtz3YQstrcX9ANTvfBXwncF4on8
	0GucqlfOOvbzO6tbbFQqhro3fGa+5Wom34HVTvDSR3JmKUYo1A0fSdclJUXt5I68yfe38JXrBlw
	6lU2tlxevvgUcZCkp1XzgufJ6+iRIjc4YYn32eZg/MmywmPjJFmcy2Z19GidObUwgjG4o6rgabu
	MQ/x8b5KL1mo3lQ86k7vgTSbnOPMiCcGJcd1Ezi5JMlRKQs6NHCYyzfVpwFa31+qHlGtWqP6ccv
	RpgZkeyenQUD2jRFE4W0lx4kkCdc3BXPD3G8ostCTDfReUdUyu3/7vYV
X-Received: by 2002:a05:6000:1448:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4e5590ceb61mr20148447f8f.57.1797350478832;
        Tue, 15 Dec 2026 08:01:18 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4419846f8f.16.2026.12.15.08.01.17
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:01:17 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/6] classes/recipes: Use booleans for the SPDX variables
Date: Tue, 15 Dec 2026 16:01:09 +0000
Message-ID: <20261215160111.477877-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
References: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:01:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252916
Content-Type: text/plain; charset="utf-8"

Switch the values for SPDX_PRETTY, SPDX_INCLUDE_BITBAKE_PARENT_BUILD,
SPDX_INCLUDE_BUILD_VARIABLES, SPDX_INCLUDE_COMPILED_SOURCES and
SPDX_INCLUDE_SOURCES are to use booleans.

Update the [doc] strings, tests and comment to match.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes/create-spdx-3.0.bbclass          |  6 +++---
 meta/classes/spdx-common.bbclass              | 14 +++++++-------
 meta/conf/fragments/yocto/sbom-cve-check.conf |  2 +-
 meta/lib/oeqa/selftest/cases/spdx.py          |  8 ++++----
 scripts/contrib/improve_kernel_cve_report.py  |  2 +-
 5 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/meta/classes/create-spdx-3.0.bbclass b/meta/classes/create-spdx-3.0.bbclass
index 1318eddfb27..058de417bf8 100644
--- a/meta/classes/create-spdx-3.0.bbclass
+++ b/meta/classes/create-spdx-3.0.bbclass
@@ -11,12 +11,12 @@ SPDX_VERSION = "3.0.1"
 # The list of SPDX profiles generated documents will conform to
 SPDX_PROFILES ?= "core build software simpleLicensing security"
 
-SPDX_INCLUDE_BUILD_VARIABLES ??= "0"
-SPDX_INCLUDE_BUILD_VARIABLES[doc] = "If set to '1', the bitbake variables for a \
+SPDX_INCLUDE_BUILD_VARIABLES ??= False
+SPDX_INCLUDE_BUILD_VARIABLES[doc] = "If set to True, the bitbake variables for a \
     recipe will be included in the Build object. This will most likely result \
     in non-reproducible SPDX output"
 
-SPDX_INCLUDE_BITBAKE_PARENT_BUILD ??= "0"
+SPDX_INCLUDE_BITBAKE_PARENT_BUILD ??= False
 SPDX_INCLUDE_BITBAKE_PARENT_BUILD[doc] = "Report the parent invocation of bitbake \
     for each Build object. This allows you to know who invoked bitbake to perform \
     a build, but will result in non-reproducible SPDX output."
diff --git a/meta/classes/spdx-common.bbclass b/meta/classes/spdx-common.bbclass
index 222c1b8fbec..5ca6fc113ad 100644
--- a/meta/classes/spdx-common.bbclass
+++ b/meta/classes/spdx-common.bbclass
@@ -27,13 +27,13 @@ SPDXRUNTIMEDEPLOY = "${SPDXDIR}/runtime-deploy"
 SPDXRECIPESBOMDEPLOY = "${SPDXDIR}/recipes-bom-deploy"
 SPDXDEPLOYSBOMDEPLOY = "${SPDXDIR}/deploy-bom-deploy"
 
-SPDX_INCLUDE_SOURCES ??= "0"
-SPDX_INCLUDE_SOURCES[doc] = "If set to '1', include source code files in the \
+SPDX_INCLUDE_SOURCES ??= False
+SPDX_INCLUDE_SOURCES[doc] = "If set to True, include source code files in the \
     SPDX output. This will create File objects for all source files used during \
     the build. Note: This significantly increases SBOM size and generation time."
 
-SPDX_INCLUDE_COMPILED_SOURCES ??= "0"
-SPDX_INCLUDE_COMPILED_SOURCES[doc] = "If set to '1', include compiled source \
+SPDX_INCLUDE_COMPILED_SOURCES ??= False
+SPDX_INCLUDE_COMPILED_SOURCES[doc] = "If set to True, include compiled source \
     files (object files, etc.) in the SPDX output. This automatically enables \
     SPDX_INCLUDE_SOURCES. Note: This significantly increases SBOM size."
 
@@ -46,8 +46,8 @@ SPDX_NAMESPACE_PREFIX ??= "http://spdx.org/spdxdocs"
 SPDX_NAMESPACE_PREFIX[doc] = "The URI prefix used for SPDX document namespaces. \
     Combined with other identifiers to create unique document URIs."
 
-SPDX_PRETTY ??= "0"
-SPDX_PRETTY[doc] = "If set to '1', generate human-readable formatted JSON output \
+SPDX_PRETTY ??= False
+SPDX_PRETTY[doc] = "If set to True, generate human-readable formatted JSON output \
     with indentation and line breaks. If '0', generate compact JSON output. \
     Pretty formatting makes files larger but easier to read."
 
@@ -93,7 +93,7 @@ python () {
     from oe.cve_check import extend_cve_status
     extend_cve_status(d)
     if bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_COMPILED_SOURCES")):
-        d.setVar("SPDX_INCLUDE_SOURCES", "1")
+        d.setVar("SPDX_INCLUDE_SOURCES", True)
 }
 
 def create_spdx_source_deps(d):
diff --git a/meta/conf/fragments/yocto/sbom-cve-check.conf b/meta/conf/fragments/yocto/sbom-cve-check.conf
index df439995720..90a97e59454 100644
--- a/meta/conf/fragments/yocto/sbom-cve-check.conf
+++ b/meta/conf/fragments/yocto/sbom-cve-check.conf
@@ -18,4 +18,4 @@ SRC_URI:pn-sbom-cve-check-update-cvelist-native = "git://github.com/CVEProject/c
 SRC_URI:pn-sbom-cve-check-update-nvd-native = "git://github.com/fkie-cad/nvd-json-data-feeds.git;branch=main;protocol=https;destsuffix="
 
 SPDX_INCLUDE_VEX = "all"
-SPDX_INCLUDE_COMPILED_SOURCES:pn-linux-yocto = "1"
+SPDX_INCLUDE_COMPILED_SOURCES:pn-linux-yocto = True
diff --git a/meta/lib/oeqa/selftest/cases/spdx.py b/meta/lib/oeqa/selftest/cases/spdx.py
index 17484df5919..41cba2ff9f0 100644
--- a/meta/lib/oeqa/selftest/cases/spdx.py
+++ b/meta/lib/oeqa/selftest/cases/spdx.py
@@ -105,7 +105,7 @@ class SPDX30Check(SPDX3CheckBase, OESelftestTestCase):
             "gcc",
             "{DEPLOY_DIR_SPDX}/{SSTATE_PKGARCH}/builds/build-gcc.spdx.json",
             extraconf="""\
-                SPDX_INCLUDE_SOURCES = "1"
+                SPDX_INCLUDE_SOURCES = True
                 """,
         )
 
@@ -178,11 +178,11 @@ class SPDX30Check(SPDX3CheckBase, OESelftestTestCase):
             SPDX_IMPORTS += "host"
             SPDX_IMPORTS_host_spdxid = "{HOST_SPDXID}"
 
-            SPDX_INCLUDE_BUILD_VARIABLES = "1"
-            SPDX_INCLUDE_BITBAKE_PARENT_BUILD = "1"
+            SPDX_INCLUDE_BUILD_VARIABLES = True
+            SPDX_INCLUDE_BITBAKE_PARENT_BUILD = True
             SPDX_INCLUDE_TIMESTAMPS = "1"
 
-            SPDX_PRETTY = "1"
+            SPDX_PRETTY = True
             """
         )
         extraconf_hash = hashlib.sha1(EXTRACONF.encode("utf-8")).hexdigest()
diff --git a/scripts/contrib/improve_kernel_cve_report.py b/scripts/contrib/improve_kernel_cve_report.py
index 0b15395e360..7732b9ce73e 100755
--- a/scripts/contrib/improve_kernel_cve_report.py
+++ b/scripts/contrib/improve_kernel_cve_report.py
@@ -10,7 +10,7 @@
 # It creates a new json file with updated CVE information
 #
 # Compiled files can be extracted adding the following in local.conf
-# SPDX_INCLUDE_COMPILED_SOURCES:pn-linux-yocto = "1"
+# SPDX_INCLUDE_COMPILED_SOURCES:pn-linux-yocto = True
 #
 # Tested with the following CVE sources:
 # - https://git.kernel.org/pub/scm/linux/security/vulns.git
