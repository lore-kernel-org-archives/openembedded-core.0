Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35117.1797082166241172101
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 05:29:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wRjWjCdl;
 spf=pass (domain: gmail.com, ip: 209.85.128.45, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso14642935e9.2
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 05:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797082165; x=1797686965; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qPCMjFMhTYiAbXWrOD41/By4E3W46GBrS+fX+I3nA9k=;
        b=wRjWjCdlcpxlyy40UDP+XJ1Vu2pNrBBBEPAR6iID54b25dFwFVC3wN8oYPFiLfLucL
         oo/8TU8DF24t0KaObZUhckIj+yddY29ILJY83rJBt+3xcuNV3/EIBe8XSqjKFGpMjwfJ
         MGpr0cueUIqBZZ5qaSvQl6QHumgiwznYw2SOKn38qApcZUU3f5srhZpitbu8x3qITo0H
         qJ1ijn78HubIu5UQkcmWgyXv6nL8s+y6kQwJV61zouRy58QlO7f48lR/YrC+5TB8VHgy
         wEA1FofF91kHunqo8zuaQXtZJ66tcmv95R2EyJHSntc2Y0hg9PFGwVxzamDLYOaLWXa5
         l/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797082165; x=1797686965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qPCMjFMhTYiAbXWrOD41/By4E3W46GBrS+fX+I3nA9k=;
        b=0PXIeR6X8PqMiLw2HqEV3pVhJvY2So5yIzJMXJumhcHQa7H0/UJIvUoPCELEhSPGKz
         LQ/Tu1CjL5R7Vg5ReFTWec9e/d8NTlHKZGy4fYc5O3p9vnH4dr66aDGqJzqfYAZrop31
         uQ+XAClUKZwWpPC+IEKRsTMp/NFy4z2ysjxsgKz9/pJDhO+qykJ0qsW6op+YrXttal7i
         ztqcrfCXN829WbUm2Gk90PQaByUpFQR1qYCZVGh3/MbPyizFtG02JefGwZMndgXXjmPZ
         1IFpB5O+TSmaXeJH6NhE6h8a1SbhEhg7+cjB0pIn0qIk+hPYrm/yNAna54DAKVS6HHVQ
         mfyw==
X-Gm-Message-State: APuU4Z/AsZALzNaG8fbw5iwIBPiFH5ecjXqpjj1JxA+lBtzOoBtHN/8B
	KUQcux/Uu6uo7yhZddgW4NU7q0m9LnkTq2CeNkeyANAUqxXwgL2bZAa7QKxPMg==
X-Gm-Gg: AZFdTZcmNrNABlpviiYtBkjokYPm52OWZlSIPrqrRhp5QBcC0lTUnMUqBVWRAFNGX4o
	Ll45dTbLFZc0qEb8OXw8QQVQSqRZ2pjvdG5jRW4lJFg0sMsNWp1gmduERJWv/oXQCLL9M2ExitU
	lBEaezAQjJOqW1VotQwPqENChbKYynK9kjADQSgWoEPo2AHVcwE4YGPrBvWTIsv6Ws+5fHp8kyn
	3njJABaYFGLqTJJVQUfh7bOXDztiaWfIYByUy7zFfxfeoKgYnJO8JAhHTi7vTDdEKbjxdX2JGbL
	2MYv/QeBpDWQ7OwFU/ziWmaVjVubIfirDyjX76kXIDa7EFtM5DqcRnNdvhwEA2zA2GXc4ySzMEr
	MaFcRTh7TwKcG3GBU3Ce7uNZ4DS1jpm/ydtyQgvUAhK0RtZtPQ5zG7ui2u5JWUMwrxzclEGfeNR
	SGut+mUFl4XYaZGwGi93COJa6nR6ohTQsK+MwX0ZjOTsh8mVfNPa6YX8uvY8O0SCYE9ORS5pXYv
	iQ/yCs/EVzDaWnFp1dUlHrvy3b1rVJIAWgojgfGBqxiF1AeTuQ4W9NWgxN6JRSX8tK6i/0PgMCz
	vRVShe0o41DIwXiNof9+T7Ey/pkyIUckifG2oF4S7i7lNSN2rjRXhIHyz4iDucFu17BoHtUwmrW
	PrHes6LoldI+SwLVLZuFj92GoYnukW3XNfg==
X-Received: by 2002:a05:600c:3e0f:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bc34d620dcmr29996655e9.16.1797082164786;
        Sat, 12 Dec 2026 05:29:24 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm13480008f8f.47.2026.12.12.05.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:29:24 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [PATCH 2/2] eudev: upgrade 3.3.1 -> 3.3.2
Date: Sat, 12 Dec 2026 13:29:11 +0000
Message-ID: <20261212132909.2835249-4-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212132909.2835249-2-alex.kiernan@gmail.com>
References: <20261212132909.2835249-2-alex.kiernan@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 13:29:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252702
Content-Type: text/plain; charset="utf-8"

This release corrects an entry of the software radio hwdb, following
systemd-udev up to systemd 79f9d2c6a5 (v263-rc2+), and adds the
--pidfile= (-P) option of udevd, for init systems that track services
with PID files.

Devices with the USB ID 0525:3380 no longer get ID_SOFTWARE_RADIO=1; the
LimeSDR-USB (1d50:6108) gets it instead.

Release notes:

  https://github.com/eudev-project/eudev/blob/v3.3.2/NEWS.md

AI-Generated: Claude Opus 5.5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 meta/recipes-core/udev/{eudev_3.3.1.bb => eudev_3.3.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-core/udev/{eudev_3.3.1.bb => eudev_3.3.2.bb} (97%)

diff --git a/meta/recipes-core/udev/eudev_3.3.1.bb b/meta/recipes-core/udev/eudev_3.3.2.bb
similarity index 97%
rename from meta/recipes-core/udev/eudev_3.3.1.bb
rename to meta/recipes-core/udev/eudev_3.3.2.bb
index 79aa8069a2bc..9967a6ffc5d3 100644
--- a/meta/recipes-core/udev/eudev_3.3.1.bb
+++ b/meta/recipes-core/udev/eudev_3.3.2.bb
@@ -14,7 +14,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.gz \
            file://local.rules \
            "
 
-SRC_URI[sha256sum] = "4d43e291ae0bd4dae220742425f05726a374f4db105875160ae07fc8784d61c9"
+SRC_URI[sha256sum] = "ccd413076d331ca0e59a33e6f0e1613fba117af7d8a27d34530e88825ba24579"
 
 GITHUB_BASE_URI = "https://github.com/eudev-project/eudev/releases"
 
