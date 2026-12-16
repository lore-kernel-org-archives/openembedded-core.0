Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9791.1797426167436398415
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 05:02:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Cp12oM71;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0A5F41A1ADE
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE59860887
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2F9BB103C1127;
	Wed, 16 Dec 2026 14:02:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797426165; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=66R4fnV6RaBNpwTT+hDS2uYWBEWtAx0M6BfYJxqMGvw=;
	b=Cp12oM71F5tlDmBsqodb8Q4fx6kRDAk8ox/juQXO6Poa7HsEuo6+Rso9zqY0dSf5O8dPSU
	RKcUT5q3ffj/lelxjNCJbDm4owTRiVfYBVbQf3t8J7Rkqcz4LTvvNQltBhdaFwS7Uv+s4m
	d0y22g6Jt+m8yoa84gWH6cFQ1SI/vunqZMd22Fv2Mw57pSi9VtpUtuk6QZKVsqDDwbOxp8
	L6IObUdhHmgOjQrmbFmI5xcNn6xb95KSTm4W0FXpNnba8kS0ZSASywMHrb0z78rCQbKKAc
	Pz2XMdtOOdvCROZVKBCejpaKUQ6wYP+laIlZ7fsZtzfOqIjcT/3pT55XqZyStg==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 16 Dec 2026 14:02:08 +0100
Subject: [PATCH v2 2/2] oeqa: bblayers: test adding tests to selftest from
 another layer
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-meta-skeleton-tests-v2-2-1b56be1fb808@bootlin.com>
References: <20261216-meta-skeleton-tests-v2-0-1b56be1fb808@bootlin.com>
In-Reply-To: <20261216-meta-skeleton-tests-v2-0-1b56be1fb808@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1964;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=QQY8ILMd3RtKBVovH+l/HrUoGnF1hYT262F5MREGKkU=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIovjKthMVxZPPZHvfWvdc/bxS6VN0n/1ktYrx
 P/kFY3sbFyJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayKL4wAKCRDRgEFAKaOo
 NpzQEADLY5nW7oSffCfaS7adQy1jpGoPVXbIZxDhRfH7CuRitZQwMMl59l/6T/NTn8d13DhdYuX
 AaH44RD7h4dWXdTNpZQOK2GMA/AAKa5F6m118pRZbXgPhekL0c00QFLF+tsEUuPNbNkiMy7FG14
 m/UWSqvgCT64bgyAuMmwCXJxYlldztRXuFe4JuWdmBBow8dnUUrSUqIO6iRUcfKfxg8zkLbwabt
 tQQ6Qac2tC5URSy1pc1hCNMTT+C/hi6A8tJjrBSVL72yI4E6XzULqcNlH95LhM0uNk5kS+DDpm5
 9rSNpCV8oAPCh8d6Su5FomskhTWLt/1kEDLCcDkMrp8lPSWLg/7LXcW8tpQIY/d/DTa7o9DV3uD
 z44MnH8LjrnWQvlSouKnCz0c0i7BE0eihNFm9j/D2lrFTSxWke3hUQpeYEIB7cSz38Sd8j/mSHB
 d2s+evfBfLivmPgsUOGqW/od9s4t0WVAqOVqX15jg0++0fkyzzyDnak8tWeiQW/2OxqK61qcxhn
 2rFUk7+LQXU6CNBK6hIjSLBd/rHJRVOpN/Xv8h+D2LUucSHZZw9y0ybbs9x11UbMc3FVhiVinPM
 nD7++gffUl/aUYMYB1CUmuFjwtjeaJFmyuNC6C4/LDGEEXLT4W1Aqppr5TfAozd6QIT3JfbcKJC
 fy69VJozCPm7K9g==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253103

Add a test case to test that all a layer has to do to add additional
tests to oe-selftest is create the expected directory layout and add a
new class inheriting OESelftestTestCase and a function. We have an
example test in meta-skeleton, use it for this.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 meta/lib/oeqa/selftest/cases/bblayers.py | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/bblayers.py b/meta/lib/oeqa/selftest/cases/bblayers.py
index b83ae6283d..2f238990f3 100644
--- a/meta/lib/oeqa/selftest/cases/bblayers.py
+++ b/meta/lib/oeqa/selftest/cases/bblayers.py
@@ -264,6 +264,20 @@ class BitbakeLayers(OESelftestTestCase):
         self.assertEqual(second_rev_2, second_rev_1, "Revision should not be updated: '{}'".format(second_rev_2))
         self.assertEqual(second_desc_2, second_desc_1, "Describe should not be updated: '{}'".format(second_desc_2))
 
+    def test_meta_skeleton_test_is_detected(self):
+        """
+        Temporarily add meta-skeleton to our layers and check that
+        the single test_skeleton_test in there is properly detected by oe-selftest.
+        The goal is to verify that all a layer has to do to add additional tests
+        to oe-selftest is create the expected directory layout and add a new
+        class inheriting OESelftestTestCase and a function.
+        """
+        meta_skeleton_path = os.path.join(get_bb_var("COREBASE"), "meta-skeleton")
+        runCmd('bitbake-layers add-layer %s' % meta_skeleton_path)
+        result = runCmd('oe-selftest --list-tests')
+        runCmd('bitbake-layers remove-layer meta-skeleton')
+        self.assertIn("skeleton_test.SkeletonTest.test_skeleton_test", result.output)
+
 class BitbakeConfigBuild(OESelftestTestCase):
     def test_enable_disable_fragments(self):
         self.assertEqual(get_bb_var('SELFTEST_FRAGMENT_VARIABLE'), None)

-- 
2.56.0

