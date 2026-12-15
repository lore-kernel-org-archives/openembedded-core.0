Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.97562.1797331643047512167
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 02:47:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Kg3H6RUG;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 30C00C08CA6
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:47:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 889ED60080
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:47:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C19F2103C1CCA;
	Tue, 15 Dec 2026 11:47:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797331640; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=7z1d14q0fZhGeRTmyPN8yU6t9F74TQIijdD3rMLoM3I=;
	b=Kg3H6RUGUyxPXlShPz2dxoGeCksfxSgw1hZw+ihqEj7so/EMwZd9BRmNSWr9leHDQmP5Dq
	Jqw8G53LyrjFAGr4ahiG9Qjj6+kUL9gJwkAJtcV6iyOOWst0iLtnYRnUIatxUE4UC/X/1J
	v+8QAsEgZUjAQNmlQPQhSClFG83NmDSBjOJLX5EvHW3XD+6tMrH0oq5M3/S4ASWqPWnKcw
	aXbDOpXJfKN1+zSR9anYMoHM2wtlNjcVaWffR8RiD5ElPQShb3YixVz8VgGi8aqjA2CJKV
	B7lqG0/1fLyp12Pkjz14aIP1yckfMp/51Ixlw+o6qANm2K4zcsIN49pIAgrmeQ==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 15 Dec 2026 11:47:08 +0100
Subject: [PATCH] meta-skeleton: add an example selftest
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-meta-skeleton-tests-v1-1-230ee883474a@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSWioaX8WwoPiL46WQzmhMC
 O9u1eW3OGchRRYoHaqFMl6iMqUCt6louPRpBMupmHztW+fdlh+wnvWGO2xKbFBTbrCLoUbYRx+
 olHPGWd6/67H7W5/xisG+K1rXDzxoQEJ3AAAA
X-Change-ID: 20261215-meta-skeleton-tests-3e7b40e48b24
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1675;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=SmMpnS8BT6gAHW9RzINM2mzZiC3FH3BqzWTziHbR8Bc=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIRqvazmrIR+edvL33OsZ+6Gda2qrbq5/c/9c4
 0Kjkt1Ltn6JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayEarwAKCRDRgEFAKaOo
 NqCOD/0fsK7EOPZSbVBvgQt1PWvc9WyVwUS3gM0gPaNLOnekBDzLUsuQT+JdJ3Ky+cnTxF4t8BN
 WtP0rhdsyc1gbFJFEl84bKxQl9LezLuxN9Du2RvPH5AqFyE1UvWSjL9Cf/J5MHxEuDA9zpHa3iS
 L9w9l9uF6DLMa0zoubdSR6ylyV4yQZfIhFNgEkSHMfe9qz7qno0IbfCW4MMgcv1SW6HphcHwslv
 yX0dSvFoJldK6huqKS5Cw4ev1BiAQd6quA80YioWLqJ4nbHh5o/h4jROTWbtXzLKOcHDaQTaWN6
 p5J00RbnsRlS1FOrg8XtbJq2CSev1E9AaMUQ2O6+kqSvw3SdHI+jlQlgjMdgMlYxJ8aVPj308gl
 evt+IsMZiQ1u7Vk+To1rr5l4DwsywGwbInekmLgNkIT91pbnYUeq+e7msYf3tujUvfLcx15n6HW
 uo+BoNSMJTWpIlk/OA3l61OQ0OjuVtNw5TckMAOwsx9nYyXpPceq6AYmfMktbZOBEQXbacr3qq0
 U76iUWQFyOdJn+Y1b0LNpIJlLSbFkHTiDmDSyFxUkeFoouVjmylKkO9BCPwG6XTqphboFtEVFhk
 a24AnK91+2ovf6Xwowjb7mwqfovoPJxm4HcZivz+awlAhAG7hOC3luWZ9AFdhCE8tp2fXnd/tH4
 p58sKRbFAeoLEXw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:47:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252873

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

---
base-commit: 558ccd383871d5a9e6e9189f0335dea3401b45e2
change-id: 20261215-meta-skeleton-tests-3e7b40e48b24

