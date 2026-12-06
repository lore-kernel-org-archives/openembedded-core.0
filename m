Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1156.1796584286387159470
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 11:11:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QC8Q9ySj;
 spf=pass (domain: gmail.com, ip: 209.85.221.43, mailfrom: togunchan@gmail.com)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so2299553f8f.2
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 11:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796584285; x=1797189085; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCZ70mZq2OwrqfCuYALecJyQngcLxTe8d3Ziu9btl8Q=;
        b=QC8Q9ySjeOFS6k2Xci66Zkk6eGpwNTrjbzmfjzngWSFOx4+dzxCpkw5Ik5OuZdSdmV
         pMIOgCVq2Ut1rIn4CsC4cJX4LWxS+vTpoVbHSqyOgbP+SFfBIcVTFinkVrp3Yo2cgzZ0
         +AU58Z1qBgFH+GoT/h/yKFjMbxe6YW5lNbU5evy/BNLAFiAO46KgAVtzxqg4PhXLMqGm
         mBA2/K6CD8CXm2EP1DuBzxOMoJ3mnbHwumodz/dip0eXaqR6qySUZTyqiBMGPuOOAgYa
         5mEAZBlAmjW+9rlGt/lRPoezJcIV8uOS9UuumL4u8QnCJtet83NdQrtZS2dY4tQ0p1XQ
         MjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584285; x=1797189085;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCZ70mZq2OwrqfCuYALecJyQngcLxTe8d3Ziu9btl8Q=;
        b=SzJz/Np9Cw6N9GNpV4hsx9bbQsLVYx+tHX4rSg/67YY/I7P11ft8BoqHdui5m67Lr9
         dxfueo057zzMu3G693WsynX1avq5Lu6XtiGsW2kDBe+OUU51LZ6X5N+FY7H7AvHGFuWQ
         37SKrgcbkygC5Iw4RsL7//YOKl1voeRcyzRzBauvAosmdjUhZLqUViEephDka/BDJm36
         Ww5kN015QfIKXgqS5x+EVGmUiOA2HuQUFNwB112jSE+b9Czr5v7CTve1w+BAm9U0mQmh
         Plv1PFPFs3DyAlMCphWJHrfaGnuUMqeLSZJY36KrifKq8w7en1Ztm6SGGHFLNd1aKgMl
         rs2g==
X-Gm-Message-State: AB4q+uEGBGWcf/VQ/Spl0IXN9h6JO5fVcmJICjEcgG86fEnOKyhmCK3N
	i9G0SrS7okb64oYeMwe/5QnVvOvpIzLh9EAI4SD/neDIhwsxeadl/XofMD3TvQ==
X-Gm-Gg: AZFdTZc7euuT4wWIFjkHtfiL1tr8yILtu+69DHnoL6JUjxI2Y1wXFPbwfjBobBoEqgn
	uvj49RN30WsCRYAsXtsy/uT9zQuSOeODsj2NjOgeqFj2OKVP48HQ2KB9xSLZY9nhO/bAoh16N8L
	uu2+tzAPVhZlPqAQdnwjcHNGJ0NcuHmWxIK0FcKA8w6NNAZV0YSn88PTFnv5IYo9hKjo3aN0iE7
	DaXE+IK3I3JZiknWdORR6mMiK6DbUEfK1k0R2DbosC6rSrwFMGZOQhKUO/DXKWYBQYhrfU2Yosw
	odvtYgrmRUxm3U5Tp241PdMvTz86//bdvMdDSGN6XeoVkjEMe+4AeWeHH/8XCGAtH+14G71OazJ
	pN5V3FY/J9RtJk+0SWzgVkAACxSfZ8Ge+mgae6rCXnHtNF5H2ClF3/XxPxGe8jG0ojKV9Fq31Fd
	4nkuWFEUr8DFqx1UiQH6y349/wCP8oucfydq0AWAmG0xlWOE8ei1/naJiUxwen29BGGdg7rsaL2
	byopL7n+16MxQFKVAqL9mz5Liib6b6mdj24uahAIjhePZhJ5oHVaHbB7GFWwlCwX270dhiVUohb
	YN9BB4fMLAnVXy2+ibL8W87ih7cZJ2586DONIwODr/5ipqR6eXlSGxWt6+4u5kiwAF0vUHHNBL/
	M
X-Received: by 2002:a05:600c:4f8c:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bbeb84cc4amr184805265e9.5.1796583924310;
        Sun, 06 Dec 2026 11:05:24 -0800 (PST)
Return-Path: <togunchan@gmail.com>
Received: from localhost.localdomain ([95.70.154.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c5c11sm129833045e9.3.2026.12.06.11.05.23
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:05:23 -0800 (PST)
From: =?UTF-8?q?Murat=20To=C4=9Fun=C3=A7han=20D=C3=BCzg=C3=BCn?= <togunchan@gmail.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] reproducible: exclude .git from youngest-file timestamp discovery
Date: Sun,  6 Dec 2026 22:05:12 +0300
Message-ID: <20261206190512.821240-1-togunchan@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 19:18:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252132
Content-Type: text/plain; charset="utf-8"

The youngest-file fallback filters hidden filenames but still descends
into .git directories. Mutable administrative files such as index and
logs/HEAD can therefore determine SOURCE_DATE_EPOCH without any change
to the source payload.

Prune directories named .git from the top-down walk. Keep other hidden
directories eligible because they can contain source inputs. This does
not change Git-based timestamp resolution or the externalsrc timestamp
selection policy.

Add oelib regression tests for root and nested Git metadata and a
control covering source files in another hidden directory. Through
oe-selftest, unpatched master fails the two metadata tests and passes
the control; the patched implementation passes all three.

AI-Generated: OpenAI Codex, gpt-6.1-sol
Signed-off-by: Murat Toğunçhan Düzgün <togunchan@gmail.com>
---
 meta/lib/oe/reproducible.py                   |  3 ++
 .../oeqa/selftest/cases/oelib/reproducible.py | 52 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 meta/lib/oeqa/selftest/cases/oelib/reproducible.py

diff --git a/meta/lib/oe/reproducible.py b/meta/lib/oe/reproducible.py
index d8e1dc825f..15e60f65cf 100644
--- a/meta/lib/oe/reproducible.py
+++ b/meta/lib/oe/reproducible.py
@@ -122,6 +122,9 @@ def get_source_date_epoch_from_youngest_file(d, sourcedir):
     source_date_epoch = None
     newest_file = None
     for root, dirs, files in os.walk(sourcedir, topdown=True):
+        # Git metadata is mutable and is not part of the source payload.
+        if '.git' in dirs:
+            dirs.remove('.git')
         files = [f for f in files if not f[0] == '.']
 
         for fname in files:
diff --git a/meta/lib/oeqa/selftest/cases/oelib/reproducible.py b/meta/lib/oeqa/selftest/cases/oelib/reproducible.py
new file mode 100644
index 0000000000..eea05c4316
--- /dev/null
+++ b/meta/lib/oeqa/selftest/cases/oelib/reproducible.py
@@ -0,0 +1,52 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+import os
+import tempfile
+import unittest
+from pathlib import Path
+
+import bb.data
+import oe.reproducible
+
+
+class TestYoungestFileGitMetadata(unittest.TestCase):
+    def setUp(self):
+        temporary_directory = tempfile.TemporaryDirectory(
+            prefix="oe-reproducible-git-")
+        self.addCleanup(temporary_directory.cleanup)
+        self.source = Path(temporary_directory.name, "source")
+        self.source.mkdir()
+        self.d = bb.data.init()
+        self.d.setVar("UNPACKDIR",
+                      str(Path(temporary_directory.name, "unpack")))
+        self.write("source.c", 1000000000)
+
+    def write(self, name, epoch):
+        path = self.source / name
+        path.parent.mkdir(parents=True, exist_ok=True)
+        path.write_text("fixture\n")
+        os.utime(path, (epoch, epoch))
+        return path
+
+    def youngest(self):
+        return oe.reproducible.get_source_date_epoch_from_youngest_file(
+            self.d, str(self.source))
+
+    def test_git_metadata_does_not_change_epoch(self):
+        metadata = self.write(".git/logs/HEAD", 1800000000)
+        self.assertEqual(self.youngest(), 1000000000)
+        os.utime(metadata, (1900000000, 1900000000))
+        self.assertEqual(self.youngest(), 1000000000)
+
+    def test_nested_git_directory_is_excluded(self):
+        self.write("component/.git/index", 1800000000)
+        self.write("component/component.c", 1100000000)
+        self.assertEqual(self.youngest(), 1100000000)
+
+    def test_other_hidden_directories_are_preserved(self):
+        self.write(".config/generated.h", 1200000000)
+        self.assertEqual(self.youngest(), 1200000000)
-- 
2.43.0

