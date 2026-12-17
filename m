Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17242.1797501336725829241
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:55:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=LemwCN0+;
 spf=pass (domain: sifive.com, ip: 74.125.82.179, mailfrom: nylon.chen@sifive.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso782599eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797501336; x=1798106136; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RURBPgv5VpkKvWjU5o3hJ/Ntk7ym23GXmDrJGlLglSw=;
        b=LemwCN0+h227B9pE1Hm9NGVQRIceOrDuhy2PRtJSFjbfOncLF3Dw8DahBHoCmZ1Jmc
         QV8kO2hHnOp+LuKB2D7YKZvrFPfrM8rxnniak6xJ9E8TlC2JywvijckEmcUWV33o896v
         2mlpR0MAH9CjlwK0y4RacFE1XVSulkpH5kUz5eJi3f8XFGN1L+SUpRrHxUlbZNRKZr0y
         s5S0mInxV9xsY4o7DvBonU6hHKpuNoaZKB2EztaHDY6wmh9XVvBcI9dJyLyBYr4fCCkr
         hxLeZ24t/vMcVeMCH4cQ58jFdDHE0zrZB2OFLjcIMDFDugwSciLY6bvS++Npn+iqedEV
         AAqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501336; x=1798106136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RURBPgv5VpkKvWjU5o3hJ/Ntk7ym23GXmDrJGlLglSw=;
        b=l2jf6fzrFTObl8ddCJetsjtyDgyj0yttsOpwSq82qamoj7swY1VcjPsYD33BDig7sJ
         luE9BhtLyvD10Zq4f1IJNhRAeSmALfavRV+S3zWZGPsDJzvEVyFJK5VDHlS88133Xa+T
         HF4tMtpNy6szHyG3mCUtbIqW2zpvEic2QGqp89Qt+kn0pi1xcgNGQjU10t12vxUU7E8p
         D0t+Xkz6sIrNJxk+Vz6wCzTUy3rOnEWNr1RIyhqOH+OfjW+JdD7fMYviMYuZ7DFfYwV1
         DiFoyy+QE5IpP0/aZ1T0NTs+80Tb1NGPONCzN9bY0Iu5PmPLJ5+t+510PhyYs/Ue1b/E
         PaDw==
X-Gm-Message-State: AB4q+uGfVQpcqSy/1gRyMpwP2P6x2gS2Zk2cQpuFG/UyY3Y+F3kVZ7dv
	EWesmMMh2hRXjjROo5oU82RHMellyyExd8pY7E5jduIQhllGN5Sv8PBOWSWf0Ge4Y1u4Os+qcOc
	mSQ9bzwhB+4FxdO4W6Msb1VTJ0f4kVw1B7gtapXwm49Kuzbq8XHdfYcNvlI8wh1IJv2Dsb+vUoA
	4GpnlsOAfzVPx7Dsz6s6QelmAbYa2Y57Dms0lvto4mWLg2K3NQ1rulLQYG3UsQGaA+Pz4=
X-Gm-Gg: AZFdTZdi7jxefSx8NySbn28JpDgbqaQ160FdbGZicJu7lip+iuOfCg1cQs4ox4mTVid
	aVbPp201+21yd+S4bmLy1aZhA/IPSYcSBPoIM7cDorvgPzx9SpzNZRA/BH5+12hUtiGCHJ5g2xj
	1yBWE/1z4GdvnnRVzrwhzck7kOJSnq1GHJwknAcsWmDjxu3op7AGjTdIq37U9XA+yKMN0uby07a
	9aF0CgXfag7ywJbrMSxwh9HL8dV5xthHj5vzsAbdTxh3ijzSTY+t3Xl3xxKvA8HzPR13yT3Qmw7
	J6rs7FvBkbNt1adWkGreQUhZnZX06vn8TNm3yxQBmdnmoyc2yBvnWg91wOpfD+qvdHGZoIB0ah2
	z6GsHNvTMyw/dgIytHhTNHBzgnq/GtzrW4WkfMV+dUkD0nZ2Rmi/izr/RQJHWXcmpAqoGFfbKPe
	kwqwdiI6lOQwhNN/XEm7m/rkWQhude8ifnLbYr6f3QjZwNisGZxTubOFj3x94bZ6bj8a+PQydYH
	Q7/GX3Hf2dVYjH47IEd9OSE8Rf5azZod7Ebiwc0nvj6vudn5jwhjERm9d9+bXaA+TaBp4K8PM5J
	YcFNoCk1T+wUmumwJcIsEcA8V0HG2gw+hS3CSoz7uKnvyNeZlq5WRKXqPZd2a1xEbiy+
X-Received: by 2002:a05:7300:cb84:b0:386:a816:ca16 with SMTP id 5a478bee46e88-38a725d0fd9mr1566191eec.15.1797501335850;
        Thu, 17 Dec 2026 01:55:35 -0800 (PST)
Return-Path: <nylon.chen@sifive.com>
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm13406683eec.19.2026.12.17.01.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:55:35 -0800 (PST)
From: "Nylon Chen" <nylon.chen@sifive.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.perrot@bootlin.com,
	ross.burton@arm.com,
	raj.khem@gmail.com,
	quaresma.jose@gmail.com,
	meta-arm@lists.yoctoproject.org,
	peter.lin@sifive.com,
	nylon.chen@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	michelangelo.desimone@sifive.com
Subject: [RFC PATCH 3/4] optee-test: add recipe for OP-TEE test suite
Date: Thu, 17 Dec 2026 01:55:10 -0800
Message-ID: <20261217095511.909837-4-nylon.chen@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217095511.909837-1-nylon.chen@sifive.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:00:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253175
Content-Type: text/plain; charset="utf-8"

Move the generic optee-test (xtest) recipe out of meta-arm. The
Arm-only FF-A/SPMC conditional logic (EXTRA_OEMAKE/RDEPENDS gated on
the optee-spmc-test MACHINE_FEATURE) is dropped from this generic
recipe; it depends on meta-arm/Trusted-Services packages and belongs
in a meta-arm bbappend instead.

xtest requires a running OP-TEE secure world (/dev/tee*) to execute,
which a plain ptest image does not provide, so optee-test is added to
PTESTS_PROBLEMS in ptest-packagelists.inc rather than PTESTS_FAST/SLOW;
without this oe-core's QA check fails the build with [missing-ptest].

Pinned to upstream release 4.11.0; SRCREV verified against the
upstream 4.11.0 git tag.

Tested by building optee-test for MACHINE=qemuarm64 and
MACHINE=qemuriscv64.

AI-Generated: Claude Code, Claude Sonnet 5.5
Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 meta/conf/distro/include/maintainers.inc      |  1 +
 .../distro/include/ptest-packagelists.inc     |  2 +
 meta/recipes-security/optee/optee-test.inc    | 61 +++++++++++++++++++
 .../optee/optee-test/run-ptest                | 52 ++++++++++++++++
 .../optee/optee-test_4.11.0.bb                | 11 ++++
 5 files changed, 127 insertions(+)
 create mode 100644 meta/recipes-security/optee/optee-test.inc
 create mode 100755 meta/recipes-security/optee/optee-test/run-ptest
 create mode 100644 meta/recipes-security/optee/optee-test_4.11.0.bb

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index 093990b1fe..f98db5b3fc 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -586,6 +586,7 @@ RECIPE_MAINTAINER:pn-opkg-utils = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-optee-client = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-optee-os = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-optee-os-tadevkit = "Unassigned <unassigned@yoctoproject.org>"
+RECIPE_MAINTAINER:pn-optee-test = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-orc = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-os-release = "Ross Burton <ross.burton@arm.com>"
 RECIPE_MAINTAINER:pn-ovmf = "Unassigned <unassigned@yoctoproject.org>"
diff --git a/meta/conf/distro/include/ptest-packagelists.inc b/meta/conf/distro/include/ptest-packagelists.inc
index aaa736811f..2008f4b13d 100644
--- a/meta/conf/distro/include/ptest-packagelists.inc
+++ b/meta/conf/distro/include/ptest-packagelists.inc
@@ -197,6 +197,7 @@ PTESTS_PROBLEMS:append:libc-musl:qemux86-64 = " perl gnutls libarchive"
 #    libpam \ # Needs pam DISTRO_FEATURE
 #    mdadm \ # tests are flaky in AB.
 #    numactl \ # qemu not (yet) configured for numa; all tests are skipped
+#    optee-test \ # Needs OP-TEE firmware and a running secure world (/dev/tee*), not available in a plain ptest image
 
 PTESTS_PROBLEMS = "\
     ruby \
@@ -207,5 +208,6 @@ PTESTS_PROBLEMS = "\
     libpam \
     mdadm \
     numactl \
+    optee-test \
     python3-license-expression \
 "
diff --git a/meta/recipes-security/optee/optee-test.inc b/meta/recipes-security/optee/optee-test.inc
new file mode 100644
index 0000000000..8786d1bb5a
--- /dev/null
+++ b/meta/recipes-security/optee/optee-test.inc
@@ -0,0 +1,61 @@
+SUMMARY = "OP-TEE sanity testsuite"
+DESCRIPTION = "Open Portable Trusted Execution Environment - Test suite"
+HOMEPAGE = "https://www.op-tee.org/"
+
+LICENSE = "BSD-2-Clause AND GPL-2.0-only"
+
+inherit python3native ptest
+inherit deploy
+require optee.inc
+
+DEPENDS = "optee-client optee-os-tadevkit python3-cryptography-native openssl"
+DEPENDS:append:toolchain-clang = " lld-native"
+
+SRC_URI = "git://github.com/OP-TEE/optee_test.git;protocol=https;${OPTEE_SRC_URI_BRANCH_OR_TAG} \
+           file://run-ptest \
+          "
+
+B = "${WORKDIR}/build"
+
+EXTRA_OEMAKE += "TA_DEV_KIT_DIR=${TA_DEV_KIT_DIR} \
+                 OPTEE_OPENSSL_EXPORT=${STAGING_INCDIR} \
+                 CROSS_COMPILE_HOST=${HOST_PREFIX} \
+                 CROSS_COMPILE_TA=${HOST_PREFIX} \
+                 O=${B} \
+               "
+
+CFLAGS += "-Wno-error=deprecated-declarations"
+
+do_compile() {
+    cd ${S}
+    # Top level makefile doesn't seem to handle parallel make gracefully
+    oe_runmake xtest
+    oe_runmake ta
+    oe_runmake test_plugin
+}
+do_compile[cleandirs] = "${B}"
+
+do_install () {
+    install -D -p -m0755 ${B}/xtest/xtest ${D}${bindir}/xtest
+
+    # install path should match the value set in optee-client/tee-supplicant
+    # default TEEC_LOAD_PATH is /lib
+    mkdir -p ${D}${nonarch_base_libdir}/optee_armtz/
+    install -D -p -m0444 ${B}/ta/*/*.ta ${D}${nonarch_base_libdir}/optee_armtz/
+    mkdir -p ${D}${libdir}/tee-supplicant/plugins
+    install -D -p -m0444 ${B}/supp_plugin/*.plugin ${D}${libdir}/tee-supplicant/plugins/
+}
+
+do_deploy () {
+    install -d ${DEPLOYDIR}/${MLPREFIX}optee/ta
+    install -m 644 ${B}/ta/*/*.elf ${DEPLOYDIR}/${MLPREFIX}optee/ta
+}
+
+addtask deploy before do_build after do_install
+
+FILES:${PN} += "${nonarch_base_libdir}/optee_armtz/ \
+                ${libdir}/tee-supplicant/plugins/ \
+               "
+
+# Imports machine specific configs from staging to build
+PACKAGE_ARCH = "${MACHINE_ARCH}"
diff --git a/meta/recipes-security/optee/optee-test/run-ptest b/meta/recipes-security/optee/optee-test/run-ptest
new file mode 100755
index 0000000000..ba88c14d3f
--- /dev/null
+++ b/meta/recipes-security/optee/optee-test/run-ptest
@@ -0,0 +1,52 @@
+#!/bin/sh
+xtest | awk '
+
+    # Escapes the special characters in a string so that, when
+    # included in a regex, it represents a literal match
+    function regx_escape_literal(str,    ret) {
+        ret = str
+        gsub(/[\[\]\^\$\.\*\?\+\{\}\\\(\)\|]/ , "\\\\&", str)
+        return str
+    }
+
+    # Returns the simple test formatted name
+    function name(n,    ret) {
+        ret = n
+        gsub(/\./, " ", ret)
+        return ret
+    }
+
+    # Returns the simple test formatted result
+    function result(res) {
+        if(res ~ /OK/) {
+            return "PASS"
+        } else if(res ~ /FAILED/) {
+            return "FAIL"
+        }
+    }
+
+    function parse(name, description,     has_subtests, result_line) {
+        has_subtests = 0
+
+        # Consume every line up to the result line
+        result_line = "  " regx_escape_literal(name) " (OK|FAILED)"
+        do {
+            getline
+
+            # If this is a subtest (denoted by an "o" bullet) then subparse
+            if($0 ~ /^o /) {
+                parse($2, description " : " substr($0, index($0, $3)))
+                has_subtests = 1
+            }
+        } while ($0 !~ result_line)
+
+        # Only print the results for the deepest nested subtests
+        if(!has_subtests) {
+            print result($2) ": " name(name) " - " description
+        }
+    }
+
+    # Start parsing at the beginning of every test (denoted by a "*" bullet)
+    /^\* / { parse($2, substr($0, index($0, $3))) }
+
+'
diff --git a/meta/recipes-security/optee/optee-test_4.11.0.bb b/meta/recipes-security/optee/optee-test_4.11.0.bb
new file mode 100644
index 0000000000..5568b61506
--- /dev/null
+++ b/meta/recipes-security/optee/optee-test_4.11.0.bb
@@ -0,0 +1,11 @@
+require recipes-security/optee/optee-test.inc
+
+# v4.11.0
+SRCREV = "179740b43809069ee567d58ebd8e0f85ef8168e2"
+
+LIC_FILES_CHKSUM = "file://LICENSE.md;md5=a8fa504109e4cd7ea575bc49ea4be560 \
+                    file://LICENSE-BSD;md5=dca16d6efa93b55d0fd662ae5cd6feeb \
+                    file://LICENSE-GPL;md5=10e86b5d2a6cb0e2b9dcfdd26a9ac58d \
+                   "
+
+CFLAGS += "-Wno-error=unterminated-string-initialization"
-- 
2.43.7

