Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8370.1796855563261734826
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=gumO9Ww5;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so379655e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855562; x=1797460362; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R9A0vW2Inogd4L2RL2SJrbFiootnrv30Ai9sHFh0mrM=;
        b=gumO9Ww5Z6nfITsOhCz5ltgdXncs/AIevs6uNuIJvagyc5C8vLVWsWowUiSfDIqU8Y
         1G+Zsamk/JYVxiOOdBfAqHMa37RkuRmas3O5SjrMaxgiGw/o4D7LfYmnSRQFFhjUqzQU
         cr63bf6ehNo6xIqqBSey0/KER7g5dhkgSL+T8edv+mOdMX9DNgBmrMdfU8b4uxyWar0d
         qngnwjxvdcgekLjr6xCiykYlvHYrAvoy1QlDzerU4DJcwmiFzB6tv8wKt0MIi6dKSYZj
         YAKbEffabfR+S/5sAXLGTjwcW036vU4uC7Zr49TJnQoobItrd383ft1onkLt7r5alw2o
         th6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855562; x=1797460362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R9A0vW2Inogd4L2RL2SJrbFiootnrv30Ai9sHFh0mrM=;
        b=sfwdc7nelZIYJcyrjM6ZClqkbOlHv/obDmK2Dit/sr+WqQ2lMUMSH8IBiG2+NViI1C
         +TzhqK4DJkEsYdKVUaM7ZZApMoURsZ+kynLU9I5qt/91KqXy/OgU+FBdksVnI+G0XA4H
         WxpBp5N5ot7BXWrAvoH1UitQXbYyfuVimUwhVd+VEvXuzYQ97RecQvYba0CKdWFAyfit
         Z2Q9jUGIQw350i88s5nViaj+hdEhHm9kZRoGrG/prWPt/CpZBrZtfZYbM7nKc4UA1Cy3
         tsQ/tFWH6ApcK8MxtzhzWt9ATBkAL4vR/DpWwW0Ea4I5cr1JPS0Rd5gKN0O0MAccEj8U
         4bMg==
X-Gm-Message-State: APuU4Z+sxTHc5yVgw2K45MFZrnmbSv35HhMSyZ/Lb+d0i8569eNtwr99
	fQwuNsg0k68T693kQuUGWuYL8vRPsHP4wP+LjLlxsAvhKOKd4pVN+Mvpw79y4ka8WqwnJsjnzmw
	h7iUkGjg=
X-Gm-Gg: AZFdTZcL8mMJaWNSj+vmTNccfQkELOMOoy5EXzwcdLZ+OB0E/GAKKD86IGiU9ayE6BG
	kGaXhxYM+7tYFgxlx/jNuy1pgP6Fba9iyBYgFcsq9uLsIfNSlXLdo2ZMIbvaSm0k5gqvBoKvXKJ
	NUFAoA3QZym2ZYIlDdneA8Hhfco2a+HZZbKp7Nbf7tXsWIJn2W9OGLe+bW7V6ylkzsBwenPmTXE
	vs+nAoMeIab+JYBdymgNHfz1C2WBfhPjn8amqyQOQ/MASN0Jhrgfv/h9NtiXPpR8i0xTix1Usg/
	saHpVKbXNQZh600CwUkxDY1gYTy65wVhtQJT6Mexggnr/6Kujzn82JcSl0ZTN9faumtNaw5egR0
	0GiHMXIUwpKTjOxaK47HAGtaKGAAFColJyvCy+nHK9X6kRvyhkjbqb1xGGaIbbOWR7NWm0grWak
	+f1FIBqHcX7QrTY4nQYlpviOE6E53RCyvn1IHjCpwf7kXYLumS1VTaT5YqcJ9qAGI5suhwxgYPW
	n7SP5z9WgzoZtFufji/DPHZG9jKVCdiViMCltFWJ0I8qwCgeeWg7T6BuiWbFa2kElunEtytWZ9d
	3exDZJ11X4DHhlakg3xCOYeu6iaYVV2zCqva7keF1J1AnKL1zZ/xE2YtTRAaobVYjMB2rxXMtyS
	hhrEVTkmIn6TFveJ5YDDmV3N61IC+
X-Received: by 2002:a05:600c:8b70:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bc0ecc4d2amr79851285e9.4.1796855561685;
        Wed, 09 Dec 2026 14:32:41 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.41
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:41 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 08/76] xwayland: upgrade 24.1.13 -> 24.1.15
Date: Wed,  9 Dec 2026 23:31:09 +0100
Message-ID: <fdf7794ad7e3d1611ee58f129db447374e868aad.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252414
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

From release notes 24.1.14 ([1]):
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

From release notes 24.1.15 ([2]):
* CVE-2026-109092: X.Org Server XvShmPutImage Shared-Memory Bounds Overflow
* CVE-2026-109093: X.Org Server XTestFakeInput Valuator Stack Out-Of-Bounds Write
* CVE-2026-109904: X.Org Server XRes QueryClientIds Request Size Overflow
* CVE-2026-109094: X.Org Server XRes QueryResourceBytes Swap Path Size Overflow
* CVE-2026-109095: X.Org Server glamor Xv Image Size Integer Overflow
* CVE-2026-109096: X.Org Server XvPutImage Negative Image Size Length Bypass
* CVE-2026-109903: X.Org Server XvQueryImageAttributes Negative Size Reply

[1] https://lists.x.org/archives/xorg-announce/2026-October/003749.html
[2] https://lists.x.org/archives/xorg-announce/2026-November/003761.html

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../xwayland/{xwayland_24.1.13.bb => xwayland_24.1.15.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xwayland/{xwayland_24.1.13.bb => xwayland_24.1.15.bb} (96%)

diff --git a/meta/recipes-graphics/xwayland/xwayland_24.1.13.bb b/meta/recipes-graphics/xwayland/xwayland_24.1.15.bb
similarity index 96%
rename from meta/recipes-graphics/xwayland/xwayland_24.1.13.bb
rename to meta/recipes-graphics/xwayland/xwayland_24.1.15.bb
index 1f32177ec5b..0bf88664576 100644
--- a/meta/recipes-graphics/xwayland/xwayland_24.1.13.bb
+++ b/meta/recipes-graphics/xwayland/xwayland_24.1.15.bb
@@ -10,7 +10,7 @@ LICENSE = "Adobe-Display-PostScript AND BSD-3-Clause AND DEC-3-Clause AND HPND A
 LIC_FILES_CHKSUM = "file://COPYING;md5=f8778cfcd90ece0e4b225f30182227ca"
 
 SRC_URI = "https://www.x.org/archive/individual/xserver/xwayland-${PV}.tar.xz"
-SRC_URI[sha256sum] = "173aea3d6f79609164c04528e1c8e4c9b60fcd59391c3c9dad4667297d727fb6"
+SRC_URI[sha256sum] = "7311b4bcda22cfc19cb99680eb1c35cfc1ea885981310639f0429fe2948c122e"
 
 UPSTREAM_CHECK_REGEX = "xwayland-(?P<pver>\d+(\.(?!90\d)\d+)+)\.tar"
 
