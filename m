Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28114.1798453633370379620
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iLF7Lt4B;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9738028eec.0
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453633; x=1799058433; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GK0+OSEwPd6zE748TY1xdG467kfYc/4Ai21zSi9xVrI=;
        b=iLF7Lt4BrDuigsgF+ENKCb/qwK/EjEajU5EVhJkWmDRBXzLplYwCoWlyMpL49I8k43
         XbI6JVKP7g/AnNlwUI3kwDIstQmHeP/D5H++9Fn8FMXRmAlkpaYwDvH+OnVPqV6qYE6h
         RDGYvzWSDgJbZ9dsI0JraGrAnJhxxekJ2bxRb33K5iqbfZ03Cg8RSBh36FUHWFDfQRSz
         /vBLFjenDEwcog3nKCNEhaGiPQ7nh1IC7sKnqehY2YAkIhyL66OrGdPwOJMlTYLEXS4S
         NaCOjrf673ONm9e4vfhmkgYZ8rq8Det66hE600ilTYentohTCxvDijUqXLpfQKzZ9u7A
         jxKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453633; x=1799058433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GK0+OSEwPd6zE748TY1xdG467kfYc/4Ai21zSi9xVrI=;
        b=cAeosqeRJhldRO7c4evgmYWLbS4Dpg9wzvpDbov+LYxHMlh9VcsrlGgt4ZoaICJTfk
         sUU1cqdFvfjTP5mpvfmZVvoMX3BSmGgHGNaj4vb9d2xBSX5w97EvrXUTaYOe6i0xfsKv
         GQoUIhJmn+Z7D/j7Dwcy5Nesp3GMLoNmhpC8UmRCk5DuXL/rZ2I4eegbQooaWcH9qya8
         GTLN29i24Uy1EIjeV3+npZBdMxmeQ/RxeQiCkVw+uyp5tPWu30qAmXa6saGHMLmJCdS3
         EpkW+v7Fii56WhbsAWOIe+FOI8snVRDVxXYWcQzsa02c0ylbO+/v2rtcikxL6GXDl0Ri
         zsSQ==
X-Gm-Message-State: AB4q+uHKtEh+NLl5b3gMDpRSWR0sQqVQMdBDlg8XnCGaHBPeEwxZksJl
	0946tsdlpDnlEGK78+Pl/LRqcmFXq/Vqcj6cntd87ezJJfrGzIHkoyrYK//8zBBN
X-Gm-Gg: AZFdTZfwYgYWTI1j6gqyrV6o8UWMcurwXfDCEz4aot8Uj0Dc6AXI8/8HhNY3eseMxjN
	065g9u9BXvpgA82IW2AZ7mpNxqqIBC20bppNS7xQH3K9LINIBlmeqPcDXFSxg4VcY9ymGJhnRY8
	WlViyPmZB4KcBBDxy5zfPaB0LJmN1faCAVEt7UT5NX1X9wh6GfAvZpcBqdgYkXkBPsEPGFL5Yic
	PuqID2XIEtTySfCN1DIWY/w3cpWDvZA+UWOyUsGHxyNFTdqzFpIpvpMG6ygq2GBluuqJvjLVaQf
	+zG4h7HWEXCN0s9+ep7NS7XOhhU3fp4qg1YY10u3E4Dm/wDHoyJ/qr8PdcAq2dJmPVoeOYW7FT4
	+Mlcdo6KW/+80aH8RG4OW3Qvgi5Ae3nBmVp9XV+e/0QHBe94kIoYjd+anCsUx4Ctp/OpSNbgOFk
	dYAXjNQPnUIvefGc4mvHHsv83ACKKwy8ikjzQYMn7u5nWv0Uy7nfMgQ89S2v9zVknu6VtbsAgAh
	BoK7jzWX6iWosIP+DAIcH5T8VJjyLh9GOY1qTBgXzcwMcFxVAho4ZmL0yB4spXzHmzr2EFX5dSi
	HH5msfIBXTxJJc+E/HmccV2hRoIg+/Wla1NAB50Batlw8/rnc6+nki9FSot7BqwoPpbXRErL
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id 5a478bee46e88-38b2794c2e7mr29383245eec.28.1798453632560;
        Mon, 28 Dec 2026 02:27:12 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:12 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 2/8] classes/insane: add host-libs QA check for native and cross
Date: Mon, 28 Dec 2026 19:26:54 +0900
Message-ID: <20261228102700.758394-3-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228102700.758394-1-yamane07ynct@gmail.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253750
Content-Type: text/plain; charset="utf-8"

Native and cross recipes have no do_package_qa, so nothing noticed when a
configure script picked up a library from the build host. The binaries then
fail on another host which reuses the sstate, with errors such as "version
GLIBC_2.xx not found" that do not point to the cause.

Check the libraries that these binaries need when the sysroot is populated,
and warn about those which are neither in the recipe nor in its native
sysroot. The C library, libxcrypt and the compiler runtime are allowed, as
they come from uninative. A recipe which uses another library of the host
on purpose can add it to QA_HOST_LIBS_ALLOWED.

Limitations:
- A library can only be reported on a host where it is installed.
- Only names are compared, so a library of the host is missed if one with
  the same name is in the sysroot.
- Libraries loaded with dlopen() are not checked.

[YOCTO #14986]

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 .../host-libs/host-libs-exe-cross.bb          |  8 ++
 .../host-libs/host-libs-exe-native.bb         |  8 ++
 .../host-libs/host-libs-lib-native.bb         |  8 ++
 .../recipes-test/host-libs/host-libs.inc      | 16 ++++
 meta/classes-global/insane.bbclass            | 86 ++++++++++++++++++-
 meta/conf/documentation.conf                  |  1 +
 meta/lib/oeqa/selftest/cases/insane.py        | 52 +++++++++++
 7 files changed, 178 insertions(+), 1 deletion(-)
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-exe-cross.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-exe-native.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-lib-native.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs.inc
 create mode 100644 meta/lib/oeqa/selftest/cases/insane.py

diff --git a/meta-selftest/recipes-test/host-libs/host-libs-exe-cross.bb b/meta-selftest/recipes-test/host-libs/host-libs-exe-cross.bb
new file mode 100644
index 0000000000..22f20bf524
--- /dev/null
+++ b/meta-selftest/recipes-test/host-libs/host-libs-exe-cross.bb
@@ -0,0 +1,8 @@
+require host-libs.inc
+
+inherit cross
+
+do_install() {
+	install -d ${D}${bindir}
+	install -m 0755 host-libs-exe ${D}${bindir}
+}
diff --git a/meta-selftest/recipes-test/host-libs/host-libs-exe-native.bb b/meta-selftest/recipes-test/host-libs/host-libs-exe-native.bb
new file mode 100644
index 0000000000..0678d5f77b
--- /dev/null
+++ b/meta-selftest/recipes-test/host-libs/host-libs-exe-native.bb
@@ -0,0 +1,8 @@
+require host-libs.inc
+
+inherit native
+
+do_install() {
+	install -d ${D}${bindir}
+	install -m 0755 host-libs-exe ${D}${bindir}
+}
diff --git a/meta-selftest/recipes-test/host-libs/host-libs-lib-native.bb b/meta-selftest/recipes-test/host-libs/host-libs-lib-native.bb
new file mode 100644
index 0000000000..9a9cbea0ae
--- /dev/null
+++ b/meta-selftest/recipes-test/host-libs/host-libs-lib-native.bb
@@ -0,0 +1,8 @@
+require host-libs.inc
+
+inherit native
+
+do_install() {
+	install -d ${D}${libdir}
+	install -m 0755 libhostlibs.so.1 ${D}${libdir}
+}
diff --git a/meta-selftest/recipes-test/host-libs/host-libs.inc b/meta-selftest/recipes-test/host-libs/host-libs.inc
new file mode 100644
index 0000000000..1a3851d529
--- /dev/null
+++ b/meta-selftest/recipes-test/host-libs/host-libs.inc
@@ -0,0 +1,16 @@
+SUMMARY = "Test recipe for the host-libs QA check"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+S = "${UNPACKDIR}"
+
+# Every recipe builds both the program and its library, but installs only one of
+# them. The library is left out of host-libs-exe-* on purpose: without a
+# dependency on host-libs-lib-native it looks like a library which was found on
+# the build host.
+do_compile() {
+	echo "int hostlibs(void) { return 0; }" > lib.c
+	echo "int hostlibs(void); int main(void) { return hostlibs(); }" > exe.c
+	${CC} ${CFLAGS} ${LDFLAGS} -shared -fPIC -Wl,-soname,libhostlibs.so.1 lib.c -o libhostlibs.so.1
+	${CC} ${CFLAGS} ${LDFLAGS} exe.c libhostlibs.so.1 -o host-libs-exe
+}
diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insane.bbclass
index dfde40bab9..65cba7cc2e 100644
--- a/meta/classes-global/insane.bbclass
+++ b/meta/classes-global/insane.bbclass
@@ -39,7 +39,7 @@ CHECKLAYER_REQUIRED_TESTS = "\
 
 # Elect whether a given type of error is a warning or error, they may
 # have been set by other files.
-WARN_QA ?= "32bit-time native-last pep517-backend"
+WARN_QA ?= "32bit-time host-libs native-last pep517-backend"
 ERROR_QA ?= "\
     already-stripped arch buildpaths build-deps debug-deps dev-deps dev-elf dev-so empty-dirs file-rdeps \
     ldflags libdir missing-ptest rpaths staticdev textrel version-going-backwards \
@@ -53,6 +53,16 @@ FAKEROOT_QA = "host-user-contaminated"
 FAKEROOT_QA[doc] = "QA tests which need to run under fakeroot. If any \
 enabled tests are listed here, the do_package_qa task will run under fakeroot."
 
+# Libraries which native and cross binaries take from uninative (or from the build host,
+# without uninative): the C library, libxcrypt and the compiler runtime. A recipe which
+# needs another library of the host on purpose can append it.
+QA_HOST_LIBS_ALLOWED ?= " \
+    ld-linux.so.2 ld-linux-x86-64.so.2 ld-linux-aarch64.so.1 ld-linux-armhf.so.3 ld64.so.1 ld64.so.2 \
+    ld-linux-riscv64-lp64d.so.1 ld-linux-loongarch-lp64d.so.1 libc.musl-${BUILD_ARCH}.so.1 \
+    libc.so.6 libm.so.6 libmvec.so.1 libdl.so.2 libpthread.so.0 librt.so.1 libresolv.so.2 libutil.so.1 \
+    libcrypt.so.1 libcrypt.so.2 libgcc_s.so.1 libstdc++.so.6 \
+"
+
 UNKNOWN_CONFIGURE_OPT_IGNORE ?= "--enable-nls --disable-nls --disable-silent-rules --disable-dependency-tracking --disable-static"
 
 # This is a list of directories that are expected to be empty.
@@ -783,6 +793,78 @@ def qa_check_staged(path,d):
             if not skip_shebang_size:
                 package_qa_check_shebang_size(path, "", d, None)
 
+def qa_check_host_libs(path, d):
+    """
+    Check that native and cross binaries only need libraries from the recipe itself
+    or its native sysroot. Anything else was found on the build host, and would be
+    missing or incompatible when the sstate is reused on another host.
+    """
+    import re
+
+    if not bb.data.inherits_class("native", d) and not bb.data.inherits_class("cross", d):
+        return
+    if d.getVar("BUILD_OS") != "linux":
+        return
+    pn = d.getVar("PN")
+    skip = (d.getVar("INSANE_SKIP") or "").split() + (d.getVar("INSANE_SKIP:" + pn) or "").split()
+    if "host-libs" in skip:
+        bb.note("Recipe %s skipping qa checking: host-libs" % pn)
+        return
+
+    def filenames(top):
+        names = set()
+        for _, _, files in os.walk(top):
+            names.update(files)
+        return names
+
+    # The running python is a binary of the build host
+    with oe.qa.ELFFile("/proc/self/exe") as elf:
+        elf.open()
+        machine = elf.machine()
+
+    needed_re = re.compile(r"^\s+NEEDED\s+(\S+)", re.MULTILINE)
+    known = set((d.getVar("QA_HOST_LIBS_ALLOWED") or "").split()) | filenames(path)
+    sysroot = d.getVar("RECIPE_SYSROOT_NATIVE")
+    sysroot_read = False
+    needed_by = {}
+    unread = []
+
+    for root, dirs, files in os.walk(path):
+        for file in files:
+            fullpath = os.path.join(root, file)
+            if os.path.islink(fullpath) or not os.path.isfile(fullpath):
+                continue
+            with oe.qa.ELFFile(fullpath) as elf:
+                try:
+                    elf.open()
+                except oe.qa.NotELFFileError:
+                    continue
+                # Skip files which do not run on the build host, such as firmware
+                if elf.machine() != machine:
+                    continue
+                output = elf.run_objdump("-p", d)
+            # The path as installed, without the prefixes of the build directory
+            name = fullpath.replace(path, "", 1).replace(sysroot, "", 1)
+            if not output:
+                unread.append(name)
+                continue
+            unknown = set(needed_re.findall(output)) - known
+            if unknown and not sysroot_read:
+                # Walking the sysroot is slow, so only do it when it is needed
+                known |= filenames(sysroot)
+                sysroot_read = True
+                unknown -= known
+            for lib in unknown:
+                needed_by.setdefault(lib, []).append(name)
+
+    if needed_by:
+        msg = "libraries from the build host are used, they are neither in the recipe nor in its native sysroot:"
+        for lib, names in sorted(needed_by.items()):
+            msg += "\n  %s: needed by %s" % (lib, " ".join(sorted(names)))
+        oe.qa.handle_error("host-libs", msg, d)
+    if unread:
+        oe.qa.handle_error("host-libs", "objdump failed, so the libraries could not be checked: %s" % " ".join(sorted(unread)), d)
+
 # Walk over all files in a directory and call func
 def package_qa_walk(checkfuncs, package, d):
     global cpath
@@ -1356,8 +1438,10 @@ addtask do_package_qa_setscene
 python do_qa_sysroot() {
     bb.note("QA checking do_populate_sysroot")
     qa_check_staged(d.getVar("SYSROOT_DESTDIR"), d)
+    qa_check_host_libs(d.getVar("SYSROOT_DESTDIR"), d)
     oe.qa.exit_with_message_if_errors("do_populate_sysroot for this recipe installed files with QA issues", d)
 }
+do_qa_sysroot[vardeps] += "INSANE_SKIP:${PN}"
 do_populate_sysroot[postfuncs] += "do_qa_sysroot"
 
 python do_qa_patch() {
diff --git a/meta/conf/documentation.conf b/meta/conf/documentation.conf
index b7a892a9ee..15c2b88f29 100644
--- a/meta/conf/documentation.conf
+++ b/meta/conf/documentation.conf
@@ -339,6 +339,7 @@ PYPI_SRC_URI[doc] = "The URI to use to fetch from pypi, default uses pythonhoste
 
 QA_EMPTY_DIRS[doc] = "A list of directories that are expected to be empty."
 QA_EMPTY_DIRS_RECOMMENDATION[doc] = "This specifies a recommendation for a directory why it must be empty, which will be included in the error message if the directory is not empty."
+QA_HOST_LIBS_ALLOWED[doc] = "A list of libraries which native and cross binaries may use from uninative or the build host without a host-libs QA warning."
 
 #R
 
diff --git a/meta/lib/oeqa/selftest/cases/insane.py b/meta/lib/oeqa/selftest/cases/insane.py
new file mode 100644
index 0000000000..76e5d28280
--- /dev/null
+++ b/meta/lib/oeqa/selftest/cases/insane.py
@@ -0,0 +1,52 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+from oeqa.selftest.case import OESelftestTestCase
+from oeqa.utils.commands import bitbake
+
+class HostLibs(OESelftestTestCase):
+    """
+    Tests for the host-libs QA check.
+    """
+
+    def build(self, config="", recipe="host-libs-exe-native"):
+        self.write_config('WARN_QA:append = " host-libs"\nERROR_QA:remove = "host-libs"\n' + config)
+        # The check does not run when the sysroot comes from sstate
+        bitbake("-c cleansstate %s" % recipe)
+        self.add_command_to_tearDown("bitbake -c cleansstate %s" % recipe)
+        return bitbake("%s -c populate_sysroot" % recipe).output
+
+    def test_host_library(self):
+        """
+        Verify that a library which is neither in the recipe nor in its native
+        sysroot is reported, with the file which needs it.
+        """
+        output = self.build()
+        self.assertIn("[host-libs]", output)
+        self.assertRegex(output, r"libhostlibs\.so\.1: needed by \S*/host-libs-exe")
+        self.assertNotIn("libc.so.6: needed by", output)
+
+    def test_host_library_cross(self):
+        """
+        Verify that cross recipes are checked too.
+        """
+        output = self.build(recipe="host-libs-exe-cross")
+        self.assertRegex(output, r"libhostlibs\.so\.1: needed by \S*/host-libs-exe")
+
+    def test_library_in_sysroot(self):
+        """
+        Verify that a library from a dependency is not reported.
+        """
+        self.add_command_to_tearDown("bitbake -c cleansstate host-libs-lib-native")
+        output = self.build('DEPENDS:append:pn-host-libs-exe-native = " host-libs-lib-native"')
+        self.assertNotIn("[host-libs]", output)
+
+    def test_insane_skip(self):
+        """
+        Verify that INSANE_SKIP turns the check off.
+        """
+        output = self.build('INSANE_SKIP:append:pn-host-libs-exe-native = " host-libs"')
+        self.assertNotIn("[host-libs]", output)
-- 
2.43.0

