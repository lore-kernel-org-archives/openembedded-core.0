Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1542.1797378012498518158
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Q9HUqNwN;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso968423f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378011; x=1797982811; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xnjnktH8zv+tZ78kI2iFUMenDXVuYNfInPogZBtGXuk=;
        b=Q9HUqNwNE/8DIxHxGduPI6OZnKFZvMV4AV0mR834z3BpawlCuFGTF6zOuGFnDY7UBZ
         B66dr75KB5/eRr8/JG6B8nrMqHSpJYEesedKzfMaLFhxcJ3fT426X2RuqazyWnp04HML
         GAUxs8of8FHEvjSPH9AQx/hawhzjAM/G2FsF21C0TQDK8BflQmJqXy8Ut0VCg89bUS4U
         ixlWqLjnvSf4fkROzfNY/m3RYa4ZWp3Ss6zu8uXyqAFPAm1gnI7pm2637ExHypnET5tt
         0wSVI8nMWFMuA+6tEah/rf8g/Ay8ICBuY+8mWPsmhqeGj7l7jIlAZtkvCeqybFqFsc6T
         acVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378011; x=1797982811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xnjnktH8zv+tZ78kI2iFUMenDXVuYNfInPogZBtGXuk=;
        b=aVqTGzsi4foXKx2DZyS5rvbxMdnPt732WjtyRuRycZwWr8WXC6fvQ0oQcZC1rDXwqx
         KP7pSUdU+cnZBMknfSOI0L8URMnM9rR5zwiScyBCuRGgNpITr2bX4coE0oDXx4eV/rcK
         DNxmua8D31GzfodFdg4gQ8JrIegOJp5eC/D7Yj9Um9j1sVSNaZqr9cIT/m6uEQG7PCU2
         OJ34Oa/pAjANsU2nUS7QkbHnFzlNEObaQk/UbzzRNU5KNYeGSkEYZZxHfMfGpJGQOu0h
         KmlrgL7XOo++PRuWTV3eX6DraX7AcIzmqDCL1Yl/QC9uBrfw1f02Dpopa1eRJcMq10GJ
         qzfQ==
X-Gm-Message-State: AB4q+uFlhAQ5aaWlPAXxHRMld9020jh82N/ffUEMRjQiPWkgf6s1yB/7
	n4rMk4rfsMvxkPGr01Yl9yUwtgBb0uP+sDlj4OrM94dY4zKfKB92wZ0LIwFEE1BhlO5utVLOZ6O
	EK58Txok=
X-Gm-Gg: AZFdTZdFZsCvmrctILq+9xTcKloCTIHaR7IQ6Y+JTIUW9osOfE3UO2Us8oHLzqaRDZ3
	FNOxXZ1pWA3TNvSPyIgJpEjRxZD/WZt0dPQf33OGT3LQi1y9zqZ0V5FH3gNj+zK3SA0chytHmbk
	yNTcFfnVroaXQR/iavwFY2veJgm3hsh8AsP/xzEZqVExjB5xg1F39OvU6bnfYXQWSeBAOalKpP6
	ehT7om5i6kVd5uHLjFkNiafwuVx5+lLu3yM+uzX0S3Obz30FFo61+Qa2e8M+Dlt2892pPOw+NYR
	hNhS2xJdiixbsZEvOAeHQJUiOq5oKH8V52oFP/C6xgWkanC3chEqJJH3QrKvLxx34vvMq6GwE2y
	wukGZ6ZoNMW/R+r89sZtynJCuNVI4a2cPYVomFX/cbEIVZdesLtKIGeGDt2835yB/2gNKoo0Wk6
	oIQrmNsNKNRml6iwbilEBZ7+BwboCx0/FJwK1yiJTwg3lyOFmyOXGn54wtGiKDw4x7cWAxKXtqK
	rdM2LtTgJRFVWZwgQ18n27qqzfwR2+SC59e2k8+0ScV9nkpu6KGsCsmdOnnA8ndd+CQBS1SdTXA
	Lzhvku4UdaTrBetjtRwpSjIG6TMjKZnTK2+IOYtL2t+UAHLMogT620WFS942nphn0rjlgk8rmOd
	LOXzKXm1FiuCQ1tIp15QBs3jb5azjSlFuogJN5VnPBxuHy7S0037cyaIJqLE20u9vfcr5Aco=
X-Received: by 2002:a05:600c:c0c6:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bd92d246f5mr12086675e9.21.1797378010950;
        Tue, 15 Dec 2026 15:40:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:10 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 66/78] oeqa/selftest/devtool: handle existing patch directories in recipe tests
Date: Wed, 16 Dec 2026 00:39:01 +0100
Message-ID: <7a663e5566e6892c0dba28f90bf75ecdeb963bea.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253023
Content-Type: text/plain; charset="utf-8"

From: Ayoub Zaki <ayoub.zaki@embetrix.com>

Recipe update and finish tests assume generated patches live in a
directory named after the recipe. Existing files/ or versioned directories
can instead cause staging failures and leave generated files for later
tests. Cleanup can also delete tracked patches that should be preserved.

Share recipe-directory cleanup that resets the index, removes untracked
files and restores tracked files. Stage recipe changes and check generated
patch filenames without assuming a subdirectory, including the
--initial-rev cases. Keep paths that describe known fixture contents.

Validated with devtool.DevtoolUpdateTests.test_devtool_update_recipe and
isolated staging and cleanup checks on both target branches.

AI-Generated: Uses OpenAI Codex
Signed-off-by: Ayoub Zaki <ayoub.zaki@embetrix.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 25f9f6eb2d6e1c9fc3fee6033e1eb28fb693b427)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oeqa/selftest/cases/devtool.py | 65 +++++++++++++------------
 1 file changed, 35 insertions(+), 30 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/devtool.py b/meta/lib/oeqa/selftest/cases/devtool.py
index b485d752e7b..a6fd050a34e 100644
--- a/meta/lib/oeqa/selftest/cases/devtool.py
+++ b/meta/lib/oeqa/selftest/cases/devtool.py
@@ -139,6 +139,13 @@ class DevtoolTestCase(OESelftestTestCase):
         if expected_status:
             self.fail('Missing file changes: %s' % expected_status)
 
+    def _add_recipe_cleanup(self, recipefile):
+        """Restore a recipe directory in the test checkout, including its index."""
+        cleanup_cmd = ('cd %s && git reset HEAD -- . && git clean -fd -- . '
+                       '&& git checkout -- .' % shlex.quote(os.path.dirname(recipefile)))
+        self.add_command_to_tearDown(cleanup_cmd)
+        return cleanup_cmd
+
     def _test_recipe_contents(self, recipefile, checkvars, checkinherits):
         with open(recipefile, 'r') as f:
             invar = None
@@ -1209,11 +1216,10 @@ class DevtoolUpdateTests(DevtoolBase):
         result = runCmd('echo "A new file" > devtool-new-file', cwd=tempdir)
         result = runCmd('git add devtool-new-file', cwd=tempdir)
         result = runCmd('git commit -m "Add a new file"', cwd=tempdir)
-        cleanup_cmd = 'cd %s; rm %s/*.patch; git add %s; git checkout %s' % (os.path.dirname(recipefile), testrecipe, testrecipe, os.path.basename(recipefile))
-        self.add_command_to_tearDown(cleanup_cmd)
+        cleanup_cmd = self._add_recipe_cleanup(recipefile)
         result = runCmd('devtool update-recipe %s' % testrecipe)
-        result = runCmd('git add minicom', cwd=os.path.dirname(recipefile))
-        expected_status = [(' M', '.*/%s$' % os.path.basename(recipefile)),
+        result = runCmd('git add .', cwd=os.path.dirname(recipefile))
+        expected_status = [('M ', '.*/%s$' % os.path.basename(recipefile)),
                            ('A ', '.*/0001-Change-the-README.patch$'),
                            ('A ', '.*/0002-Add-a-new-file.patch$')]
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
@@ -1225,8 +1231,8 @@ class DevtoolUpdateTests(DevtoolBase):
         result = runCmd('git rev-parse devtool-base', cwd=tempdir)
         initial_rev = result.output.strip()
         result = runCmd('devtool update-recipe --initial-rev %s %s' % (initial_rev, testrecipe))
-        result = runCmd('git add minicom', cwd=os.path.dirname(recipefile))
-        expected_status = [(' M', '.*/%s$' % os.path.basename(recipefile)),
+        result = runCmd('git add .', cwd=os.path.dirname(recipefile))
+        expected_status = [('M ', '.*/%s$' % os.path.basename(recipefile)),
                            ('A ', '.*/0001-Change-the-README.patch$'),
                            ('A ', '.*/0002-Add-a-new-file.patch$')]
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
@@ -1235,8 +1241,8 @@ class DevtoolUpdateTests(DevtoolBase):
         result = runCmd('git rev-parse HEAD~1', cwd=tempdir)
         midpoint_rev = result.output.strip()
         result = runCmd('devtool update-recipe --initial-rev %s %s' % (midpoint_rev, testrecipe))
-        result = runCmd('git add minicom', cwd=os.path.dirname(recipefile))
-        expected_status = [(' M', '.*/%s$' % os.path.basename(recipefile)),
+        result = runCmd('git add .', cwd=os.path.dirname(recipefile))
+        expected_status = [('M ', '.*/%s$' % os.path.basename(recipefile)),
                            ('A ', '.*/0001-Add-a-new-file.patch$')]
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
         result = runCmd(cleanup_cmd)
@@ -1271,7 +1277,7 @@ class DevtoolUpdateTests(DevtoolBase):
         result = runCmd('echo "A new file" > devtool-new-file', cwd=tempdir)
         result = runCmd('git add devtool-new-file', cwd=tempdir)
         result = runCmd('git commit -m "Add a new file"', cwd=tempdir)
-        self.add_command_to_tearDown('cd %s; rm -rf %s; git checkout %s %s' % (os.path.dirname(recipefile), testrecipe, testrecipe, os.path.basename(recipefile)))
+        cleanup_cmd = self._add_recipe_cleanup(recipefile)
         result = runCmd('devtool update-recipe -m srcrev %s' % testrecipe)
         expected_status = [(' M', '.*/%s$' % os.path.basename(recipefile))] + \
                           [(' D', '.*/%s$' % patch) for patch in patches]
@@ -1285,14 +1291,12 @@ class DevtoolUpdateTests(DevtoolBase):
         removelines = ['SRCREV = ".*"'] + srcurilines
         self._check_diff(result.output, addlines, removelines)
         # Now try with auto mode
-        runCmd('cd %s; git checkout %s %s' % (os.path.dirname(recipefile), testrecipe, os.path.basename(recipefile)))
+        runCmd(cleanup_cmd)
         result = runCmd('devtool update-recipe %s' % testrecipe)
-        result = runCmd('git rev-parse --show-toplevel', cwd=os.path.dirname(recipefile))
-        topleveldir = result.output.strip()
-        relpatchpath = os.path.join(os.path.relpath(os.path.dirname(recipefile), topleveldir), testrecipe)
-        expected_status = [(' M', os.path.relpath(recipefile, topleveldir)),
-                           ('??', '%s/0001-Change-the-Makefile.patch' % relpatchpath),
-                           ('??', '%s/0002-Add-a-new-file.patch' % relpatchpath)]
+        result = runCmd('git add .', cwd=os.path.dirname(recipefile))
+        expected_status = [('M ', '.*/%s$' % os.path.basename(recipefile)),
+                           ('A ', '.*/0001-Change-the-Makefile.patch$'),
+                           ('A ', '.*/0002-Add-a-new-file.patch$')]
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
 
     def test_devtool_update_recipe_append(self):
@@ -1317,7 +1321,7 @@ class DevtoolUpdateTests(DevtoolBase):
         # Add a commit
         result = runCmd('echo "Additional line" >> README', cwd=tempsrcdir)
         result = runCmd('git commit -a -m "Add our custom version"', cwd=tempsrcdir)
-        self.add_command_to_tearDown('cd %s; rm -f %s/*.patch; git checkout .' % (os.path.dirname(recipefile), testrecipe))
+        self._add_recipe_cleanup(recipefile)
         # Create a temporary layer and add it to bblayers.conf
         self._create_temp_layer(templayerdir, True, 'selftestupdaterecipe')
         # Create the bbappend
@@ -1391,7 +1395,7 @@ class DevtoolUpdateTests(DevtoolBase):
         # Add a commit
         result = runCmd('echo "# Additional line" >> Makefile.am', cwd=tempsrcdir)
         result = runCmd('git commit -a -m "Change the Makefile"', cwd=tempsrcdir)
-        self.add_command_to_tearDown('cd %s; rm -f %s/*.patch; git checkout .' % (os.path.dirname(recipefile), testrecipe))
+        self._add_recipe_cleanup(recipefile)
         # Create a temporary layer
         os.makedirs(os.path.join(templayerdir, 'conf'))
         with open(os.path.join(templayerdir, 'conf', 'layer.conf'), 'w') as f:
@@ -1557,7 +1561,7 @@ class DevtoolUpdateTests(DevtoolBase):
         self.add_command_to_tearDown('bitbake-layers remove-layer */workspace')
         # (don't bother with cleaning the recipe on teardown, we won't be building it)
         result = runCmd('devtool modify %s' % testrecipe)
-        self.add_command_to_tearDown('cd %s; rm %s/*; git checkout %s %s' % (os.path.dirname(recipefile), testrecipe, testrecipe, os.path.basename(recipefile)))
+        self._add_recipe_cleanup(recipefile)
         result = runCmd('devtool finish --force-patch-refresh %s meta-selftest' % testrecipe)
         # Check recipe got changed as expected
         with open(newpatchfile, 'r') as f:
@@ -1584,7 +1588,7 @@ class DevtoolUpdateTests(DevtoolBase):
         self.add_command_to_tearDown('bitbake-layers remove-layer */workspace')
         # (don't bother with cleaning the recipe on teardown, we won't be building it)
         result = runCmd('devtool modify %s' % testrecipe)
-        self.add_command_to_tearDown('cd %s; rm %s/*; git checkout %s %s' % (os.path.dirname(recipefile), testrecipe, testrecipe, os.path.basename(recipefile)))
+        self._add_recipe_cleanup(recipefile)
         result = runCmd('devtool finish --force-patch-refresh %s meta-selftest' % testrecipe)
         # Check recipe got changed as expected
         with open(newpatchfile, 'r') as f:
@@ -1611,7 +1615,7 @@ class DevtoolUpdateTests(DevtoolBase):
         result = runCmd('devtool modify %s' % testrecipe)
         # Modify one file
         runCmd('echo "Another line" >> file2', cwd=os.path.join(self.workspacedir, 'sources', testrecipe))
-        self.add_command_to_tearDown('cd %s; rm %s/*; git checkout %s %s' % (os.path.dirname(recipefile), testrecipe, testrecipe, os.path.basename(recipefile)))
+        self._add_recipe_cleanup(recipefile)
         result = runCmd('devtool update-recipe %s' % testrecipe)
         expected_status = [(' M', '.*/%s/file2$' % testrecipe)]
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
@@ -1634,7 +1638,7 @@ class DevtoolUpdateTests(DevtoolBase):
         srctree = os.path.join(self.workspacedir, 'sources', testrecipe)
         runCmd('echo "Another line" >> README', cwd=srctree)
         runCmd('git commit -a --amend --no-edit --no-verify', cwd=srctree)
-        self.add_command_to_tearDown('cd %s; rm %s/*; git checkout %s %s' % (os.path.dirname(recipefile), testrecipe, testrecipe, os.path.basename(recipefile)))
+        self._add_recipe_cleanup(recipefile)
         result = runCmd('devtool update-recipe %s' % testrecipe)
         expected_status = [(' M', '.*/%s/readme.patch.gz$' % testrecipe)]
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
@@ -1664,7 +1668,7 @@ class DevtoolUpdateTests(DevtoolBase):
             contents = f.read().rstrip()
         self.assertEqual(contents, 'Modified version', 'File has apparently not been overwritten as it should have been')
         # Test devtool update-recipe without modifying any files
-        self.add_command_to_tearDown('cd %s; rm %s/*; git checkout %s %s' % (os.path.dirname(recipefile), testrecipe, testrecipe, os.path.basename(recipefile)))
+        self._add_recipe_cleanup(recipefile)
         result = runCmd('devtool update-recipe %s' % testrecipe)
         expected_status = []
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
@@ -1700,12 +1704,13 @@ class DevtoolUpdateTests(DevtoolBase):
         # Now try updating original recipe
         recipefile = bb_vars['FILE']
         recipedir = os.path.dirname(recipefile)
-        self.add_command_to_tearDown('cd %s; rm -f %s/*.patch; git checkout .' % (recipedir, testrecipe))
+        cleanup_cmd = self._add_recipe_cleanup(recipefile)
         result = runCmd('devtool update-recipe %s' % testrecipe)
-        expected_status = [(' M', '.*/%s$' % os.path.basename(recipefile)),
-                           ('??', '.*/%s/%s/$' % (testrecipe, testrecipe))]
-        self._check_repo_status(os.path.dirname(recipefile), expected_status)
-        result = runCmd('git diff %s' % os.path.basename(recipefile), cwd=os.path.dirname(recipefile))
+        result = runCmd('git add .', cwd=recipedir)
+        expected_status = [('M ', '.*/%s$' % os.path.basename(recipefile)),
+                           ('A ', '.*/0001-Add-a-comment.patch$')]
+        self._check_repo_status(recipedir, expected_status)
+        result = runCmd('git diff --cached %s' % os.path.basename(recipefile), cwd=recipedir)
         removelines = ['SRC_URI = "git://.*"']
         addlines = [
             'SRC_URI = "git://.* \\\\',
@@ -1714,7 +1719,7 @@ class DevtoolUpdateTests(DevtoolBase):
         ]
         self._check_diff(result.output, addlines, removelines)
         # Put things back so we can run devtool finish on a different layer
-        runCmd('cd %s; rm -f %s/*.patch; git checkout .' % (recipedir, testrecipe))
+        runCmd(cleanup_cmd)
         # Run devtool finish
         res = re.search('recipes-.*', recipedir)
         self.assertTrue(res, 'Unable to find recipe subdirectory')
@@ -2437,7 +2442,7 @@ class DevtoolUpgradeTests(DevtoolBase):
         self.track_for_cleanup(tempdir)
         self.add_command_to_tearDown('bitbake-layers remove-layer */workspace')
         result = runCmd('devtool modify %s %s' % (recipe, tempdir))
-        self.add_command_to_tearDown('cd %s; rm %s/*; git checkout %s %s' % (recipedir, recipe, recipe, os.path.basename(recipefile)))
+        self._add_recipe_cleanup(recipefile)
         self.assertExists(os.path.join(tempdir, 'CMakeLists.txt'), 'Extracted source could not be found')
         # Make a change to one of the existing commits
         result = runCmd('echo "# A comment " >> CMakeLists.txt', cwd=tempdir)
