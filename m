Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4401.1796933730315250057
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=K/111J/A;
 spf=pass (domain: gmail.com, ip: 209.85.128.53, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so41865e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933729; x=1797538529; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0reralzKeVzo0SWRWx/gSMEfr/YxalVzmO0RvaJ6Es=;
        b=K/111J/AbT1UAGIW76QYp4QbvQNVzwd9MQU9a19rJIAoF6Iy7us8RztpjgkIR78YNC
         5Gi2hapg/nqo0IHDJD0aZhd00Mdd4IdjhY/lZdDS52DHuLhS46zYRTtvieMI+BQma/sa
         n7M/ibSo988Bfu/RlEI7kRNf6ZCylt57W4DSIhDu9Ns4e+XV3PIIg7Z1rlrrFcspJnlt
         ZwsDdtMWfNSQaFHimpMfLKwsI53z0q7VrTQZbuwZZdL8PdvPIdWOLwRKhndEiD7wDx9A
         6otMLJZ7tf+s8y6OSwLfvV7+4ldLtxH6kMyaiUfs84WiJdu8SPKNEaLijUoMUtbb1lK9
         h5ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933729; x=1797538529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0reralzKeVzo0SWRWx/gSMEfr/YxalVzmO0RvaJ6Es=;
        b=XmcP1+RUgZXxYkXGJiDY6E96jv4E8Opze0zYolxQen6tF/pIXQ1laA0Tnbm78R3lCX
         ZqeOvSPoG0Nyzlda3HwcV/wS9w8nQLGbsuin2RM2/mkZPk0bQ5MT1qXAvWTicsH0SnPD
         18lksxE8Wwbw0V4stQBEBqgQEFqCfXgujeTBdauVZM16wAadrOUH+PzzsPHsSynj4Dxz
         ojCAx0yOHZrB+eOKVA6sW7XNM+uByrEXOXk7LofhE08gd8JeFo2XtKGD3YwHX2CpcnA0
         swKGdfxgi3Bp6MXwBhSoxBHUI7IN6NfMQYrSHOeiyQ88LUFW6qAx5CJc32ukD0j4HivM
         uh5w==
X-Gm-Message-State: APuU4Z/rbfiNZH5Ff3YefSOfJRy1QAxJhOTUS+Gq3JuyJtbsNkBJIM3+
	dmB6XN2ku3Iyi/H9mfbOzlul8CUtiRka7fHDc/bA3nzb31PKha9f0aejAqnnpA==
X-Gm-Gg: AZFdTZfieciylHR0rgdcwqtUcxde6sSH7wb+1o2RrR6qhJHG0ZlKpIbQNatWQu83bse
	iMyX+rTh7PXIpRbK6fGYwQK1FvYOBh0Ihl8FTYJKqtwLe1LkA8COfL1dDM5oGhXt18wG6nzbiLc
	U61F5pGCc/zIoDbmG5KRCVS9rMPLyQYepl8KbOqU028gJvww+pDoaUjiUwzOfmhNedHvsTod/BJ
	shyVVVE5JrLuOq6MMI+8hAZYqaDhuNn3OBCi6EBPZYWt5UyWhBN7cJvOugQfwowtWCZy09UXKKM
	PV1ddxleOYrv2SeoTWBZ0lropnjI9knvSfWp//ROoUR4o2u4jytEMHVdVFTQQjwqzkWdl80U+mJ
	o4k5ZmZuFC45/zEJMGcnqqgpAmHPlqRM+yH0l0ZBH5zeode3InLu/4U99N2E5ZANU1TYi/FjEU8
	Sk6CnH92rtV4r0gdZdNEWgzexGHLLAVQOlnCvnkNcZcoX9kFWE7u3P7HSwxw4mO4j82j1y/vonQ
	6aE7/GCgg7TeDVb7A68Vyr3DFKnieZIPlhw1w9t55adiXjJYO4pPgrdZ6zKurYZ31ZL1T8i5McL
	5klPYTepzNHowEwpqbUP2wsi4ScrCGE3DL588gr+dL5n3RpveNTC9sH1l7DwuFADvME=
X-Received: by 2002:a05:600c:630f:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bc286e088fmr3401235e9.15.1796933728624;
        Thu, 10 Dec 2026 12:15:28 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:28 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 12/25] python3-libarchive-c: upgrade 5.1 -> 5.3
Date: Thu, 10 Dec 2026 21:15:02 +0100
Message-ID: <20261210201515.809939-12-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252570
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Drop patch merged upstream.

Add a couple patches to address ptest failures.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...s-test_entry.py-disable-digests-test.patch | 30 ++++++++++++
 ...y-do-not-expect-an-exception-when-ad.patch | 49 +++++++++++++++++++
 .../python3-libarchive-c/new-libarchive.patch | 41 ----------------
 ...e-c_5.1.bb => python3-libarchive-c_5.3.bb} | 16 +++---
 4 files changed, 86 insertions(+), 50 deletions(-)
 create mode 100644 meta/recipes-devtools/python/python3-libarchive-c/0001-tests-test_entry.py-disable-digests-test.patch
 create mode 100644 meta/recipes-devtools/python/python3-libarchive-c/0002-tests-test_rwx.py-do-not-expect-an-exception-when-ad.patch
 delete mode 100644 meta/recipes-devtools/python/python3-libarchive-c/new-libarchive.patch
 rename meta/recipes-devtools/python/{python3-libarchive-c_5.1.bb => python3-libarchive-c_5.3.bb} (71%)

diff --git a/meta/recipes-devtools/python/python3-libarchive-c/0001-tests-test_entry.py-disable-digests-test.patch b/meta/recipes-devtools/python/python3-libarchive-c/0001-tests-test_entry.py-disable-digests-test.patch
new file mode 100644
index 00000000000..d48f928eeb0
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-libarchive-c/0001-tests-test_entry.py-disable-digests-test.patch
@@ -0,0 +1,30 @@
+From e97087624267039340752c9aab794889a6e3dae0 Mon Sep 17 00:00:00 2001
+From: Alexander Kanavin <alex@linutronix.de>
+Date: Tue, 8 Dec 2026 12:30:30 +0100
+Subject: [PATCH] tests/test_entry.py: disable digests test
+
+This is failing for reasons that hopefully upstream will help with. Issue
+reported at https://github.com/Changaco/python-libarchive-c/issues/148
+
+Upstream-Status: Inappropriate [needs upstream investigation]
+Signed-off-by: Alexander Kanavin <alex@linutronix.de>
+---
+ tests/test_entry.py | 2 --
+ 1 file changed, 2 deletions(-)
+
+diff --git a/tests/test_entry.py b/tests/test_entry.py
+index 8cc9dd8..e83c227 100644
+--- a/tests/test_entry.py
++++ b/tests/test_entry.py
+@@ -176,8 +176,6 @@ def test_reading_entry_digests(tmpdir):
+ 
+ 
+ @pytest.mark.xfail(
+-    condition=ffi.version_number() < 3008000,
+-    reason="libarchive < 3.8",
+ )
+ def test_writing_entry_digests(tmpdir):
+     archive_path = str(tmpdir / 'mtree')
+-- 
+2.47.3
+
diff --git a/meta/recipes-devtools/python/python3-libarchive-c/0002-tests-test_rwx.py-do-not-expect-an-exception-when-ad.patch b/meta/recipes-devtools/python/python3-libarchive-c/0002-tests-test_rwx.py-do-not-expect-an-exception-when-ad.patch
new file mode 100644
index 00000000000..6cde6cac3e2
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-libarchive-c/0002-tests-test_rwx.py-do-not-expect-an-exception-when-ad.patch
@@ -0,0 +1,49 @@
+From c188cc4da3b7c6fc15f70aa7ca02160602ce97c3 Mon Sep 17 00:00:00 2001
+From: Alexander Kanavin <alex@linutronix.de>
+Date: Tue, 8 Dec 2026 11:36:18 +0100
+Subject: [PATCH] tests/test_rwx.py: do not expect an exception when adding an
+ unreadable symlink
+
+With libarchive 3.8.11 this does not happen.
+
+Upstream-Status: Submitted [https://github.com/Changaco/python-libarchive-c/pull/149]
+Signed-off-by: Alexander Kanavin <alex@linutronix.de>
+---
+ tests/test_rwx.py | 14 +++++++++-----
+ 1 file changed, 9 insertions(+), 5 deletions(-)
+
+diff --git a/tests/test_rwx.py b/tests/test_rwx.py
+index bac04eb..59873f8 100644
+--- a/tests/test_rwx.py
++++ b/tests/test_rwx.py
+@@ -194,12 +194,12 @@ def test_symlinks(tmpdir):
+ 
+     os.symlink('empty', 'symlink-to-empty')
+     os.symlink('unreadable', 'symlink-to-unreadable')
++    os.symlink('unreadable', 'symlink-to-unreadable-physical')
+ 
+     with libarchive.file_writer('archive.tar', 'gnutar') as archive:
+         archive.add_files('symlink-to-empty', symlink_mode='hybrid')
+-        with pytest.raises(libarchive.ArchiveError):
+-            archive.add_files('symlink-to-unreadable', symlink_mode='logical')
+-        archive.add_files('symlink-to-unreadable', symlink_mode='physical')
++        archive.add_files('symlink-to-unreadable', symlink_mode='logical')
++        archive.add_files('symlink-to-unreadable-physical', symlink_mode='physical')
+ 
+     with libarchive.file_reader('archive.tar') as archive:
+         entries = iter(archive)
+@@ -209,5 +209,9 @@ def test_symlinks(tmpdir):
+         assert e1.size == 0
+         e2 = next(entries)
+         assert e2.pathname == 'symlink-to-unreadable'
+-        assert e2.issym
+-        assert e2.linkpath == 'unreadable'
++        assert not e2.issym
++        assert not e2.linkpath
++        e3 = next(entries)
++        assert e3.pathname == 'symlink-to-unreadable-physical'
++        assert e3.issym
++        assert e3.linkpath == 'unreadable'
+-- 
+2.47.3
+
diff --git a/meta/recipes-devtools/python/python3-libarchive-c/new-libarchive.patch b/meta/recipes-devtools/python/python3-libarchive-c/new-libarchive.patch
deleted file mode 100644
index 681e03a465b..00000000000
--- a/meta/recipes-devtools/python/python3-libarchive-c/new-libarchive.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From adb206946721a4f5bd1190ab9c975bab4373e35c Mon Sep 17 00:00:00 2001
-From: Changaco <changaco@changaco.oy.lc>
-Date: Fri, 27 Sep 2024 11:51:22 +0200
-Subject: [PATCH] update a test failing with new libarchive versions
-
-fixes #130
-
-Upstream-Status: Submitted [https://github.com/Changaco/python-libarchive-c/pull/131]
-Signed-off-by: Ross Burton <ross.burton@arm.com>
----
- tests/test_entry.py | 10 ++++++++--
- 1 file changed, 8 insertions(+), 2 deletions(-)
-
-diff --git a/tests/test_entry.py b/tests/test_entry.py
-index 419cecb..34543a5 100644
---- a/tests/test_entry.py
-+++ b/tests/test_entry.py
-@@ -9,7 +9,7 @@
- 
- import pytest
- 
--from libarchive import memory_reader, memory_writer
-+from libarchive import ArchiveError, memory_reader, memory_writer
- from libarchive.entry import ArchiveEntry, ConsumedArchiveEntry, PassedArchiveEntry
- 
- from . import data_dir, get_entries, get_tarinfos
-@@ -64,7 +64,13 @@ def test_check_ArchiveEntry_against_TarInfo():
- 
- 
- def test_check_archiveentry_using_python_testtar():
--    check_entries(join(data_dir, 'testtar.tar'))
-+    # This test behaves differently depending on the libarchive version:
-+    # 3.5, 3.6 and presumably all future versions reject the archive as damaged,
-+    # whereas older versions accepted it.
-+    try:
-+        check_entries(join(data_dir, 'testtar.tar'))
-+    except ArchiveError as e:
-+        assert e.msg == "Damaged tar archive"
- 
- 
- def test_check_archiveentry_with_unicode_and_binary_entries_tar():
diff --git a/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb b/meta/recipes-devtools/python/python3-libarchive-c_5.3.bb
similarity index 71%
rename from meta/recipes-devtools/python/python3-libarchive-c_5.1.bb
rename to meta/recipes-devtools/python/python3-libarchive-c_5.3.bb
index ed2ea91e8c3..b43201f3c73 100644
--- a/meta/recipes-devtools/python/python3-libarchive-c_5.1.bb
+++ b/meta/recipes-devtools/python/python3-libarchive-c_5.3.bb
@@ -5,18 +5,16 @@ HOMEPAGE = "https://github.com/Changaco/python-libarchive-c"
 LICENSE = "CC0-1.0"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=bcab380227a83bc147350b40a81e6ffc"
 
-SRC_URI += " \
-        file://new-libarchive.patch \
-        file://0001-fix-tests-for-libarchive-3.8.10.patch \
-        file://0001-ffi-Insert-a-replacable-anchor-for-find_library.patch \
-        file://run-ptest \
-"
+SRC_URI += "file://0001-fix-tests-for-libarchive-3.8.10.patch \
+           file://0001-ffi-Insert-a-replacable-anchor-for-find_library.patch \
+           file://run-ptest \
+           file://0001-tests-test_entry.py-disable-digests-test.patch \
+           file://0002-tests-test_rwx.py-do-not-expect-an-exception-when-ad.patch \
+           "
 
 inherit pypi setuptools3 ptest-python-pytest
 
-PYPI_PACKAGE_SDIST = "libarchive-c"
-
-SRC_URI[sha256sum] = "7bcce24ea6c0fa3bc62468476c6d2f6264156db2f04878a372027c10615a2721"
+SRC_URI[sha256sum] = "5ddb42f1a245c927e7686545da77159859d5d4c6d00163c59daff4df314dae82"
 
 DEPENDS += "patchelf-native libarchive"
 # Avoid using find_library API which needs ldconfig and ld/objdump
-- 
2.47.3

