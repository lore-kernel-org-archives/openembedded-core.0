Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7761.1796119356299704828
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 02:02:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.tatrai.ext@siemens.com header.s=fm1 header.b=BewU0r7l;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1328017-20261201100233e039d8dc3d00020730-n2aqmc@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261201100233e039d8dc3d00020730
        for <openembedded-core@lists.openembedded.org>;
        Tue, 01 Dec 2026 11:02:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.tatrai.ext@siemens.com;
 h=from:from:sender:to:to:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=yrKHuYGvMgzJlZ5jVmrUAzpqesu+36oTz2TT/vyn8y8=;
 b=BewU0r7lMJcIHWxhDol532XTBI3Hxn3zkLUoFC3uGNHHJuCx8VLM+3fHo3oLHauEp1cAJq
 6RxbjlU+gnA5BN4aRcC8zMXTokMIOV+spbU09cIi4fEcRQauxKJZzrsEeZZ+FHtPWIFc3/dp
 zHPyXAJtuUlS+N8xfvaonslHc+1oOpfBEErx8l1lROUYWN7SVVeWwlw0r6W3u6f9WZ38nZqk
 Os9sPlIKf7m3uN9LRtIhwVlN73pcxTQV5SkVXEu1s4mvl2Nsvta9WkBwqE48DfJp+zWQcON0
 3oXvQ3Cc32PNbtEXoHK3NQ7EFt2pvgzanAgzMlmLKC6dyFXR9BZYi9gw==;
From: "P. Tatrai" <peter.tatrai.ext@siemens.com>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH v2 3/8] cve-check: do not skip cve status description after :
Date: Tue,  1 Dec 2026 11:02:26 +0100
Message-Id: <20261201100231.3119168-4-peter.tatrai.ext@siemens.com>
In-Reply-To: <20261201100231.3119168-1-peter.tatrai.ext@siemens.com>
References: <20261201100231.3119168-1-peter.tatrai.ext@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328017:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 10:02:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251702
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Correct maxsplit parameter from 5 to 4 to not drop text if
description contains ":".

Example:
>>> "detail: cpe:vendor:product:description:cont".split(':', 5)
['detail', ' cpe', 'vendor', 'product', 'description', 'xxx']
>>> "detail: cpe:vendor:product:description:cont".split(':', 4)
['detail', ' cpe', 'vendor', 'product', 'description:xxx']

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 3c4d8ca41ac0b429af92bf0ea84f1dfd0cda9e1f)
Signed-off-by: Peter Tatrai <peter.tatrai.ext@siemens.com>
---
 meta/lib/oe/cve_check.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/lib/oe/cve_check.py b/meta/lib/oe/cve_check.py
index 6689d4a..92811f4 100644
--- a/meta/lib/oe/cve_check.py
+++ b/meta/lib/oe/cve_check.py
@@ -233,7 +233,7 @@ def decode_cve_status_scoped(d, cve):
     if not status:
         return {}
 
-    status_split = status.split(':', 5)
+    status_split = status.split(':', 4)
     status_out = {}
     status_out["detail"] = status_split[0]
     product = "*"
-- 
2.39.5

