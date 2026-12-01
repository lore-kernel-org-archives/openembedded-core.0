Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4084.1796096969160428289
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:49:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=coLGt0oS;
 spf=pass (domain: konsulko.com, ip: 209.85.214.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0634667aaso43578485ad.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 19:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796096968; x=1796701768; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrCW14bAvd4DItom0y9dRhlmuypRJyuTd+Rj7VCJnWk=;
        b=coLGt0oSMNA7UaY7L+GGU/IewBp9EKe6GFRUH1PqWky9BoM/InAPAZA5WqTaZgK86X
         eesyAZgiynZYfqifA/nBgeR02EgkzkTn5FzjSgvFN9z8OB9T/60C68VuJ4pfXNl+W22G
         1Pv3+27Iqv2p++qH2bQNrZnp2X5ihFwJJBP5k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096968; x=1796701768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrCW14bAvd4DItom0y9dRhlmuypRJyuTd+Rj7VCJnWk=;
        b=HEvpiIdz37oEVkOcWNVIQ4fXKTZi2hpuMbFuoceFwt/xkUEDTAU2CRDa3/PLVHW7EN
         Qr34HArwuZ7iYWN/AW24c6E06cIlJ8zPmkD1vgEvcrBfGVegMRR6SKxTeK1WTtFVECgw
         VvBqkf3x4x9/ZO36YPpZJGq4A/E8SyDxpc1uc1Ra5o7NrJphMCkemHS0FfLjoJcf7v4W
         ZYSXw1dtMM7+E6C5JsgNRxFBcJq9+H+emdNMvMNuOJpXA/y7XE/h71iPWUBRJ5ABvh7g
         mvROce2g3NfV+1nQi0pZNv1RcWm/GcgnEWgUBoGw6DprL8YIp6yKoJCSCgB8GKoneP1s
         zzNA==
X-Gm-Message-State: APuU4Z/HRDAv8+yRwcDAXIKUgYyLChpxTZMYGQHP2W7zxjORotFoa3Zc
	s3REikgVLxRgEWf42Lfv1MDaBH0To/v/Da9RNXKSfAe9o4WuE5NUdXKAVE8nBR+WFe0fSvr+9ZG
	qPCgD1hA=
X-Gm-Gg: AZFdTZeGkmx6wovcKQAa4s1+cAJBCqkIhY2WHTJZpF42xv1MR2jsdc4jXCleIZy6/Mx
	IJBwRhFxmxW2nGOo4QgkSgH99hvAYm6g2GOc1LBt9S6iBvbN3FrUzeVj4hnbwali/VCHkOWIjhP
	0Zj5EMXqLNN9wew/npQSjSaXdvCg5cqc4eWo3roOj3SmKc31vJNauX7Ip77c+EWVMI4UcYtf493
	v6VwPMdvNC36qVPl1u7u8/FInxKZXDqcINHUFdXzyuHGqUk6j3lwcfyPFYQYPNhjxZYlHbXtHwi
	fAzAxt3zZxOAUTGKfU9AQ2JiqwdZhS4W6EfkcUU0FfuQRRrBhTnLqqa6X6dDfF9gqghUUBs9V7I
	90hZNCzzMUJIdvuch+qvoNiKMfyp663MeoBDb+YMJJhOs25A0+fnkXxKKsD0g7PXbXUzrOFm4Bl
	mQYW5+0fAggnvBDFcTwIWUnoi7NlaTeihRabPT5zEcV08XogIrT+Thd81XuttzyiR5PZ/rkZ4Xd
	RL4MLpMFG1WfNw+cRqonXBrY8S5Mgga2QUE8tA94tb5huQucXsW74jCLrubjkGoI5snCu75qarg
	X/ef3drHbGOwLIdopwnloz8jm7u9BAQffGN5oPNKhkXcN3AuYBzxO9l9NmGEq3njULlzuiW++/i
	B0hrC4KmMkkh/Lhm5lKkYEm6YkxVcwg1HB2we/RW3b0TSlszVGT4IjCRYNp61hGs7Pg==
X-Received: by 2002:a17:90b:4490:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3b41c7bbef0mr22954130a91.1.1796096968447;
        Mon, 30 Nov 2026 19:49:28 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm54507177a91.7.2026.11.30.19.49.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:49:28 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>,
	Bruce Ashfield <bruce.ashfield@gmail.com>
Subject: [PATCH 7/7] oeqa/selftest/oelib: add tests for license_finder
Date: Mon, 30 Nov 2026 19:49:10 -0800
Message-ID: <20261201034910.25521-8-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201034910.25521-1-tim.orling@konsulko.com>
References: <20261201034910.25521-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 03:49:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251663
Content-Type: text/plain; charset="utf-8"

Cover files without license text, the license files of the nearest
directory, and how licensecheck results become SPDX expressions.
scan_licenses() is tested with a stand-in for licensecheck, so no build
is needed.

AI-Generated: Claude Opus 5.5
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../selftest/cases/oelib/license_finder.py    | 146 ++++++++++++++++++
 1 file changed, 146 insertions(+)
 create mode 100644 meta/lib/oeqa/selftest/cases/oelib/license_finder.py

diff --git a/meta/lib/oeqa/selftest/cases/oelib/license_finder.py b/meta/lib/oeqa/selftest/cases/oelib/license_finder.py
new file mode 100644
index 0000000000..866ce8c785
--- /dev/null
+++ b/meta/lib/oeqa/selftest/cases/oelib/license_finder.py
@@ -0,0 +1,146 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+import json
+import os
+import stat
+import sys
+import tempfile
+from unittest.case import TestCase
+
+import oe.license_finder as lf
+
+COMMON_LICENSE_DIR = os.path.join(os.path.dirname(__file__), "..", "..", "..", "..", "..",
+                                  "files", "common-licenses")
+
+
+class Datastore:
+    """Just enough of a datastore for license_finder."""
+    def __init__(self, **values):
+        self.values = values
+
+    def getVar(self, name, expand=True):
+        return self.values.get(name)
+
+    def expand(self, s):
+        return s
+
+
+def datastore():
+    return Datastore(COMMON_LICENSE_DIR=os.path.normpath(COMMON_LICENSE_DIR), LICENSE_PATH="", BBPATH="")
+
+
+class TempDirTestCase(TestCase):
+    def setUp(self):
+        self.tmp = tempfile.TemporaryDirectory()
+        self.addCleanup(self.tmp.cleanup)
+
+    def write(self, name, text):
+        path = os.path.join(self.tmp.name, name)
+        os.makedirs(os.path.dirname(path), exist_ok=True)
+        with open(path, "w") as f:
+            f.write(text)
+        return path
+
+
+class TestCrunch(TempDirTestCase):
+    def test_no_license_text(self):
+        # Only a copyright line, like common-licenses/Proprietary only a title
+        path = self.write("COPYRIGHT", "Copyright (c) 2026 Example Corp.\nAll rights reserved.\n")
+        self.assertIsNone(lf._crunch_license(path))
+        self.assertIsNone(lf._crunch_license(os.path.join(COMMON_LICENSE_DIR, "Proprietary")))
+        self.assertIsNotNone(lf._crunch_license(os.path.join(COMMON_LICENSE_DIR, "MIT")))
+
+    def test_no_match_on_empty_text(self):
+        path = self.write("COPYRIGHT", "Copyright (c) 2026 Example Corp.\n")
+        self.assertNotIn(None, lf._crunch_known_licenses(datastore()))
+        [(node, _, _)] = lf.match_licenses([path], self.tmp.name, datastore())
+        self.assertEqual(node.to_string(), "Unknown")
+
+
+class TestFindLicenseFiles(TempDirTestCase):
+    def test_nearest_directory(self):
+        # A module with its own license and one for code taken from Go
+        self.write("mod/LICENSE", "MIT\n")
+        self.write("mod/GO_LICENSE", "BSD-3-Clause\n")
+        self.write("mod/pkg/file.go", "package pkg\n")
+        top = os.path.join(self.tmp.name, "mod")
+        found = lf.find_license_files(top, True, os.path.join(top, "pkg"))
+        self.assertEqual(sorted(os.path.basename(f) for f in found), ["GO_LICENSE", "LICENSE"])
+
+    def test_nearest_directory_only(self):
+        self.write("mod/LICENSE", "MIT\n")
+        self.write("mod/pkg/LICENSE", "BSD-3-Clause\n")
+        top = os.path.join(self.tmp.name, "mod")
+        found = lf.find_license_files(top, True, os.path.join(top, "pkg"))
+        self.assertEqual(found, [os.path.join(top, "pkg", "LICENSE")])
+
+
+class TestLicensecheckExpression(TestCase):
+    available = {"Apache-2.0", "BSD-3-Clause", "GPL-2.0-only", "GPL-2.0-or-later", "MIT", "MPL-2.0"}
+
+    def expression(self, percent, ids, text=""):
+        result = {"percent": percent,
+                  "matches": [{"id": i, "start": 0, "end": len(text)} for i in ids]}
+        return lf._licensecheck_expression(result, text, self.available, 80.0)[0]
+
+    def test_choice(self):
+        # As in github.com/spdx/tools-golang, the choice spans two lines
+        text = ("may be used, at your option,\nunder either:\n* Apache\n"
+                "* GPL version 2, or (at your option) any later version")
+        self.assertEqual(self.expression(99, ["Apache-2.0", "GPL-2.0"], text),
+                         "Apache-2.0 OR GPL-2.0-or-later")
+
+    def test_gpl_later_is_no_choice(self):
+        text = "or (at your option) any later version"
+        self.assertEqual(self.expression(95, ["MIT", "GPL-2.0"], text), "GPL-2.0-or-later AND MIT")
+
+    def test_gpl_only(self):
+        self.assertEqual(self.expression(99, ["GPL-2.0"], "version 2 of the License"), "GPL-2.0-only")
+
+    def test_partial_coverage(self):
+        # A list of third-party licenses: all of them, never a choice
+        text = "licensed under either of the licenses below"
+        self.assertEqual(self.expression(74, ["MIT", "Apache-2.0", "MPL-2.0"], text),
+                         "Apache-2.0 AND MIT AND MPL-2.0")
+
+    def test_no_text(self):
+        self.assertIsNone(self.expression(95, ["Zlib"]))
+        self.assertIsNone(self.expression(0, []))
+
+    def test_urls_are_not_licenses(self):
+        result = {"percent": 90, "matches": [{"id": "MIT", "start": 0, "end": 10, "url": True}]}
+        self.assertIsNone(lf._licensecheck_expression(result, "", self.available, 80.0)[0])
+
+
+class TestScanLicenses(TempDirTestCase):
+    def licensecheck(self):
+        """A licensecheck that finds nothing, as for texts it does not know."""
+        path = self.write("licensecheck", "#!%s\nimport json, sys\n"
+                          "for f in sys.argv[1:]:\n"
+                          "    print(json.dumps({'file': f, 'percent': 0, 'matches': []}))\n"
+                          % sys.executable)
+        os.chmod(path, os.stat(path).st_mode | stat.S_IXUSR)
+        return path
+
+    def scan(self, text):
+        path = self.write("LICENSE", text)
+        node, _ = lf.scan_licenses([path], self.licensecheck(), datastore())[path]
+        return node.to_string() if node else None
+
+    def test_spdx_header(self):
+        self.assertEqual(self.scan("SPDX-License-Identifier: Apache-2.0 OR MIT\n"), "Apache-2.0 OR MIT")
+        self.assertEqual(self.scan("`SPDX-License-Identifier: MPL-2.0 AND BSD-3-Clause`\n"),
+                         "MPL-2.0 AND BSD-3-Clause")
+
+    def test_public_domain(self):
+        self.assertEqual(self.scan("All of the code has been dedicated to the public domain.\n"),
+                         "LicenseRef-PD")
+        self.assertEqual(self.scan("All these files have been put\ninto the public domain.\n"),
+                         "LicenseRef-PD")
+
+    def test_unknown(self):
+        self.assertIsNone(self.scan("Copyright (c) Example. See LICENSE for the full license text.\n"))
-- 
2.56.1

