Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.61910.1797195659701983534
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 13:01:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=MbcAEvPt;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.225, mailfrom: fm-1329275-2026121321005628352dff7b00020747-5dp_kq@rts-flowmailer.siemens.com)
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 2026121321005628352dff7b00020747
        for <openembedded-core@lists.openembedded.org>;
        Sun, 13 Dec 2026 22:00:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=dCUfNdGIzEs5lOHTm/EYYTB0X0Da7aivlbrJ0tErxyU=;
 b=MbcAEvPtQN7s9cyFi0+EB5HPy4y6Wl2Fb4lMQGfupCBDT/t65z4wqV9wpGn9t6tmeEbjx0
 L1uiVpVzAkqiVLtiwCXrZg9JnrVxi7lsQkFYQDkNuQO3/PaYsi1jZpO9AJH0fysd3UNY8c9G
 ab9h6ZqlPKfdJ9/QQmbdg4EoFnxCy095P5DzGouB/MOLy6KqAQZ7W4McjDtOKubK7P7pofST
 pBRNtUcajtmYvpziPoBEj9W97tl3ZnzOwqTP8HFtrSqc1GZbjHkxZFxyFDinKb4KDUTrQbou
 LQx8ErHNN2GQXZQfVSymFDIYL5BDJ+j9bPJ3ERV7xecy00nmP/NpBlmQ==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 1/2] sanity: drop the umask check
Date: Sun, 13 Dec 2026 22:00:08 +0100
Message-ID: <20261213210024.1098587-2-adrian.freihofer@siemens.com>
In-Reply-To: <20261213210024.1098587-1-adrian.freihofer@siemens.com>
References: <20261213210024.1098587-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 21:01:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252722
Content-Type: text/plain; charset="utf-8"

The check was added in 2006, when tasks inherited the umask of the user
running bitbake, so a restrictive umask resulted in unusable or
non-reproducible build output.

This is no longer the case. Since BB_DEFAULT_UMASK was introduced,
bitbake-worker runs every task with umask 022 unless the task sets its
own umask flag, and OE_SHARED_UMASK is applied to files shared between
builds such as DL_DIR and SSTATE_DIR.

The check only tests the umask of the bitbake server, which does not
affect the build output anymore. It refuses to work on hosts with a
hardened default umask such as 027 or 077, forcing users to change
their umask for no remaining benefit. Drop it.

Add a selftest which builds with umask 077 and checks that the task
output does not depend on it.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/lib/oe/sanity.py                   |  5 -----
 meta/lib/oeqa/selftest/cases/bbtests.py | 12 ++++++++++++
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/meta/lib/oe/sanity.py b/meta/lib/oe/sanity.py
index 139a2ef314..4277eff6d6 100644
--- a/meta/lib/oe/sanity.py
+++ b/meta/lib/oe/sanity.py
@@ -830,11 +830,6 @@ def check_sanity_everybuild(status, d):
 
     check_supported_distro(d)
 
-    omask = os.umask(0o022)
-    if omask & 0o755:
-        status.addresult("Please use a umask which allows a+rx and u+rwx\n")
-    os.umask(omask)
-
     # Ensure /tmp is NOT mounted with noexec
     if os.statvfs("/tmp").f_flag & os.ST_NOEXEC:
         raise_sanity_error("/tmp shouldn't be mounted with noexec.", d)
diff --git a/meta/lib/oeqa/selftest/cases/bbtests.py b/meta/lib/oeqa/selftest/cases/bbtests.py
index 0c12cc98b9..165c3a38cc 100644
--- a/meta/lib/oeqa/selftest/cases/bbtests.py
+++ b/meta/lib/oeqa/selftest/cases/bbtests.py
@@ -7,6 +7,7 @@
 import os
 import re
 
+import bb.utils
 import oeqa.utils.ftools as ftools
 from oeqa.utils.commands import runCmd, bitbake, get_bb_var, get_bb_vars
 
@@ -197,6 +198,17 @@ SSTATE_DIR = \"${TOPDIR}/download-selftest\"
         result = runCmd('bitbake -p')
         self.assertEqual(0, result.status, "errors encountered when parsing recipes. %s" % result.output)
 
+    def test_restrictive_umask(self):
+        # Tasks run with BB_DEFAULT_UMASK, so the user's umask must not matter.
+        # Stop a running server so that a new one inherits the umask.
+        runCmd('bitbake -m')
+        self.addCleanup(runCmd, 'bitbake -m')
+        with bb.utils.umask(0o077):
+            bitbake('selftest-hello -c cleansstate')
+            bitbake('selftest-hello -c compile')
+        binary = os.path.join(get_bb_var('B', 'selftest-hello'), 'helloworld')
+        self.assertEqual(os.stat(binary).st_mode & 0o777, 0o755)
+
     def test_version(self):
         result = runCmd('bitbake -s | grep wget')
         find = re.search(r"wget *:([0-9a-zA-Z\.\-]+)", result.output)
-- 
2.56.1

