Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19384.1797702969002983499
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=KXQgTHHA;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so27437425e9.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702967; x=1798307767; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gN8nfcFWwRcy2BfmFKz6a7q4JQDntthmqe1jTbcU3wM=;
        b=KXQgTHHA4n3bs9ndAeJInh8HJ9K4Ke+mpFT9PDxtgiu4DZCfCCBF5JG6Ew/FcvwRQ8
         FjjkQ+gNH59a0W1xm1zoWsScbWOLfW9XBgfAvgU/6j41wQCy5FebivLvhk92Fj/pw1qf
         ivr55YV4Es4VRMn4VZjaOjnfYiprSmwE3nuPuip/Moyeiogfa8SXqzLvHsIlK0Y4727z
         KjptGQr/PP0JWXWQqPnwC8Su7TlVV9ryP1HPaGMpqDm4cOEQifiewMa0bNyrSn8ihReI
         O2CivPrkDz3FPWWPYyPd2NFT6g3a/hcmFs8mbzdq3GEKaUC1cI7Yn+uVP5kR4xJCFUod
         RbRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702967; x=1798307767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gN8nfcFWwRcy2BfmFKz6a7q4JQDntthmqe1jTbcU3wM=;
        b=iGyaE+sx9xhXnkD7z6z8j5i+c2mIE1AeCerwEZb+plUehrA8Usb4gDuKvfnj41wbel
         rIF2VXLYBxGx4uaBO4qD5mCLATcHKzCVvLem9oIWgDK9AFndSTtoVsm8nuLgdaLIbu0N
         U9o/EXW+HQXkM+NzdT1QkvH1pnC0phzP6V68W07MUaSifK45IEvIJTKbjftCdXNgr+QK
         ORvS7m4sGS/b3Qe2gVvlOA1ytHPNARir9DM+krYXFND30pVDMhmsKiqH+9SHP5kwEIKN
         8C66Ez6HS6soeeBv9YhhNGwVlwwAgvn/pWP/JwnrGnW9GIgn4QL2q3OIaDfM1IucL5XT
         tCWg==
X-Gm-Message-State: AB4q+uHshAJw1qE8ynsSuVdKAL2gYpWChCQkH0gjxLzRcDuMg39lNpIG
	XVsBBENU/LP7JhJyggJh4ys5U3jp5p+WP9Ny1vkk1+28tJfwix33RxJpDEPijDzO4IbYddYOD6d
	8aMM1tyY=
X-Gm-Gg: AZFdTZd1HYDlikUJLOIT/NxnVHn0/IZT+IRADAQRAq/jkMJErY7+jknqkNAPRjiqhHy
	iQm5c1Vnr6KsMgU9HFlOu1f1kVSbagH4DOK8z/l6j+TYeT/EUGjpHic64FkIkCyyZz+7Uxr69a7
	0T9nAkmAceh7jlpkFy1UjpqxfVArmTewDloaPb/LHlfW2jDz+rd3Oc8z/7+M3FsjSE6X82qu8qY
	qrx7a3DfyJ3Ic9JqXm8R7+IROv4wMPBnRuzrpEPxMkVJmUx17LI3nk7met3d7IUKxM577q73b2U
	6yJnG3Rus5YVMuxl2ot7p/Rv3Lj7oMdqO1Jp4xydLoeY0YWebBI5wa2705Ao7bvNHq24dNQXR62
	0Z14+qYAnfM/zWZpb+0K2oCKa9rsxnWtZ5tObV31UojzTFKLu7rYma+8Ge0FGzNjCHCZM8byT6M
	eN/HcruW4RYdLrgZwcpAOiR2Cxn1UOKXF66wqftiJ0jjc4oxnp7HsDC0CpvIvsfDhc8qNlb9jwS
	n926vF78Ma+1lg7tJFj0Ldhi032X1ZIHDU9p2jb9DNPda3kBztvWrwFLXpM/YcuyoDSjf3oAQ9X
	fXIYKKI69MttNCHuDF/hnkT9tORx2Y9AIZSYTuWWOJsUZQ+0IIxf2789vGqvZpquDIbIvQ7rE/8
	cHpSE72vy0xaABJw+1240DsvJ1A301fhQPlE5vkeEPq8BFYQif6g=
X-Received: by 2002:a05:600c:4e12:b0:4bd:980f:53c0 with SMTP id 5b1f17b1804b1-4bdb256b083mr38195295e9.26.1797702967549;
        Sat, 19 Dec 2026 09:56:07 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.07
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:07 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 02/25] apt: upgrade 3.0.3 -> 3.0.4
Date: Sat, 19 Dec 2026 18:54:05 +0100
Message-ID: <d209ee65f9e5fcd0509e09606182e46cbbd0df8d.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253384
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://metadata.ftp-master.debian.org/changelogs/main/a/apt/apt_3.0.4_changelog

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: 203c161188764e57677758e4d0cc7951428a208a)
Fixes CVE-2026-109518.
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/apt/{apt_3.0.3.bb => apt_3.0.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/apt/{apt_3.0.3.bb => apt_3.0.4.bb} (98%)

diff --git a/meta/recipes-devtools/apt/apt_3.0.3.bb b/meta/recipes-devtools/apt/apt_3.0.4.bb
similarity index 98%
rename from meta/recipes-devtools/apt/apt_3.0.3.bb
rename to meta/recipes-devtools/apt/apt_3.0.4.bb
index 7c72f489a3f..901eee5eaf5 100644
--- a/meta/recipes-devtools/apt/apt_3.0.3.bb
+++ b/meta/recipes-devtools/apt/apt_3.0.4.bb
@@ -23,7 +23,7 @@ SRC_URI:append:class-nativesdk = " \
            file://0001-Revert-always-run-dpkg-configure-a-at-the-end-of-our.patch \
            "
 
-SRC_URI[sha256sum] = "5b5f6f6d26121742a83aa80d4ed0eb0c6ce9bea259518db412edefd95760e4ef"
+SRC_URI[sha256sum] = "e853aec49afbe520ebcd4dbcbc98e1c55262c6bf1c119cf43e6aec69752443c6"
 LIC_FILES_CHKSUM = "file://COPYING.GPL;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
 # the package is taken from snapshots.debian.org; that source is static and goes stale
