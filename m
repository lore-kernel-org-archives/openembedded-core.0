Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1552.1797378018171980611
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Je550T5y;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so982311f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378017; x=1797982817; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ACDamrguJPkILyOABWqPmt83u3bYH7l3S31Cd27+OxY=;
        b=Je550T5yipMroOyqZEBbq28b3/kJM8Asa/2FdnGugTguJISkLyVqzA2MzNr11L4KjT
         xoI8NLgMnvIFKacBISEfYV41V1RXFtjvrowYsrnLCTmHr4syXQ8/QD+kgd9ECj+cBzIB
         sJ6W+esPW/jOXZSWnhcGgtyekN9hN5uGLnECJ3Ey/PQFWT4P5E7BQXJDLIhqc43JPQGk
         wrZ62NH+ADMD2DP4lgj+loAVuKsjiWxNK082gfuQ4CBh+LtcJSo1exDf9wf844X7uJS+
         9icLtlHE5UyF346IPeKqxqT1HwVDmPinaSZjeNuYNQG2g2Z4izM6UKPVe8KRR5eQbjAM
         z3nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378017; x=1797982817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ACDamrguJPkILyOABWqPmt83u3bYH7l3S31Cd27+OxY=;
        b=H810drZ9jSUAj+39W70dWFBrI/WIlqSZ2DLR1eNHcOKS9rFzuAf1F7K9k7g5+iY0UM
         RpDZ9Ob9EY7DMQZjMs8vqeNVoxluEsblkXxnj43fXpuUISC8nmUUaTqHE9w/e8XK7DxQ
         fUoTxtxpeSiiVV+VXQ5pXCOPGbe+1Hwem3ophLtU+GJtyVkcX3vSagTtPv+ee5iLyTGM
         cik1azyZRb9J69XcIUg02rosW301hERXe/MEqD0500CUt3xpGKBa6rdXfOZCWSLUFLIJ
         4hqd4uk3jnbYSXWszJ3mGg/2MG0lxMJqPqPHOuWhPKMBzYsypQRJ16yv1z+j/DFL6yzY
         sOMA==
X-Gm-Message-State: AB4q+uH5qzyAKMux+z+ZlXGKZzQU9FFv3VMAOwS/JlcYe2Lxvt/kmRyH
	xaJibUzX7G+mWJKsl8kxQ5vgLyXhBcUTCUns/QYTGi/g71Qel4V26iNXfOlWWGF7RKoryneFXcu
	9RC76f4Q=
X-Gm-Gg: AZFdTZcTFiQndESNrhNrnNnu3y5LnvYtOS98bSTfsQmYuXR4Ji0WpQGiwKEKYt1+xCQ
	hCifAr1tCIB2HIZ8sW12Czvuyu2qQrMTxqzwJFzUXudtjVo0y2H+AwGrHOMzBsBGdpGIcn8WJPi
	nAPzGOINik/sCpw8Cdx3TjMZRzbynoE2iDmgS22xgzH6JRfB+oKwMmjaiU9egvDAuC/sKRRmNnA
	cViiCg6Vd4Fov/PLlb5A5fFo5FGuboxeW4GFM3sFbV7sSvGkr0Q5L4sUi1ioFK3fMdG2bmB7eNm
	SNJL/MPf/LuK0owk6vJE2x5v4CIkaGk8npD9Huh/GrlnJwWECBaotCbs8GcMOKkzeexb5eNIWPC
	454bpF/mo6xAx5BSLLg4p6u47hpEAjVofqz+VVlfzNjLaS2kxFdEKfJG3mBlYLIbLs6rVO9pnLH
	MbphUYDYe6wolqcjGTxxiFwj3POpvAFYdQFFAKMF2upMSQF86mcklctP3Ee7wtv94fty4xpuwv3
	JW5S+hm/uRo6GaIPi0VSCfxaTtFvrrGhmr19gwmqmSDa2dTE9x3LSkJi/piQZz65quY49p0oCdS
	RC1914LR6+Z8WQi1gLEv92jvW8ppm1eNQy/wyHEEZZbje6mkYXYVGuJo6dTaWwdXjOGxypC5Hut
	chUQGL7WX+F21w9lGiEJ3dmgWoqIF6KHM6Soii0KIq4tR6rpmGp0hwhYW4GDza+42ewT79sg=
X-Received: by 2002:a05:6000:2c09:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ea5e2d9205mr1584530f8f.57.1797378016701;
        Tue, 15 Dec 2026 15:40:16 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.16
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:16 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 76/78] xserver-xorg: upgrade 21.1.24 -> 21.1.26
Date: Wed, 16 Dec 2026 00:39:11 +0100
Message-ID: <bb88bfda3ec00e692ccc57755320496b1520b126.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253033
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
