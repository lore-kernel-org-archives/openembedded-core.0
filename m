Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12297.1798621853979643676
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zffwLGrp;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so4578523a91.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621853; x=1799226653; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHGpqZiOleHvow71V6UxsBntIm08t6TW01wl4mJEmKQ=;
        b=zffwLGrpizd+obJyYWK9762djOqJfn/FuHZu0ckAe6PCoMpGSr8QTeltaKAeiK+RVc
         QlQ0Mn/FHI4i6/sZDUB1BoXvZXceRHlqZ84PRYjq/1bXxZAaAWKwV540Y8hXYin5twvI
         0QyCuoMWVhi0uQMynGVpMaVsm1su/JTkd33SFvAY+i/pV7/lo4899nWm3ZjQYH3/vVig
         g1lFCgO+N94bAjRAGZ8r/XgzmI6Su/m4lbfjGwWyBW9fgRawdmyn1my1T/77ibg4YLW8
         pbuioH+dEvxOiaH5VZRL/Edu2kwBNcl7MP5f9HdPJ7nKOr2rQnHDX6vAFVezMRSB5Tw7
         tXFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621853; x=1799226653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lHGpqZiOleHvow71V6UxsBntIm08t6TW01wl4mJEmKQ=;
        b=MIyfBwuYrizHRqYPbZJUrbGM2B2aiQsJehnzskFMJ9IDykqkTzGi31Xzm9miT4BeJ1
         XjK7pFBJDggM+iwbs+sQcxmpEOCJJvG9ZX1YXJxXwsZrQZpmZfbb5CquE738zTV1kllC
         riBLwQZTfK9pqyaXt3JS+B/LyIKDLRq+l7FKENOO5XaVYqal/00D20Ri5sOK0zTF2CCF
         Qa68sBBwkaK0yU/XYJDlRf8i55CTxoBMdOLd0ujimtnjCvGcpkGkn6mc8BGGzSm9D059
         N2gv+RKMQntmE+lQ7RgGioophGYJqOGgKgpgn+YEHI2VUaKyg714Ts16mGmkmFRySm/J
         2NOA==
X-Gm-Message-State: AB4q+uFM9hBjkey2Sjyqt+CWoUdo50pdw3SgAIiqoKXI8v+Lm2mxwKbe
	ZUltMdQNHet0xfjMQ5j3vZw4oh+lisID0OD0AbiEJlGn7mK8xOznZdpB0Xtlkw==
X-Gm-Gg: AZFdTZczM9JhNUfRyUlVfbQlavlOaITXB5r25k8XPUdKxBteWysqhWnOJ0B0Gquuggc
	cRgLJjWtlJKmqTUpcw0/+CpYE+GtAbf8qvoxYjFnFJV5RrI2+6JGNF52q86w3YF00YI51DbQEff
	hQxgPyUJ16sg4N+ITlitEB4iiHy9PsMOA2d6RSSEqEeGZqsCTPGnDq3HsFGAJKF1WkAQ4hJy01q
	VYTY/fB8qUsrQyKkApCLjYH5tdwxRgAoPLrX+eAMWMzIRq8lCTIyjik/d+0JRyl9uUhVB6XaGW4
	yGyyGrzUyrioZOr3pbqwReFoswG9zaU6bE+InIc6Yu+Xj8j/6JkJxEwgPnGxR9d2s9+E2kk41wc
	W2CWShvE+mXnpk2Jmtj/9SFqsURzEmRYK6qo5L5/VdpOjvnh/JovZiIC3ZqsBDuAGggIYm4ioZ2
	crZckXj4K2JhVfNs7BqIf9/b+sxBgOAKoffSLpky1TTMqBIjPXRlaN1Zd1kXwXfu+4uJSsvRnir
	ZFJgiShRyicG9eeDV9yL170e6jRMQaVmQurUQQ8xrQOZO72+WNgQ84X+3FhFcwEUr+hKrTjJ+ag
	m3SQrlVgll8EXkGXj6zn5JGZVL42tcVToVdXe6aHBfG8PYgVbqfb76F/jEE1lhI1HK2RX/qPUNs
	B6sS4UEGUpHPB+CVheDgl0zB4qmyT9FQiT7zHBTZ5s748
X-Received: by 2002:a17:90b:3c49:b0:3bb:f5c6:24e1 with SMTP id 98e67ed59e1d1-3bbf5c6251fmr16959116a91.8.1798621853366;
        Wed, 30 Dec 2026 01:10:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:53 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 09/14] libjpeg-turbo: upgrade 3.2.1 -> 3.2.2
Date: Wed, 30 Dec 2026 22:10:08 +1300
Message-ID: <20261230091013.1040055-9-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253839
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/libjpeg-turbo/libjpeg-turbo/releases/tag/3.2.2

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../jpeg/{libjpeg-turbo_3.2.1.bb => libjpeg-turbo_3.2.2.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/jpeg/{libjpeg-turbo_3.2.1.bb => libjpeg-turbo_3.2.2.bb} (97%)

diff --git a/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb b/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.2.bb
similarity index 97%
rename from meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb
rename to meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.2.bb
index f8ba836569c..08e7527cb43 100644
--- a/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.1.bb
+++ b/meta/recipes-graphics/jpeg/libjpeg-turbo_3.2.2.bb
@@ -10,7 +10,7 @@ DEPENDS:append:x86-64:class-target = " nasm-native"
 DEPENDS:append:x86:class-target = " nasm-native"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.gz"
-SRC_URI[sha256sum] = "c27ad72a68da151177929aa969ae773a2da5ac2af9ce946079314fdac8cece7f"
+SRC_URI[sha256sum] = "6d47c2b56790451c118a7a5d6a905c7a0f0ca51ba7adeaf5321f576d95ed385a"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+\.\d+\.(?!9\d+)\d+(\.\d+)*)"
 
 PE = "1"
