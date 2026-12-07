Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14690.1796644804758801749
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 04:00:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm1 header.b=qoDbiPk3;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-1329275-20261207120001b59f50537300020789-vctelv@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261207120001b59f50537300020789
        for <openembedded-core@lists.openembedded.org>;
        Mon, 07 Dec 2026 13:00:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=WgtvgoJ72R2v4RkB2Nzks8vk+j0gV01/qyXgIUb119c=;
 b=qoDbiPk3Ft4lMvstR4FragjGz5RPjMBlRMyYZRtaLFunBy5w5h+MM/cdZoKqWRM3+tzGZR
 IKzybin9l7PXyzOY2ZNFir5munWreVumx9YHe7OU70Mkd0lIFtZZCUXSdZJqSwz5vyOEveS2
 zQcLITj45uKFInJPJm13Q2/mfk0GjCQafzCOv36q8aGFHL8zfPGAUnqg46k+nbhRZNotJNcH
 qMoD0TyC4F8ueXUNw5VIJVlK9my+WqP3yblBGukZ2uY11s5BoxI+T40CgomxBPZ31Ymr2PEM
 tKhX8W93MB9/FhRTpTIImVQolWjwVLN5LbCi284j9tM3EtLh5LIaEdPA==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 1/3] oe-selftest: devtool: add test for cml1 config fragment
Date: Mon,  7 Dec 2026 12:59:24 +0100
Message-ID: <20261207115946.386987-2-adrian.freihofer@siemens.com>
In-Reply-To: <20261207115946.386987-1-adrian.freihofer@siemens.com>
References: <20261207115946.386987-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 12:00:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252191
Content-Type: text/plain; charset="utf-8"

Add test for cml1 config fragment in devtool update recipe which will
also help when removing some dead code related to config fragments
with a following commit.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/lib/oeqa/selftest/cases/devtool.py | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/devtool.py b/meta/lib/oeqa/selftest/cases/devtool.py
index 433a0c7965..9191fe91cc 100644
--- a/meta/lib/oeqa/selftest/cases/devtool.py
+++ b/meta/lib/oeqa/selftest/cases/devtool.py
@@ -1683,6 +1683,48 @@ class DevtoolUpdateTests(DevtoolBase):
         self.assertExists(local_file, 'File makedevs.c not created')
         self.assertExists(patchfile, 'File new_local not created')
 
+    def test_devtool_update_recipe_cml1_config_fragment(self):
+        """Check that a menuconfig fragment of a cml1 recipe is added to the layer"""
+        testrecipe = 'busybox'
+        recipefile = get_bb_var('FILE', testrecipe)
+        # Run "make menuconfig" replacement without a terminal: it disables CONFIG_YES
+        self.append_config('OE_TERMINAL = "custom"\n'
+                           'OE_TERMINAL_CUSTOMCMD = "{command}"\n'
+                           'KCONFIG_CONFIG_COMMAND:pn-%s = \'--version >/dev/null; '
+                           'sed -i "s/^CONFIG_YES=y/# CONFIG_YES is not set/" .config\'\n' % testrecipe)
+        self.track_for_cleanup(self.workspacedir)
+        self.add_command_to_tearDown('bitbake -c clean %s' % testrecipe)
+        self.add_command_to_tearDown('bitbake-layers remove-layer */workspace')
+        templayerdir = tempfile.mkdtemp(prefix='devtoolqa')
+        self.track_for_cleanup(templayerdir)
+        self._create_temp_layer(templayerdir, True, 'templayer')
+
+        srctree = os.path.join(self.workspacedir, 'sources', testrecipe)
+        runCmd('devtool modify %s' % testrecipe)
+
+        runCmd('echo "# devtool test" >> README', cwd=srctree)
+        runCmd('git commit -a -m "Add test comment"', cwd=srctree)
+
+        runCmd('devtool menuconfig %s' % testrecipe)
+        bitbake('%s -c diffconfig' % testrecipe)
+
+        runCmd('devtool update-recipe %s -a %s' % (testrecipe, templayerdir))
+        self._check_repo_status(os.path.dirname(recipefile), [])
+        splitpath = os.path.dirname(recipefile).split(os.sep)
+        appenddir = os.path.join(templayerdir, splitpath[-2], splitpath[-1])
+        # meta-poky also appends busybox, so _check_bbappend() can't be used
+        appends = glob.glob(os.path.join(appenddir, '%s_*.bbappend' % testrecipe))
+        self.assertEqual(len(appends), 1, 'bbappend not created in test layer')
+        bbappendfile = appends[0]
+        self.assertExists(os.path.join(appenddir, testrecipe, '0001-Add-test-comment.patch'),
+                          'Patch for the source change not created')
+        fragment = os.path.join(appenddir, testrecipe, 'fragment.cfg')
+        self.assertExists(fragment, 'fragment.cfg not created in the layer')
+        with open(fragment) as f:
+            self.assertEqual(f.read().strip(), '# CONFIG_YES is not set')
+        with open(bbappendfile) as f:
+            self.assertIn('file://fragment.cfg', f.read())
+
     def test_devtool_update_recipe_with_gitignore(self):
         # First, modify the recipe
         testrecipe = 'devtool-test-ignored'
-- 
2.56.1

