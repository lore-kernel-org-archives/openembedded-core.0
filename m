Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14691.1796644805157709751
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 04:00:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm1 header.b=E9tfUhHS;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-1329275-20261207120002794bfe43af00020765-_rybkv@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261207120002794bfe43af00020765
        for <openembedded-core@lists.openembedded.org>;
        Mon, 07 Dec 2026 13:00:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Zn/HvH9amt1IyTV9RtPpSveaCrfoSLwnUcxCh+BO+lM=;
 b=E9tfUhHSaRRQ/UnS9LX5rNlz+xRZvQSgPnST+00OSTR9W2wDtQ++FMgcPC/omFzzOUAfU6
 +uMBZt8vlASxs9uWPEc9LUjhQBVr2iIaVOtR3h8cOIdm8qD1xjwiJchUBsj24znjcxP/kI9Q
 MrGRRAI9wzWPhvQ3dbc3rdPQG60acANje2fKjd/eQQY0lzAMk+Srb7Kn9rgOvGiAmrK8KPNM
 oJbQxxkHtYLJkY4AULp4oho4LOE7+v0FnD7IId6hCnWQpk3/eNUzT5UDK2bchcsKotXxhtcA
 10H6mSoVI+rd28rtoh930EnKTm/1Jj8zkt2grcC686zhPWlHmcQ5U/ew==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 3/3] devtool: modify, upgrade: drop the leftover oe-local-files handling
Date: Mon,  7 Dec 2026 12:59:26 +0100
Message-ID: <20261207115946.386987-4-adrian.freihofer@siemens.com>
In-Reply-To: <20261207115946.386987-1-adrian.freihofer@siemens.com>
References: <20261207115946.386987-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 12:00:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252192
Content-Type: text/plain; charset="utf-8"

Commit ce8190c519 ("devtool: Drop oe-local-files and simplify") removed
oe-local-files, but modify and upgrade still reference it: the bbappend
prepends a non-existing directory to FILESPATH, upgrade keeps the
directory when replacing the sources and update-recipe excludes it
when exporting patches. Remove these leftovers together with the helpers
which were only used to exclude the directory.

The local files of a recipe (file:// in SRC_URI) stay in the layer and
are found through the regular FILESPATH. externalsrc only keeps them in
SRC_URI and do_unpack copies them to UNPACKDIR, while S is the
workspace source tree.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 scripts/lib/devtool/standard.py | 41 ++-------------------------------
 scripts/lib/devtool/upgrade.py  |  6 +----
 2 files changed, 3 insertions(+), 44 deletions(-)

diff --git a/scripts/lib/devtool/standard.py b/scripts/lib/devtool/standard.py
index ca90e8089e..9fb8937a27 100644
--- a/scripts/lib/devtool/standard.py
+++ b/scripts/lib/devtool/standard.py
@@ -377,21 +377,6 @@ def _copy_file(src, dst, dry_run_outdir=None, base_outdir=None):
             bb.utils.mkdirhier(dst_d)
         shutil.copy(src, dst)
 
-def _git_ls_tree(repodir, treeish='HEAD', recursive=False):
-    """List contents of a git treeish"""
-    import bb.process
-    cmd = ['git', 'ls-tree', '-z', treeish]
-    if recursive:
-        cmd.append('-r')
-    out, _ = bb.process.run(cmd, cwd=repodir)
-    ret = {}
-    if out:
-        for line in out.split('\0'):
-            if line:
-                split = line.split(None, 4)
-                ret[split[3]] = split[0:3]
-    return ret
-
 def _git_modified(repodir):
     """List the difference between HEAD and the index"""
     import bb.process
@@ -404,23 +389,6 @@ def _git_modified(repodir):
                 ret.append(line[3:])
     return ret
 
-
-def _git_exclude_path(srctree, path):
-    """Return pathspec (list of paths) that excludes certain path"""
-    # NOTE: "Filtering out" files/paths in this way is not entirely reliable -
-    # we don't catch files that are deleted, for example. A more reliable way
-    # to implement this would be to use "negative pathspecs" which were
-    # introduced in Git v1.9.0. Revisit this when/if the required Git version
-    # becomes greater than that.
-    path = os.path.normpath(path)
-    recurse = True if len(path.split(os.path.sep)) > 1 else False
-    git_files = list(_git_ls_tree(srctree, 'HEAD', recurse).keys())
-    if path in git_files:
-        git_files.remove(path)
-        return git_files
-    else:
-        return ['.']
-
 def _ls_tree(directory):
     """Recursive listing of files in a directory"""
     ret = []
@@ -934,10 +902,6 @@ def modify(args, config, basepath, workspace):
                 f.write('SRC_URI:append = " %s"\n\n' % ' '.join(src_uri_append))
 
             f.write('FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"\n')
-            # Local files can be modified/tracked in separate subdir under srctree
-            # Mostly useful for packages with S != WORKDIR
-            f.write('FILESPATH:prepend := "%s:"\n' %
-                    os.path.join(srctreebase, 'oe-local-files'))
             f.write('# srctreebase: %s\n' % srctreebase)
 
             f.write('\ninherit externalsrc\n')
@@ -1329,9 +1293,8 @@ def _export_patches(srctree, rd, start_revs, destdir, changed_revs=None):
                             oe.recipeutils.get_recipe_patches(rd))
     logger.debug('Existing patches: %s' % existing_patches)
 
-    # Generate patches from Git, exclude local files directory
-    patch_pathspec = _git_exclude_path(srctree, 'oe-local-files')
-    new_patches = GitApplyTree.extractPatches(srctree, start_revs, destdir, patch_pathspec)
+    # Generate patches from Git
+    new_patches = GitApplyTree.extractPatches(srctree, start_revs, destdir)
     for patch_path in new_patches:
         new_patch = os.path.basename(patch_path)
         dirpath = os.path.dirname(patch_path)
diff --git a/scripts/lib/devtool/upgrade.py b/scripts/lib/devtool/upgrade.py
index 3b5db4f2bf..73c55e3dff 100644
--- a/scripts/lib/devtool/upgrade.py
+++ b/scripts/lib/devtool/upgrade.py
@@ -149,10 +149,6 @@ def _write_append(rc, srctreebase, srctree, same_dir, no_same_dir, revs, copied,
     af = os.path.join(appendpath, '%s.bbappend' % brf)
     with open(af, 'w') as f:
         f.write('FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"\n\n')
-        # Local files can be modified/tracked in separate subdir under srctree
-        # Mostly useful for packages with S != WORKDIR
-        f.write('FILESPATH:prepend := "%s:"\n' %
-                os.path.join(srctreebase, 'oe-local-files'))
         f.write('# srctreebase: %s\n' % srctreebase)
         f.write('inherit externalsrc\n')
         f.write(('# NOTE: We use pn- overrides here to avoid affecting'
@@ -279,7 +275,7 @@ def _extract_new_source(newpv, srctree, no_patch, srcrev, srcbranch, branch, kee
 
         # Delete all sources so we ensure no stray files are left over
         for item in os.listdir(srctree):
-            if item in ['.git', 'oe-local-files']:
+            if item == '.git':
                 continue
             itempath = os.path.join(srctree, item)
             if os.path.islink(itempath):
-- 
2.56.1

