Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14508.1796644805383893004
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 04:00:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm1 header.b=M5CZFDWF;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.225, mailfrom: fm-1329275-20261207120002eb458d578e0002078e-6xwiuk@rts-flowmailer.siemens.com)
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 20261207120002eb458d578e0002078e
        for <openembedded-core@lists.openembedded.org>;
        Mon, 07 Dec 2026 13:00:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=fYMCOmb+CjXy8DMd3VMQ9UsA8+rUcNoStz8MC2ZkWI4=;
 b=M5CZFDWFxIAbNAjUIDsgBpqxZsMX2hP8bFd1YOwoOjCoc0zULY8OcIG1o7ZkOQtgVwEs9u
 LwEw4zRdtBqq5IAkL+1oFyT17JeT6UroG3nJG1jETC+6JMqAJs8PnJ5DrPAHcvDmJNmZa4/3
 Zi4IQRTYrQcSxwzvfwLBr4uJSKqpbFQRqoYtXpJ9pMHjOaw1lOrkZ4IEAK+3/mXIWG6Ouq/2
 JcB8zgtaR5PUe4WX/2NyY+cPN/em4RzkcdXNKVLYDs082E5JBkCWFLLYsIkYBawdLrfMEe7D
 oKmjMOQI+cx6HaSPoLVEKFqFRi70LigMlg1YXtgoGaVH0tuRVrjb3crw==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 2/3] devtool: menuconfig: stop using oe-local-files
Date: Mon,  7 Dec 2026 12:59:25 +0100
Message-ID: <20261207115946.386987-3-adrian.freihofer@siemens.com>
In-Reply-To: <20261207115946.386987-1-adrian.freihofer@siemens.com>
References: <20261207115946.386987-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 12:00:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252194
Content-Type: text/plain; charset="utf-8"

oe-local-files was removed by commit ce8190c519 ("devtool: Drop
oe-local-files and simplify"), but devtool menuconfig still creates the
directory and writes the config fragment into it.

The fragment is not needed there. The bbappend written by devtool modify
copies the kernel configuration to .config.baseline in the source tree
in do_configure and links .config.new to the configuration edited by
menuconfig. update-recipe and finish create devtool-fragment.cfg from
the difference of these two files and write it to the layer. So just
launch menuconfig and do not write a second copy.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 scripts/lib/devtool/menuconfig.py | 32 ++++++++-----------------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/scripts/lib/devtool/menuconfig.py b/scripts/lib/devtool/menuconfig.py
index 1054960551..97463797f3 100644
--- a/scripts/lib/devtool/menuconfig.py
+++ b/scripts/lib/devtool/menuconfig.py
@@ -20,20 +20,14 @@
 
 """Devtool menuconfig plugin"""
 
-import os
-import bb
 import logging
-from devtool import setup_tinfoil, parse_recipe, DevtoolError, standard, exec_build_env_command
+from devtool import setup_tinfoil, parse_recipe, DevtoolError, exec_build_env_command
 from devtool import check_workspace_recipe
 logger = logging.getLogger('devtool')
 
 def menuconfig(args, config, basepath, workspace):
     """Entry point for the devtool 'menuconfig' subcommand"""
 
-    rd = ""
-    pn_src = ""
-    localfilesdir = ""
-    workspace_dir = ""
     tinfoil = setup_tinfoil(basepath=basepath)
     try:
         rd = parse_recipe(config, tinfoil, args.component, appends=True, filter_workspace=False)
@@ -45,32 +39,22 @@ def menuconfig(args, config, basepath, workspace):
 
         if not rd.getVarFlag('do_menuconfig','task'):
             raise DevtoolError("This recipe does not support menuconfig option")
-
-        workspace_dir = os.path.join(config.workspace_path,'sources')
-        pn_src = os.path.join(workspace_dir,pn)
-
-        # add check to see if oe_local_files exists or not
-        localfilesdir = os.path.join(pn_src,'oe-local-files')
-        if not os.path.exists(localfilesdir):
-            bb.utils.mkdirhier(localfilesdir)
-            # Add gitignore to ensure source tree is clean
-            gitignorefile = os.path.join(localfilesdir,'.gitignore')
-            with open(gitignorefile, 'w') as f:
-                f.write('# Ignore local files, by default. Remove this file if you want to commit the directory to Git\n')
-                f.write('*\n')
-
     finally:
         tinfoil.shutdown()
 
     logger.info('Launching menuconfig')
     exec_build_env_command(config.init_path, basepath, 'bitbake -c menuconfig %s' % pn, watch=True)
-    fragment = os.path.join(localfilesdir, 'devtool-fragment.cfg')
-    standard._create_kconfig_diff(pn_src,rd,fragment)
 
     return 0
 
 def register_commands(subparsers, context):
     """register devtool subcommands from this plugin"""
-    parser_menuconfig = subparsers.add_parser('menuconfig',help='Alter build-time configuration for a recipe', description='Launches the make menuconfig command (for recipes where do_menuconfig is available), allowing users to make changes to the build-time configuration. Creates a config fragment corresponding to changes made.', group='advanced')
+    parser_menuconfig = subparsers.add_parser('menuconfig', help='Alter build-time configuration for a recipe',
+                                              description='Launches the make menuconfig command (for recipes where '
+                                                          'do_menuconfig is available), allowing users to make '
+                                                          'changes to the build-time configuration. The changes '
+                                                          'are added to the recipe as a config fragment by '
+                                                          'update-recipe and finish.',
+                                              group='advanced')
     parser_menuconfig.add_argument('component', help='compenent to alter config')
     parser_menuconfig.set_defaults(func=menuconfig,fixed_setup=context.fixed_setup)
-- 
2.56.1

