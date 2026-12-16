Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9790.1797426167084907053
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 05:02:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=eUksXuwr;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 840561A1ADD
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 533F660887
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 91261103C1D1E;
	Wed, 16 Dec 2026 14:02:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797426160; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FpdCd+HR3ou0JcwJKczvmFouFzGb5ZPKiLJVrzyS2xE=;
	b=eUksXuwrojUhnPAf7PVxfJj6NEmXMGrCvfprQwdRQIHPF7HtituK3zi1XqbIGuxvHuBj+P
	XevQdQFN6nKQ3aZoPeOXxl5dPrMQK8KpVetH5BQeURQLJALob9OWsHeU9b7Q4/ApvDGhZn
	rCR/w/968pIecaeelh1W67e+1/fJ6gcGXDQ/6T+VU/w6ivArzQffjlKpttSDiG/ObQibRv
	6b18DBqoB4hF+HqbWunqQpFmEUuWH6EQ+t7z0GsEFYDb/g7AcGeYzhpQbxUKbKiXtltsOq
	HiIvJGGmDIHvL5wz6jQh3I4hrqSU7z9BPCrA4Rory1NXbPMc2jDmYZnZnYNwxA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 16 Dec 2026 14:02:07 +0100
Subject: [PATCH v2 1/2] meta-skeleton: add an example selftest
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-meta-skeleton-tests-v2-1-1b56be1fb808@bootlin.com>
References: <20261216-meta-skeleton-tests-v2-0-1b56be1fb808@bootlin.com>
In-Reply-To: <20261216-meta-skeleton-tests-v2-0-1b56be1fb808@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1574;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=qiZs3C7SOOmvNp4egQON3U3YKTWytji8fs/xIetqQNQ=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIoviZd6EKPt+ArwDssoXAWKEAEC+r+9sNwdrY
 xjXkzfgHEaJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayKL4gAKCRDRgEFAKaOo
 NsJRD/4gLpntXG6aAfikGBzjHzJWqgYAmSBuVBpQDEK1oh+BqowZAf75kfV2WkSMspcJgkn7IRv
 OFCKHeaboZOENamZ9iCFK3OcNOSHGsbX1nJ4QfxpFKZotU/4zSXOvupo3dk0ftRt2pg1hvKh1SZ
 3lRptPSjQbhqb6xy9twXv3H0991jkc/BVz5PAsjw3bx+/EBOR9g4rEEG9PijYM0zOaCz5czVVmx
 tpjAWO3lgCRHtwn5rTEXfAQzNcHRGAj7jhXzeFKdTF7aHzXB+g9JP+9qhmYqe7anyv6EUXDQPrH
 WAaVSxjFk6zZSn9xgPIvdADIWOvCCYTXrsiGeKeTWz+K3XtiK17QN+lcArFWoQhuLA5VFqDPzeX
 e1L/eTv1LuhiszpOsz+CbaECCaOCzTVD8wt/uGL+ym14i3ily1u3yfK17rm6ltJb7bS9TsAFOs/
 qkgYvNZfp0UKh7EfSdgx8uZ/TX64PlF9iwMRnFzPBwythB17UCZV6E70EWGquDeltWeBjViySZ/
 CgGMGTonlkvEjl5VJztAVaaW/5HWDCzy11zv8Xx93qcRvd5/BtOhlkv0wyhRt94n5/pXCWVC44n
 qRDt8yY0oOF26i+R1ss+wSa4WLxdTp7jq5Bfc6Jb+1te8eKxDVrE0OZpy+W+WYXpalK6LMSgS9Z
 BMM5NLcor/9t2tQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253102

In meta-skeletin, show how layers can add their own selftests by simply
creating the expected directory layout in lib/.

[YOCTO #12292]

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 .../lib/oeqa/selftest/cases/skeleton_test.py       | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/meta-skeleton/lib/oeqa/selftest/cases/skeleton_test.py b/meta-skeleton/lib/oeqa/selftest/cases/skeleton_test.py
new file mode 100644
index 0000000000..6fd092e292
--- /dev/null
+++ b/meta-skeleton/lib/oeqa/selftest/cases/skeleton_test.py
@@ -0,0 +1,26 @@
+from oeqa.selftest.case import OESelftestTestCase
+
+class SkeletonTest(OESelftestTestCase):
+
+    def test_skeleton_test(self):
+        """
+        Summary:  This is a fake test for meta-skeleton, for demo purposes.
+        Expected: Expected result of the test should be described here.
+        Product:  name of the layer here.
+        Author:   Optional author name.
+        """
+
+        # You can run bitbake command with the bitbake() helper.
+        bitbake('somerecipe -c sometask')
+
+        # You can obtain variable values too.
+        get_bb_var('SOMEVAR', 'somerecipe')
+
+        # Otherwise, you can run specific commands, get the result.
+        result = runCmd('somecommand')
+
+        # And make some comparisons with it, using helpers from the pytest
+        # Python module.
+        self.assertEqual(result.output, "somestring")
+
+        # See other tests in openembedded-core for more examples.

-- 
2.56.0

