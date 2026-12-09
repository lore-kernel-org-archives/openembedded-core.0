Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8304.1796855563656022353
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=mztW6SOx;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so2074525e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855562; x=1797460362; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PCU5p8WAg9myZJQyaZT2Y03cEJrLXDwSiH5RuhrYDJY=;
        b=mztW6SOx9BWjHsK8gwa08kk4nYU/LF1VEhpeDs4lFRj29tRrizSkXD/xza/sWvyM63
         NmKARRn/XTjkDLedMBX+ohM5NLwiu6DdhkyDqzJYau8RHeWOxuTwnx5d2Sgf5BKKYqqr
         3r4d9K1trqPS8IoK2PNlC3y6xluoSN5yuZp4Z9HHbivUXzDbSDDtLAbgDkexghO0K291
         MQXUXDeLE5M0Iau68uT82JdCkZ5NKGxIWQn+dvbdgmK5rfaH8AotNWYQlpxahN3UEtoQ
         pMtDHOQ02QD/00PNfn8A56OtbWOBjTZzsSEJqk2evzXHRYCuQ6MAG3ILTtItJ9jmXK2v
         ydxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855562; x=1797460362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PCU5p8WAg9myZJQyaZT2Y03cEJrLXDwSiH5RuhrYDJY=;
        b=oosyO2YydS8A2ghyGyIbyQu3JOrxvIruAbCi4EaBJ+6QuGuAIgyn4Zlwb+J94W2aKi
         WgEURYEJKGpdcWsfkyTyMKHUHrqFcAl0z6F7fkhF0hCy/jZlO05XBfKIaC/fD6YhrdWi
         2jiEd5rxKeberKrbJr5evT7mP4gZ83q5yRIdwQYbtOmxC4TJ3PDLzkANhKGdCEtIucgY
         wMLDA9D5sL5yYQHIHdU4isNkBVI8/EDLC5FFkONJ/EK5jxpEf2ujUllTXrYqp83H0ljJ
         43NI/x2Uxi5eYtm7w2habB6UXBPtFjz3ucqAG8NCPwQD1dyQLCFqK4nJZCWBNFjvA7xk
         +Faw==
X-Gm-Message-State: APuU4Z8q8NstH8jcHwJmSjcXbcw1N8uJ7LWMgFMc0wuvBqbT2jLvyAgt
	KMXnRxDPYcRq+3cNYWV1wgYJt3Bx4NtlvL9RoI3Aa2WaW4RmPfrAigZte2gO7+ttCzwGPgYCgJq
	R5h5NBjQ=
X-Gm-Gg: AZFdTZfXn7U0X3dEhbWo+5j5TdaU3XHQbK4ssCAOLx/w+58CHmkTgWb5+wHPV3+qO1O
	tWvpv+T7HSX/Z17FQQWdJBMDD+uCAtQyyZqb0aGWsB9Uj1ls536wouZoDLGr+96K13j3MWvb0qA
	HsvmqBLPVjfHLOehNyKdcM+YZuw/LPxv1jZFZpCW/pHqD+Nd0RSgBqzwWXP7l84nvUGB5vMSQKN
	CDaQpf6/SMhLmdnT5lWiDol2nm8pJVki9ZkSV4J8FU8wUVn6+x3Kx52kJ7a4MoHzO/0xPwEyXyr
	JzneJyguTxdpdfe9U1UvvN4i4RpbhK9c2ba3D6UwcwI1fiHnvH6Q8YeW58tuD5dgeMDci0VPTdM
	Xk8SvERNc+iNMVXqrpP/qa9VsAFL0tScJYOdbs+E/j+wL3cbZqCkYB91rDsrqXuTB3tfi5+EyWI
	eQxOmBzQx7wKXM9AD/Bo7qptRG9L0kL3XGcLJfDYyzLmaeg2KBJAmrK4OrO7i4s48tOs0bCX6fh
	NgZ40G0ohPvNwv9DSjSEs9KYMFyDAC8Yuz7s7fm0sb24lyOr5wepCEqSYawnKywpDTwrm4D1PHd
	082djEmrwcqGqDG0C+BO5+R/XOP9okJVllGCGyVKskowh1FjNDmIxZ3cDy8+bcIhU8KyDiSH46R
	X4yzXHRGkU0gY1qylwYVUZiLDcDO0
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr15307435e9.8.1796855562195;
        Wed, 09 Dec 2026 14:32:42 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.41
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:41 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 09/76] xserver-xorg: upgrade 21.1.24 -> 21.1.26
Date: Wed,  9 Dec 2026 23:31:10 +0100
Message-ID: <4e344b18f84d65b9407b1344b63d007167436c0c.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252415
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

From release notes 24.1.25 ([1]):
* CVE-2026-88812: XKB SetGeometry TextDoodad Double Free
* CVE-2026-93515: Present Extension Cross-Window Notify Use-After-Free
* CVE-2026-93516: XInput Passive Grab modifierDevice Use-After-Free
* CVE-2026-93517: GLX RenderLarge Heap Buffer Overflow
* CVE-2026-93518: XKB ResizeKeyType Numeric Truncation
* CVE-2026-93519: XFixes Pointer Barrier Event List Buffer Overflow
* CVE-2026-93520: XKB ChangeKeycodeRange Heap Out-of-Bounds Write
* CVE-2026-93521: RandR ChangeProviderProperty Heap Buffer Overflow
* CVE-2026-93522: Glamor CopyArea CPU-FBO Heap Buffer Overflow
* CVE-2026-93523: XInput2 PassiveUngrabDevice Modifier Out-of-Bounds Write
* CVE-2026-93524: XKB SetMap Key Width/Action Count Desync Out-Of-Bounds Read
* CVE-2026-93536: GestureBuildSprite Use-After-Free

From release notes 24.1.26 ([2]):
* CVE-2026-109091: X.Org Server EDID DS_RANGES Out-Of-Bounds Write
* CVE-2026-109092: X.Org Server XvShmPutImage Shared-Memory Bounds Overflow
* CVE-2026-109093: X.Org Server XTestFakeInput Valuator Stack Out-Of-Bounds Write
* CVE-2026-109904: X.Org Server XRes QueryClientIds Request Size Overflow
* CVE-2026-109094: X.Org Server XRes QueryResourceBytes Swap Path Size Overflow
* CVE-2026-109095: X.Org Server glamor Xv Image Size Integer Overflow
* CVE-2026-109096: X.Org Server XvPutImage Negative Image Size Length Bypass
* CVE-2026-109903: X.Org Server XvQueryImageAttributes Negative Size Reply

[1] https://lists.x.org/archives/xorg-announce/2026-October/003748.html
[2] https://lists.x.org/archives/xorg-announce/2026-November/003760.html

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../{xserver-xorg_21.1.24.bb => xserver-xorg_21.1.26.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xorg-xserver/{xserver-xorg_21.1.24.bb => xserver-xorg_21.1.26.bb} (92%)

diff --git a/meta/recipes-graphics/xorg-xserver/xserver-xorg_21.1.24.bb b/meta/recipes-graphics/xorg-xserver/xserver-xorg_21.1.26.bb
similarity index 92%
rename from meta/recipes-graphics/xorg-xserver/xserver-xorg_21.1.24.bb
rename to meta/recipes-graphics/xorg-xserver/xserver-xorg_21.1.26.bb
index 8d7f9ae14d2..d5a0f65640a 100644
--- a/meta/recipes-graphics/xorg-xserver/xserver-xorg_21.1.24.bb
+++ b/meta/recipes-graphics/xorg-xserver/xserver-xorg_21.1.26.bb
@@ -1,7 +1,7 @@
 require xserver-xorg.inc
 
 SRC_URI += " file://0001-xf86pciBus.c-use-Intel-ddx-only-for-pre-gen4-hardwar.patch"
-SRC_URI[sha256sum] = "1a4eb36ca65cc3b1b936566d677a9786e13c11cd5806e951ac55f3f5ce3984af"
+SRC_URI[sha256sum] = "c8609f9cdafde14de7ec7cb406dac9507add1d536df8d3c3e3d3d9c1cd864066"
 
 # These extensions are now integrated into the server, so declare the migration
 # path for in-place upgrades.
