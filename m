Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4239.1796933730756830865
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tE5d/2XV;
 spf=pass (domain: gmail.com, ip: 209.85.128.49, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so1597265e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933729; x=1797538529; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvLu+dVO1bmgzR50QLwKRtca7n0UaqlnGKp1A6mkVRo=;
        b=tE5d/2XVvKCOcttPi1p5TF3vzrCgXhgQQjvsS28j502AAn3lYlyGLB2Goe7whgoTH5
         BFncT0hFU/C6hFjq8MoHBjFBDihNwDePxDOUSWf+CcTXUUgDcm5iYBE3rgwdcfwZadCX
         nQJ/ljekFKrTfNEcZerPOZ/u0n+eF53GX1ttykA2X/5lD5MW9ve8mUf60muFoTU894cX
         23KeVL23UFZzOCOK8iXDh2bjW0seKcPo8Mp9Jou187ZPnFiQsFllYPGVze6WBFF3kLhR
         hGNr3VcwMezeIlLfC4RJKesU1RLfhMlQ+SrUO018tEoju5DaEXpOHdifn0Uh/AY0Z+Pn
         Ct7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933729; x=1797538529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rvLu+dVO1bmgzR50QLwKRtca7n0UaqlnGKp1A6mkVRo=;
        b=2TvDMcFrV3rwiOLxQt/1iHk5WwiDg/b+tiFuOgOprZKMjuef0iiq8SFigAihcRIoCg
         NVSEtUDRzzMsCEnU3jXpvdHCjGaTq9BGepCohALoaaNmb8nKrR2lylHA2oX0vOEWIBMh
         NSBEO68tIlAyhxgGh2l+RPieezOKvZ1L94NfzkWYWeOKDpWg60udprLn8sKINFt1kaKu
         W/Kr4R1n/PwABKGIbPtYOisXQiVP2KK3AcWYZPLNNCB1P+gKccXtuPFECakkwimM6Tp/
         7T2IBRv7fFoY6UedjN/B1UF7JQUpjs12t8i/6yhSQA+yOV6ACAds/oR1TgVj410YI+t+
         bdkw==
X-Gm-Message-State: APuU4Z8ncyR0V9LM/pcBisiqkiJFQARFJFHVp93ru66P9zNJQW1wnwmx
	HfVRdPSNOKpzotNcnJ4eqStlm+GNQfPzIF4xJPFRLzendX4/2h6FSQfiKptcMw==
X-Gm-Gg: AZFdTZebFu2qapwD5yIykk8uDhAsAvFlKVCE8a6Y01iXtMI2Z8nDMWTX3cB1iwpz1Qt
	JdvpZBApp9IzrN/eJSbkJqpmy4dTIb63sbygWIXkqaOICw43RWabKT0UMxNqGVL1puD7dBJuw6A
	aubPYZCDyvFmCSr2Vb8MPXFof/jdur0oGgQAaLfchiocEfFqjU5qWKAGMNu5TL53lSiGt/AXTYx
	1YMtQHe2ZGR5Kbjme078+G1SuKanzT6tyW7V7RRJnJxokJJ8I7Fu565f9PMZyu0msrm6UwLVsJd
	+D7mQz6CLNjcj65zXaKOAPKJCelZuClB2sbm7W3QjcSQdSbVwu6LQQ6RWVIigKs0FZvpe5hJv1F
	9aszabk/aH6AH45PfNp4sT4l6pDlGDF65GHuzdUtH6MEyI8PH9lb20urY/4yM8+eHKXkNI3yo0i
	nQiBhzIFdFPX8xe6Dl/Bzh39/RWgrmC0VKT7I0e85h9RYlfQlPlDr07H2csUlELkr2LBDKcQCPc
	sUWg1hY3TtES9ELlS4N2lvbbb66nbfwru2gWI7sabkN/K5AunmDlwMRdg9u6Sdr9eP0cSDDYu47
	wrNt6af4HNVpE1WBHOcO4eYEE0CYr+Wg7w4/x8EbCCgB6s4SPavaelee5lAtadvPuw==
X-Received: by 2002:a05:600c:8011:b0:4bc:1bc5:6d79 with SMTP id 5b1f17b1804b1-4bc27a17a59mr8136815e9.18.1796933729294;
        Thu, 10 Dec 2026 12:15:29 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:28 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 13/25] python3-lxml: upgrade 6.1.3 -> 6.2.1
Date: Thu, 10 Dec 2026 21:15:03 +0100
Message-ID: <20261210201515.809939-13-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252571
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../python/{python3-lxml_6.1.3.bb => python3-lxml_6.2.1.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-lxml_6.1.3.bb => python3-lxml_6.2.1.bb} (95%)

diff --git a/meta/recipes-devtools/python/python3-lxml_6.1.3.bb b/meta/recipes-devtools/python/python3-lxml_6.2.1.bb
similarity index 95%
rename from meta/recipes-devtools/python/python3-lxml_6.1.3.bb
rename to meta/recipes-devtools/python/python3-lxml_6.2.1.bb
index 9b69e6843e5..720b8675ad8 100644
--- a/meta/recipes-devtools/python/python3-lxml_6.1.3.bb
+++ b/meta/recipes-devtools/python/python3-lxml_6.2.1.bb
@@ -18,7 +18,7 @@ LIC_FILES_CHKSUM = "file://LICENSES.txt;md5=d1118b9913749904166e8726c5331c11 \
 
 DEPENDS += "libxml2 libxslt"
 
-SRC_URI[sha256sum] = "45222d94ddd511536f3b2f7d9deae3b2339b4ce0f075f1ca25703b07cad9dd21"
+SRC_URI[sha256sum] = "6cb01e7459e7a99d0e446ef323ec4e2c50549407d606756d1ed5f3e0dc82b8c6"
 
 SRC_URI += "${PYPI_SRC_URI}"
 inherit pkgconfig pypi setuptools3
-- 
2.47.3

