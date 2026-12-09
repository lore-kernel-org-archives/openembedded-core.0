Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9230.1796821083410130396
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 04:58:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=NXOhB9kp;
 spf=pass (domain: konsulko.com, ip: 209.85.128.54, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so8224035e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 04:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796821082; x=1797425882; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/6fVRA2tKzggFJbgLLKuXvugrvFdBZjt1M/uaht7Vl4=;
        b=NXOhB9kp+1/g4EVXBAMI2PVg+nnmwKoYU/DY67k47y88cws7AGG1DiosO5ckyMIHHE
         GpjEC9EtKuT+t7xPRQZnPBoVxUaz/uyRmTC1V/2GCoYljTbi/D8NtmLevsUF2swv8fDa
         E9CpPOcmvGkujl8s9+3r1XVb/4/bVr+zDOibg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821082; x=1797425882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6fVRA2tKzggFJbgLLKuXvugrvFdBZjt1M/uaht7Vl4=;
        b=JrszhvHx+YMlgFWaYCYOwu8d5il7P8ekNJTQecnrV/TRMs7txmV/WhL0oXNr+Arjag
         XMsQv3IR7quT+xtbzaLEneIaX4dSraRarYn1isKRsgv/6yF7NdF1mzoq7iddsp/6GOhk
         3SJXQfJuJ7NNmF3AInMpmCTW9jYEcBtx+WpeYV76+rxtjCAs/n/tOzeUqD5sN99WXbNs
         oH72Ngt74E6E1U7Sfwy0l52aRf0WR9GT/KG+sPOjXEvwp4F2sNj5zK8I7TWb6qIGHIdX
         SlBuy28zmFzUlAlroDzfdQb7DYetGpsV1scIylG3oISdj9o+KdB2w1UmP8/wZruCBD0q
         506Q==
X-Gm-Message-State: APuU4Z+8xrUfxsOMu/UfScEXlS/hvs569+icYTwWoTQ78sjMvXSDkmCY
	lyDqcRGN0LrHJRORluoyl72+59eO64SZLl3f1UEljSc6sRrSPZRrkkJDEXlnTWVjWlYeA9JKxQg
	rxR1NpJfYsg==
X-Gm-Gg: AZFdTZeINXAqz0BofPQOKHip9JzloQl/cXTPJl0FKkf7KfnsvhNMgxJZiJTiSomEO2a
	yv+tsmCxCrqQkIVM0N5E2rc8mvOV99hd8hyxoFcrR5z2FUpXR9Bhtq30cyElJ8FcSiaU5SU1EVn
	2k225vvjAhmIz6XmO4W4ImDrCgkJEd2fM4cgfO1v5K74VzER2pOqJwdgw7jwQbjvQpvNYcHdcqN
	WRFw1PR++gkszENlyCbGUtKkml7LznEJiDwfLtlKp2A3K8fz52njEo4T2XS7p7QdU0efVtWJZj3
	/HwhD/NRPWx8EhFyqHntd3SEWrTvFyxbcLThX49fFRhwbJOKxhX5kV+yzIkgx93DnDRPJoPx2mt
	1q3ScxQzLKL96HvDPugK/ViiZJCmdc89e8VyDrEUKDYIQ+O/3iducCU1kLpP/zCODfF6Ryd1Is8
	sjCnFX3Bb9tPkNwHwF6fXYdgyyT9dbgVpzsBRU1SHEJ9Q6n55hQE63AT5+yvZyzOm8KpMX4QcQA
	R0fCbVirnbwiEKPKMGfUbvy3SQ7N3BOf5W/hXvnoK0CPQYm7045eFozd+H21ttKqvJnXjdDqW6w
	YScWPVLgzN7ozYufEEege64LIREOjIUjuUqyDm+GD8U2op8PHgyi05GYRKJdmqF4szFyKt9eFoo
	iy8qT75+WegN/iajK3XhsHbVEmRQ=
X-Received: by 2002:a05:600c:3144:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bc0ed48f58mr51884025e9.23.1796821081460;
        Wed, 09 Dec 2026 04:58:01 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan (184.87.114.89.rev.vodafone.pt. [89.114.87.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm6086939f8f.56.2026.12.09.04.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:58:01 -0800 (PST)
From: Filipe Pires <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: jpewhacker@gmail.com
Subject: [PATCH] oe/reproducible: ignore downloaded files when finding the youngest file
Date: Wed,  9 Dec 2026 12:58:00 +0000
Message-ID: <20261209125800.375556-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 12:58:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252383
Content-Type: text/plain; charset="utf-8"

do_unpack copies remote files that are not archives with the mtime they
got when they were downloaded. If such a file ends up in S,
get_source_date_epoch_from_youngest_file() can pick it, so
SOURCE_DATE_EPOCH depends on when and where the file was fetched, for
example from a premirror.

Skip those files when looking for the youngest file. If nothing else is
left, SOURCE_DATE_EPOCH_FALLBACK is used.

For example giflib in meta-oe downloads giflib-logo.gif into ${BP}/doc,
so its SOURCE_DATE_EPOCH was the time the logo was downloaded instead of
the newest file in the release tarball.
For all 528 recipes of core-image-sato the value is unchanged.

Bump the version of create_source_date_epoch_stamp so the value is
recomputed, and add oelib tests.

[YOCTO #16152]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 meta/classes-global/base.bbclass              |  2 +-
 meta/lib/oe/reproducible.py                   | 27 +++++
 .../oeqa/selftest/cases/oelib/reproducible.py | 98 +++++++++++++++++++
 3 files changed, 126 insertions(+), 1 deletion(-)
 create mode 100644 meta/lib/oeqa/selftest/cases/oelib/reproducible.py

diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index b9a3c914..961cfbae 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -240,7 +240,7 @@ addtask do_deploy_source_date_epoch_setscene
 addtask do_deploy_source_date_epoch before do_configure after do_patch
 
 python create_source_date_epoch_stamp() {
-    # Version: 2
+    # Version: 3
     source_date_epoch = oe.reproducible.get_source_date_epoch(d, d.getVar('SOURCE_BASEDIR') or d.getVar('S'))
     oe.reproducible.epochfile_write(source_date_epoch, d.getVar('SDE_FILE'), d)
 }
diff --git a/meta/lib/oe/reproducible.py b/meta/lib/oe/reproducible.py
index d8e1dc82..04661863 100644
--- a/meta/lib/oe/reproducible.py
+++ b/meta/lib/oe/reproducible.py
@@ -113,11 +113,35 @@ def get_source_date_epoch_from_git(d, sourcedir):
 
     return None
 
+def get_downloaded_file_paths(d):
+    """
+    Return the paths where do_unpack would copy each remote download as a
+    plain file. Copied files keep the mtime of the download. Extracted
+    archives never appear at these paths, unless unpack=0 is used.
+    """
+    paths = set()
+    src_uri = (d.getVar('SRC_URI') or "").split()
+    if not src_uri:
+        return paths
+
+    unpackdir = d.getVar('UNPACKDIR')
+    fetcher = bb.fetch.Fetch(src_uri, d)
+    for ud in fetcher.ud.values():
+        if ud.type == "file" or not ud.localpath:
+            continue
+        destdir = os.path.join(unpackdir, ud.parm.get('subdir', ''))
+        paths.add(os.path.normpath(os.path.join(destdir, os.path.basename(ud.localpath))))
+    return paths
+
 def get_source_date_epoch_from_youngest_file(d, sourcedir):
     if sourcedir == d.getVar('UNPACKDIR'):
        # These sources are almost certainly not from a tarball
        return None
 
+    # Single file downloads would make the epoch depend on when they were
+    # fetched [YOCTO #16152]
+    downloaded_files = get_downloaded_file_paths(d)
+
     # Do it the hard way: check all files and find the youngest one...
     source_date_epoch = None
     newest_file = None
@@ -129,6 +153,9 @@ def get_source_date_epoch_from_youngest_file(d, sourcedir):
                  # Ignore externalsrc/devtool lockfile [YOCTO #14921]
                  continue
             filename = os.path.join(root, fname)
+            if os.path.normpath(filename) in downloaded_files:
+                bb.debug(1, "Ignoring downloaded file %s" % filename)
+                continue
             try:
                 mtime = int(os.lstat(filename).st_mtime)
             except ValueError:
diff --git a/meta/lib/oeqa/selftest/cases/oelib/reproducible.py b/meta/lib/oeqa/selftest/cases/oelib/reproducible.py
new file mode 100644
index 00000000..fe3c593e
--- /dev/null
+++ b/meta/lib/oeqa/selftest/cases/oelib/reproducible.py
@@ -0,0 +1,98 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+import os
+import tempfile
+from unittest.case import TestCase
+
+class TestSourceDateEpochFromYoungestFile(TestCase):
+    def setUp(self):
+        try:
+            import bb.data
+            import bb.fetch
+        except ImportError:
+            self.skipTest("Cannot import bb")
+
+        self.tempdir = tempfile.TemporaryDirectory()
+        self.unpackdir = os.path.join(self.tempdir.name, "sources")
+        self.sourcedir = os.path.join(self.unpackdir, "foo-1.0")
+        os.makedirs(self.sourcedir)
+
+        self.d = bb.data.init()
+        self.d.setVar("DL_DIR", os.path.join(self.tempdir.name, "downloads"))
+        self.d.setVar("UNPACKDIR", self.unpackdir)
+
+    def tearDown(self):
+        self.tempdir.cleanup()
+
+    def add_file(self, name, mtime):
+        path = os.path.join(self.sourcedir, name)
+        with open(path, "w") as f:
+            f.write(name)
+        os.utime(path, (mtime, mtime))
+
+    def test_downloaded_file_ignored(self):
+        """
+        A plain file downloaded into S must not set the epoch.
+        """
+        from oe.reproducible import get_source_date_epoch_from_youngest_file
+
+        self.d.setVar("SRC_URI", "https://example.com/foo-1.0.tar.gz "
+                      "https://example.com/logo.png?format=raw;subdir=foo-1.0;downloadfilename=foo-logo.png")
+        self.add_file("main.c", 1000)
+        self.add_file("foo-logo.png", 2000)
+
+        self.assertEqual(get_source_date_epoch_from_youngest_file(self.d, self.sourcedir), 1000)
+
+    def test_single_file_download(self):
+        """
+        With only a downloaded file there is no epoch, so the fallback is used.
+        """
+        from oe.reproducible import get_source_date_epoch_from_youngest_file
+
+        self.d.setVar("SRC_URI", "https://example.com/foo.py;subdir=foo-1.0")
+        self.add_file("foo.py", 2000)
+
+        self.assertIsNone(get_source_date_epoch_from_youngest_file(self.d, self.sourcedir))
+
+    def test_archive_not_unpacked_ignored(self):
+        """
+        An archive copied with unpack=0 keeps its download mtime too.
+        """
+        from oe.reproducible import get_source_date_epoch_from_youngest_file
+
+        self.d.setVar("SRC_URI", "https://example.com/foo-1.0.tar.gz "
+                      "https://example.com/data.tar.gz;unpack=0;subdir=foo-1.0")
+        self.add_file("main.c", 1000)
+        self.add_file("data.tar.gz", 2000)
+
+        self.assertEqual(get_source_date_epoch_from_youngest_file(self.d, self.sourcedir), 1000)
+
+    def test_archive_in_subdir_used(self):
+        """
+        Files extracted from an archive with subdir keep counting.
+        """
+        from oe.reproducible import get_source_date_epoch_from_youngest_file
+
+        self.d.setVar("SRC_URI", "https://example.com/foo-1.0.tar.gz "
+                      "https://example.com/bar-2.0.tar.gz;subdir=foo-1.0")
+        self.add_file("main.c", 1000)
+        os.makedirs(os.path.join(self.sourcedir, "bar-2.0"))
+        self.add_file("bar-2.0/bar.c", 1500)
+
+        self.assertEqual(get_source_date_epoch_from_youngest_file(self.d, self.sourcedir), 1500)
+
+    def test_local_files_used(self):
+        """
+        Files from file:// entries keep counting.
+        """
+        from oe.reproducible import get_source_date_epoch_from_youngest_file
+
+        self.d.setVar("SRC_URI", "https://example.com/foo-1.0.tar.gz file://extra.c;subdir=foo-1.0")
+        self.add_file("main.c", 1000)
+        self.add_file("extra.c", 3000)
+
+        self.assertEqual(get_source_date_epoch_from_youngest_file(self.d, self.sourcedir), 3000)
-- 
2.49.0

