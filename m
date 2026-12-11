Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14178.1797002177793947519
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:16:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Az9Su00B;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.47, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so5635575e9.3
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 07:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797002176; x=1797606976; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6WDvgZQxHXroYJzzdl9rACHrfM5gNhmgBrcBdjaaMM=;
        b=Az9Su00B658s20dcZ3GlMHsNwNzo6RmOu9L7z38xKpQ8mzIhcN06DZJpseXxqKEHGQ
         hGhMrGqY3/YEclw3269Up7rZu1ypX9zf4piSsfvjHICX3LNwvaKrurw1loBv5E1SOxAI
         FoR2LSP4xYE1M1lnGQ9gNZ1NTpWxZjsHNJQ+0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002176; x=1797606976;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P6WDvgZQxHXroYJzzdl9rACHrfM5gNhmgBrcBdjaaMM=;
        b=vm78RJtyhY3oF5OETG0R3EJCq1Pj01igbf3kQvZOPS1ugNZ7cgkX/+yrq7MaUi81mP
         BHGhuNW9yv+lC3HRQLzTPrmPf6GyBxcfgV6QtXgrGLp9a8B3Y9eR7O+JVqSKTA9LlYJP
         HQWZl8D8EWnhywOHkf+u3o+imNGYmhVJUgdxk33SU6B4rKIgC8TjgB8h5F1stqbQa4wy
         68HtRXqLJrrGWhYk1GaLMloLEGhvwCnauB30cvNbRkFUZ6zbYETibUfZsZbDJv0653Zx
         TYnAZQvU9FLTZLbo513t3grHehOk4rhHxRWRVm8PVpOZ7oS9ol8YrcYdj5p3TEY01Mva
         duEA==
X-Gm-Message-State: APuU4Z8kfPUPAhghZ3kmtcaFodnZnbWDsFo2OBm2YrEMXTEc3LHaPK3P
	ZXYxc2HONrREqOeIfLrDTSI9zElEN2ixGBPqMbMyQrs/S/0KTeVWnHYHdMyVHBSR67xOw+7lIQU
	35csgbUM=
X-Gm-Gg: AZFdTZeTYrKaXFQnDJtCQqC1aWWvQfmaf3W9myib3CjJX2c5kurXnFHeQew23yQcChl
	PB+eZFMQdO3xmzw+CJ6jwmBmp7nx+btmG2u4CCfKTfCk5C170GAoopjmOcAwiKxMpwfpnuzpT8k
	6cOcM2oSLHMqtH4b/v8IHX4mJwKo7PcS1T0Zd4xHgQcfQrpZ2PzPTjfEOPB1jbvhqAdBFmswpk4
	o8lziJKNZwnOuj9GPKlsV0WNRbCJ8THqlqlSQM2v6vZa241wjSMAbKHi3Njx5hdZWd18Yam5TBa
	ucP/byw7lKuS1m5PNztm8gEZxPMOVs/sqIPIfiFNLKmdyFaePoNE88CekxchF4XhMA3PDkhKtE8
	/LkRWYw42oMSWv9zwIybkSaRO56i5J8Gyn09QboKefsChmOSapuNXKbqivyacJGn3RLuyomq5Nd
	hYd9qRO2pQyMKDKM3ji2pMEgE5D7UhdfyZ4lctAVDxtnRHq4Bp7/HapllcCL5HL4bePf3OgL5QU
	WOcSyfHxM7PsvjkWgqkfTWFwJvsHFz3Qq+SZ3noSaAp38PhV79fY4VEv4thfFYf+/T8pVvW297L
	WlcpE+aJyBLsPDnz7hBvekdauZpVtwhinC7xSK2QyUrM7HEV88kUMyEFXw==
X-Received: by 2002:a05:600c:8010:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bc27a4d92amr54776975e9.33.1797002176019;
        Fri, 11 Dec 2026 07:16:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2d57:2457:b247:88f6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm49452995e9.1.2026.12.11.07.16.15
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:16:15 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] pipewire: Drop spurious RDEPENDS
Date: Fri, 11 Dec 2026 15:16:14 +0000
Message-ID: <20261211151614.2737788-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:16:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252640
Content-Type: text/plain; charset="utf-8"

Native recipes make no sense in target dependencies. Remove the spurious
entry which can't do anything useful.

It only works since PACKAGES_DYNAMIC happens to match it through a wildcard.

This removes the warning:

NOTE: Multiple providers are available for runtime pipewire-modules-protocol-native (pipewire, pipewire-native)
Consider defining a PREFERRED_RPROVIDER entry to match pipewire-modules-protocol-native

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
index e31f2e2443d..3583d7130ed 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -237,7 +237,6 @@ FILES:libpipewire = " \
 # to use libpipewire. Without these, it is essentially unusable.
 RDEPENDS:libpipewire += " \
     ${PN}-modules-client-node \
-    ${PN}-modules-protocol-native \
     ${PN}-spa-plugins-support \
 "
 
