Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.103615.1797351023119414724
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:10:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=RpUSYNJf;
 spf=pass (domain: baylibre.com, ip: 209.85.219.47, mailfrom: tgamblin@baylibre.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91e7af9a67fso5351326d6.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797351022; x=1797955822; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xnezsASg796gEDbih/CCDIXazE3L68V06l1OzOg3vJE=;
        b=RpUSYNJfIfScE+1pLk0rf7Xs4BrTxUR/DC1QbWh3OyvqEliA/SuBSi1qAzBr4U9t3A
         9rwMZu3g/m+mxOXG0nY8B41fF+x22NYD1v4lyNBuCXajukuc/vTcCP65eXHGgcy+SOmX
         15rCx6mlj674XBQ/cVhYADtaOnJGRAxBGRRmAY6MZELGg52NQw6tMDb0j0eJAeY6bRBr
         PkaXflvApGzl/HlSIhgMhzm/4zeSEUKuf5hs1H3E5go/iaHiFMm48yscDN9bj5LsOgTp
         EywdD45EVtWNUq+AiNHGF4Y6ScrGSknLb46gRSLF5sx2Vo4d5k4V8IAY9750nhXOErRk
         eKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351022; x=1797955822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xnezsASg796gEDbih/CCDIXazE3L68V06l1OzOg3vJE=;
        b=2mDZfCjR8/DrrZ1wLcZ84QLNk81Ob7I2NecOTTcdiv7CBpfGIVDjQ+IxX7h3SKZI3G
         ja5fUsbcxhbJOu4u2z/zxzrGY/LBanwUD1LwB5RAOPx0N6bn2Ii4GBPXlttVTjT2YPwh
         A3pVbxNIn37Jm5VZpIZM2YLt2+7vZYPY4hoHZT+2rFXVQ6+lS7ksddk/D8f84Q7+7CI6
         qbY9pnhVCiBcw5gXeSwLlWOUlyfOChv7tnasAJFtHS6IqN/gSeOEYkXomOKffm2YNSg0
         nJS3W7GCGE2+Kjbsbg+diwb6U6IZ+cj0kZo2qQE3nEf58m2NHsB5ahf7RDN296LH6kh6
         uaCQ==
X-Gm-Message-State: AB4q+uGxhpDtAATlIJcnZQGZYsZ2z2rfJR/+xNFs8MXjCGFxUO1fFCmK
	J+7SiVFtjU/M4OovO7FmbAuaq5QkCeo770saxYEdJU3ejxTTD12ClYzrSDhJnMMqWNfLgMDEosJ
	RRT+AtyI=
X-Gm-Gg: AZFdTZeDrCWiN2mz9ei1Tz34VKY6FfSET03KtzSo4rC++LdvwunI7NZlaJyu2kO1Yz3
	xe5m7mI+bgb8J1UxUI4bq8JGqaKWtJL0NZ5COl4MoquoHGYbXvssNy0VAaOcPm2dM45/bKgTROW
	j6lixZvgh9Y5MfTw2A8+eI+IxOfxyPm5Ojcv48/fWQB60+sxOnfR7x3tNqJcZVCQErLygc9FTCT
	cTXu5b2YsVEQCSBg7x3ZIfP8X0GKGwM8mWeoTl9lVoNwYzBxY8N/Mzzin+vaL+dA9pUdG4zE2aV
	IBbxPPmqFkboLLXdQTIEQkOeXXCTHOiVe/w3L2JmjfgFFT+1TyGzAqCfSYEllq6lAq1VOj30qxI
	PDAPJ/rLXQHdlCcaN+U7rnF0mRJI1ExNLq6pXLU0oumdQBlugXDKQIcK0BWBRu7fxGptmVLiEqJ
	1m+tlv+6J+HMu2av+G5VaadIQJtNyIAKmaIy0rhlMWY6XUJRlCKvd4bFvcNEYFl5GQeWRTP/9w1
	goXgjDHqHFciOmf2XZvGQ8T2B7IM7w6J5U/EufTZjKp8cCmU1zSdA08Rf9XCvQUJoXmO7e8HEDl
	GKFnxLKKp0QJqFrmhgs85b47u56qygSucmcE4Van7HPUCX5I/gB3A3PLV2TFqgGq5eavbhKlCnd
	D++Qmbp5o/kAdmKKrrqgGsOsfqpQkDJE=
X-Received: by 2002:a05:620a:440c:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94b00268660mr1812164585a.34.1797351021687;
        Tue, 15 Dec 2026 08:10:21 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2efae85sm147012285a.21.2026.12.15.08.10.20
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:21 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][RESEND][PATCH 2/2] oeqa/selftest/riscvtunes: test the target gcc's default -march/-mabi
Date: Tue, 15 Dec 2026 11:10:18 -0500
Message-ID: <20261215161018.3427864-2-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215161018.3427864-1-tgamblin@baylibre.com>
References: <20261215161018.3427864-1-tgamblin@baylibre.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:10:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252924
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

AI-Generated: Uses Claude Code Opus 5.5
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

