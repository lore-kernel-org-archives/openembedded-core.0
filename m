Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51233.1797864953692853323
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:55:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=LDhv+XMj;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7EE6BC10B72
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3559860360
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:55:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8FE32103C0F9C;
	Mon, 21 Dec 2026 15:55:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797864947; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NVHBlMZoISJpmGhfLo8Qhvs0b+qakXkR5hQjQBX+93w=;
	b=LDhv+XMj+q5vZPyD1eBx/+HNULCDNg+pVeMt0uKJK5wz/Bict5esVYC6lZ3ClOA3Bu+ls4
	Csrfp/JOD5RJ/iyHqJx444xf9Zc/n9PAF/RxRtJXnfA7xH/WdOCCXtLQz0RroiJPoyiyIb
	JtkYDOxYF0iWEg02joZUEvZZFjrTej1S26EgNeNAFUlvPv2/aIySRAGN5k2t1Ww3uN39mE
	idlIfexJDRTML0nS/PdTZcxTI8qbQINsuHGI3OWhKZ82despfs0tuj1kYvnpJtTH+FqLMH
	9VExMX8ufrDIgKu5d+vI06gBF+XAeXn918C4zNwg5jMiX+fyXIP7XzBqjtyRHw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Mon, 21 Dec 2026 15:55:26 +0100
Subject: [PATCH 1/2] scripts/contrib: add convert-boolean-variables to help
 convert to booleans
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-identify-boolean-variables-v1-1-0e25149d5c07@bootlin.com>
References: <20261221-identify-boolean-variables-v1-0-0e25149d5c07@bootlin.com>
In-Reply-To: <20261221-identify-boolean-variables-v1-0-0e25149d5c07@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9251;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=Pd2mbVXD5qKvGIqdY0OtiW28uWECN8vQeRxwVmcxgLo=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKT3kE9YSQ3r0EnVSuV9WqdXNjIs5m1G3aBjXa
 MAAK/RmrrmJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayk95AAKCRDRgEFAKaOo
 Ngj3D/9oXLQ24+v0HFbfiQZugjocDq33cF3l9p9ZutDp/tNAOpYpKY7kJbTC/HVxRlZu05NU0Tk
 3SXYkyY6JMU5TvcVGMNCZt7CfxHumF+9WWxe41AWCqyqkEyANfFFKYxxrIvno5hFCAUGb9mrlSC
 nzaPfep2fgO0As7jqej4j0Xg7nwE4V6IuFam1WIHY2cfJja43JEpUY/b5RdSP/KaJdOS/jtxUz1
 hRXw3ZHpsRXFZBHro+dZ1HoFq5K9Wq3WuTG/Dp4NFgTvK8z0FN4OQUhD9Jkt5xz1C02LymljEJb
 KLrDHNrDKEZ3j1cOb17AiLA47Fu/x3cyISDSi8UtmRgHImq1j146+FmGbZCPGMPAMqjQrThxr0V
 ZD9OXgcbOSv2NVlTkklvObDiIDNGm8hbrVn+zjzHpO/qn7k0wWBV8bWe49VA9yLMEJXZAOZXRYn
 YHd010+OmJ1c5BkJtE7NNTiBPNyA56KHV7Al6S/XgngjlVC1HZHt8Fq2uOiYclOVCcYUba3pYb/
 gaECJo/mSvaFeitdeDLGFxRhvFP8zrQnYLL67gni0jJRkAmNcYxJsxRuoJCPxxqVhzp3ZDGPTLb
 xgpOCkWt30WcY2CoPBgIkt0fjhKCTzr7+8yvSjLCzPjFMUe8Pfjyrj2flLTS34UnvPFe+BdOkn9
 zCP+GCcJJTEmLUQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:55:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253476

In order to have a way to keep track of converted boolean variables, add
a contrib script that helps users converting layers to use the new
syntax. It uses regular expressions to try and find occurrences of the
old syntax, and tries to give a suggestion for how to switch to the new
value. It also tries to avoid matching false-positives: PACKAGECONFIG
freeform flash, inline Python expressions or variables referencing others.

The script can also be used to keep track of newly converted variables
as they get converted.

Example output for meta-virtualization as of writing:

$ ./openembedded-core/scripts/contrib/convert-boolean-variables --path ./meta-virtualization --path ./meta-openembedded
Processing directory './meta-virtualization'
./meta-virtualization/recipes-kernel/lopper/lopper_git.bb:24: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-virtualization/recipes-containers/docker-compose/docker-compose_git.bb:91: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-virtualization/recipes-containers/nerdctl/nerdctl_git.bb:97: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-virtualization/recipes-containers/incus/incus_git.bb:59: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-virtualization/recipes-containers/k3s/k3s_git.bb:241: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-virtualization/recipes-extended/xen/xtf_git.bb:54: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-virtualization/recipes-extended/xvisor/xvisor_git.bb:50: convert to 'INHIBIT_PACKAGE_STRIP = True'
Processing directory './meta-openembedded'
./meta-openembedded/meta-oe/dynamic-recipes/meta-oe-python/recipes-devtools/bcc/bcc_0.37.0.bb:59: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-openembedded/meta-oe/recipes-benchmark/libhugetlbfs/libhugetlbfs_2.24.bb:83: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-openembedded/meta-oe/recipes-extended/etcd/etcd_3.5.7.bb:31: convert to 'INHIBIT_PACKAGE_STRIP = True'
./meta-openembedded/meta-initramfs/recipes-devtools/klibc/klibc.inc:66: convert to 'INHIBIT_PACKAGE_STRIP = True'

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 scripts/contrib/convert-boolean-variables | 223 ++++++++++++++++++++++++++++++
 1 file changed, 223 insertions(+)

diff --git a/scripts/contrib/convert-boolean-variables b/scripts/contrib/convert-boolean-variables
new file mode 100755
index 0000000000..0c21765fe4
--- /dev/null
+++ b/scripts/contrib/convert-boolean-variables
@@ -0,0 +1,223 @@
+#!/usr/bin/env python3
+#
+# Try and find old syntax in layers for new boolean variables and flags.
+#
+# Copyright (C) 2026 Antonin Godard
+#
+# SPDX-License-Identifier: GPL-2.0-only
+#
+
+import argparse
+import os
+import re
+import sys
+
+VARIABLES = (
+    "ALLOW_EMPTY",
+    "BB_GENERATE_MIRROR_TARBALLS",
+    "BB_GENERATE_SHALLOW_TARBALLS",
+    "BB_LOG_HOST_STAT_ON_FAILURE",
+    "BB_LOG_HOST_STAT_ON_INTERVAL",
+    "BB_NO_NETWORK",
+    "BUILD_IMAGES_FROM_FEEDS",
+    "CARGO_DISABLE_BITBAKE_VENDORING",
+    "CCACHE_DISABLE",
+    "CLANG_ENABLE_TESTSUITE",
+    "CLEANBROKEN",
+    "DEBIAN_NOAUTONAME",
+    "DEBUG_BUILD",
+    "ENABLE_WIDEC",
+    "EXCLUDE_FROM_SHLIBS",
+    "EXCLUDE_FROM_WORLD",
+    "EXEWRAPPER_ENABLED",
+    "FIT_GENERATE_KEYS",
+    "FIT_KERNEL_SIGN_ENABLE",
+    "FIT_SIGN_INDIVIDUAL",
+    "GIDOCGEN_ENABLED",
+    "GI_DATA_ENABLED",
+    "GTKDOC_ENABLED",
+    "IMAGE_GEN_DEBUGFS",
+    "INCLUDE_PYCS",
+    "INHIBIT_DEFAULT_DEPS",
+    "INHIBIT_PACKAGE_DEBUG_SPLIT",
+    "INHIBIT_PACKAGE_STRIP",
+    "INHIBIT_SYSROOT_STRIP",
+    "INITRAMFS_IMAGE_BUNDLE",
+    "KCONFIG_CONFIG_ENABLE_MENUCONFIG",
+    "KERNELDEV_VERSIONED_PACKAGE",
+    "KERNEL_DEBUG",
+    "KERNEL_DEVICETREE_BUNDLE",
+    "KERNEL_DTBVENDORED",
+    "KERNEL_VERSION_SANITY_SKIP",
+    "LICENSE_CREATE_PACKAGE",
+    "MODULE_TARBALL_DEPLOY",
+    "NPM_INSTALL_DEV",
+    "OVERLAYFS_ETC_CREATE_MOUNT_DIRS",
+    "OVERLAYFS_ETC_EXPOSE_LOWER",
+    "OVERLAYFS_ETC_USE_ORIG_INIT_NAME",
+    "PACKAGE_DEBUG_STATIC_SPLIT",
+    "PACKAGE_STRIP_STATIC",
+    "PRSERV_DUMPOPT_COL",
+    "PTEST_EXPECT_FAILURE",
+    "QEMU_USE_KVM",
+    "REMOVE_LIBTOOL_LA",
+    "RPM_EXTRA_PKGDATA",
+    "SANITY_USE_EVENTS",
+    "SBOM_CVE_CHECK_SHOW_WARNINGS",
+    "SDK_CUSTOM_TEMPLATECONF",
+    "SDK_INCLUDE_NATIVESDK",
+    "SDK_INCLUDE_PKGDATA",
+    "SDK_INCLUDE_TOOLCHAIN",
+    "SDK_RELOCATE_AFTER_INSTALL",
+    "SKIP_LDCONFIG_POSTINST_FRAGMENT",
+    "SPDX_DEPLOY_ALLOW_EMPTY",
+    "SPDX_INCLUDE_BITBAKE_PARENT_BUILD",
+    "SPDX_INCLUDE_BUILD_VARIABLES",
+    "SPDX_INCLUDE_COMPILED_SOURCES",
+    "SPDX_INCLUDE_KERNEL_CONFIG",
+    "SPDX_INCLUDE_PACKAGECONFIG",
+    "SPDX_INCLUDE_SOURCES",
+    "SPDX_INCLUDE_TIMESTAMPS",
+    "SPDX_PRETTY",
+    "SSTATE_HASHEQUIV_REPORT_TASKDATA",
+    "SSTATE_SKIP_CREATION",
+    "SSTATE_VERIFY_SIG",
+    "TESTIMAGE_AUTO",
+    "TEST_EXPORT_SDK_ENABLED",
+    "UBOOT_INITIAL_ENV_BINARY",
+    "UBOOT_INITIAL_ENV_BINARY_REDUND",
+    "UBOOT_SIGN_ENABLE",
+    "UPSTREAM_CHECK_COMMITS",
+    "UPSTREAM_VERSION_UNKNOWN",
+    "USE_DEPMOD",
+)
+
+# specific flags that have been converted
+FLAGS_SPECIFIC = (
+    "ARCHIVER_MODE[diff]",
+    "ARCHIVER_MODE[dumpdata]",
+    "ARCHIVER_MODE[recipe]",
+)
+
+# general flags that have been converted
+FLAGS_GENERIC = (
+    "[export]",
+    "[fakeroot]",
+    "[func]",
+    "[network]",
+    "[nodeprrecs]",
+    "[noexec]",
+    "[nostamp]",
+    "[python]",
+    "[quieterrors]",
+    "[task]",
+    "[unexport]",
+)
+
+_COMMON_RE = (r"\s+"
+              r"(?P<op>[^\s]*=)"
+              r"\s+"
+              r"(\"|')(?P<val>[^\"]+)\"")
+
+OLD_SYNTAX_EXACT_RE = re.compile(
+    rf"(?P<expr>{'|'.join([re.escape(expr) for expr in VARIABLES + FLAGS_SPECIFIC])})" + _COMMON_RE
+)
+
+OLD_SYNTAX_FLAGS_RE = re.compile(
+    rf"(?P<expr>{'|'.join([r'[^\s]+' + re.escape(expr) for expr in FLAGS_GENERIC])})" + _COMMON_RE
+)
+
+
+def parse_arguments() -> argparse.Namespace:
+    parser = argparse.ArgumentParser(description="Identify string variables")
+
+    parser.add_argument("--skip-ext",
+                        action="append",
+                        default=[],
+                        help="Additional file suffixes to skip when processing (e.g. '.foo')")
+
+    parser.add_argument("--path",
+                        action="append",
+                        default=None,
+                        dest="paths",
+                        help="Paths to walk in, can be specified multiple times (default: cwd)")
+
+    return parser.parse_args()
+
+
+def old_syntax(line: str):
+    for r in [OLD_SYNTAX_EXACT_RE, OLD_SYNTAX_FLAGS_RE]:
+        m = re.match(r, line)
+        if m:
+            expr, val = m.group("expr"), m.group("val")
+            if "PACKAGECONFIG" in expr:
+                # PACKAGECONFIG options can be anything, including our converted flags, skip
+                continue
+            if val.startswith("${@"):
+                # skip values starting with Python expressions
+                continue
+            if re.match(r'^\$\{[A-Z_]+\}$', val):
+                # skip values that are references to other variables
+                continue
+            return expr, m.group("op"), val
+
+    return None, None, None
+
+
+def try_guess_newval(val: str):
+    if val in ("y", "yes", "1", "true"):
+        return "True"
+    elif val in ("n", "no", "0", "false"):
+        return "False"
+
+    return None
+
+
+def processfile(fn: str):
+    try:
+        with open(fn, "r") as f:
+            for i, line in enumerate(f.readlines()):
+                expr, op, val = old_syntax(line)
+                if not expr:
+                    continue
+
+                newval = try_guess_newval(val)
+                if newval:
+                    print(f"{fn}:{i + 1}: convert to '{expr} {op} {newval}'")
+                    continue
+
+                print(f"{fn}:{i + 1}: convert to '{expr} {op} True' or '{expr} {op} False'")
+    except UnicodeDecodeError:
+        pass
+
+
+def main():
+    args = parse_arguments()
+
+    ourname = os.path.basename(sys.argv[0])
+    skip_ext = [".html", ".patch", ".m4", ".diff"] + args.skip_ext
+
+    if not args.paths:
+        args.paths = [os.getcwd()]
+
+    print("WARNING: this script can make mistakes! Review the output carefully"
+          " and otherwise see the migration guide for the full list of converted"
+          " variables and flags: "
+          "https://docs.yoctoproject.org/dev/migration-guides/migration-6.2.html")
+
+    for p in args.paths:
+        print(f"Processing directory '{p}'")
+        for root, _, files in os.walk(p):
+            for file in files:
+                if file == ourname:
+                    continue
+                fn = os.path.join(root, file)
+                if os.path.islink(fn):
+                    continue
+                if "/.git/" in fn or any(fn.endswith(ext) for ext in skip_ext):
+                    continue
+                processfile(fn)
+
+
+if __name__ == "__main__":
+    main()

-- 
2.56.0

