Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10481.1798125228362528094
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 07:13:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EVs6m3pd;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: yamane07ynct@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f242854902so1923284b3a.1
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 07:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125228; x=1798730028; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=460G9wsOQXCr7w9VfC5HY/y/GVH+qnVmVA6K32A6i/Q=;
        b=EVs6m3pd8aSbqumMmUIhb/8AEQCK/FOgGXrzvnJWf4thCeixzOvNlm9X68Sb34k45P
         9IT9/A/MCzZenxZYV7WDwjJuKoiRZ8QfiaVlF2YxvvatwJs02WIs/zOaawjWM9OW0EZ+
         z9dYd0RpmVQZTg7KOCS9eurDGfCZZI534stxNRTr/Ewxy0LdfniJzaGN6Nqusz6HgzaE
         RPZl6aX7evtuDZNRq0apsol8Nlb9jutDjBJKj1IBOr0jDP9dRVmV83XlqTZG8b0MbOWw
         X7zOgwA6oS0LwLVetHnXCclQN3wtL8KZb2uiVQqe010tFNuQ3WyZOq3V4xRuvdTeR2s7
         t16A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125228; x=1798730028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=460G9wsOQXCr7w9VfC5HY/y/GVH+qnVmVA6K32A6i/Q=;
        b=eRO/gZzpFBFIyORVlhuX3MQnTFBkvpWxKYuXnx7pWx2aSg7sxGxZZsu/kK25sfA/vn
         1ZX3wm5QYBNNGGaoiCxFxmFmeONtZbrAjURmKpZKoIU3SS1Dazs/ysBk3itICJSax75o
         IbF1NP0JWgUXnn9Z46hezPh5Un2oD+bsEeThoZmuCHq2MSvyHb8cRtsyyioujv/yWNvw
         YCNIFLXfh39oketL5NSsZG4ftkFl9NSNuJWUAfMkB2DM2r9R6Bg4BddfSQ9FnOj6sxLk
         sgkJIqre8F+bFCE4s61KUjE94TQPDiLkzBKCML9Im+p5E4Jstth/42k/8bTRWYSnNWPl
         Puqw==
X-Gm-Message-State: AB4q+uF/RkzcLN+UG/VLpOtwHTVzM2ffXIh1rSXZXfzexLIWShszDh4X
	7dKNB6JxMpYLUeKmHPgp/DeL13rMmQBt/+ipQFM0RopnhHooABu+CcLVovGVEzMp
X-Gm-Gg: AZFdTZfygMxI/LA+qhXM7yemGsNolQ614sxC0i2gxquOKegMyFnf5CC6F8uMYWe2K5c
	yOfqpD3/fMCk3g2m+uEcPgAloe/mcFSyAvSNfVBmrIgvWrNL1+hen+eebX31PjJDeh+WBnP0cG+
	SUwazcdfUi7+tngOGc9EfFIKLH7GWD6lXJiRjcXFGo9QIjZ35TeuwrzDY3MwjalE3cdjPPf4ZO+
	ItAVDJnZRzZ4PGyrBOK4q46hkznc1RDJ+K7BVCyvhAKz1ewZidBObM0ajiFdgPBFnpu1rtTCXo6
	8jBy68WnPo365FMyMhonmbWHPDIjrSjDBBscvdCqEIiAweMZiraT0ZBHNr99LujyY+oZqUROwyF
	HjdN1NciCEI7GKp4FHm+jqsoZU/8If1csTQZFg2fJTDGtN7/AOsdVF3spGhWWvzeu7t/5PPH5OZ
	3G0MYtWyFnPRfCYDc2wlx7cUe/ibF7uK3iwNfrqpnCbjOcptcB2+5I19gTJ9SjU5GCMLjhnlWBw
	2w6WrQnP83NjehBjMeJQI82YOdGZMnbeL7YaEZyEtTNschQ0S6gptQr2cLHGjLtXBByCY4ntk2L
	vqFAmEqM+qGaObG5zLGXEsYhN4vJhZrjoPq2+YdTxqNemR83Vv0HGTddqDhGaMToETibKUBdeA=
	=
X-Received: by 2002:a05:6a00:21ca:b0:8e2:941a:7cbf with SMTP id d2e1a72fcca58-8f274dbcf87mr7960379b3a.47.1798125227665;
        Thu, 24 Dec 2026 07:13:47 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b0e0sm13279819b3a.17.2026.12.24.07.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:13:47 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 1/2] patchtest: test_python_pylint: report the errors pylint finds
Date: Fri, 25 Dec 2026 00:13:15 +0900
Message-ID: <20261224151313.99862-5-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224151313.99862-4-yamane07ynct@gmail.com>
References: <20261224151313.99862-4-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 15:13:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253653
Content-Type: text/plain; charset="utf-8"

The test passes for any patch since it was ported to the pylint 3 API:
it reads the output buffer without rewinding it, and passes the options
as one string, which pylint takes for a module name.

Fixing only that exposes more problems, so fix them as well:

- errors added to existing files are missed, as pylint reuses what it
  parsed before the patch was applied
- files are not found when running outside the top of the repo
- with --directory, errors are also reported for the patches that follow

Restore the check for patches that do not apply, dropped in dc089073eb12
("patchtest: test regardless of mergeability"), as pylint needs the
patched files.

Fixes: 72be3d6a116f ("patchtest: make pylint tests compatible with 3.x")

[YOCTO #16566]

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 .../lib/patchtest/tests/test_python_pylint.py | 49 ++++++++-----------
 1 file changed, 21 insertions(+), 28 deletions(-)

diff --git a/meta/lib/patchtest/tests/test_python_pylint.py b/meta/lib/patchtest/tests/test_python_pylint.py
index 37d1de9436..212e2644b7 100644
--- a/meta/lib/patchtest/tests/test_python_pylint.py
+++ b/meta/lib/patchtest/tests/test_python_pylint.py
@@ -5,6 +5,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 import base
+import os
 from io import StringIO
 from patchtest_parser import PatchtestParser
 from pylint.reporters.text import TextReporter
@@ -13,9 +14,11 @@ import pylint.lint as lint
 
 class PyLint(base.Base):
     pythonpatches  = []
-    pylint_pretest = {}
-    pylint_test    = {}
-    pylint_options = " -E --disable='E0611, E1101, F0401, E0602' --msg-template='L:{line} F:{module} I:{msg}'"
+    pylint_pretest = []
+    pylint_options = ['-E', '--disable=E0611,E1101,F0401,E0602',
+                      '--msg-template=L:{line} F:{module} I:{msg}',
+                      # do not reuse what was parsed before the patch was applied
+                      '--clear-cache-post-run=y']
 
     @classmethod
     def setUpClassLocal(cls):
@@ -32,34 +35,24 @@ class PyLint(base.Base):
         if not PyLint.pythonpatches:
             self.skip('No python related patches, skipping test')
 
+    def run_pylint(self, path):
+        path = os.path.join(PatchtestParser.repodir, path)
+        pylint_output = StringIO()
+        lint.Run(self.pylint_options + [path], reporter=TextReporter(pylint_output), exit=False)
+        return [line.split(' ', 1) for line in pylint_output.getvalue().splitlines() if line.startswith('L:')]
+
     def pretest_pylint(self):
+        PyLint.pylint_pretest = []
         for pythonpatch in self.pythonpatches:
             if pythonpatch.is_modified_file:
-                pylint_output = StringIO()
-                reporter = TextReporter(pylint_output)
-                lint.Run([self.pylint_options, pythonpatch.path], reporter=reporter, exit=False)
-                for line in pylint_output.readlines():
-                    if not '*' in line:
-                        if line.strip():
-                            self.pylint_pretest[line.strip().split(' ',1)[0]] = line.strip().split(' ',1)[1]
+                PyLint.pylint_pretest += [message for _, message in self.run_pylint(pythonpatch.path)]
 
     def test_pylint(self):
-        for pythonpatch in self.pythonpatches:
-            # a condition checking whether a file is renamed or not
-            # unidiff doesn't support this yet
-            if pythonpatch.target_file != pythonpatch.path:
-                path = pythonpatch.target_file[2:]
-            else:
-                path = pythonpatch.path
-            pylint_output = StringIO()
-            reporter = TextReporter(pylint_output)
-            lint.Run([self.pylint_options, pythonpatch.path], reporter=reporter, exit=False)
-            for line in pylint_output.readlines():
-                if not '*' in line:
-                    if line.strip():
-                        self.pylint_test[line.strip().split(' ',1)[0]] = line.strip().split(' ',1)[1]
+        if not PatchtestParser.repo.canbemerged():
+            self.skip('Patch cannot be merged')
 
-        for issue in self.pylint_test:
-             if self.pylint_test[issue] not in self.pylint_pretest.values():
-                 self.fail('Errors in your Python code were encountered. Please check your code with a linter and resubmit',
-                           data=[('Output', 'Please, fix the listed issues:'), ('', issue + ' ' + self.pylint_test[issue])])
+        for pythonpatch in self.pythonpatches:
+            for line, message in self.run_pylint(pythonpatch.path):
+                if message not in self.pylint_pretest:
+                    self.fail('Errors in your Python code were encountered. Please check your code with a linter and resubmit',
+                              data=[('Output', 'Please, fix the listed issues:'), ('', line + ' ' + message)])
-- 
2.53.0

