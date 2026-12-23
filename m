Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15321.1798047591807029265
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 09:39:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=guZTDE8x;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A20904E41A38
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 17:39:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 77ABE6088F
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 17:39:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2BA26103C1210;
	Wed, 23 Dec 2026 18:39:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798047585; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=HkJymLTN45dRd/LQ4Y8fGCu7QreKZlGuK8iT3jPEAdI=;
	b=guZTDE8xOhueFqexzkwN2smECzx5Bb7mx79zx8BEueY9/YrlbKdzVL8ViOg3Bj8E3JB0KG
	Gx6mgGY8O5J8SOgBTAHN8P6++LED9Ygw1M1aNfj9NDR8NeQ995Dn5EdDOg/B2ClSXTq8AJ
	mjE5wGRw+z5mf6ZP5zyAsYPuYLouIoGr0Vbyl2L+0vkKUMT63cvb66WMzQytJExl9W8ofX
	0HFA5Un/4bhJmwBUuG7pCnHbgjEVJaKAuwXxVvIQMZILjdo7ie5DqcbPIRgHF7ZiXuyd4h
	Tc4ntlrO1CPpHGY41lP2Igt5UPqpy3mebqxpR/5vl1J/WfMc6qPOUy7+J/K94Q==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 23 Dec 2026 18:39:33 +0100
Subject: [PATCH] oeqa: gitarchive: Limit the number of tags printed by
 ls-remote
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-mathieu-b16567-v1-1-8f5cad265137@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAFQHLGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNj3dzEkozM1FLdJEMzUzNz3ZQkEzMTAwtLS3MLcyWgpoKi1LTMCrC
 B0bG1tQDBR1R0YAAAAA==
X-Change-ID: 20261223-mathieu-b16567-db4640899787
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798047581; l=1455;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=F2v0GlZqQu0jNI46QdD2xsDJZ26BWUy5bGq2m9gZEOs=;
 b=A728dYmqzO9/TdbhXHFuF8UEdgQGPz6DXMEPU/daM0oqjhITr/mni3E5uHpwry2qGEqLdoqTk
 VHKNVq49s1cBex/PVKysqtJAKxJNiIi76MCXzIpBaQzW16FmIRkvH84
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 17:40:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253634

Part of the ls-remote output is sometimes dropped, particularly when its
output is really big. Add a tag filter to reduce the output size.

[YOCTO #16567]

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 meta/lib/oeqa/utils/gitarchive.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/utils/gitarchive.py b/meta/lib/oeqa/utils/gitarchive.py
index 1200261104a9..7ba289881e57 100644
--- a/meta/lib/oeqa/utils/gitarchive.py
+++ b/meta/lib/oeqa/utils/gitarchive.py
@@ -160,7 +160,13 @@ def expand_tag_strings(repo, name_pattern, msg_subj_pattern, msg_body_pattern,
         tag_re = tag_re.format(tag_number='(?P<tag_number>[0-9]{1,5})')
 
         keyws['tag_number'] = 0
-        for existing_tag in get_tags(repo, log, url=url):
+
+        # Only ask the remote for tags matching the fixed part of the template
+        keyws_glob = keyws.copy()
+        keyws_glob['tag_number'] = '*'
+        tag_pattern = format_str(name_pattern, keyws_glob)
+
+        for existing_tag in get_tags(repo, log, pattern=tag_pattern, url=url):
             match = re.match(tag_re, existing_tag)
 
             if match and int(match.group('tag_number')) >= keyws['tag_number']:

---
base-commit: 176ee54aaf44248135a8e87238b8553f54318f36
change-id: 20261223-mathieu-b16567-db4640899787

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

