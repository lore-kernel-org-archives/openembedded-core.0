Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.73297.1797248546614795725
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 03:42:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vigGHHjJ;
 spf=pass (domain: gmail.com, ip: 209.85.208.169, mailfrom: michalwsieron@gmail.com)
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so31190471fa.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 03:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248545; x=1797853345; darn=lists.openembedded.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fyAyYYDq7dDvIw4adAxKFRB0pmZXNTfxFe/R2XacvE4=;
        b=vigGHHjJcHVOhpw2SPKE2uSBH6Yso/EO+zDzTzkxD8/YBQJIUf7Y5QlLC51pshz/25
         1q8VE31GEhrhyOBHxQHG4hWXI4dLu+KwM1yc83pWRROfRXp1ju0+50AuZhMFH2n8lnyf
         nb7bkHD8Zs8pCSpV+z8iJVoZLX0gXjtE98J3zhLUQHboInoJCszluIqihrZK82zkRNHF
         BiQsgasyIp0gOm6UNErXdfu89l872qCF7uHHtUQffLfuLtIVxQHHOXC3mdnNhOeStDBm
         yUBavgyYGMoWx3iGPBpVnzkUx5TSwQw7yS6zAYUl71XPMo+Cf0rSVRSPCXIVkNxGj/8Z
         icFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248545; x=1797853345;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fyAyYYDq7dDvIw4adAxKFRB0pmZXNTfxFe/R2XacvE4=;
        b=Hno1Vgh+ZCFozxN0wn/46noSaYEAkLL/3Ny1f+67ftSxZ7RtXqEP9smyzWt8rM0n1R
         ZR1hvukzFjdpkemJjnR717UCdd2gX+sokrxE4nHKx3BY4n9RIHr/1CNBzFEz5jQiytZV
         rOv9mMwmmz//dZBuAjz83KM2YqkXBR5nCO1hiaT17V7qlnSWI7RcH4OiAnl2Wv5AYcSa
         IwYvUDCZENH3z/NMnVzCrP+rSM+MKwCcM9p/OizT5QhuxZJgL1zKGAWJ2WQVohletHOm
         YoxvBNT2L/fF7yu28aW+CokIUXn5ERvClwfkGubnGx4Uddt/D24v3cok//HeqSwQ26D9
         6jgQ==
X-Gm-Message-State: AB4q+uHED7hB/1RO+eHy97Ajy58Yi/EPhTHUvNIcvXfAzTjmnZQVVilN
	dXeQfBovse0onAiaX67scisJhOVSt/hFjgUkSlP+5v36rrb5zPlCx4UyD2tjzcCd
X-Gm-Gg: AZFdTZf5miE+BudOFmmzF1RFSORYjh3k73oYCGoPxbrPahzs8+eB8fUi+mDMzK+oWzh
	TkGe0Qz8Td747CxI45oFS63uUsBDHGT9eRMx2Xki8fxSfmOEXHXDsSgi8tpdkOQE9CLSCppeqtT
	z8nlVj7+h0mCJ5zgiHz4+VpM05gxjs8WPdQZgUXsfmaOHaSKlGRjaRd49u8/QVTqqE6uRYme1Xg
	Pcw59EbK4aomoVFokoWLZrk1oXloscdoQbpwOikd79bFrs+EheAeVRQsCyRzBjkhILrFuNKoB7n
	2zdK1TIIpujDPZkeovrAVblGvBRdqbjcaLx8ONIdI4QzFNzAa19cq6bSxQTAR8KUNPJn+rt1+Fu
	/CnKSLGtiml6hKuDtKaU/MIol+DG3mkbmoLtqd7ymw2q+vi5YxJvmXadxdME3PYxbReNH6YftFo
	yhP7psYrv1vWnoip4zVQD450Q125BYDbbJb3nflt6OScbxG6WzlrW3P3izNM+N6VwcOajqQybQ/
	T6JSKZkDau93d6pqv8fCJuHjWCvdP/XUhUOs2/xW1zn8LHqY5gQOkkYXEld8flFVElm0SixW/uB
	LxZo1yECHVr3N/ISkIBbmWYIb7msKU3G
X-Received: by 2002:a2e:9a16:0:b0:3b0:4024:ee9e with SMTP id 38308e7fff4ca-3b45989df5bmr14391151fa.19.1797248544743;
        Mon, 14 Dec 2026 03:42:24 -0800 (PST)
Return-Path: <michalwsieron@gmail.com>
Received: from [127.0.1.1] ([193.28.84.166])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf973bsm11491821fa.11.2026.12.14.03.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:42:24 -0800 (PST)
From: Michal Sieron <michalwsieron@gmail.com>
X-Google-Original-From: Michal Sieron <michal.sieron@nokia.com>
Date: Mon, 14 Dec 2026 12:42:06 +0100
Subject: [PATCH 2/2] oe/utils: Clear TARGET_VENDOR in make_arch_independent
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-allarch-case-v1-2-c06accef7177@nokia.com>
References: <20261214-allarch-case-v1-0-c06accef7177@nokia.com>
In-Reply-To: <20261214-allarch-case-v1-0-c06accef7177@nokia.com>
To: openembedded-core@lists.openembedded.org
Cc: Michal Sieron <michal.sieron@nokia.com>
X-Mailer: b4 0.15.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:42:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252762

With this stamp dirs for allarch recipes are vendor independent,
the same way ${TMPDIR}/sysroots-components/all is.

Fixes [YOCTO #16556]

Signed-off-by: Michal Sieron <michal.sieron@nokia.com>
---
 meta/lib/oe/utils.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/lib/oe/utils.py b/meta/lib/oe/utils.py
index 8fa40da2d1..0a332e7704 100644
--- a/meta/lib/oe/utils.py
+++ b/meta/lib/oe/utils.py
@@ -629,6 +629,7 @@ def make_arch_independent(d):
     d.setVar("TARGET_AS_ARCH", "none")
     d.setVar("TARGET_FPU", "")
     d.setVar("TARGET_PREFIX", "")
+    d.setVar("TARGET_VENDOR", "")
     # Expand PACKAGE_EXTRA_ARCHS since the staging code needs this
     # (this removes any dependencies from the hash perspective)
     d.setVar("PACKAGE_EXTRA_ARCHS", d.getVar("PACKAGE_EXTRA_ARCHS"))

-- 
2.43.0

