Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1088.1796837746980056279
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 09:35:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=GUvMmle0;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D083420284F;
	Wed, 09 Dec 2026 18:35:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796837740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fQN6jDWa5MXT9XoMKhJuB+EL0PO4pZQTMz/NXaEtY1c=;
	b=GUvMmle0AqiD6Os97afYqisLcOVRtzaGuP8jLUYp+snZ5sZyr9dGpWU/DX0lZHUNGK8h8m
	BNwM1+YWprpSpcZLm8LYX5zwJ0oPU9RUeNVRf4aokkF73414LhvsEBaML+fyF3Xqhrhh01
	lgKymiHSf/PoN+SXvcMYhEQDkjUfVc9otBeO3fnIpctTykgnz4CzIj2E+yXW82AETV+Slu
	sztgyWQ5VzBihNmEu56faiNuJIiiDbvzZWly/MAm57UByYXuhr04bieiNdT4ridsNyzR6W
	vnGx/ThFWP3LJGfkwsMgONvvKcpZb5i/OAdXppK3uLqnWZilWHrir3EnldBmMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796837740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fQN6jDWa5MXT9XoMKhJuB+EL0PO4pZQTMz/NXaEtY1c=;
	b=MsqomWkaC+7UEHRTZvI6pMjG0WC3P9otyQVUiWKXR4SdVOZPnYpx0iC7Ck8XlVcsopYy3D
	SizMfVf6feQI7DI2mHy2qTlpwF/nKU55ldHswxQcIBZH9Mi1l9uxhwimd0p2VCu9CoINdn
	BCQqBGW5bCJNSTwKF2Gx0ZiJ777XaAKGlOZTL8tXvd6I0iY08LE72GJJQk0RWWdYbAM1lg
	yOrBtbB6Ule9Dtp5rtEhhqKmIOvTvHJyA/WXoRSDleFT8ew7eBS0QYK8UeVWmGuC1wiSeE
	eFZRqrxbZMfOGv3Uw3msN0J2QfghipNkkLaQtpY08OjBMLsSH7p3BaX+ri2NTg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796837740; a=rsa-sha256;
	cv=none;
	b=SPFz/ZwGJeKXsfShK297FXgf/dwuavWxiCHf5tOhfFYKfnqGQblzBVzPPBYSuCXyklZuvJ
	eJTmDcuc7tVdgUVo+CrBe2Xy8oLAgpcbwZoDOrrAhn5/G1O0fbt0udU8tzLZc8F2M+pO44
	0UqdOgZyRbTJ+803ZV03eJzgYAZv7AnExEgIWChOHT12lEcBHClDABZKuwxYb+3NXL5Qvf
	DKf65q4XHjc5wVqRS3Fm6zSzG/JsaV4adgIccHt8sw9RZAjXShFLegyoJNVqb6Ec7lzFsL
	unyLq1uqBAd2MasjyTHmHm9gD3U+cMt2h6HHrfjxkeDosgND0RtB9uK0IU0YhQ==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id C1DFC640EA3;
	Wed, 09 Dec 2026 18:35:40 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Wed, 09 Dec 2026 18:35:37 +0100
Subject: [PATCH v2 1/3] oeqa/selftest/rust: check static linking via ELF
 headers
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mfe-rust-static-glibc-v2-1-d5883b78d52b@pengutronix.de>
References: <20261209-mfe-rust-static-glibc-v2-0-d5883b78d52b@pengutronix.de>
In-Reply-To: <20261209-mfe-rust-static-glibc-v2-0-d5883b78d52b@pengutronix.de>
To: openembedded-core@lists.openembedded.org
Cc: yocto@pengutronix.de, Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 17:35:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252400

RustStaticMuslTest matched "statically linked" in the file output, which
misses static PIE binaries that file reports as "static-pie linked" and
depends on the wording of the host's file version. Use readelf instead
and check that the binary has no program interpreter and no NEEDED
entries, which holds for both static and static PIE executables.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 meta/lib/oeqa/selftest/cases/rust.py | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/rust.py b/meta/lib/oeqa/selftest/cases/rust.py
index 03af98345eb9a69748e7184007396e5b56cd039b..cf4cea93653206d119a67ca442b2905c97497ca8 100644
--- a/meta/lib/oeqa/selftest/cases/rust.py
+++ b/meta/lib/oeqa/selftest/cases/rust.py
@@ -174,9 +174,13 @@ class RustStaticMuslTest(OESelftestTestCase):
         binary = os.path.join(workdir, "build", "target",
                               cargo_target_subdir, pn)
 
-        result = runCmd("file %s" % binary, ignore_status=True)
-        self.assertIn("ELF", result.output,
-            msg="Not an ELF binary: %s" % result.output)
-        self.assertIn("statically linked", result.output,
-            msg="Binary is not statically linked. Regression of bug 16076.\n"
-                "file output: %s" % result.output)
+        # Check the ELF headers directly to support:
+        # - "statically linked" and
+        # - "static-pie linked"
+        result = runCmd("readelf --program-headers --dynamic --wide %s" % binary)
+        self.assertNotIn("INTERP", result.output,
+            msg="Binary has a program interpreter. Regression of bug 16076.\n"
+                "readelf output: %s" % result.output)
+        self.assertNotIn("(NEEDED)", result.output,
+            msg="Binary needs shared libraries. Regression of bug 16076.\n"
+                "readelf output: %s" % result.output)

-- 
2.47.3

