Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22413.1798662090869172348
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 12:21:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=Gb/m7jXP;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-1329275-202612302021279e6611e7110002072a-zvaqsd@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 202612302021279e6611e7110002072a
        for <openembedded-core@lists.openembedded.org>;
        Wed, 30 Dec 2026 21:21:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=fanXFrfS/N4Ng4RJjGBsdf+LEbAsTptLeht5RgEoOYE=;
 b=Gb/m7jXPARMc1MqkWwQKBdmmEt2IR0q7UaaOFSXbH5gN6kk3ya8FMz2jJr4I5ocV4kJpmw
 3BY4ZAHlSxeb1cyA2KrGE6PhV5SBuJMGGkWh1qvX0e+YWMeZKJxKes/DaNIieVUTKyBUViEN
 Rs5DhsL4a19uJQbS7RZZigcYGhKuWamQtma+x6Kzu7i40bYc0VkfJvHRso/TPsn7Qd4y9tUz
 QfJDAYSE2XFIP5o6Rkcndue9S8im7ehSu0NIaUdWmrq/w5AAfayVccpAqIDjEri8G4okvmpU
 JI8du4Z0oAV42HGRO3mxb1RLYrQGkwTHIeMwLvHh/NvqancL7bbJaOtQ==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH] devtool: ide-sdk: wait for resetCooker before reparsing
Date: Wed, 30 Dec 2026 21:21:05 +0100
Message-ID: <20261230202105.1739518-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 20:21:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253864
Content-Type: text/plain; charset="utf-8"

resetCooker is an asynchronous bitbake command. The server replies
immediately and runs the reset later from its idle loop. ide-sdk called
parse_recipes() right after it, so the updateConfig command of the
reparse ran while the reset was still in progress. Among other things,
the reset removes the modules imported by the metadata from sys.modules,
which randomly broke the configuration parsing with errors such as:

  KeyError: 'oe.utils'
  ParseError at .../base.bbclass:457: unparsed line
  Failure expanding variable BASEDEPENDS:class-target ...
    TypeError: 'str' object is not callable

Use bb.tinfoil.wait_for to wait for resetCooker to complete before
reparsing. Both places which reset the cooker now use a common helper.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 scripts/lib/devtool/ide_sdk.py | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/scripts/lib/devtool/ide_sdk.py b/scripts/lib/devtool/ide_sdk.py
index ba498a2f1a..6ee32e9123 100644
--- a/scripts/lib/devtool/ide_sdk.py
+++ b/scripts/lib/devtool/ide_sdk.py
@@ -22,6 +22,7 @@ from pathlib import Path
 
 import scriptutils
 import bb
+import bb.tinfoil
 from devtool import exec_build_env_command, setup_tinfoil, check_workspace_recipe, DevtoolError, parse_recipe, get_workspace_appends_dir
 from devtool.standard import get_real_srctree
 from devtool.deploy import parse_packages_arg
@@ -1729,6 +1730,22 @@ class RecipeModified:
         return self.__oe_init_dir
 
 
+@bb.tinfoil.wait_for
+def _reset_cooker(tinfoil):
+    return tinfoil.run_command('resetCooker', handle_events=False)
+
+
+def reset_cooker_and_reparse(basepath):
+    """Reset the bitbake cooker, wait for the async reset to finish, then reparse"""
+    tinfoil = setup_tinfoil(config_only=True, basepath=basepath)
+    try:
+        if not _reset_cooker(tinfoil):
+            raise DevtoolError('Failed to reset the bitbake cooker')
+        tinfoil.parse_recipes()
+    finally:
+        tinfoil.shutdown()
+
+
 def ide_setup(args, config, basepath, workspace):
     """Generate the IDE configuration for the workspace"""
 
@@ -1933,12 +1950,7 @@ def ide_setup(args, config, basepath, workspace):
             # The bbappend content just written differs from the one bitbake
             # parsed during the tinfoil session above. See update_image_bbappend()'s
             # matching reset for phase 2 for why this is needed.
-            reparse_tinfoil = setup_tinfoil(config_only=True, basepath=basepath)
-            try:
-                reparse_tinfoil.run_command('resetCooker')
-                reparse_tinfoil.parse_recipes()
-            finally:
-                reparse_tinfoil.shutdown()
+            reset_cooker_and_reparse(basepath)
 
         # Phase 1: build modified recipes and debug tools so that
         # installed_binaries is populated and port numbers can be assigned.
@@ -1999,12 +2011,7 @@ def ide_setup(args, config, basepath, workspace):
                     # changed ... not deterministic" for every task. Tell
                     # bitbake the recipe intentionally changed by resetting the
                     # cooker: this clears its basehash history.
-                    reparse_tinfoil = setup_tinfoil(config_only=True, basepath=basepath)
-                    try:
-                        reparse_tinfoil.run_command('resetCooker')
-                        reparse_tinfoil.parse_recipes()
-                    finally:
-                        reparse_tinfoil.shutdown()
+                    reset_cooker_and_reparse(basepath)
 
                 # Phase 2: build the image. do_image -> do_write_qemuboot_conf
                 # picks up QB_SLIRP_OPT from the bbappend written above, so no
-- 
2.98.0

