Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4246.1796933742539571193
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=x5PVzJQ+;
 spf=pass (domain: gmail.com, ip: 209.85.128.46, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso1751775e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933741; x=1797538541; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry4u5e9NPoATlPWh9y1glFUngJgvQqkSqVJtcZLEpVY=;
        b=x5PVzJQ+MTMVmmCEEtrS8ar6CGXJst3M7RSUgJ7dLbJLcCNcoK4fiTZBlI4wW4IOwB
         TTC6eC38sGrE1VvnFKmeGxds3ELDizbZRDZm3tuoJ/9AmTZY9JUr+p5A9HFYvCd73Okk
         ChkTbqqHm1coehnkK946WoRbUYURaYzHy0eIemiKEtQEeqFrltqPxQKmhuT6bsMN87r1
         Ia1gxQ+6Js8p7pV6HDANi8dc/44sxByjqE+hWNsVOcMy4dVYfmc+k8RsvQwcKGQ1SqZD
         p4MB92zhQYKKrtHPZnF/XBhahfRkm8MQOvo0ZlSapmEMUiephouDHp+xYpL4L8e8VznG
         1DnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933741; x=1797538541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ry4u5e9NPoATlPWh9y1glFUngJgvQqkSqVJtcZLEpVY=;
        b=Qal4G7TZGPwM6mkBp7GyTzePvLPRq4KcqkWCRfc1cM78KXstNoTlIhf7Pr9dB42ubu
         Enu69Ban5nQhHFvYOg8iRfFie4nHHFxuuHNT6+y4Ofxt3jdZn2w8IOfqlLKkCfatdvj/
         3z9o+9XQ7JEx75v67P8spIz+2XBki4gf7n1IGwZxgKxpsv1gZAjxRTJYTjnRAiiGIOWp
         XXrgBWDzyTzDv0z1rWNs5q6swP2SuYzF9BxHNZHfq7MrGuBKMFFM01mjC7AyTIwajKiu
         P7xfZl/XLZqi+9OLg6yB2jRtPgOFQR8+q5VEg01OevaggxQa0gUl/U071UWP54wGVzf5
         2nxw==
X-Gm-Message-State: APuU4Z/UMkid29+iPPVd2K1wf+tSbXXTFjtQbUh3ZplVR+ECDl05nYxQ
	UT+HgvTefVGHus4u46nGxwoyy9Oei9ux9xtEt6itmCiWFN7LbUqIzZS2lN2W6Q==
X-Gm-Gg: AZFdTZeMiidHt0LA2CiAe1dyiW3tlJfttXEtioZ3c8Ui6QqZ0r2ZvhK0l6bkQ8xMTno
	NQrQvvZJOIprFvoSYbOE6vmxniJigDVJ5KXXHY8620OjXCR3ON8OG+BiuCeJ5FsbFZYUGRrSH21
	3lpjQ3cFxrJofvqiuzT0VBvRw0qCVfSKnNmIcXnFgI3ebFVkhY7RXVzv97sTLzXQrv6tAvI8t5/
	+kkig+ne3nrgNmJyCF6uotsSCu775gs+E4dsChLHJbbXWrIUZ0lIcHlBzCkMKz1ytranvE1OH9E
	WVETW+JOE8BOX0G/KjJwbK/eHoA2g2a3zh4s4knGUOCuiB8tlT0LGFwqlIp1tlYOXeIEN3rX3L7
	XZ/cA1XAe9XN/yaBrivk6JYWMXWBsUSEIPkyCUJ0r5aZloBvWZF5RXXkYJrRi4UqC2sdShdkWIj
	FJI65ncrrixk/44whPdy5CI9Kw0iRRxqOukNHuWGG2kaKt6Nh2cbZVlaCZxSmYW5WBI8ciTW/GL
	f0lYOIgVp0paqu0aTFZWTvUcbGf7jImh/eBPtin0rDmNy8/oOj11ipPGBXseltvpzE1tAQPqqOq
	g8bTNcVkx24/OUQgq7DnAiyEkwlOyYta0WhxkUtV9bLVGzSBpe1GhdZsHeaIK4S0EQ==
X-Received: by 2002:a05:600c:4688:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc27a202c1mr8017805e9.20.1796933741055;
        Thu, 10 Dec 2026 12:15:41 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:40 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 25/25] vulkan-validation-layers: upgrade 1.4.363.0 -> 1.4.363.1
Date: Thu, 10 Dec 2026 21:15:15 +0100
Message-ID: <20261210201515.809939-25-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252583
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...ayers_1.4.363.0.bb => vulkan-validation-layers_1.4.363.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-validation-layers_1.4.363.0.bb => vulkan-validation-layers_1.4.363.1.bb} (97%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
similarity index 97%
rename from meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
index 10f74b49ec3..58aa70e9e4d 100644
--- a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
@@ -9,7 +9,7 @@ LICENSE = "Apache-2.0 AND BSL-1.0 AND MIT AND BSD-2-Clause AND (Apache-2.0 WITH
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=15158583155fe4efc33ea65c1370a177"
 
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;branch=vulkan-sdk-1.4.363;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "15c64e73db67e27ff0215708fbe48684a35c6827"
+SRCREV = "317cff060893783f96d4174f50491e6374eb3714"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.47.3

