Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8380.1796855569968188699
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=c+Su2WSC;
 spf=pass (domain: smile.fr, ip: 209.85.221.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1122811f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855568; x=1797460368; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ed398u6OY4JL5ufjs8ot0vfnFEM2qxKLal9exi2kSG8=;
        b=c+Su2WSC/xZxN/15ZQhsvDS4lKpbczqqzpcapq2uE+vWNLURqNhBPkMBblnn0PcEXD
         PT5eymCScxoqNd4S6T1iGX8MytcLiqrnK8JVQ5cP/dT52/ZqHQuyv+H6XELXQhMNIyRQ
         fdifINRIABnLgZkljz/rEWQZynYIRsGWq/vmZUYJWy2Aw3Lh6NMA/oVMC/G8bdx3arXK
         7Lp29m7vn+AxaqxuRUQ5b/1dUyzM3r5dwLO9El8BnRl4PDtE+vZDbJCet6vLTETDjNAq
         rux3ThWTnpPjHhqIWe74Gtq9EfRb5pBv9zY94aHved9ncwvGyW6TYZ35u6NOvCa9quE0
         NhVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855568; x=1797460368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ed398u6OY4JL5ufjs8ot0vfnFEM2qxKLal9exi2kSG8=;
        b=lYx+GRZGF7t9+5ltm9CEzYCto7Nn2U4JOsYHwIDvMVlbj/njp0iq/XH7p8cQ45XmBx
         e3q0Th5aN44IdqCugaeK1xN+NewwPMz2CoSDkJqyaBEE2ZLrOl1cBPTwFrsJMUBifOG4
         doyeEg+79gzlJcT46PwP6Z/JRHFmG6Oq9rz0IgdpUAE58O8PlmuuqrFEdFCnbhge4cuG
         QzAiNlDEO0+JhHsGi15A04QaYmqxFTSkBhn8SYtngr2jQwejtjXsDKGcRT3enMyG7D8q
         HnTvvTcaYvh/fVkXNjS7HDnobB501RXz2O7C52wWBTSJCrfZc1fb9V3lJ0XiXJApV9qG
         uaJw==
X-Gm-Message-State: APuU4Z/LsKRhLftiVZ6Sxf7SGwOjMLqEmOJDaImB7VYgQIVqMEjpdu2N
	E1OE+44MoC8+cTE27nKSGHUd5pUlbnohjOialx65PWoByXdrteEdvRXbDY4QwXxXFayUXHA4Cwm
	yiuMs/P4=
X-Gm-Gg: AZFdTZfmlwqv4hc1C7ZN8USAEUAF181TV1aupIdXGXZLgxcK9PariQDBGJfb5e9zaNG
	hn46AmpnaO/hTJru3F6KlxxhKnCNFcVPq04mEQWULd+RqZXTTLi3IffQhF+v23VUYHy6YCL3ynF
	43E+EQ1CX2VxtsdUTk6fmEtsGc6CRAIWOKnYRp5J1DOCc84z9OTIGlBkBr6G76kalfGD8vVyrcp
	z7muce2NCBE6gqXsZgBgOFMVUV1fbxxJugk7uFxc/0YG+VDI2Gj5p2YrkkXG7PHVejBtjhvXjZz
	9IkYhq3DJQowKWFC2T93ixuirjjXtkjTHilt84SoHXelqjTeChnVQHS+txxxq1jomxOPFVvFyFa
	SxniquoHBD0xGhCvUBcYHQ3jHXk95tNAHp28LkIWcSla41EwPE1jdUniAcIt7yIazUuPk6NYQJ6
	qaDp/9XXOXsbOOdUOYKLdSn5FR8MO+cs2Ptdagp2EczZisV7EG+hGpa5JHxrfjeYznE8utZZkkY
	t34XZqi4moi26xZ/pIF3iqtBlSMjkmHOtJagByZthoJCZSbNlLJkDLWG9oPTEsjQDV5JZt0YyX8
	IQeNiu0rXF9bNbSW1QhJjL0waNgb5SUKaOj07DQnqIv2z+mblUUbZy9htjv9TV+nk3nCJAhCXj6
	krMLcAQ+eTkavkBSVYW1xgDi5GsGPLcQGwOrqUH+ZQefIs7TmB+s=
X-Received: by 2002:a05:600c:493:b0:4bc:1aec:986d with SMTP id 5b1f17b1804b1-4bc1aec9a37mr4269835e9.7.1796855568449;
        Wed, 09 Dec 2026 14:32:48 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.47
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:48 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 21/76] libxtst: Upgrade 1.2.5 -> 1.2.6
Date: Wed,  9 Dec 2026 23:31:22 +0100
Message-ID: <0d21cedf8e8331c819015deb0563e9261feab2d2.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252427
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
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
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
