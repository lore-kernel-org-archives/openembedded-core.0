Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.83160.1797275365198059271
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 11:09:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=HPAaJ5VD;
 spf=pass (domain: konsulko.com, ip: 209.85.221.52, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2452575f8f.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797275364; x=1797880164; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbTKb4QLQdDgDoX2xE/6zFAL3OE4Zm9XaFJEDC80myE=;
        b=HPAaJ5VDITmT8Lr2g232P94uUv1PA7Vp8jTkx9r+YQYP4hefsokpY1wat5WYt/Dp8Y
         0LYEKgqJZVrnNNr0sYPPDL4stH+ovG2ey2UqMaOukBNxYRA/pzRUBNzManfkBhqZMN4h
         mOBVr8Q7RfAfld9TEUBB+9tPtA5LRHFGB3JFE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275364; x=1797880164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbTKb4QLQdDgDoX2xE/6zFAL3OE4Zm9XaFJEDC80myE=;
        b=GXy9D2aAOv43kbEBBa5wOPlTGKbSQCd7D/csXZjtEg+fqrFsdc0+N+7H0c8nTJlDlW
         jyjRQE020mhurRvAonHVteEjnfptdQOxgGnLRipzsS2FjDpsRSH9fGCQKH0cgAzyxQ7c
         qIGJB4abKYwQoi4dHvvoQE8+TEL2qDVtw0LphysqAIjj7B8LXEuQ50rxex3bWkAX3cj8
         iC9LarEQ/F/vXfhexHuSm9mlHw2rDhbtyyeNGx4O41cpoZKlGoxnEetfFXj7TglkTUl+
         rlfEfJQh0+WMptaVet8u9LxSyUI6O12lafXtqUtkQSAcDJT0Gmb1sLZFuVYU7B9MwPoi
         m6dg==
X-Gm-Message-State: AB4q+uEpNzFDb67NcOLiTrzYoyhWA4JF2GzJT+WNoxYTNV0dmqWY2aQP
	4ICrJwJy8R++8A7RGefbr8xgsN5JF4BZgM0rnklB3hTtvm+Cd7b1ch4DOyT1Mwh7CtzWoHKLTbG
	XlwXNTWZCCg==
X-Gm-Gg: AZFdTZe1S/nLUtWuEHz/Y3TmXFhxutJ39H5imgxWUb+ujabolU3eXX+GfO65H6/XmtT
	qvB2AeYdtC671lHud/cRSE7kb04FRzKdu64EO6lsolzHtWCAyHGe7j0YmqArYFfLcImsM9CUmUm
	hsDB1/qUJYXDUd4jF+8lCMvmtYUkSYdoOUr9LJhofpXyDNnFATyaKBwdIcVibhcio5xn2mfVgpG
	zl5D42nApn0kH3wAeT/zOmC+tpjOeixtCzSsXgH+9IHuAwriRhUg9b4vdxtnUHr2Tnf1WAy8RRO
	Rjcv7Tlo/lS2fpi7JFWwALjETJMhtN7TvjB2Sqbep3I3jxB/znSguERBlqalp4I3tlh+3LXJcMR
	C6nQtJsGu4ii5wm7UwlI8ctQJNOZpFWd+yF1wLs4shOR+QRBjXYCF26+V8SgR2xuR6UVotuYzuj
	Piecnxi6nnnprCrk2YpjAtl9dHt3tBKTKUdyodZ0aaanC29BXBI7D9ITzbBstM1Ip0BhnZoFH4/
	zay/m9jhE2zaoux4QYoicZAk/9FyXaYxMt5n93G8bGiDmGINW2rYc6wcoBnPS2EAoDnT+14Sz9v
	aU+vDAPJ6xmg8njrbHMhyN5f1UW7YqeYrhd4rxChqL8jJxdDqLchMe1neKKv+D6VGHv1nXvXbcl
	G
X-Received: by 2002:a05:6000:40cf:b0:4cd:f74a:cc73 with SMTP id ffacd0b85a97d-4e558bd5184mr13030948f8f.45.1797275363499;
        Mon, 14 Dec 2026 11:09:23 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan ([2001:818:c3da:6c00:a4e3:eb54:80ab:d9ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d91cdsm13146719f8f.23.2026.12.14.11.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:09:23 -0800 (PST)
From: Filipe Pires <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: paul@pbarker.dev,
	mathieu.dubois-briand@bootlin.com,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [PATCH] devtool: only export newly added files as new local files
Date: Mon, 14 Dec 2026 19:09:21 +0000
Message-ID: <20261214190921.2351895-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 19:09:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252852
Content-Type: text/plain; charset="utf-8"

Since commit ce8190c51905 ("devtool: Drop oe-local-files and simplify"),
_export_local_files() treats every uncommitted change to a tracked file
that is not already a local file as a new local file. Files regenerated
during the build, such as Makefile.in or INSTALL for autotools recipes,
are therefore added to SRC_URI by devtool update-recipe and
devtool finish --force.

Only treat files added to the index with git add as new local files.
Warn about other uncommitted changes instead. devtool finish still
preserves the source tree in workspace/attic/sources.

Extend the devtool selftests to check that modified source files are
not exported as local files and that uncommitted changes are preserved
by finish --force.

[YOCTO #16539]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 meta/lib/oeqa/selftest/cases/devtool.py | 21 ++++++++++++++++++---
 scripts/lib/devtool/standard.py         | 16 +++++++++++++---
 2 files changed, 31 insertions(+), 6 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/devtool.py b/meta/lib/oeqa/selftest/cases/devtool.py
index 9191fe91..43954453 100644
--- a/meta/lib/oeqa/selftest/cases/devtool.py
+++ b/meta/lib/oeqa/selftest/cases/devtool.py
@@ -777,8 +777,19 @@ class DevtoolAddTests(DevtoolBase):
         # devtool finish
         result = runCmd('devtool finish %s meta-selftest --force' % pn)
         # Check recipe got created as expected
-        self.assertExists(os.path.join(get_test_layer(), f'recipes-{pn}', pn, recipe),
-                          'Recipe should exist in the layer after finish')
+        recipefile = os.path.join(get_test_layer(), f'recipes-{pn}', pn, recipe)
+        self.assertExists(recipefile, 'Recipe should exist in the layer after finish')
+        # Files regenerated by the build must not become local files [YOCTO #16539]
+        with open(recipefile) as f:
+            src_uri = re.search(r'^SRC_URI = "([^"]*)"', f.read(), re.MULTILINE)
+        self.assertTrue(src_uri, 'SRC_URI not found in %s' % recipefile)
+        self.assertNotIn('file://', src_uri.group(1))
+        self.assertIn('Ignoring uncommitted changes', result.output)
+        # but they must not be discarded either
+        preserved = glob.glob(os.path.join(self.workspacedir, 'attic', 'sources', f'{pn}.*'))
+        self.assertEqual(len(preserved), 1, 'Source tree not preserved by finish')
+        result = runCmd('git status --porcelain', cwd=preserved[0])
+        self.assertTrue(result.output.strip(), 'Uncommitted changes were discarded')
 
 
 class DevtoolModifyTests(DevtoolBase):
@@ -1654,12 +1665,16 @@ class DevtoolUpdateTests(DevtoolBase):
         runCmd('git add new-file', cwd=tempdir)
         runCmd('git commit -m "Add new file"', cwd=tempdir)
         runCmd('git add new-local', cwd=tempdir)
-        runCmd('devtool update-recipe %s' % testrecipe)
+        # An uncommitted change to a file that is not a local file is ignored
+        runCmd('echo "Baz" >> new-file', cwd=tempdir)
+        result = runCmd('devtool update-recipe %s' % testrecipe)
         expected_status = [(' M', '.*/%s$' % os.path.basename(recipefile)),
                            (' M', '.*/makedevs/makedevs.c$'),
                            ('??', '.*/makedevs/new-local$'),
                            ('??', '.*/makedevs/0001-Add-new-file.patch$')]
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
+        self.assertIn('Ignoring uncommitted changes', result.output)
+        runCmd('git checkout new-file', cwd=tempdir)
         # Now try to update recipe in another layer, so first, clean it
         runCmd('cd %s; git clean -fd .; git checkout .' % os.path.dirname(recipefile))
         # Create a temporary layer and add it to bblayers.conf. This needs its
diff --git a/scripts/lib/devtool/standard.py b/scripts/lib/devtool/standard.py
index 9fb8937a..9e253cec 100644
--- a/scripts/lib/devtool/standard.py
+++ b/scripts/lib/devtool/standard.py
@@ -378,7 +378,7 @@ def _copy_file(src, dst, dry_run_outdir=None, base_outdir=None):
         shutil.copy(src, dst)
 
 def _git_modified(repodir):
-    """List the difference between HEAD and the index"""
+    """List uncommitted changes to tracked files as (status, path) tuples"""
     import bb.process
     cmd = ['git', 'status', '--porcelain']
     out, _ = bb.process.run(cmd, cwd=repodir)
@@ -386,7 +386,7 @@ def _git_modified(repodir):
     if out:
         for line in out.split("\n"):
             if line and not line.startswith('??'):
-                ret.append(line[3:])
+                ret.append((line[:2], line[3:]))
     return ret
 
 def _ls_tree(directory):
@@ -1419,12 +1419,19 @@ def _export_local_files(srctree, rd, destdir, srctreebase):
     files = _git_modified(srctree)
         #if not files:
         #    files = _ls_tree(srctree)
-    for f in files:
+    ignored = []
+    for status, f in files:
         fullfile = os.path.join(srctree, f)
         if os.path.exists(os.path.join(fullfile, ".git")):
             # submodules handled elsewhere
             continue
         if f not in existing_files and os.path.exists(fullfile):
+            # Only a newly added file can become a new local file. Other
+            # changes, such as files regenerated by the build, belong in
+            # commits [YOCTO #16539]
+            if status[0] != 'A':
+                ignored.append(f)
+                continue
             added[f] = {}
             parentdir = os.path.normpath(os.path.join(destdir, f, os.pardir))
             if not os.path.isdir(parentdir):
@@ -1443,6 +1450,9 @@ def _export_local_files(srctree, rd, destdir, srctreebase):
             else:
                 shutil.copy2(fullfile, os.path.join(destdir, f))
 
+    if ignored:
+        logger.warning('Ignoring uncommitted changes to files that are not local files:\n  %s' % '\n  '.join(ignored))
+
     # Special handling for kernel config
     if bb.data.inherits_class('kernel-yocto', rd):
         fragment_fn = 'devtool-fragment.cfg'
-- 
2.49.0

