Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.35286.1797082162325476820
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 05:29:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pqyxalsO;
 spf=pass (domain: gmail.com, ip: 209.85.128.48, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso9286625e9.0
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 05:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797082161; x=1797686961; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pe1u1649fLOOaQDQ3fX+aWIVSXhkkyk+vCRDGwoxFJQ=;
        b=pqyxalsO9Vo+8u/h3VWTsFn3qTIZ5L2zxZAhpJjmwV1eOZESIGqAyx1QHF8fUEKj8Y
         J9A9AiOOOwrSNG9p9P7fHIyUliAoI069RRZOIec9+NTXIshdPnVL+QruiZ01hL4GoDcW
         CKDkfSWYzrTrCGsnTKHNUsdYu4lbOBhwyFDWuVqD9PzI0dZ91oaJhQReTAuyK/DbNrM6
         YMHYJnSB1eN+WoV/e2Zb25cimWw27tmqRA+HmsLKoeCpWNQK9Ir1ELr45hGjVMXA7nPD
         h9FAWlnOAOntzLjxFhBwiQ93edBqzGaOt91OyEf3DtGglGzqg7v7B/MruN6Ih9CbqTGd
         nBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797082161; x=1797686961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pe1u1649fLOOaQDQ3fX+aWIVSXhkkyk+vCRDGwoxFJQ=;
        b=LB3hY4xMTvWWg2o8UvTvScM8KgnLsS84c0Fco9XVPnqMVTgwuDq2AUegu9BYgz97eH
         qYWiW69P6aG19w0BmhZMB7s3waCGIInOKtRBHGWzpq2QuT7IPVaD72DKb1xubg6HHZBJ
         AuZHaLKOMYV5eIihxSCHo1PLkbmFB9DzPK3IGT9/jtRKcD3RMS5wowvnNlk6SUQCYdJy
         dLWvVtzVy/QS4Obz6jPfpu4nSNxxUpEEGZmONDcHbTAN9aQaJfG4o+C52r5rRAIKuq9R
         ZDUfD7GgOSJDQWpEtftShOrgriZuLd4jcZuS5LIa7aBzaxYVhOgz4JRLY+YHUHlwAj5G
         R+SQ==
X-Gm-Message-State: APuU4Z9jYXSJuORS8S8A9j7MIPIyJvQzTD34SI+BZXZQa/hGyzp1tpK0
	5bURNwRFuqTphbDupGbuZiiwW4swXgV4R9dXPLounFXwlBcZZUsUW0RNkiRxHg==
X-Gm-Gg: AZFdTZf+kZ2jWCekgl2+QZXRuzh+j/FlDEkCI2UeWMUL2vzM002dfr39A+tnpx6+pku
	Li20F3MTmVsTD8lZT/lk27wXeTCiGxsHOETiJaGXZhvd5dr6PblkubDuIvZir2drufpUTGPmdd2
	rOm0ovf8wRxhpAHmWKDvySu9uhC6vWu1XySBV4+pgKIXohTH/T3XXFKm9JzDMPI1CoBqt6E1fLM
	e8gyRzZMyhiTD5KXHcW1I0gwXw7fzToPevoiFzgn8xZptZxgF848d2kPFr8XSuNG6oNKWeruYAx
	0YZRDsDDZfbs4YOsqxqNq0Rekl5jyU+V46x1wnwO4/v+BHd4fN/nE2lPAC0ImMmcC0F8a98FduI
	mXwA45YBBDMeauQA6VfUQ+LtZpcEpabt+TuvOETwlAM63qipM3wlwueKO0ZTxLkHZ9C1NM0cNAT
	PC7GQ3gypXx3TwtF4VTEBUTOKYo/wUY2zZ+pgObH5ZpUqq8CknBAxGWHUazlgzkfe6Rcp8rrxYI
	2Z0vIEpUg1Tcso8ZePFHakJPrMyCEp1TzBty9UI/sdhxcafB37kH2j7P2Wn8Te9pKXB7XVV6mtH
	oEnIBYzWDP0PqL4a7q5P/ucwTyd7lohYw1u8z/oKd7iNTm0mymtrNszOdtZwJure0LCvKHtsEPj
	3KPErhXUUNYGXQ/HYOlmBtaipUzSec+Ot7Q==
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr36180165e9.17.1797082160557;
        Sat, 12 Dec 2026 05:29:20 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm13480008f8f.47.2026.12.12.05.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:29:19 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [PATCH 1/2] eudev: upgrade 3.3.0 -> 3.3.1
Date: Sat, 12 Dec 2026 13:29:09 +0000
Message-ID: <20261212132909.2835249-2-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 13:29:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252701
Content-Type: text/plain; charset="utf-8"

This release follows systemd-udev up to systemd 0e2bc6acc7 (v263-rc2+)
in the hardware database, the rules, the rules parser and the helper
programs. The library file becomes libudev.so.1.7.16; the soname and the
ABI are unchanged.

Changes that may need attention:

- stricter checks of rule lines
- SYMLINK/TAG/TAGS matching the empty string
- normalized SYMLINK paths
- automatic authorization of Thunderbolt devices that an IOMMU protects
- longer ID_V4L_CAPABILITIES

It also fixes the build with kernel headers 6.1 and older, and with
headers that use USB_MAXCHILDREN without defining it.

Release notes:

  https://github.com/eudev-project/eudev/blob/v3.3.1/NEWS.md

AI-Generated: Claude Opus 5.5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 meta/recipes-core/udev/{eudev_3.3.0.bb => eudev_3.3.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-core/udev/{eudev_3.3.0.bb => eudev_3.3.1.bb} (97%)

diff --git a/meta/recipes-core/udev/eudev_3.3.0.bb b/meta/recipes-core/udev/eudev_3.3.1.bb
similarity index 97%
rename from meta/recipes-core/udev/eudev_3.3.0.bb
rename to meta/recipes-core/udev/eudev_3.3.1.bb
index ecab7b275358..79aa8069a2bc 100644
--- a/meta/recipes-core/udev/eudev_3.3.0.bb
+++ b/meta/recipes-core/udev/eudev_3.3.1.bb
@@ -14,7 +14,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.gz \
            file://local.rules \
            "
 
-SRC_URI[sha256sum] = "8fba6e4f49ea4b1938828a3c2e7cc48874816c68621386e527076b6477f5d6ef"
+SRC_URI[sha256sum] = "4d43e291ae0bd4dae220742425f05726a374f4db105875160ae07fc8784d61c9"
 
 GITHUB_BASE_URI = "https://github.com/eudev-project/eudev/releases"
 
