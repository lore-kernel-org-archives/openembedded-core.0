Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16798.1798643734930275616
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yxQAAQQR;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adaf3b69aso7874307eec.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643734; x=1799248534; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GK0+OSEwPd6zE748TY1xdG467kfYc/4Ai21zSi9xVrI=;
        b=yxQAAQQRDLhLHMvoeRwIQptDXzctWeCKwrxEZF2MMZDKdw005UF1IACFLyyj4gJykH
         ozhx6mbzMMdScPK4KdgBE13J3C3iWl/aVBikyKMbtrgdec8tvFSCY1NJcf320lFX77gz
         /+NI5o7NvQmW4BSYrWp+B1vG2UCqGsNNB7nuVueRGa+fLQPzgHg1iO2uK6RH5KfVcyzd
         c4D97nf3mYLhNHTl0do4j6Axi+hfkMVCDpqfCNAtuCKfJwf1j3WbQhgpxfGi5DOqdT8p
         XXwqU1gY/8/ti3adimUtDH29kIHKWj3zrIxs26Ds8UcHwn4lchfhH23V3Fev6tQbHTUh
         BSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643734; x=1799248534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GK0+OSEwPd6zE748TY1xdG467kfYc/4Ai21zSi9xVrI=;
        b=Pv7bOZYXNToFTugKiEe9B+y/1a370Q4Joz6x3xVvykOSnCzujTpj1GWR4aHQzqnKrf
         ufhDG7lx76u01BrIVcN0/ef9g/+2PDs796+QFuX1ap+LNR0rTnKR2FwAg04Q2tRBrEa/
         W52AMKreGxVy9b5E6r55DrqvMDm9cpWWIMTKn1pYxitkkAhcGDfvxjGx3QVySP2tPGjl
         WLHY5oIOhhw9YrzqljHKz7uCZCk6IWSat+rsrBOL0VtuI9YM3evDqmhQvHizPLOkFcez
         OFyme0lfiubIz48WAoVDtibKx+6QoG/jMCnDGhd82mJZ6221zxvu5mPRlum4DFCg1H8u
         ANEA==
X-Gm-Message-State: AB4q+uEeh4KWJbQ5FKyFIpDb4wNx4PdV5PSQYdoeQPsG5xyotZ4MxUXK
	8tVGjM76fFB8BwtMmREVTykhhqtvpFx/8PeiMK8XofQIX7V/L0j0uL/2CF5EvKxN
X-Gm-Gg: AZFdTZe6E3Fw92cLxj0u2D1ROLMva59qsW9P7Yj1u7ykcKOEeNg6u+zJ84F4vqIdlmZ
	RJ+/gO5ZKrnFaRXoqHg2KNsrXlEIqenYIQQwcli0B/sMVwqbnOfuGyhzcenCMERY2M6Ggxk9hTB
	MuPYqNv4pLPeLxTZjaH8sgd1zKhflUFaH7OhrCpehW1LL8uVxxX6V3mkIKTuB8MEjQ5e2eLWAPt
	QsgtctVp+W7xYFAmNuBJpp9gadyE//19eJvH1bOv3ZMP5U+7TZ5uz9NgWXrmjHcSsOxES6wF1LW
	V9ZaC/KObmw3Ug01Ei5a7L5oOd2gocM4dE0vZlvjLGJlRDCQjlU4gEzzrxng4grWb62/J0E7e51
	iP31C0PHex5fHsN/sZxSGWDtkkFUh0KueKTJZesd3txqj1ya6wDqDfWQ4MDdt9krmw4Rj7hVm1C
	Nw1fDVIsbnD2Z6kFU7U2fkHagVItqiufRpXqoYjhjZ3u+Tbv9X1+yXLpjtMurjpQLSbQltuJz5h
	iLBA6fdcBk+6ayPdu8H2KK5G0IYGvpopo6A1ssuXvhiGyfyVdYjm8PYkdiRbjqKK4dRRojJW/PE
	+HNLf+ubCGBtt3+rwmmxmUxeI7VntaaOFNvldEyu16QGX6S/ZXTL31eTSeGR2Z0ypepTyS+x
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr31987944eec.12.1798643733943;
        Wed, 30 Dec 2026 07:15:33 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:33 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 2/8] classes/insane: add host-libs QA check for native and cross
Date: Thu, 31 Dec 2026 00:15:21 +0900
Message-ID: <20261230151527.1135568-3-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151527.1135568-1-yamane07ynct@gmail.com>
References: <20261230151527.1135568-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253856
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

