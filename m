Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4079.1796096961261812029
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:49:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=IFeBOxwq;
 spf=pass (domain: konsulko.com, ip: 209.85.216.52, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so3207833a91.3
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 19:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796096960; x=1796701760; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlNE8hOAbi1LC8p/dmlcarkSh8NdzdYfkvUw2dGzVEk=;
        b=IFeBOxwqGZd6VL8XGqHaVxjHNrrzcSFXEqqD0g6X6AMS0IuqNy1fIhL9LqpdGcB2WE
         DU9oXTpuy59/6y3CYr1QSH8iELMnec06kgaUvXrgs6yg4QekOOnqm7mryyFxakSDFH8p
         o8DUTQlRMyiTFyEOhFjDgEKy4VwVgC547W5N8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096960; x=1796701760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nlNE8hOAbi1LC8p/dmlcarkSh8NdzdYfkvUw2dGzVEk=;
        b=Oi0XYgC7EBOno65nYXdgx7l6Cjw7InPRZarnr+mbpm6pCTtE07MzPQBtinJy+at4eD
         wZ8usqYnstVkHhY5FTMfCe/YJwhNlZBaagNNwb0dxx0Ovd5aGqItzUmv+IDWDWnqxm65
         1xtyXATEcUoRv5wyIrh9FRYntJ4RS2oU+ARG8dtdgKiPyzzEPdxyvQG6/2oovcFYcvDr
         5AQNbhCVLFpOFWg5I4avi14n1KSxKr8vxw7H9aZzs4edmSU+kRHJ2+IGkq1Z+PEtcqgy
         c1kvNTeGTn/1mZpMc3LX09z0yKZx5wUFAVrBNH3dhVs00nkYa5DWg1DWBCn5frxSlDBo
         +0fg==
X-Gm-Message-State: APuU4Z9wpGxgZDQzdaP5zF9YcApCSfz9Jbi6dQDo/O6pF+mjtyFbW/bV
	ALCZe+FFRnx6OG9Suhzs0S/iI7yw4bAE133WrFZ9u6I8r5C0xSXmraKWBowzujC0HaDFn9OmFH6
	lc2YLobc=
X-Gm-Gg: AZFdTZdakItctpOTlWpwALhw2y48SoQNAdj8Uy+sjAN17ttxMLIFqCzqH8Po3E3BDkp
	UM68uGKhNVAcPgdvTB6HhthynVhms6fa1Jt7ZbtPa+tiQdH2Si/GhbW0gyEBdUI2i2zZQVYNaF1
	hGMWpKLQCOmgjWAPG9wfxkSL7liEb8pwuPRbbA+b0rXpQ64Ssm4YLiCxvtc6lvHEVhkpFtPH4yr
	+G/1zivCnqWcxs2Dsv0FfBSrRrEFHWu2Ts3BgcgbGaka1ymiL2N0Ysb+g/1kKcI6xPMKKSMpbz6
	6ZehDnPyvxDBfFiczey1LkpB4rUdmJYXyLW5v33zJutjjEXk2q9Hr8C7/7cMhjJvVu5MVlY9++5
	U8kZRat2NGNt7YWHIyogdjRYpI72B1vRSiQMHyJH0ZpwizzymMKhbFGQ8vPMpxYNORsQAWobPN2
	EORl5XTX+ZqsYd9taPbQXEHsd7tYMcHD5N7OXXs+xRamvksDn0cBbP7fkVK3UZnUjffKENXTxpi
	fUOkVwVqZiJI3s6si+VixqWXZ6XRnLIAmTZoJaRekK2v6yyAGJRBAto40KIymJ19miHKUZ9f6mo
	K5zsS9gG7dWSXnBNWS0qwm1Btm7k5q+nJPhBiZyhlv74vq4KP/Lt+s8hNXcydwgkjj7ZQ8ymxx/
	zY1M4FUB0qeBmaoAK3Eqzia0ztD9Uawyu7F/WkuBuNFQ3e7Q8FxUXmVbqHRM76Bw+VQGoV3Q/tx
	JCTo7m3IlhbGjK
X-Received: by 2002:a17:90b:380e:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b41c9493ccmr35997167a91.50.1796096960595;
        Mon, 30 Nov 2026 19:49:20 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm56191519a91.6.2026.11.30.19.49.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:49:20 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>,
	Bruce Ashfield <bruce.ashfield@gmail.com>
Subject: [PATCH 3/7] license_finder: do not match files that have no license text
Date: Mon, 30 Nov 2026 19:49:06 -0800
Message-ID: <20261201034910.25521-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201034910.25521-1-tim.orling@konsulko.com>
References: <20261201034910.25521-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 03:49:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251659
Content-Type: text/plain; charset="utf-8"

_crunch_license() drops titles, copyright lines and URLs, so a file with
nothing else hashes as an empty text, as does
common-licenses/Proprietary. Such a file matched "Proprietary", which is
not an SPDX identifier, and go-mod-update-modules failed with
"Unknown Expression 'Proprietary'".

Return None when no text is left, and do not register None as the hash
of a known license. An exact copy of a license file still matches by its
plain md5.

AI-Generated: Claude Opus 5.5
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/lib/oe/license_finder.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oe/license_finder.py b/meta/lib/oe/license_finder.py
index d08d4af5d2..cd290adf59 100644
--- a/meta/lib/oe/license_finder.py
+++ b/meta/lib/oe/license_finder.py
@@ -55,7 +55,8 @@ def _crunch_known_licenses(d):
             md5sums[md5value] = fn
             # Also hash a "crunched" version
             md5value = _crunch_license(path)
-            md5sums[md5value] = fn
+            if md5value:
+                md5sums[md5value] = fn
 
     return md5sums
 
@@ -115,6 +116,11 @@ def _crunch_license(licfile):
             if line:
                 lictext.append(line)
 
+    # Only titles, copyright lines or URLs: there is no license text to
+    # compare, and an empty text would match every other empty text
+    if not lictext:
+        return None
+
     m = hashlib.md5()
     try:
         m.update(' '.join(lictext).encode('utf-8'))
-- 
2.56.1

