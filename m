Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1509.1797538325392256889
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 12:12:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=p+SHLG7i;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso630892a12.2
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797538325; x=1798143125; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sPhaQOaC7RviOc1hXHtMr0pB0ywt6lKRXz3xbLG/iSc=;
        b=p+SHLG7iwXROAWCtUqJl17zBy84HSAimeH19RHicvjXx58b970vmduTdM2Yf8sPYyb
         wz8KEsCxSTA6NxlhXBFriCV6Gzd/yEOjE9LKS/NzxCpJ+jlADEAmtZQfaMGkmhb5uUoM
         81jlRUN8MxXLxC+8DQrbsdZPUsg+kWTfpldQaT3LUJA98rq8FqySMtyOoJxIecz5VZtA
         LVrwXKFaWNSXw228vfRvAqzZdd70rgQnbIWRsZ6pLTF3i8TelRlAuJi5J9BRl2BEIpvT
         dDjgJikO+xUczq8w7kcXc62MtAG2x1yIxvgC7WlyK/5lQEWjERrAzsCkADJj46cN6mud
         xTCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538325; x=1798143125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPhaQOaC7RviOc1hXHtMr0pB0ywt6lKRXz3xbLG/iSc=;
        b=2VJPWHakl0AZXnFaSBQ7XVQghU90XbL22MOwsrMBi+md4ddAuvK6OgC3DweJYxjRzX
         C7h+6Xy5xN0HZbWD2FTEVaXKWx6WW/xJKzOEdQ9+wGOlKnAYAv/D2fsi44YgTMXqznr7
         u6AiXmtMh1C0pcNcgl7oUGwlxPlDVK8I5hDm+HrHrJzJRCScDp/UIeg4Qf2Avu1fdH3d
         6C2UgaRPJMcgF7GiZdJuxGxvcMSxf/t4atEh1ageooHryEQaH2r+BVlni+NOd3lN3RWO
         NY00h/tSuyiI45dnTU/q0RKV00oJqBQHcqYcHlKakbmzolaeRxGjH3K4lZuZOr634yM9
         qDhw==
X-Gm-Message-State: AB4q+uFT4ZxyJ3pvLzgMGmB3zsOKL8N60JVgXEpTeo6akOSLM08Z2xjh
	VlBJfOSBixD1o/ni9oYW+DqV2veujwysBQDIU8ZzONYLz8+rrR08ws/D1VJADpf7Zes=
X-Gm-Gg: AZFdTZe2dABhcbTDi4cQOZ8aSSbV4Yu3iaQrAquhEcGztufMrY13VRvQcsg3e4g1Gy7
	F3WGHokcCzLl+ToHW/deI2439QUcPfjbqGW1dDxoqGsc5dd2jsVHAexAHInK7Xh1hzCu0WkIaaX
	hJK+kxUswdBMr8G0Etd1aRlv2cMzOx1EUruuGtZBBz3vkFEvnA3Pli2WS6zm1Ah43FSTVYpv1n5
	d1z+kbAnkZa9/8G9ZTEimfQT5ubhw3JYqokxFwinPoHzMaNUGtv1JpdWr2PPDF0AAw4VQH1cvxv
	NGC/+sk21Os+TVpjQL4yqaKfUPx6YbaqrZb1IbrYMmEGmAR2W6jbHKW0W29zEYa+Euc/m0eporn
	uVqGZNmMFeMJtIL9BKB+XYVDyImLvvAd3prAN3j1kY4/Ma/TVa8WevHHDj48NuuXIeu2vIKJBWD
	JELRuxOaRv1i0GmlTCw0cAx95pleSok0xp1jtGm9yeljlcZlZU1hhqBwm7XjZf7AfqZZ5uSKOE9
	+ZIvTEnF6p2kbI3Ocx2NIM9yH3A0PzF5DRoyi5XSQ9V3OKUwjThm0KZOxfQz9HPzzILbuYg3ytp
	kXuxPg69qcVYwDFnX/6UZlNOLK2EQj0uYIx40LWbq/2RjkQuwTHweF4zxjIjIJcMn5j8bj9/wNR
	N9VnT
X-Received: by 2002:a05:6a20:9c97:b0:3e1:a4ac:2d5b with SMTP id adf61e73a8af0-429ea19e7f1mr3062020637.41.1797538324617;
        Thu, 17 Dec 2026 12:12:04 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([65.7.19.138])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm6784332a12.26.2026.12.17.12.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:04 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [PATCH] lib/oe/package: allow wildcards in INHIBIT_PACKAGE_STRIP_FILES
Date: Thu, 17 Dec 2026 20:12:03 +0000
Message-ID: <20261217201203.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 20:12:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253234
Content-Type: text/plain; charset="utf-8"

Match entries with fnmatch against the full path or the path inside the
package, so files can be listed with a pattern instead of one by one.

[YOCTO #13343]

AI-generated: Uses Claude Code
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../selftest-stripfiles/selftest-stripfiles.bb | 18 ++++++++++++++++++
 .../selftest-stripfiles/hello.c                |  5 +++++
 meta/lib/oe/package.py                         |  2 +-
 meta/lib/oeqa/selftest/cases/package.py        | 13 +++++++++++++
 4 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 meta-selftest/recipes-test/selftest-stripfiles/selftest-stripfiles.bb
 create mode 100644 meta-selftest/recipes-test/selftest-stripfiles/selftest-stripfiles/hello.c

diff --git a/meta-selftest/recipes-test/selftest-stripfiles/selftest-stripfiles.bb b/meta-selftest/recipes-test/selftest-stripfiles/selftest-stripfiles.bb
new file mode 100644
index 0000000000..0af0c78c45
--- /dev/null
+++ b/meta-selftest/recipes-test/selftest-stripfiles/selftest-stripfiles.bb
@@ -0,0 +1,18 @@
+SUMMARY = "Test recipe for INHIBIT_PACKAGE_STRIP_FILES"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+SRC_URI = "file://hello.c"
+
+S = "${UNPACKDIR}"
+
+do_compile () {
+	${CC} hello.c -o hello ${CFLAGS} ${LDFLAGS}
+}
+
+do_install () {
+	install -d ${D}${bindir} ${D}${libexecdir}/selftest
+	for f in ${bindir}/exact ${bindir}/stripped ${libexecdir}/selftest/glob1 ${libexecdir}/selftest/glob2; do
+		install -m 0755 hello ${D}$f
+	done
+}
diff --git a/meta-selftest/recipes-test/selftest-stripfiles/selftest-stripfiles/hello.c b/meta-selftest/recipes-test/selftest-stripfiles/selftest-stripfiles/hello.c
new file mode 100644
index 0000000000..5c45dc60bd
--- /dev/null
+++ b/meta-selftest/recipes-test/selftest-stripfiles/selftest-stripfiles/hello.c
@@ -0,0 +1,5 @@
+#include <stdio.h>
+
+int main() {
+	printf("Hello World!\n");
+}
\ No newline at end of file
diff --git a/meta/lib/oe/package.py b/meta/lib/oe/package.py
index b113d47ec0..cd378943fb 100644
--- a/meta/lib/oe/package.py
+++ b/meta/lib/oe/package.py
@@ -1131,7 +1131,7 @@ def process_split_and_strip_files(d):
                 if dv["dir"] and dv["dir"] in os.path.dirname(file[len(dvar):]):
                     continue
 
-                if file in skipfiles:
+                if any(fnmatch.fnmatch(file, p) or fnmatch.fnmatch(file[len(dvar):], p) for p in skipfiles):
                     continue
 
                 try:
diff --git a/meta/lib/oeqa/selftest/cases/package.py b/meta/lib/oeqa/selftest/cases/package.py
index 11b8b66645..9222a95812 100644
--- a/meta/lib/oeqa/selftest/cases/package.py
+++ b/meta/lib/oeqa/selftest/cases/package.py
@@ -150,6 +150,19 @@ class PackageTests(OESelftestTestCase):
 
         checkfiles()
 
+    def test_inhibit_strip_files(self):
+        self.write_config('INHIBIT_PACKAGE_STRIP_FILES:pn-selftest-stripfiles = "${PKGD}${bindir}/exact ${libexecdir}/selftest/*"')
+        bitbake("selftest-stripfiles -c package")
+        bb_vars = get_bb_vars(["PKGD", "bindir", "libexecdir"], "selftest-stripfiles")
+
+        def has_symtab(path):
+            return ".symtab" in runCmd("readelf -S %s" % (bb_vars["PKGD"] + path)).output
+
+        self.assertTrue(has_symtab(bb_vars["bindir"] + "/exact"))
+        self.assertTrue(has_symtab(bb_vars["libexecdir"] + "/selftest/glob1"))
+        self.assertTrue(has_symtab(bb_vars["libexecdir"] + "/selftest/glob2"))
+        self.assertFalse(has_symtab(bb_vars["bindir"] + "/stripped"))
+
     # Verify gdb to read symbols from separated debug hardlink file correctly
     def test_gdb_hardlink_debug(self):
         features = 'IMAGE_INSTALL:append = " selftest-hardlink"\n'
-- 
2.43.0

