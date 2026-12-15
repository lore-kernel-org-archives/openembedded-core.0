Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103037.1797349667104664833
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:47:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=XRD3M3uz;
 spf=pass (domain: baylibre.com, ip: 209.85.222.171, mailfrom: tgamblin@baylibre.com)
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b067cc4bdso115772985a.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 07:47:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797349666; x=1797954466; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/0f8zr3zVseUQC30VifmZrpLCx3r6AMqEaGfLeyX6BI=;
        b=XRD3M3uzdtB7oQDVnjQi+/1+7QMz9PiqnvLv5mfySk18W/i+wZ5o8bEnaLHwfY08Do
         ncX55F9zZ8Dii5qM/NO7Y3/OQJXnyxQH589OOr9UTlwjHBh+fqN0k5ipkbpRJQQB0PHZ
         HBybKovcTesMfEFhGBM8SLcIaZ/JzQtQytd/+aMudrooBbXI5aCYbVDxVoa+ZpzaZyQ7
         y7m2N5r1ADWvJhHzgGVVOrkFpXQEy45zmxynYpoWwV5bA/TPSN5epkXgrVnClnK26v8s
         6WvhwbCd/jMQEYPbqDNZxa+NJJWHXHMzUytkGDm0r2Cit/V954adPv/DXA9JTG948Qit
         mH1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349666; x=1797954466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/0f8zr3zVseUQC30VifmZrpLCx3r6AMqEaGfLeyX6BI=;
        b=og46EmgGs0+3E6X9iUA1SBGzwvkot+m/OEk5x5hV/d2Q8o7bTWXL3UyJatpM7DG5Zp
         cX0v79YG28JCKN76DqWBznkx8MOMkQu5IxL50+d+3q8gCrEA7X5mjZm1V9VkAWF76zy5
         wRQcznPDQzcQbiwDg5hBgsNVvAC0s16rqZtJV99iAX6yDdazYuXsL2DhgWichz9aM1VA
         7SCNb6EKrg3Kj36XGLEthQWIrsvETJ8U2UUt3FyklKX8C5YNlBLhvZuKKczyoowVO95G
         BUhyRPYq5gIzLxlWUMJTHF0yNW3dT9JmadrG0AgBMKQ8GGk9knriBem1mIAthJniCbqN
         6MRw==
X-Gm-Message-State: AB4q+uEs1fPJUlU9+jkz/hSEkD8XdeDwHTQBIEvQIiwS0V4KjtGTCqLj
	TP2z41RmuqFZ1FIlobb7iAiZingBHCkGTnKLFlvZdNciYg729MGHYgyzfoEN1/9BrW0ncj0HE2P
	GE27BAwM=
X-Gm-Gg: AZFdTZdepm4tdZttewA0kWabv3Zkku+Bz5eJNWeozRLmhjARb9csiaLjrKR4ePWRMKv
	2Wd5ipzzmz9EZZcswUA6GocVomDt45ZHMH1HOdS6GCQbgkB19YNCvZUDaA1ATjOhSQTFR6ZRc7Z
	x5Gam6urrme4bVnC2QYULHlUUy0B0uikw5kpq1i+//4dwxIhV9/uD+/edkITiwSyiwD+rJmYgDm
	g1TD1MqviVvwqtxjNNXtg7JsZS+js7M+y/20FPkXyYsc5WDXH+cl10OubPiEjo8H5lkUs1EYpA0
	MbOpg9SnP5Es9L3WehCa1vCgHs7NRLtvOseJpKtJIuMDcvnqVC0rH0zfZ4xYjP4kSRyPFI+cgyX
	SPQdxpxRlR6LgVMmatBz1oAhhpVUgM0oopUfEYj/Z04L0n5+9W4MlDseTDZwJNZk2sbUCtEFWpA
	dyv4UG6mJCcgEh6VYDD9y65AawoLsg0wIqfKwX7EPwWCJpU/zDYRqrSU9DaSfAgI4QJgFRj6r0l
	m/nKnMSIhWvqeoWdN9pXQgJkZPehLoY+sul5RQ05XERCWpXmDlXw2oPxJDOhPpe1iOhL6bIP/3+
	BNo+/+N1WKewdBLtxJZDs2b5hG7dZZOFX7Sll5P3IxNpeCLuGAfD6YCBXejd3370yLZFWFXsfF7
	5eV4zsnOonQ==
X-Received: by 2002:a05:620a:408c:b0:94c:9b36:73f2 with SMTP id af79cd13be357-94cae9152f2mr496453585a.16.1797349665943;
        Tue, 15 Dec 2026 07:47:45 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb3043fe7sm141571385a.43.2026.12.15.07.47.45
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:47:45 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][PATCH 2/2] oeqa/selftest/riscvtunes: test the target gcc's default -march/-mabi
Date: Tue, 15 Dec 2026 10:47:42 -0500
Message-ID: <20261215154742.1986325-2-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215154742.1986325-1-tgamblin@baylibre.com>
References: <20261215154742.1986325-1-tgamblin@baylibre.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:47:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252912
Content-Type: text/plain; charset="utf-8"

Check that gcc built to run on the target is configured with the same
-march and -mabi as the cross compiler is passed in TUNE_CCARGS, and that
the ABI is the expected one, including lp64 for the no-float riscv64nf
tune. Do this by checking the variables to keep the test from requiring
a full build of gcc for each tuning.

With the test added:

|2026-12-15 08:56:15,401 - oe-selftest - INFO - Ran 6 tests in 147.974s
|2026-12-15 08:56:15,401 - oe-selftest - INFO - OK
|NOTE: Starting bitbake server...
|2026-12-15 08:56:16,455 - oe-selftest - INFO - RESULTS:
|2026-12-15 08:56:16,455 - oe-selftest - INFO - RESULTS - riscvtunes.RiscvTunesTests.test_riscv_default_tunes: PASSED (11.95s)
|2026-12-15 08:56:16,455 - oe-selftest - INFO - RESULTS - riscvtunes.RiscvTunesTests.test_riscv_pkgarch_fallback: PASSED (2.96s)
|2026-12-15 08:56:16,455 - oe-selftest - INFO - RESULTS - riscvtunes.RiscvTunesTests.test_riscv_profile_ccargs: PASSED (3.17s)
|2026-12-15 08:56:16,455 - oe-selftest - INFO - RESULTS - riscvtunes.RiscvTunesTests.test_riscv_rust_target_features: PASSED (28.27s)
|2026-12-15 08:56:16,455 - oe-selftest - INFO - RESULTS - riscvtunes.RiscvTunesTests.test_riscv_target_gcc_defaults: PASSED (41.97s)
|2026-12-15 08:56:16,455 - oe-selftest - INFO - RESULTS - riscvtunes.RiscvTunesTests.test_riscv_unusual_tunes: PASSED (53.89s)
|2026-12-15 08:56:16,455 - oe-selftest - INFO - SUMMARY:
|2026-12-15 08:56:16,455 - oe-selftest - INFO - oe-selftest () - Ran 6 tests in 147.974s
|2026-12-15 08:56:16,455 - oe-selftest - INFO - oe-selftest - OK - All required tests passed (successes=6, skipped=0, failures=0, errors=0)

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 meta/lib/oeqa/selftest/cases/riscvtunes.py | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/riscvtunes.py b/meta/lib/oeqa/selftest/cases/riscvtunes.py
index 7e30e50a75..24a579c931 100644
--- a/meta/lib/oeqa/selftest/cases/riscvtunes.py
+++ b/meta/lib/oeqa/selftest/cases/riscvtunes.py
@@ -174,3 +174,29 @@ class RiscvTunesTests(OESelftestTestCase):
                 if tune == 'riscv64gc':
                     # The features of the existing tunes must not change
                     self.assertEqual(features, ['+m', '+a', '+f', '+d', '+c', '+zicsr', '+zifencei'])
+
+    def test_riscv_target_gcc_defaults(self):
+        """
+        Check that gcc built to run on the target is configured to default to
+        the -march and -mabi of the tune, as it isn't always passed
+        TUNE_CCARGS there.
+        """
+        expected_abi = {
+            'riscv64gc': 'lp64d',
+            'riscv64nf': 'lp64',
+            'rva20u64': 'lp64d',
+            'rva22u64': 'lp64d',
+            'rva23u64': 'lp64d',
+            'riscv32gc': 'ilp32d',
+        }
+        for tune, abi in expected_abi.items():
+            with self.subTest(tune=tune):
+                # Only variables are checked here, so the riscv32 tunes can
+                # use the same machine
+                self.write_config(self._machine_config() + 'DEFAULTTUNE = "%s"\n' % tune)
+                v = get_bb_vars(['EXTRA_OECONF', 'TUNE_CCARGS'], 'gcc')
+                oeconf = v['EXTRA_OECONF'].split()
+                # The defaults match what the cross compiler is passed
+                self.assertIn('--with-arch=' + v['TUNE_CCARGS'].split('-march=')[1].split()[0], oeconf)
+                self.assertIn('--with-abi=' + abi, oeconf)
+                self.assertIn('-mabi=' + abi, v['TUNE_CCARGS'].split())
-- 
2.56.1

