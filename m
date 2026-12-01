Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7723.1796119356481381967
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 02:02:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.tatrai.ext@siemens.com header.s=fm1 header.b=RVX7Bjw6;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-1328017-20261201100233e6d8528f7600020792-lkacaz@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261201100233e6d8528f7600020792
        for <openembedded-core@lists.openembedded.org>;
        Tue, 01 Dec 2026 11:02:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.tatrai.ext@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=bFX+wmqNOhlbi3WhQY9VgZZYwcuaZjqibDiLVSDGiyU=;
 b=RVX7Bjw64rsiq0ZqmB191RVH9UHjqCGw/XJOmVl/I3l77UWbgbfyLlW4gOYxwu36LmpE2o
 Af5Seezauh1nlMWKvEuC2Lb/LfTQc8ftog5mWLy4zs4xMDhNt+FlP2fSxHmzNI/9ScupiXHN
 yQgmfriWnDid1bLbOyH/jhPg4QDNzJ+6FYtX5UFOsuJHcwsUsd9fRhb0tKJNGPXfpvDEaOVN
 qtko6TTLa8rJUoqr1Z0fYa2BsBvW4vKGcckbP25PFLtendOAXiuevIWYNEs2IVyFh6nZuf+F
 SWbM87wcheebKTW/kNvwgJ9qBdFeQLUac9EptsorUAe0F3ENP8O/SxPQ==;
From: "P. Tatrai" <peter.tatrai.ext@siemens.com>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH v2 7/8] selftest: test scoped CVE_STATUS on scarthgap
Date: Tue,  1 Dec 2026 11:02:30 +0100
Message-Id: <20261201100231.3119168-8-peter.tatrai.ext@siemens.com>
In-Reply-To: <20261201100231.3119168-1-peter.tatrai.ext@siemens.com>
References: <20261201100231.3119168-1-peter.tatrai.ext@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328017:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 10:02:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251707
Content-Type: text/plain; charset="utf-8"

From: Peter Tatrai <peter.tatrai.ext@siemens.com>

Cover the scarthgap-specific parts of the scoped CVE_STATUS backport:
decode_cve_status() still returns a tuple and filters scoped entries by
CVE_PRODUCT, unscoped entries also apply when CVE_PRODUCT is empty,
CVE_STATUS_GROUPS can be scoped, and SPDX only exports matching entries.

AI-Generated: GitHub Copilot CLI, Claude Opus 5.5
Signed-off-by: Peter Tatrai <peter.tatrai.ext@siemens.com>
---
 meta/lib/oeqa/selftest/cases/cve_check.py | 54 +++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/cve_check.py b/meta/lib/oeqa/selftest/cases/cve_check.py
index 277179d..a0d9ebc 100644
--- a/meta/lib/oeqa/selftest/cases/cve_check.py
+++ b/meta/lib/oeqa/selftest/cases/cve_check.py
@@ -120,6 +120,60 @@ class CVECheck(OESelftestTestCase):
         self.assertEqual(has_cve_product_match(status, "test glibca:glibc"), True)
         self.assertEqual(has_cve_product_match(status, "glibca:glibc test"), True)
 
+    def test_scoped_status(self):
+        import bb
+        from oe.cve_check import decode_cve_status, extend_cve_status, get_patched_cves
+        from unittest.mock import patch
+
+        d = bb.data.init()
+        cve = "CVE-2020-0001"
+        d.setVarFlag("CVE_CHECK_STATUSMAP", "fixed-version", "Patched")
+        d.setVarFlag("CVE_STATUS", cve, "fixed-version: cpe:oracle:berkeley_db: Fixed: see upstream")
+        for product, matches in (
+            ("oracle:berkeley_db", True),
+            ("other:berkeley_db", False),
+            ("oracle:zlib", False),
+            ("zlib:zlib oracle:berkeley_db", True),
+            ("", False),
+        ):
+            with self.subTest(product=product):
+                d.setVar("CVE_PRODUCT", product)
+                expected = ("Patched", "fixed-version", "Fixed: see upstream") if matches else ("", "", "")
+                self.assertEqual(decode_cve_status(d, cve), expected)
+                with patch("oe.patch.src_patches", return_value=[]):
+                    self.assertEqual(get_patched_cves(d), {cve} if matches else set())
+
+        # Unscoped entries still apply, also with an empty CVE_PRODUCT
+        d.setVarFlag("CVE_STATUS", cve, "fixed-version: Existing reason: unchanged")
+        for product in ("zlib", ""):
+            with self.subTest(product=product):
+                d.setVar("CVE_PRODUCT", product)
+                self.assertEqual(decode_cve_status(d, cve),
+                                 ("Patched", "fixed-version", "Existing reason: unchanged"))
+
+        d.setVar("CVE_STATUS_GROUPS", "SCOPED_GROUP")
+        d.setVar("SCOPED_GROUP", cve)
+        d.setVarFlag("SCOPED_GROUP", "status", "fixed-version: cpe:*:zlib: Matching group")
+        extend_cve_status(d)
+        d.setVar("CVE_PRODUCT", "zlib")
+        self.assertEqual(decode_cve_status(d, cve), ("Patched", "fixed-version", "Matching group"))
+        d.setVar("CVE_PRODUCT", "glibc")
+        self.assertEqual(decode_cve_status(d, cve), ("", "", ""))
+
+    def test_scoped_status_spdx(self):
+        import bb
+        import oe.spdx30_tasks
+        from unittest.mock import patch
+
+        d = bb.data.init()
+        d.setVar("CVE_PRODUCT", "zlib:zlib")
+        d.setVarFlag("CVE_CHECK_STATUSMAP", "ignored", "Ignored")
+        d.setVarFlag("CVE_STATUS", "CVE-2020-0001", "ignored: cpe:*:berkeley_db: Not zlib")
+        d.setVarFlag("CVE_STATUS", "CVE-2020-0002", "ignored: cpe:*:zlib: Matches zlib")
+        with patch("oe.patch.src_patches", return_value=[]):
+            self.assertEqual(list(oe.spdx30_tasks._get_cves_info(d)),
+                             [("CVE-2020-0002", "Ignored", "ignored", "Matches zlib")])
+
 
     def test_recipe_report_json(self):
         config = """
-- 
2.39.5

