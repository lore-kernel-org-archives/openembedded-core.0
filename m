Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1553.1797378018539383665
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=EoPO/rfg;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa5103so851122f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378017; x=1797982817; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fN13Uz//Y18FUkE6OdRPyLUQoITA/AGiHpyp4yqsbKs=;
        b=EoPO/rfgztIaP7Qxph8z+quzoPSJLDPgi3AxNhCf8zD+Y4/0OnjCOtEqShjNNNKB2H
         b9O1Hro1S3tObTYEZkxpYemB8ZJzlm44cn/O5MId5jtH19+oxUyQXlb1UGIP3nWmvHj4
         kIEvguQZS6UJBlZ+Q1DonvhD7ORA6ps4LnKO+oZ0JF3wCtUzUkzWPA353PU3jMA42ngn
         NehoW5vCxN4VspnRJOr3edyiNabQc4CLXC120CqgUR5WS1fK65EhoYpFHUE/71hweccS
         xocHMK69QjovCcAqCxi0fsFizFB1R1xISqaTwWGDFbAa5KTXTzFA/yJNTliCO6Tdw4n5
         L0WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378017; x=1797982817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fN13Uz//Y18FUkE6OdRPyLUQoITA/AGiHpyp4yqsbKs=;
        b=cIJuYVGLOJcDYpY2uE9A7zoQMGARAOgZI8f+1+hIsQEeyqJYR9f4QVQ6W7hEJy6rf0
         3420TAJyzKerSjV1zkGmIsjETB+g7avC4YKwUb417Bizm1bQLc+kMA8w5h2AHltvm70r
         kmpjHSrCaXGF6YqdE875D2Sv8eueE6bRjxMYrvjSwhWxcx9q9z2I4zMSe2j5WdSCVimk
         jHDz3IGdRWue1fae0AEANVU9kfzbmEdKyH7dAbRv9uNpoaJiUbMmP9+Eeb+OxoJWUxy8
         8v9lcti+H0NVOs7Co1xWyu+iUTKo3XLT4NjA62b88XlKBU7XHn6k7/+OGhIRpbgpUMK8
         PTBQ==
X-Gm-Message-State: AB4q+uE4pH2Rqh54Mj+XDcyYYQTdxEdgNdADJGENO7JVyMTA4sVgKI79
	XaSaJ6vhD6zL/iRIxulvCpqEKz+23M5kAUWDQagcNg3i2/m2eaWCZJg7g1JMHMprHTHUU9LReeh
	jiiFHUko=
X-Gm-Gg: AZFdTZft0MEY2JWSRWAtXt9ZJMpOKQo9FodNkfSVmN/7X9GGuIwcfZaElMyeEIuwDhT
	7km7MeSnNmxzqzq8L6Qht9ghqr3F2vxlaERWSgb9FABLooS8jy/x/LOq1BaaZ0XOq/COVsADFut
	wiXtTHDvap2X9YtpTkE3zkE2SNhx+8wU6LUrB9Ha2Y5YnCXxdRf7F+aiGivN1LauR4Un94UdJy3
	kMgMy7WyRcBsb8nERDqk++30xfTD/jMvXAUQ0TYSDbsAjP7CuAQWxq2pUBC7gzv1pyFi3GSXmd+
	53Wpy+jGvAvDGsYp4z+R0fuGOv0KIwty0snkxqagVVRb7aHVAJCnDkB9tC2OyiQe4h65Zzx0X2Y
	mZhqVpSX6yR2wD8irBkC4v5q4+s+yE6oanHWW8o8X953UgSygDn+V6toa0a63FiKG04dJsPN03g
	5E17Ok+7pfElPDaTM3ERKN3jjvrBr22k3QZfuG8vVeB2KiCi7crRuvx9E35/i8Y4QlrwDGVYbaM
	s4Do/WBGJqPYpMFpH5pxKNGWa1L5lBn4qAtbgUvLFtBtuyGLOZM9Kh6quRs+Ve3PmBsADfNAt/M
	SLPnbWTcV3WeitNlk5tTxy9JN17XhwrUNP9bg4FZsvPPCN+lYtR7HDghbF3qVKg+OM/3l/P9qLv
	cz9Q8ZIH3BII5646nT1vd/usZAx9MKbxlXQKdAuJFRwpLAM2jESIUisiQjn0TNIC7WAooyyU=
X-Received: by 2002:a05:6000:18a7:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4ea7ce1116emr701233f8f.25.1797378017103;
        Tue, 15 Dec 2026 15:40:17 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.16
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:16 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 77/78] libxi: upgrade 1.8.2 -> 1.8.3
Date: Wed, 16 Dec 2026 00:39:12 +0100
Message-ID: <5aea18b2ceac774db9923ddf1a0026f39078d627.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253034
Content-Type: text/plain; charset="utf-8"

From: Changqing Li <changqing.li@windriver.com>

Refer:
https://gitlab.freedesktop.org/xorg/lib/libxi/-/tags

Signed-off-by: Changqing Li <changqing.li@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 2a739de475460d5a0818e54d31e8cf2b59842bb5)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: https://gitlab.freedesktop.org/xorg/lib/libxi/-/compare/libXi-1.8.2...libXi-1.8.3
* gitlab CI: drop the ci-fairy check-mr job
* Discard Valuator/Key/ButtonStateNotify without the preceeding events
* Skip unknown preceeding events to DeviceValuator
* libXi 1.8.3
]
---
 .../xorg-lib/{libxi_1.8.2.bb => libxi_1.8.3.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xorg-lib/{libxi_1.8.2.bb => libxi_1.8.3.bb} (88%)

diff --git a/meta/recipes-graphics/xorg-lib/libxi_1.8.2.bb b/meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb
similarity index 88%
rename from meta/recipes-graphics/xorg-lib/libxi_1.8.2.bb
rename to meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb
index 2a86f5fcf09..d7e778610ec 100644
--- a/meta/recipes-graphics/xorg-lib/libxi_1.8.2.bb
+++ b/meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb
@@ -18,6 +18,6 @@ PE = "1"
 XORG_PN = "libXi"
 XORG_EXT = "tar.xz"
 
-SRC_URI[sha256sum] = "d0e0555e53d6e2114eabfa44226ba162d2708501a25e18d99cfb35c094c6c104"
+SRC_URI[sha256sum] = "7ad60056f01af4f786cfe93b3a7707447711626fc8da2637bec71a90409babe5"
 
 BBCLASSEXTEND = "native nativesdk"
