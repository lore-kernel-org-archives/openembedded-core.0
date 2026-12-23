Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11187.1798035375404021388
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 06:16:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=mPk2tNDN;
 spf=pass (domain: konsulko.com, ip: 209.85.128.48, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so14126905e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 06:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798035374; x=1798640174; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Nm9zaIH5K8PuSnq9wY76mLyEBunZAIz6L2OTJMEGOM=;
        b=mPk2tNDNjMXv5XLTyB7ljnSVRuhRN5Pfo2dm2RyXMLxamrHJdvliRkLWCK2nLHoEEz
         MRD7OSmn/mrwwPhA1uKUtJrO7WHZqBCboyX5pruQ/u9oYmW7zJ9Iocwim8FkXP6+fS9k
         GVZk9gT2BuxNfZtqZcCNJnC/im+oAKYst4drc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035374; x=1798640174;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Nm9zaIH5K8PuSnq9wY76mLyEBunZAIz6L2OTJMEGOM=;
        b=j/612GT6Eg09XgJxGuanD1KtnKbcm25DqeV1YvAg1h2I5lXo7Ta+J2Z7Hlpsxgg0v4
         WsxP2lkG9yQ9agZgXIoA8QvgbIdTfFJoevWxg7rLPfEGkEgdHdVbcF0yz+oW8iX34G6P
         l5104iZmh8/9V381BKjFRFM7XZNsWB6kckJXyN6Nk94j6yBRZcQpunwpQA3AqszopbYT
         6cf8Vvnbcj16AP9NWF8GE4EbZzEV5yPjDzpkh2hU10INoBLq7dvyKNGzIjbT+UCM/aZQ
         HYm+cFngiADoir8qKDfsJIImpdX/vAsh7LEAOaWFj8ruiWPVUIaAAOedX8pRMDQfPZHN
         0dlQ==
X-Gm-Message-State: AB4q+uG2s/KxsEyyGNNuUT4PEbKOIXktA+34SDUn0cxwVzCTUC/5uBtp
	c/P2o718RiFPfd5FDxfow2Tj7DTHUEH2ab0uvi5hw3WkPhOjUp7Vkdf1gjVLdGa/IxcaDCHh2Yj
	mSd7VCyM=
X-Gm-Gg: AZFdTZdnKxptV5i0NnHvqWfeD0u48He+oi+sY2PaPIFqrJbcvxrtu/NOTECZib1ceW9
	JkUj+VqeWW4kmvibD/bDv1/6D1YE6BQDYegXMrT0ruXErvdXS8nONDVyssegk5tHCkGlq3WHNx2
	bkKJ07CvAzJmBbwgr5TPTKZKodR/A51kDTNop/n6FZda4Vu8nOFr5G91nPLmaC3/rE2rBUR/lNg
	53KxJz1ae6sngEwCva9f0EjZakdy3ynzHBcj0Gn8OwJEU+ocpbI3JasdBPgTD8I0CcWGLJURu6N
	ePpBfcw2lSvsPWohklLRAuRK5Dr0HMnuTob3kMXD8jz8X5uQAq4h2LnpEZgzxVmxbSxZrNVoN66
	TKcJAOGQua1DMvJfh1ta5Ls0RHtsm808l1HMWtG/k23VFfA3udfMkqTxSiP8YgInnilT2CKi5dl
	aAVhGStxajg79OpF2tYNQSFSSi+Q9GR1rV5CuQddV46YY4IwxQT744an0VWP2mWz8AlJo2kuMDF
	gN2HEwuT4jl/sun+sb8Yw8Q+p8GdJFxb6Dw8tjQHjvrPAjWSZNLq7v0Gm0kpwNZyuDeepjQvJ8w
	Sm5XcYiqv0QJNFknGa7a4Gg6vUVk5c3a0W1uAJv5/Zj55sssF2fCsWcgtJvbtvqpeFMGAmfWfWT
	RyDf9dohqIHlZZHLTwazIM4k6z8JvDhapaVWea2KWdmUzmW+ehiACGJ+Ay/HJ9Dc+tZ/hBMJxz6
	FqSY5+DOwoBrJ1ACLGfzo3
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdcf8d7c60mr100062105e9.25.1798035373765;
        Wed, 23 Dec 2026 06:16:13 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm33433206f8f.53.2026.12.23.06.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:16:13 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [PATCH] devtool: check-upgrade-status: add --layer option
Date: Wed, 23 Dec 2026 16:16:10 +0200
Message-ID: <20261223141610.1490562-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 14:16:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253609
Content-Type: text/plain; charset="utf-8"

Add a new feature to check the upgrade status of all recipes in a
layer (or several layers) using the --layer or -l argument.

A layer can be named by its LAYERNAME or, as bitbake-layers does,
by the basename of its directory, for example:

- With LAYERNAME for meta-openembedded/meta-python:

devtool check-upgrade-status --layer meta-oe-python

- With directory name for meta-openembedded/meta-python:

devtool check-upgrade-status --layer meta-python

To check the status of recipes from several layers run:

devtool check-upgrade-status --layer meta-python meta-oe

or by repeating the --layer/-l argument multiple times:

devtool check-upgrade-status -l meta-python -l meta-oe

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta/lib/oe/recipeutils.py     | 31 +++++++++++++++++++++++++++++--
 scripts/lib/devtool/upgrade.py | 12 ++++++++++--
 2 files changed, 39 insertions(+), 4 deletions(-)

diff --git a/meta/lib/oe/recipeutils.py b/meta/lib/oe/recipeutils.py
index d5a2c204c2..72e17d09fc 100644
--- a/meta/lib/oe/recipeutils.py
+++ b/meta/lib/oe/recipeutils.py
@@ -1113,7 +1113,32 @@ def _get_recipe_upgrade_status(data, stable_upgrade):
 
     return {'pn':pn, 'status':status, 'cur_ver':cur_ver, 'next_ver':next_ver, 'maintainer':maintainer, 'revision':revision, 'no_upgrade_reason':no_upgrade_reason}
 
-def get_recipe_upgrade_status(recipes=None, stable_upgrade=False):
+def get_layer_recipe_files(tinfoil, layers):
+    """
+    Return recipe files from the given layers, each named either by its
+    LAYERNAME or by the basename of its directory.
+    """
+    layerdata = tinfoil.config_data.getVar('layerdata', False) or {}
+    aliases = {}
+    for layername, layer in layerdata.items():
+        aliases[layername] = layername
+        aliases.setdefault(os.path.basename(layer.path.rstrip(os.sep)), layername)
+
+    unknown = [l for l in layers if l not in aliases]
+    if unknown:
+        raise ValueError("Unknown layer(s): %s (configured layers: %s)" %
+                         (", ".join(unknown), ", ".join(sorted(layerdata))))
+
+    wanted = set(aliases[l] for l in layers)
+    return [fn for fn in tinfoil.all_recipe_files(variants=False)
+            if bb.utils.get_file_layer_from_layerdata(fn, layerdata) in wanted]
+
+def get_recipe_upgrade_status(recipes=None, stable_upgrade=False, layers=None):
+    """
+    Check the upstream status of recipes. With neither recipes nor layers,
+    all recipes are checked; layers restricts the check to recipes from
+    those layers (see get_layer_recipe_files()).
+    """
     pkgs_list = []
     data_copy_list = []
     stable_copy_list = []
@@ -1149,7 +1174,9 @@ def get_recipe_upgrade_status(recipes=None, stable_upgrade=False):
     with bb.tinfoil.Tinfoil() as tinfoil:
         tinfoil.prepare(config_only=False)
 
-        if not recipes:
+        if layers:
+            recipes = get_layer_recipe_files(tinfoil, layers)
+        elif not recipes:
             recipes = tinfoil.all_recipe_files(variants=False)
 
         recipeincludes = {}
diff --git a/scripts/lib/devtool/upgrade.py b/scripts/lib/devtool/upgrade.py
index 73c55e3dff..c7333bef49 100644
--- a/scripts/lib/devtool/upgrade.py
+++ b/scripts/lib/devtool/upgrade.py
@@ -949,9 +949,16 @@ def check_upgrade_status(args, config, basepath, workspace):
                                                                recipe['maintainer'],
                                                                recipe['revision'] if recipe['revision'] != 'N/A' else "",
                                                                "cannot be updated due to: %s" %(recipe['no_upgrade_reason']) if recipe['no_upgrade_reason'] else ""))
-    if not args.recipe:
+    if args.recipe and args.layer:
+        raise DevtoolError("Specify either recipe names or --layer, not both")
+    if args.layer:
+        logger.info("Checking the upstream status for all recipes in %s may take a few minutes" % ", ".join(args.layer))
+    elif not args.recipe:
         logger.info("Checking the upstream status for all recipes may take a few minutes")
-    results = oe.recipeutils.get_recipe_upgrade_status(args.recipe, args.stable)
+    try:
+        results = oe.recipeutils.get_recipe_upgrade_status(args.recipe, args.stable, args.layer)
+    except ValueError as e:
+        raise DevtoolError(str(e))
     for recipegroup in results:
         upgrades = [r for r in recipegroup if r['status'] != 'MATCH']
         currents = [r for r in recipegroup if r['status'] == 'MATCH']
@@ -1002,4 +1009,5 @@ def register_commands(subparsers, context):
     parser_check_upgrade_status.add_argument('recipe', help='Name of the recipe to report (omit to report upgrade info for all recipes)', nargs='*')
     parser_check_upgrade_status.add_argument('--stable', action="store_true", help='Only consider stable upstream releases')
     parser_check_upgrade_status.add_argument('--all', '-a', help='Show all recipes, not just recipes needing upgrade', action="store_true")
+    parser_check_upgrade_status.add_argument('--layer', '-l', action='extend', nargs='+', metavar='LAYER', help='Only report recipes from the specified layer(s), each named by its LAYERNAME or directory name (e.g. -l meta-python meta-oe or -l meta-python -l meta-oe)')
     parser_check_upgrade_status.set_defaults(func=check_upgrade_status)
-- 
2.47.3

