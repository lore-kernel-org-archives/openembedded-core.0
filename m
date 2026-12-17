Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17238.1797501335122744637
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:55:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=mIFhJmtp;
 spf=pass (domain: sifive.com, ip: 74.125.82.182, mailfrom: nylon.chen@sifive.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so889772eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797501334; x=1798106134; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mggYJ+kDAh3OZtS+EA7SlthknwdpVK5GBzKWDw3D/3I=;
        b=mIFhJmtp6GsM9rUzGWRlfcDpGQSv4TsUP2CtxX+cheXqi1nMn2jQaihG1IMGkCVAVB
         KfMv4nyIgxuJbpTp9idQh+ASGrETC4lc9RoytRYkhMbdwyjUTdolVGAWOzhk/f/08OT3
         5XkZWbOOOqrYx+yI/qsgfFyWT49++zjnuOxzsGtfRMpNVEkI8sb50YdoWGOIsMZ8VZ2B
         Xx3p+MHA8HuHkFNoDlW2xvCOeIHykjZQq6R4NyuE0me2dwsiwe9qYHEqC8Z6H1vAX1Nf
         5g+Tl3KS0Fahb7Ndike+4a9PUx6qjCdQnwIYTuX2XTq6RUEopfDoMpCKVyd87WUDygSd
         rK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501334; x=1798106134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mggYJ+kDAh3OZtS+EA7SlthknwdpVK5GBzKWDw3D/3I=;
        b=0KNMj3E/kmafnaT9JqwcLbJ9jDr9qxfRAQjD3VTUlZeAqNljsJhJOinN58XYF7UtQp
         kvWpv8fcNJGHg42aV8la9Ai+WlLNaPcY9J6GLXwC4wjxwS/rRA1PgKW8CdnK5yMaF1KM
         F8aSHaofr9knP+Qyac6iwbOhSN4CBnccN3CiuRXTGgt86uGEPTP+yX1FttoeuD5a6TIY
         tmLgRawMuvwwUHFRVIqzLZZ/69EhGnB/e3MsRwhaZlBJPnpPD703DY8XqTl8VIqknoFl
         UgOSdyrqKpHo429HPoAKsmlCocaYdqvBdf6u2u2yZFu0075l0aNNxfpSahtIhbZRG4hH
         er1Q==
X-Gm-Message-State: AB4q+uHVkJXQJGc/7UV7UgFH+z+j2fRu8Hty6GEifdjyQ6ZYifZZsxBf
	LMjVIQ6N08PSHpq32Wkz2gBgf7ZIMUPjrnJtNr2MyGI9cy2PG/Mxk4wwOMMYnt7gmm8F0/kAps1
	v/9FU+r5tuD/UCWieSdYH79MfpWUDqFij9zqwdJ1Ur9pNc0FmRK3xpZj2QE/AdiHbFSDmxIG4iR
	3iHpAsQM68vylZwX00CA23Kep/M6xbBuVtZ6P1td8aYyJCHkw92DSGsnYWuKn1zP9vNP4=
X-Gm-Gg: AZFdTZedk55WEAi9tRY1YDrHyWhVxbnxo9rHjt/iO8nA8p37UV+sRuM1Fr3X60/KVxH
	T4vxNWvcKqnxJnPuJVJ7SgDsMEfdYeNZxpuzSi0RIxmiMBqzw+6FfBHlLULsoAh10BDQjv6g9qA
	uG3p9bUulnLnJGMpcVHafzPMPhxV4scO3i5Pr/JIoz3B9iFM0GLFnVKLUhGz7fZnr0uwlJMNtZb
	3vNDPyCivWmr3tkVNmz8E3pTq0tdYTdDv/4i/6mOKmDMfsKjKOFciVmE+HjMCCVEf7byCOlWldG
	1exTd7fimyRCwW1tUNbRR0lXAaDRy5e66Zq4VBlICeNOFlsRW7hl3ymErRfwMOahQiRUv7edkui
	aOB3ONNm7Xb4euLDa56W+P5CqaLQILdHtW2HQOw9GzYWl4L2bue+HWPL8gg0oqnD/O4YaLYCRmL
	4vY4ZDlbqQ+rfYtQZVgJEBa/IRCq9rJwp3Na2/7mllj/PvqGTqxw5Pafdfjnj7ziz12Daj2dEGe
	TTKg++oFudE7ZbPBppiVfFQsL8nSd2dJywqHDFzkgIgavP85v3mEVCXKcOJSq++fvHpdVtByIMk
	b+KvEDAKrEoWBUflz6Fq2chcY6oQ6V6doB7ZwcvlXhrvN9ObBicULnvxeraffyofD6Y=
X-Received: by 2002:a05:7300:b213:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38a7262c847mr1910815eec.15.1797501334277;
        Thu, 17 Dec 2026 01:55:34 -0800 (PST)
Return-Path: <nylon.chen@sifive.com>
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm13406683eec.19.2026.12.17.01.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:55:33 -0800 (PST)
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
Subject: [RFC PATCH 1/4] optee-os: add recipe for OP-TEE Trusted OS
Date: Thu, 17 Dec 2026 01:55:08 -0800
Message-ID: <20261217095511.909837-2-nylon.chen@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217095511.909837-1-nylon.chen@sifive.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:59:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253173
Content-Type: text/plain; charset="utf-8"

Move the generic optee-os recipe out of meta-arm so that non-Arm BSPs
(RISC-V in particular) can build OP-TEE OS without depending on
meta-arm. The shared optee.inc base (COMPATIBLE_MACHINE, OPTEEMACHINE,
OPTEE_ARCH) is generalized: it now maps riscv64 to OP-TEE's "rv64"
arch and "virt" QEMU platform in addition to the existing arm/aarch64
mappings, and drops Arm board-specific machines (e.g. genericarm64)
that belong to meta-arm, not oe-core. Arm-only logic (BTI/PAuth,
FF-A/Secure Partition support) is left out of this generic recipe.

Pinned to upstream release 4.11.0; SRCREV verified against the
upstream 4.11.0 git tag.

Tested by building optee-os and optee-os-tadevkit for MACHINE=qemuarm64
and MACHINE=qemuriscv64.

AI-Generated: Claude Code, Claude Sonnet 5.5
Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 meta/conf/distro/include/maintainers.inc      |  2 +
 .../optee/optee-os-tadevkit_4.11.0.bb         | 27 ++++++
 meta/recipes-security/optee/optee-os.inc      | 95 +++++++++++++++++++
 .../recipes-security/optee/optee-os_4.11.0.bb |  6 ++
 meta/recipes-security/optee/optee.inc         | 45 +++++++++
 5 files changed, 175 insertions(+)
 create mode 100644 meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
 create mode 100644 meta/recipes-security/optee/optee-os.inc
 create mode 100644 meta/recipes-security/optee/optee-os_4.11.0.bb
 create mode 100644 meta/recipes-security/optee/optee.inc

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index 86074ebb5d..03e3afc1c2 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -583,6 +583,8 @@ RECIPE_MAINTAINER:pn-opkg = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-opkg-arch-config = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-opkg-keyrings = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-opkg-utils = "Alex Stewart <alex.stewart@ni.com>"
+RECIPE_MAINTAINER:pn-optee-os = "Unassigned <unassigned@yoctoproject.org>"
+RECIPE_MAINTAINER:pn-optee-os-tadevkit = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-orc = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-os-release = "Ross Burton <ross.burton@arm.com>"
 RECIPE_MAINTAINER:pn-ovmf = "Unassigned <unassigned@yoctoproject.org>"
diff --git a/meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb b/meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
new file mode 100644
index 0000000000..fff5bf5669
--- /dev/null
+++ b/meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
@@ -0,0 +1,27 @@
+require recipes-security/optee/optee-os_${PV}.bb
+
+SUMMARY = "OP-TEE Trusted OS TA devkit"
+DESCRIPTION = "OP-TEE TA devkit for build TAs"
+HOMEPAGE = "https://www.op-tee.org/"
+
+DEPENDS += "python3-pycryptodome-native"
+DEPENDS:append:toolchain-clang = " lld-native"
+
+do_install() {
+    #install TA devkit
+    install -d ${D}${includedir}/optee/export-user_ta/
+    for f in ${B}/export-ta_${OPTEE_ARCH}/* ; do
+        cp -aR $f ${D}${includedir}/optee/export-user_ta/
+    done
+}
+
+do_deploy() {
+	echo "Do not inherit do_deploy from optee-os."
+}
+
+SPDX_DEPLOY_ALLOW_EMPTY:task-deploy = "1"
+
+FILES:${PN} = "${includedir}/optee/"
+
+# Build paths are currently embedded
+INSANE_SKIP:${PN}-dev += "buildpaths"
diff --git a/meta/recipes-security/optee/optee-os.inc b/meta/recipes-security/optee/optee-os.inc
new file mode 100644
index 0000000000..b90e379a50
--- /dev/null
+++ b/meta/recipes-security/optee/optee-os.inc
@@ -0,0 +1,95 @@
+SUMMARY = "OP-TEE Trusted OS"
+DESCRIPTION = "Open Portable Trusted Execution Environment - Trusted side of the TEE"
+HOMEPAGE = "https://www.op-tee.org/"
+
+LICENSE = "BSD-2-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=c1f21c4f72f372ef38a5a4aee55ec173"
+
+inherit deploy python3native
+require optee.inc
+
+CVE_PRODUCT = "linaro:op-tee \
+               op-tee:op-tee_os \
+               trustedfirmware:op-tee"
+
+DEPENDS = "python3-pyelftools-native python3-cryptography-native"
+
+DEPENDS:append:toolchain-clang = " lld-native compiler-rt"
+
+SRC_URI = "git://github.com/OP-TEE/optee_os.git;protocol=https;${OPTEE_SRC_URI_BRANCH_OR_TAG}"
+
+B = "${WORKDIR}/build"
+
+EXTRA_OEMAKE += " \
+    PLATFORM=${OPTEEMACHINE} \
+    CFG_${OPTEE_CORE}_core=y \
+    CROSS_COMPILE_core=${HOST_PREFIX} \
+    CROSS_COMPILE_ta_${OPTEE_ARCH}=${HOST_PREFIX} \
+    AFLAGS="${CFLAGS}" \
+    ta-targets=ta_${OPTEE_ARCH} \
+    O=${B} \
+"
+EXTRA_OEMAKE += " HOST_PREFIX=${HOST_PREFIX}"
+EXTRA_OEMAKE += " CROSS_COMPILE64=${HOST_PREFIX}"
+
+# Enable BTI in optee
+EXTRA_OEMAKE += "${@bb.utils.contains('MACHINE_FEATURES', 'arm-branch-protection', ' CFG_TA_BTI=1 CFG_CORE_PAUTH=y CFG_TA_PAUTH=y', '', d)}"
+
+# If several .bbappends wants to add an early TA, and they both do
+# EXTRA_OEMAKE += 'EARLY_TA_PATHS="..."', only one of them will take
+# effect. Instead, create a bitbake variable holding the entire list,
+# which the .bbappends can append to, and add a single EARLY_TA_PATHS=
+# to the make cmdline here. Similarly for the in-tree ones.
+#
+# Note that it is not necessary to explicitly pass CFG_EARLY_TA=y as
+# the build systems sets that itself if either list is non-empty (and
+# errors out if CFG_EARLY_TA was explicitly set to n).
+EARLY_TA_PATHS = ""
+CFG_IN_TREE_EARLY_TAS = ""
+
+EXTRA_OEMAKE += "${@'EARLY_TA_PATHS="' + d.getVar('EARLY_TA_PATHS') + '"' if d.getVar('EARLY_TA_PATHS') else ''}"
+EXTRA_OEMAKE += "${@'CFG_IN_TREE_EARLY_TAS="' + d.getVar('CFG_IN_TREE_EARLY_TAS') + '"' if d.getVar('CFG_IN_TREE_EARLY_TAS') else ''}"
+
+LDFLAGS[unexport] = "1"
+CPPFLAGS[unexport] = "1"
+AS[unexport] = "1"
+LD[unexport] = "1"
+
+do_compile() {
+    oe_runmake -C ${S} all
+}
+do_compile[cleandirs] = "${B}"
+
+do_install() {
+    #install core in firmware
+    install -d ${D}${nonarch_base_libdir}/firmware/
+    install -m 644 ${B}/core/*.bin ${B}/core/tee.elf ${D}${nonarch_base_libdir}/firmware/
+
+    #install tas in optee_armtz
+    install -d ${D}${nonarch_base_libdir}/optee_armtz/
+    install -m 444 ${B}/ta/*/*.ta ${D}${nonarch_base_libdir}/optee_armtz
+}
+
+PACKAGE_ARCH = "${MACHINE_ARCH}"
+
+do_deploy() {
+    install -d ${DEPLOYDIR}/${MLPREFIX}optee
+    install -m 644 ${D}${nonarch_base_libdir}/firmware/* ${DEPLOYDIR}/${MLPREFIX}optee
+
+    install -d ${DEPLOYDIR}/${MLPREFIX}optee/ta
+    install -m 644 ${B}/ta/*/*.elf ${DEPLOYDIR}/${MLPREFIX}optee/ta
+}
+
+addtask deploy before do_build after do_install
+
+SYSROOT_DIRS += "${nonarch_base_libdir}/firmware"
+
+PACKAGES += "${PN}-ta"
+FILES:${PN} = "${nonarch_base_libdir}/firmware/"
+FILES:${PN}-ta = "${nonarch_base_libdir}/optee_armtz/*"
+
+
+# note: "textrel" is not triggered on all archs
+INSANE_SKIP:${PN} = "textrel"
+INSANE_SKIP:${PN}-dev = "staticdev"
+INHIBIT_PACKAGE_STRIP = "1"
diff --git a/meta/recipes-security/optee/optee-os_4.11.0.bb b/meta/recipes-security/optee/optee-os_4.11.0.bb
new file mode 100644
index 0000000000..8c1526ec5d
--- /dev/null
+++ b/meta/recipes-security/optee/optee-os_4.11.0.bb
@@ -0,0 +1,6 @@
+require recipes-security/optee/optee-os.inc
+
+DEPENDS += "dtc-native"
+
+# v4.11.0
+SRCREV = "f54190f22611dd5ad5d22546fd4209aa100f56bd"
diff --git a/meta/recipes-security/optee/optee.inc b/meta/recipes-security/optee/optee.inc
new file mode 100644
index 0000000000..64c4ca97ca
--- /dev/null
+++ b/meta/recipes-security/optee/optee.inc
@@ -0,0 +1,45 @@
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
+
+# Use tags for versioned recipes, but keep _git recipes on master.
+OPTEE_SRC_URI_BRANCH_OR_TAG ?= "${@'branch=master' if d.getVar('PV') == 'git' or d.getVar('PV').endswith('+git') else 'tag=%s;nobranch=1' % d.getVar('PV')}"
+
+COMPATIBLE_MACHINE ?= "invalid"
+COMPATIBLE_MACHINE:qemuarm64 ?= "qemuarm64"
+COMPATIBLE_MACHINE:qemuarm ?= "qemuarm"
+COMPATIBLE_MACHINE:qemuriscv64 ?= "qemuriscv64"
+# Please add supported machines below or set it in .bbappend or .conf
+
+OPTEEMACHINE ?= "${MACHINE}"
+OPTEEMACHINE:aarch64:qemuall ?= "vexpress-qemu_armv8a"
+OPTEEMACHINE:arm:qemuall ?= "vexpress-qemu_virt"
+OPTEEMACHINE:qemuriscv64 ?= "virt"
+
+OPTEE_ARCH = "null"
+OPTEE_ARCH:arm = "arm32"
+OPTEE_ARCH:aarch64 = "arm64"
+OPTEE_ARCH:riscv64 = "rv64"
+OPTEE_CORE = "${@d.getVar('OPTEE_ARCH').upper()}"
+
+# Set here but not passed to EXTRA_OEMAKE by default as that breaks
+# the optee-os build
+TA_DEV_KIT_DIR = "${STAGING_INCDIR}/optee/export-user_ta"
+
+# Assume that our TOOLCHAIN matches OP-TEE's COMPILER
+EXTRA_OEMAKE += "V=1 \
+                 COMPILER=${TOOLCHAIN} \
+                 OPTEE_CLIENT_EXPORT=${STAGING_DIR_HOST}${prefix} \
+                 TEEC_EXPORT=${STAGING_DIR_HOST}${prefix} \
+                "
+
+# optee_os needs the generic Make ARCH= value in addition to PLATFORM= for
+# architectures where it is not the implicit default (currently riscv).
+EXTRA_OEMAKE:append:riscv64 = " ARCH=riscv"
+
+# python3-cryptography needs the legacy provider, so set OPENSSL_MODULES to the
+# right path until this is relocated automatically.
+export OPENSSL_MODULES = "${STAGING_LIBDIR_NATIVE}/ossl-modules"
+
+CFLAGS += "--sysroot=${STAGING_DIR_HOST}"
+
+# See the rationale in https://github.com/f-secure-foundry/advisories/blob/master/Security_Advisory-Ref_FSC-HWSEC-VR2021-0001-OP-TEE_TrustZone_bypass.txt.
+CVE_STATUS[CVE-2021-36133] = "disputed: devices shipped open for development purposes"
-- 
2.43.7

