Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18439.1796900448856269909
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:00:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=XrMHN9mt;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B9FED1A1A10
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:00:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9039D604ED;
	Thu, 10 Dec 2026 11:00:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 17DE411ED26F8;
	Thu, 10 Dec 2026 12:00:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796900442; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=IVuQmywSyLo0JpwxvRZ9W+DeHUyNAiBO7dAKT6G1nTs=;
	b=XrMHN9mteTlWr3itiwjY6uiassS2a9rJs/VTR3BJY0DooZJf2IBoNI3RtcWcOzxxlkFfvx
	9toPYlcR5GWwB+QwvMyENF12qWYk5Hyr50UochyRqhq8PRwHmaFUDSeVURkHmiv8mDkfmt
	BFVX63HQ/Y1e8PcLfaXVJ7fhKUg9TmM6g+6VoQRJgT+LyYJyQzpQRveteE/PXwzxerZrDB
	6CQmOtZHNpNypHN4/4URhj93i5VQVogQtXLvtkTLRLPPt3bq0lmHDXIpX+eRi+9fBqmfsv
	kprso3ie+T+Zo4kafdfLpB9OAb+xkOlK1b8cGAFtMpqojIntN0gt0X+Nk+nf7Q==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Thu, 10 Dec 2026 12:00:08 +0100
Subject: [PATCH] lib/oe/types: fix a docs highlighting failure
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-fix-rst-highlighting-failure-v1-1-44c19b5bc562@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTvQhBLBq4iLaZ0kIyXKJC1C6
 d071cVbfPD4N6iswhVu3QbKq1R5F4O7dDBlKolRnmbwvQ/Oux6jfFFrwywpz7YmJWEkmRdlpPH
 KgWgIFAewxEfZ/r/8/fF3XcYXT+1swr4fLYlyjYAAAAA=
X-Change-ID: 20261210-fix-rst-highlighting-failure-ab7e6aa46af4
To: openembedded-core@lists.openembedded.org
Cc: Trevor Woerner <twoerner@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1209;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=qFUK7MspSw8Bh4OE5xXc1I6+n37lhyvAItYPX8WzcwY=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrGoZVDM2m6huV77PjjuqjCphxZ54f/l8oLRS2n
 fUfJJGKZ8GJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxqGVQAKCRDRgEFAKaOo
 NqkYD/9G5mmVOxFhEhAFXzCFV8ZTcqVHCUnnXEB1OYPx4dWsTXjG51qJopMe5OoxBD2mSIVeTOY
 AaH+yRNN9J2hpj20lWqInr1oKsXcywGRmIDX/3Izt7zWtB1mli422sP3uwizuJBMmD5cGbK6aQp
 dlF14SE2G7cdxNO9BLnl7Pc1VpW3BYM9914CjCqBPkztayBbcfPZW8A7sKfxavZDVlhPpQ3KeKu
 Msl9RNWvQJngjBOPlQGU0ynCxFY9id26cTpf+4zlaMajFZW3BrTyyoAKcNViXpEYR4Zfssu38sK
 +s6qIl6eRjHxX26eD7gOEw3JVZiZwri3sRpQ0JVLDOFO+k/j++F3uukKqrs8GnkrEL/j/8Oa4oG
 Zn2GZ2PW4hfalDd2pidd0Acc/7meJwOn4Tz2xvkGMt4cpmZhZbDxZJlXuuXyrkcYoAnKcDnkrd6
 fgj0Fhuy8YfPTfMF+kcbUpL6BlA2zpcnjMHW8oSiQMEptfT4pxWyQYlFL0Zm46A6cv2ImhA2iud
 B6O9n5WNIGzeiwzEy47lloVnrEoHbFLE3fhRosjBhiB4H4tlEXXNTLkHRk7unWJCr06e0vf+s7G
 48dQs4ite6Sy3Xuqbp0vIPf9NzGAuLbkqkpvpG3w7AoNtSxWVyi/hqTCVSXSjy/82RywCA0RqdX
 pUWH9dVydDFlymQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:00:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252500

This code block fails to be highlighted by the BitBake lexer. The
BitBake lexer will be introduced by the series [1] as the default
highlight language for the Yocto Project documentation. It has some
shortcomings still which may be fixed upstream in the future - until
then, do not highlight this block.

[1]: https://lore.kernel.org/r/20261210021957.659483-1-twoerner@gmail.com

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 meta/lib/oe/types.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oe/types.py b/meta/lib/oe/types.py
index 7fe9e9d8a4..4b972e2d2e 100644
--- a/meta/lib/oe/types.py
+++ b/meta/lib/oe/types.py
@@ -87,7 +87,13 @@ def regex(value, regexflags=None):
 
     The variable can then be used with :py:func:`oe.data.typed_value`.
 
-    For example::
+    For example:
+
+    ..
+       Shown as text: the Pygments BitBake lexer misreads this block because of
+       the regular expression.
+
+    .. code-block:: text
 
         FOO = "^foo[0-9]+$"
         FOO[type] = "regex"

---
base-commit: da52530003a2467399bf7e15951692d2cf2c1206
change-id: 20261210-fix-rst-highlighting-failure-ab7e6aa46af4

