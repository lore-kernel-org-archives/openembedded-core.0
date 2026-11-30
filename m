Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34833.1796052441957860356
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:27:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=NFR0JLmr;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so5636734f8f.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052440; x=1796657240; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=77aSGDCYMJ8gDjEWKIehVmCQLGsZjZqYPnnacbYzGPo=;
        b=NFR0JLmrFbg5u+AUWKfTsN0WOIDs4q0SbPNJkp0tkrLyi2eMtjB5woRAGGzkPg18o5
         oRAxiR7MA313u5wQIeygAgtwaW7+M2QmH4ZeaOP5/KxggqlJNJZtdnCdyneLMwfyjIBW
         PChULSVfI++6NbcAL/xRrO1RFXyorm+xZjttg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052440; x=1796657240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=77aSGDCYMJ8gDjEWKIehVmCQLGsZjZqYPnnacbYzGPo=;
        b=cOshPzTFYk1hVcPCs4d5AeeLjBtMZ2sLCfAqZQCBS0IC413vfEuevdxfNNrcIWxvzo
         tT1onvHpdw31zclBGf8ttmb9UJc5przo0OJ09roQRZlb+3ZaBxtrABAFO5RmosDKCorB
         0Ps3WvPIiBSksLscDo8Ly1XKs7/w1D+cGBGCecz1GOv+iTBbi19P6VxRrIX2yAsPVAyo
         qXbFDzpe4Czx9D/gV9cLE1U736QVc4ry9MJ0vR57n5hSdKZV34D/7duVYuRIWsBq6Sl+
         YXFik6CAERzgttzIOZlxhiuYPFXFxA+jgTSnqv/Rwqg9rmEeqttYJM9531dOAk776r9+
         nxAg==
X-Gm-Message-State: APuU4Z+nzSa2vmZTe7ztxj5RCzkGxwpsJYA1LzkpR2qTzGCJUYsb0Y+9
	G3eF1t0WmFVRW+JqXeBUMIST/XoJ60QBW3G+zV9pL4SE9N8GZ6XhbUkMbsJ8SfKzgc2TXUxDmSC
	khnQocxY=
X-Gm-Gg: AZFdTZcLVp7zr551JxKK7imgTngxvjnDDUQda+nZdbTVluEv56WfrQ7BXSlc1VQgY7W
	1Q+V0doYb35tUNgAwhzoVqilJustVroWsGw9OsXDkaFlgoD9nUUq/lvJb/FzPOMne//rvE8J0qR
	j3SNXObvqRp6Q2ffAmYG5+aUCu6uwXNsnUARMreanhJBkchD68tH5KXcJEfk8fPohCYpKy5LFvz
	kbX6X0Hbv60OIGzRVjN9d1YMimnq4d7NUC4DXkdtWGMPz8pDwPN8rUkabyuptYPCcs9DgxzJjnK
	fboLVISAoPYg8RmEWGgkSVuZN18K7xRY/Fx2n3m1hgMxcPNSJO/iGll4RIhXQOKJz27k5hHI/1f
	71XFxiaok/hDLBCaHCO9vZJG+Wa+FTFGGTJdSsxRTHl4nKhqfD0/3dvGqw8J8RsJ7/AP41+iBui
	2Q44bBDby3TtXgvVcrNO9qrlEX24qY9l6zOpzp3wznAHwiZ6d7C58wWh0A2jXGwh/fVDDVxuFnj
	JkiUG8AvzCFEOFhhxovJww+8PBcR9/EKMDBDFs8fqHfoMVrVZUYnz4KLTspF8mxbyzPzRvY8O9r
	p7vz4EKJ6qFEJC/S09gt/55l6hWpaj2ybA094EzfXjX0UQHz97Z4mT29rZU=
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr230274375e9.35.1796052439991;
        Mon, 30 Nov 2026 07:27:19 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1704014155e9.4.2026.11.30.07.27.17
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:27:18 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 10/16] devtool: Prefer workspace recipes now layer priorities are gone
Date: Mon, 30 Nov 2026 15:26:58 +0000
Message-ID: <20261130152704.3471590-10-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
References: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:27:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251619
Content-Type: text/plain; charset="utf-8"

The workspace layer's priority of 99 used to ensure recipes from devtool
add and devtool upgrade were used over any other recipe with the same name.
Without priorities an equal or higher version elsewhere now wins, for
example devtool add of i2c-tools 3.1.2 picked up OE-Core's 4.4 in
test_devtool_rename. Set DEFAULT_PREFERENCE in the bbappend devtool writes
for these recipes, which only applies to the workspace's version of the
recipe and is removed by devtool finish/reset.

Tested that a lower version workspace recipe is now selected.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 scripts/lib/devtool/__init__.py | 6 ++++++
 scripts/lib/devtool/standard.py | 3 ++-
 scripts/lib/devtool/upgrade.py  | 3 ++-
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/scripts/lib/devtool/__init__.py b/scripts/lib/devtool/__init__.py
index ff32cf115f8..5a9ac5cd005 100644
--- a/scripts/lib/devtool/__init__.py
+++ b/scripts/lib/devtool/__init__.py
@@ -26,6 +26,12 @@ WORKSPACE_LAYERDEPENDS = 'oe-core'
 # to match that pattern.
 WORKSPACE_APPENDS_DIR = 'recipes-appends'
 
+# Written to the bbappend for recipes which live in the workspace (from
+# 'devtool add' and 'devtool upgrade'). Layers no longer have priorities so
+# without this a recipe elsewhere with the same name and an equal or higher
+# version would be used instead.
+WORKSPACE_PREFERENCE_LINES = 'DEFAULT_PREFERENCE = "99"\n'
+
 def get_workspace_appends_dir(workspace_path):
     """Return the directory within the workspace layer holding bbappends"""
     return os.path.join(workspace_path, WORKSPACE_APPENDS_DIR)
diff --git a/scripts/lib/devtool/standard.py b/scripts/lib/devtool/standard.py
index 37ee404c176..ca90e8089ea 100644
--- a/scripts/lib/devtool/standard.py
+++ b/scripts/lib/devtool/standard.py
@@ -21,7 +21,7 @@ import glob
 from collections import OrderedDict
 
 from devtool import exec_build_env_command, setup_tinfoil, check_workspace_recipe, use_external_build, setup_git_repo, recipe_to_append, get_bbclassextend_targets, update_unlockedsigs, check_prerelease_version, check_git_repo_dirty, check_git_repo_op, DevtoolError
-from devtool import parse_recipe, get_workspace_appends_dir
+from devtool import parse_recipe, get_workspace_appends_dir, WORKSPACE_PREFERENCE_LINES
 
 import bb.utils
 
@@ -255,6 +255,7 @@ def add(args, config, basepath, workspace):
         with open(appendfile, 'w') as f:
             f.write('inherit externalsrc\n')
             f.write('EXTERNALSRC = "%s"\n' % srctree)
+            f.write(WORKSPACE_PREFERENCE_LINES)
 
             b_is_s = use_external_build(args.same_dir, args.no_same_dir, rd)
             if b_is_s:
diff --git a/scripts/lib/devtool/upgrade.py b/scripts/lib/devtool/upgrade.py
index 1923b5a7b6b..3b5db4f2bf0 100644
--- a/scripts/lib/devtool/upgrade.py
+++ b/scripts/lib/devtool/upgrade.py
@@ -26,7 +26,7 @@ sys.path = sys.path + [devtool_path]
 
 import oe.recipeutils
 from devtool import standard
-from devtool import exec_build_env_command, setup_tinfoil, DevtoolError, parse_recipe, use_external_build, update_unlockedsigs, check_prerelease_version, get_workspace_appends_dir
+from devtool import exec_build_env_command, setup_tinfoil, DevtoolError, parse_recipe, use_external_build, update_unlockedsigs, check_prerelease_version, get_workspace_appends_dir, WORKSPACE_PREFERENCE_LINES
 
 logger = logging.getLogger('devtool')
 
@@ -158,6 +158,7 @@ def _write_append(rc, srctreebase, srctree, same_dir, no_same_dir, revs, copied,
         f.write(('# NOTE: We use pn- overrides here to avoid affecting'
                  'multiple variants in the case where the recipe uses BBCLASSEXTEND\n'))
         f.write('EXTERNALSRC:pn-%s = "%s"\n' % (pn, srctree))
+        f.write(WORKSPACE_PREFERENCE_LINES)
         b_is_s = use_external_build(same_dir, no_same_dir, d)
         if b_is_s:
             f.write('EXTERNALSRC_BUILD:pn-%s = "%s"\n' % (pn, srctree))
