Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2528.1798747745107034574
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:09:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PYYAdQm8;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a456f1491so1135905eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747744; x=1799352544; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g7Zx2cei/G1XNUT2NXDmt4vmzu9TGfkeIf5PVZAfrJQ=;
        b=PYYAdQm8iDunF0+jpzJZuQQMvPvH5VrKLqwosiGw2PugFHNA5f3u4Y6KjQZeh5/Wtj
         d6owcaGgA2nNm9QkD0Bn9QhYBa1H9kez1PGN4Ri2sHcegAHCs3DjOkdtdNK+0WNK3KE3
         M5/V9YCfLaV001lcPoUZcNl2/236dI3XSNaNSm56zqpWpNnfH9JFNFDYdZZbGfztKTwm
         +MKsRIYJjg1IHsZocgQDKgDBlrR4THKdQwhz2zZwm4CDrnErab5B3ufFZ8bECBmN8icR
         ooUxwLD6uxCAIyD972bGU8cHS/U7wiGcYz8thZagMG6lJHbzs9b2dSWeGJq/JD8vku8Q
         Xc8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747744; x=1799352544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7Zx2cei/G1XNUT2NXDmt4vmzu9TGfkeIf5PVZAfrJQ=;
        b=lwrZqq8icIsuagAHR2zPcFHSeot4L4EF+xS9SGiQiGDHpWwDb6pnpOphPyrCfLu/Y6
         yS3TYcsMZM0DhS8k6a4rnJOi2G0Wv9wlSxpvvBFJLr+DgWl7eAlLPuxPzNvUoIm66qDh
         fOV0q3cnrFae1AnOdKd5ln0jkFl1fI2o6I249GyHXMXi/AGBb0HlKWksolNIzpl6nn7k
         sOeLhVpZKSsn69z1D8yJYD4TUQxR3P6ZbZB6IgkVqSHMct74mLkEnCS+YEmunoF8jJ7i
         33HsPUG6+kj2MkXe6RgWCPlRvR04G3OtlUrFXat7KSSAs6/3UwTeRIxYDzW7makJCG+/
         huOA==
X-Gm-Message-State: AB4q+uHa/+g1gZ9+gcU/mkqgWnnjQFe6OJq/aqhXjCPtZBK4xcxzqVRE
	hl1Fkc91254DTe5Yn1nXG+qDLTLttDqKlR/KOpBr5zA/L07S5hWqZHzFxDjXRBEY
X-Gm-Gg: AZFdTZf7xQP1pp5SlPHOVvlLDgw6bo9Fa3iF26mwLLJsDDjDmCDUnXfBiiUODHtARtu
	MxKi+sjwIYlD2V0QmLGIfEQA25WewHYOUIYxbwr8TyHY+kh3sEmZTHVzZH5vdVGsV0KZ8Af2aEk
	isg01GzG7syzn2LiiKvkmqlZRqDwjm8oeXgrKLhWHRDqtfg3do/hxuoWr7qip4/X/FUUBhRRxyu
	toqX7BZiIoXnkskRrlzqDzHAo3OsjaaHyDj2N8TerXpuAkOoRKjlxGEJfsAWlIwA9zNuUH+2fCh
	uAqH9BMjKaHOs7cshyB2dgFP1edN9sh75l/4vte/KhTQVRZjMZQAV+xWzAX8QeuFM8nMAqBWfoS
	UVhQ5w+3ho3kWmnkXgn6Pa95FtzZn+NZfEpMHsY/67bPQ93LDsHhS1vO/W5L5kClTAOxrbYrPBB
	YwnCoizEcjE+kGVRt2ZdHDmaMIq+rb9J2M5JUJxY2CDIAOGGLc5wiy/bcwrC6ewgkD1r8+l0fqv
	qZ7+s6gzu75lBSLMcUYTC6bj2m7z8iZgcvFsg3eGjH/AXUJVPCiFKnihNwYA9HTKgWKsIhlfZ+2
	fd+Az7LqnCZxp0tvNJAdxI6Y0YMCeth5l9dRugzATQyIgahpXMiSLl1w1yMM3ukemQ8bssc/4jn
	ojJQ9pmfJ55ETDtbdbP+3MsOE0UAaPgHLqTk0XSc0OTiuqASX7q0VgcSz+3nCaXmmcylUkiY5La
	rYD5YY+41uO0tI2KOZ4UNmmKf9VTFI0aHmXpQ3wCNbxOUxyTSbbYTUoVJX3Ezga6j8xMjqeor9L
	0Yw0ibsCoQ+3gM//PQt7wBhsT+qggEiENUdDkJK
X-Received: by 2002:a05:701a:cc01:10b0:1b7:7f2d:b84f with SMTP id a92af1059eb24-1c9b6883c9dmr34310364c88.8.1798747744465;
        Thu, 31 Dec 2026 12:09:04 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm125046317c88.11.2026.12.31.12.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:09:04 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Otavio Salvador <otavio@ossystems.tech>
Subject: [blacksail][PATCH 1/4] gstreamer1.0-python: Skip when GI data is not available
Date: Thu, 31 Dec 2026 17:08:55 -0300
Message-ID: <20261231200858.2854040-2-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231200858.2854040-1-otavio@ossystems.tech>
References: <20261231200858.2854040-1-otavio@ossystems.tech>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:09:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253890
Content-Type: text/plain; charset="utf-8"

From: Luciano Dittgen <luciano.dittgen@ossystems.com.br>

python3-pygobject skips itself unless GI_DATA_ENABLED, which also needs
qemu-usermode in MACHINE_FEATURES, so on e5500/e6500 machines world has
no provider for this recipe's DEPENDS. Skip on the same condition.
Checked with bitbake -k -S none world for an e5500 machine; task
signatures are unchanged where GI data is available.

Signed-off-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit adc56614a23e211e5a08124d2096359bd39e6a6c)
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
 .../gstreamer/gstreamer1.0-python_1.28.9.bb              | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
index 62b0c58b83..08ba2e30b5 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-python_1.28.9.bb
@@ -23,8 +23,15 @@ EXTRA_OEMESON += "\
     -Dlibpython-dir=${libdir} \
 "
 
-inherit meson pkgconfig setuptools3-base upstream-version-is-even features_check
+inherit meson pkgconfig setuptools3-base upstream-version-is-even features_check gobject-introspection-data
 
 FILES:${PN} += "${libdir}/gstreamer-1.0"
 
 REQUIRED_DISTRO_FEATURES = "gobject-introspection-data"
+
+# python3-pygobject is skipped without GI data, which also depends on
+# qemu-usermode in MACHINE_FEATURES, so skip along with it.
+python() {
+    if not bb.utils.to_boolean(d.getVar("GI_DATA_ENABLED")):
+        raise bb.parse.SkipRecipe("GI not available")
+}
-- 
2.54.0

