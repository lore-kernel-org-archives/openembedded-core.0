Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19114.1797702970768598131
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=GHc5rO4+;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so29318955e9.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702969; x=1798307769; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lN0K3lAb+5GZWVh6tZy02iSLFwLOqLx2aXUZctwGBxg=;
        b=GHc5rO4+Bpzoyxttwoh1vh0puJE9P9xquCCw+kngOV6pUm2LjmjlmVmP9GJnV1LxkD
         EeiPMiOXdq43TiiXFmrg7WSf53c9IVpD33uwbCCuD+8TMTUPMSqEliMHIjMajTon6TxT
         /9HD9pxLfS++BHJ8BeU1mLM/NPShVnfGLOAorDHbS3G4t33b8NMfChb75J6pnN8XRY3T
         7B9lyVISbMHvRWWc804r18wyFOqLbLYBU3mdrwfbYGga6mrS/X5suCBhdmKY9/z89zhK
         kXGgfBiPphO4QyCQnEthDSD/WKIET9TqPrf/0ddgUNCXMLWnJiag1pPYl0VBnnelQr75
         zPNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702969; x=1798307769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lN0K3lAb+5GZWVh6tZy02iSLFwLOqLx2aXUZctwGBxg=;
        b=2hQyn+zEjiIIKrbTaz6h+rkFJFCDQG80ELhG1OL8mV7gloZ+9g8TCUryOvn7IbbLFH
         EM+Jl5Oz78vhPzP1OBIhScE4UzlVLmaG8H2XVn9OsNLEXj0Nipaul/iLp86m/NykDrFW
         YfN6y0wOaUIGZwkeK0DgImk+cH6wksKVSpABIKssNJ4kpNs950VykwmSGHT3u2HYrsyF
         /N39npsbUf0ekWDbHk8/frrFmRy9Atmx1O87RVxeSE4+7HEtEEZ2RbVpnnzMzciseJEN
         lUChF6YMBI/AWYkF579QYsVf6cB+qH3kBIcTuANVJcvSTEJ3C1bfsbXW1FXcCkDftA+B
         DhdA==
X-Gm-Message-State: AB4q+uES1OfS+ze4+SGXkzhITTF+JN97WPEN71Uw3dGb8NlMYRL6RNNS
	2md5eZlHvDls/UMDQIPWubCUwRmKDm/5ZZuzfyfBYoZTAikbthFgLgpebEUrkl7qIpP82OSyh4P
	YXl2QeQA=
X-Gm-Gg: AZFdTZdDkwOTJ2+pmHYDj/RHq2ySAcSjOiJ8clFkpfaEragJ7UFnAZJWGvM/+vUT7Xi
	GtGAzaR+NbeH7upMV5VAwsDgpUMGLi6STB/6Xo8oHuCYNjkN1hi59UNJV76AZ2/fu6wedtPFBQK
	EWfTI2O8bE3azTIBv1yAls+5bF7BWdN0HMZV+lZRom5gJddBhZVBL0n5MSNIREsfzLkVd9S/wAx
	1SqQB0TOpsLzyu5S8/546qu3wuONaHpvrlfQj9W2PHF91CalY+ZLmiyS2IORcdYRL4J60g2zQ9W
	71xeydinprXeEx5wk9gJsPgfXzehjGA1dr4+qjnAr5FxTSx/HLhKnjhCi7G1FVyNGhaYP8F8FpS
	7qCltNCAaEWfSeKezQ9BgTFK/8qfMCP/Z6P3QRfz4J/Fkgr7emd9Qtfd23vx7ZNiHQprAHe4Lk6
	QGOJtQEqcWTVQtUW/x7komg1dXtTtGiCUPAH/EGdSUfeWTQVYgtS4aW7UQ2/x+vW/Xsg3DRzpaZ
	FakBjVtT18xqqyxjp5TCTIMQS1jMbLcD9nOGPL2ZnhT+aC8RgWvAHDmX8pkua6AbosTKjLrBEPT
	ZY8onCk6VdUVKC2fR9zQiwbpQ0Wy9MUxDdIVsmPMawDP3ELgMueCL6fobqLHcJ/XbUQXCZve1aI
	PYAxfPw0lPmSs/uFbJ4dphF6zbKk3cc1llYqW2ZNO482D/Rv0LQ==
X-Received: by 2002:a05:600c:4151:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdb7bef30fmr5832425e9.32.1797702969275;
        Sat, 19 Dec 2026 09:56:09 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:09 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 06/25] libxtst: Upgrade 1.2.5 -> 1.2.6
Date: Sat, 19 Dec 2026 18:54:09 +0100
Message-ID: <97a41ad961babd6da6a3c0bebfd8e1c11b4c89fa.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253388
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

libXtst 1.2.6
parse_reply_call_callback: reject zero-progress RECORD reply elements
parse_reply_call_callback: check element size against remaining reply buffer
gitlab CI: drop the ci-fairy check-mr job

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: 39e26025d22d408ca4d6bb36e80e506ac4da0848)
Handles CVE-2026-109088 and CVE-2026-94286.
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../xorg-lib/{libxtst_1.2.5.bb => libxtst_1.2.6.bb}             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xorg-lib/{libxtst_1.2.5.bb => libxtst_1.2.6.bb} (86%)

diff --git a/meta/recipes-graphics/xorg-lib/libxtst_1.2.5.bb b/meta/recipes-graphics/xorg-lib/libxtst_1.2.6.bb
similarity index 86%
rename from meta/recipes-graphics/xorg-lib/libxtst_1.2.5.bb
rename to meta/recipes-graphics/xorg-lib/libxtst_1.2.6.bb
index df381b7d655..a59c5c69963 100644
--- a/meta/recipes-graphics/xorg-lib/libxtst_1.2.5.bb
+++ b/meta/recipes-graphics/xorg-lib/libxtst_1.2.6.bb
@@ -15,6 +15,6 @@ PROVIDES = "xtst"
 PE = "1"
 
 XORG_PN = "libXtst"
-SRC_URI[sha256sum] = "b50d4c25b97009a744706c1039c598f4d8e64910c9fde381994e1cae235d9242"
+SRC_URI[sha256sum] = "f94f0b37c07d80d877f3eda2c2405cc7e62aa9842f6310354aa349e3d66a4fe5"
 
 BBCLASSEXTEND = "native nativesdk"
