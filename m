Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51236.1797864958565397597
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:55:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=oAdjJemP;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3B117C10B72
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E5C6B60360
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:55:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 186E6103C1291;
	Mon, 21 Dec 2026 15:55:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797864952; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=j33zqz9kihQyJD8dgs4t2Zob5x4QuM6q27Kto7zhL2c=;
	b=oAdjJemPSBT8PLRhGw3XSVmkaRtytKVWUZZ4iy4f2ifAI8i4zViBLAIqH5GSYo8BV2xtFn
	u8yofg1gTbsMA1J465xnhrSMS111/VTQw7+QIbe90DBX84W/9ELyifMFbge+gnpdFtVgkl
	fW8SDL5StEkHwmZTHoSrqWzHsf7nOdFKf1MW1lCEIhLnxoIogCTayzhFKyhFPSEK+4TNYr
	a5mD7eJdXFdIp7zVSRXID5lg49TcZ2N/rtqpXV4etSCFpGX10P5QcZfDZgfcaIZJLu/CC0
	U7l0CQvAbEDBftDKhotUmwAho36W7nx3ppaSGQjRASfK1WLkdq749PeZT4yOHA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Mon, 21 Dec 2026 15:55:27 +0100
Subject: [PATCH 2/2] meta-selftest: sysroot-la-test: use boolean for
 REMOVE_LIBTOOL_LA
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-identify-boolean-variables-v1-2-0e25149d5c07@bootlin.com>
References: <20261221-identify-boolean-variables-v1-0-0e25149d5c07@bootlin.com>
In-Reply-To: <20261221-identify-boolean-variables-v1-0-0e25149d5c07@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=992;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=BEHmxbRHWPK2YVYbZZr5gcGa8sJej5vMUH9UGxNJpUs=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKT3kbGkuLJdYnIoDrqQNF8mUNXWBEGHDXfoMH
 gHPnwF1fAKJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayk95AAKCRDRgEFAKaOo
 NtgwD/9lLXVuCIBwks0Se7WJqgti2forkVY1EBeyd1MiVk/quQpPSk27DWnTh0vEqaVS6+SpOzv
 3WcR3flXFrCFFkQT6Q4sUUNRYI6oTb4/f9FpGa+tJ8FN0HRn52eC5NurKsWdYXj4FKjUt8ZADk4
 Ukxip5evFcwzrM/zoBK7r0Hy3rtYRHbfaLPz7mOdjTAXGJjnk1hcKo761P8UZ3YAQN2/E1IUc//
 RRmErfKvDJE1YYb36NTje0p/bL3XGIxrH/0GqcV0csVQ3BrzjRX7tnuiwUtGBdWnVdqyAds3YEV
 bb73squblAGjcVmB8Uvtpu8JNu51KYFYhfcJzsuxbXTEkc9yGqKYwuZpR9jgtx7kCuGw1oia2U6
 ml41UKuy5iUxaR809sjkJL9LLHu/Eu8vgxQqWcDl+++oTthqH3SdtORU1zKABH543w7x9Rrld23
 8aGpAk/jkx6phh6MRfOG4t2VIcqAaCQsdUggi30zQS9dFyu98nI18TSr7yqWMyKW/6C55R7ZHjq
 pzxXa+jvJ94u5azs6jVZZri0oWaH84/keLc+4ljKp7Rvf+lPxvETLmHVslW/9mkaxu2Uja5Oxxw
 t5ast/kl7e0TaAfBYV65aIizEL2O1l281KYDZIsKQTgVh7JHGEHPIWMqLJMfpHBJF8aq7QKf4vu
 MFlEC0XIwle2UPg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253477

This variable was converted to a boolean recently. Found using
scripts/contrib/convert-boolean-variables.

Fixes: d456fc7ccee5 ("classes/recipes: Use booleans for more variables")
Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb b/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
index 1768fad071..d9465d744a 100644
--- a/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
+++ b/meta-selftest/recipes-test/sysroot-test/sysroot-la-test_1.0.bb
@@ -7,7 +7,7 @@ EXCLUDE_FROM_WORLD = True
 
 # remove-libtool.bbclass is inherited by default and removes all
 # .la files which for this test we specifically do not want.
-REMOVE_LIBTOOL_LA = "0"
+REMOVE_LIBTOOL_LA = False
 
 do_install() {
     install -d ${D}${libdir}/test/

-- 
2.56.0

