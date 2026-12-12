Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34049.1797077507146815030
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:11:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uNHMYkCq;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e8f515955eso799625b3a.1
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 04:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077506; x=1797682306; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yEcANcDdKsDv64VXJ7sslRRmLr3saiDS2ZwnfMQIyUU=;
        b=uNHMYkCqBe8qV2f2SEVfs8suBgksfHEpxHdlO7N2h8PIw73VBTKTCXRp9DAldSJXP2
         chPVxr0kAvovFcjKXOt5GHR4NpU5eF+jki04O1nkgtRe2vZDjFZK08NcjqBn6mYp0byw
         u37mn/QL2CF4cNh2sUu/gL3L7MfRPkn6Jy/+1Ym4GaecNJWDabPXivTqE5Ne8CwOBOV/
         VLTcUe0rqOS6Ap9IP0PzejIkKR2u7m2x+6/JqSQNvsA4/xr/VKYR+NoHsf+rSvSmpZHU
         nXM8ksGUXR2g2kGXOsb6x8EiGNaShn4u2fm4MAUMidQCC1rbvTKAi3hGEkPSnlv/fd90
         3Ihw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077506; x=1797682306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yEcANcDdKsDv64VXJ7sslRRmLr3saiDS2ZwnfMQIyUU=;
        b=wbcyCuiLt89SY7ggf/J6jZ3yKBxQ/J9u2v6+wBHxTGgQKlIDX7H7kkcg/zISe8Fcoi
         7GLmTaaXZaQvPimJD6DnmuHhYKg7Q9mxsGwHb4tbWy9Wcte8Lg/0kinW7Rm2Zi6CaP1A
         48hwF8NNaYuvh2r93VTsq9OcC4OoRMn4IgVukyPjQ1E1ticCRuMHRBzS/Ox5q9Ac1QGp
         tibEJ2n4cXYJrt5iYYOlP6BSoQ+tmx/WdKLJakFt+gRi4PEnDgKlF3DgRgOCg89sSWHt
         Nl2ej5tWzusircGpYN2hTGR/yo5Ibyy7lZ4vShGbHh6SW9Z7FzYWQa3mEz720RQs9dBE
         BImw==
X-Gm-Message-State: AB4q+uEJEnuKUQE9zLmmt3RUj0zMapK+ZYUs3rmahjuwQwhwuQNxXPb3
	JkVr82BoeiOrVuRtReTJ+xIwaDORz9yU5a2f8uLUmWqPaMZSCVA0b2CcsJem4w==
X-Gm-Gg: AZFdTZd4UsqYK2DO050gdjzZwIj2Lc/E3BHdKhBDGEZjTFNB0QGN7WoC2bvLVtV0Fvt
	YFJuXvB78DbdN4vOD9PFnXVRm/k7lvIYGZ1HHeYne7c78PNH0dwHjXUcKeHPea5muoT1ypmwfbX
	K6novF5JXkuV0UVWUa2mrSE7fxMM87g1Ul/4gpy0LYIX4nfgABquPccuKBLv0RVMugXJZigfOqV
	nprFZPoPy57Zgb+hgEvuZ1xhPKiHoMz1XiN1hUGoDkUpBdvFdmnksi5ZgtFKJ4CvtF0S5QV/xfw
	fujE3A/ya1zBR/u1TENYcJwH9N0fl31hXCK0dB0Zww1ZEpVyI7LHgQIQ5endoYND+2cyLEPLSvX
	tt3seDP3f+28BsefA2w2NT9F516kp9cXGYEqT1mVtzY9FOzdd+gLKAZJwiyA2srIKdTOUstszIn
	lEgrao2Ute4RbJsV9bgSnUfJXmW+nfflFWgMcT97hfmf+5bNb2khCeHXqP0/UlC5+c7jAU3da/P
	mKFm1l1EWf0nKVoDJDFZRktxatunwYP18D1ka7OyLS/YnCzr1QVGPr28ZhHlXespWbLi3NAC1Yg
	4WbnRPnVOXT8x/y9AxGALCoeUg7cBLhLuPiwam5e1qPym8BClvyTEhOe1ySzTBXyE+vKxZuD6hC
	Is1rh0Xu8/MCuVQNZI1u70c7F/A==
X-Received: by 2002:a05:6a00:23c7:b0:89e:ad95:e01 with SMTP id d2e1a72fcca58-8e985b7481amr1277173b3a.46.1797077506472;
        Sat, 12 Dec 2026 04:11:46 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448adc28sm139774b3a.10.2026.12.12.04.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:11:46 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 1/6] libgpg-error: upgrade 1.61 -> 1.62
Date: Sun, 13 Dec 2026 01:11:30 +1300
Message-ID: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 12:11:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252695
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
 * w32: New function gpgrt_w32_set_errno to establish a standard
   mapping of Windows error codes to ERRNO values.
 * New keywords "upcase" and "nolf" for gpgrt_log_printhex.
 * Detect GNU Hurd thread feature correctly.
 * estream: Skip the read-only stream when IN_ATEXIT is true.
 * Fix gpgrt_ftrylockfile.
 * Interface changes relative to the 1.60 release:
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 gpgrt_w32_set_errno                 NEW.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libgpg-error/{libgpg-error_1.61.bb => libgpg-error_1.62.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libgpg-error/{libgpg-error_1.61.bb => libgpg-error_1.62.bb} (95%)

diff --git a/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb b/meta/recipes-support/libgpg-error/libgpg-error_1.62.bb
similarity index 95%
rename from meta/recipes-support/libgpg-error/libgpg-error_1.61.bb
rename to meta/recipes-support/libgpg-error/libgpg-error_1.62.bb
index 495a75c624..fed5064b8a 100644
--- a/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb
+++ b/meta/recipes-support/libgpg-error/libgpg-error_1.62.bb
@@ -19,7 +19,7 @@ SRC_URI = "${GNUPG_MIRROR}/libgpg-error/libgpg-error-${PV}.tar.bz2 \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "7a85413f2bc354f4f8aa832b718af122e48965e9e0eb9012ee659c13c6385c93"
+SRC_URI[sha256sum] = "d83366a8b18ed79fcd8225bf5711bf7091edde40728b6a490b8ad0a7c012efd7"
 
 BINCONFIG = "${bindir}/gpg-error-config"
 
